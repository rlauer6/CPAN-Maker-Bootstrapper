#!/usr/bin/env perl

use strict;
use warnings;

use Archive::Tar;
use Cwd qw(getcwd);
use English qw(-no_match_vars);
use File::Temp qw(tempdir);
use Git::Raw ();
use Git::ReleaseDiffs;
use Test::More;

########################################################################
sub git {
########################################################################
  my (@args) = @_;

  die sprintf 'git %s failed', join q{ }, @args
    if system( 'git', @args );

  return;
}

########################################################################
sub write_file {
########################################################################
  my ( $path, $contents ) = @_;

  open my $fh, '>:raw', $path
    or die "$path: $OS_ERROR";

  print {$fh} $contents;
  close $fh
    or die "$path: $OS_ERROR";

  return;
}

########################################################################
sub archive {
########################################################################
  my ($release) = @_;

  my $filename = $release->write_tarball;

  my $tar = Archive::Tar->new( $filename, 1 );

  return $tar;
}

my $cwd = getcwd;
my $dir = tempdir( CLEANUP => 1 );

chdir $dir
  or die $OS_ERROR;

local $ENV{LAST_TAG};
delete $ENV{LAST_TAG};

git qw(init -q);
git qw(config user.name Test);
git qw(config user.email test@example.test);
git qw(config commit.gpgsign false);
git qw(config tag.gpgsign false);

write_file( 'VERSION', "1.0.0\n" );
write_file( 'ChangeLog', "previous release\n" );
write_file( 'source.pm', "old code\n" );
write_file( 'remove.txt', "delete me\n" );
write_file( 'rename.txt', "rename me\n" );

git qw(add .);
git qw(commit -qm initial);
git qw(tag -a 1.0.0 -m initial);

write_file( 'VERSION', "1.0.1\n" );
write_file( 'ChangeLog', "staged release\nprevious release\n" );
write_file( 'source.pm', "staged code\n" );
write_file( 'new file.txt', "new staged file\n" );
mkdir 'lib'
  or die $OS_ERROR;
write_file( 'lib/nested.pm', "nested file\n" );
write_file( 'binary.dat', "binary\0data" );
write_file( 'executable', "#!/bin/sh\n" );
chmod oct '0755', 'executable'
  or die $OS_ERROR;
symlink 'source.pm', 'link'
  or die $OS_ERROR;
git qw(rm -q remove.txt);
git qw(mv rename.txt renamed.txt);
git qw(add .);

write_file( 'source.pm', "unstaged code\n" );
write_file( 'VERSION', "9.9.9\n" );
write_file( 'untracked.txt', "untracked\n" );

########################################################################
subtest 'staged release' => sub {
########################################################################
  my $release = Git::ReleaseDiffs->new;

  is $release->get_release_version, '1.0.1', 'version read from index';
  is $release->get_last_tag, '1.0.0', 'previous release selected';
  like $release->get_status, qr/^D\tremove[.]txt$/xsm, 'deleted file in status';
  like $release->get_status, qr/^R100\trename[.]txt\trenamed[.]txt$/xsm, 'rename identified';
  like $release->get_diffs, qr/^\+staged\ code$/xsm, 'staged change in patch';
  unlike $release->get_diffs, qr/unstaged\ code/xsm, 'unstaged change omitted';

  is_deeply [ sort @{ $release->get_diff_list } ],
    [ sort qw(ChangeLog VERSION binary.dat executable lib/nested.pm link renamed.txt source.pm), 'new file.txt' ], 'listing contains surviving changed files';

  # Even subsequent index changes cannot affect the captured tree.
  write_file( 'source.pm', "later staged code\n" );
  git qw(add source.pm);

  my $tar = archive($release);

  is $tar->get_content('release-1.0.1/source.pm'), "staged code\n", 'archive uses captured tree';
  is $tar->get_content('release-1.0.1/new file.txt'), "new staged file\n", 'new file archived';
  is $tar->get_content('release-1.0.1/lib/nested.pm'), "nested file\n", 'nested file archived';
  is $tar->get_content('release-1.0.1/binary.dat'), "binary\0data", 'binary bytes preserved';

  my %entries = map { $_->full_path => $_ } $tar->get_files;

  is $entries{'release-1.0.1/executable'}->mode & oct '0777', oct '0755', 'executable mode preserved';
  ok $entries{'release-1.0.1/link'}->is_symlink, 'symlink retained';
  is $entries{'release-1.0.1/link'}->linkname, 'source.pm', 'symlink target retained';

  ok !$tar->contains_file('release-1.0.1/remove.txt'), 'deleted file not archived';
  ok !$tar->contains_file('release-1.0.1/untracked.txt'), 'untracked file not archived';

  is scalar $release->snapshot_file('remove.txt'), undef, 'missing file returns undef';
  is $release->snapshot_file('ChangeLog'), "staged release\nprevious release\n", 'snapshot file content';

  # Restore intended staging for the historical commit.
  write_file( 'source.pm', "staged code\n" );
  git qw(add source.pm);

  return;
};

git qw(commit -qm release);
git qw(tag 1.0.1);
git qw(checkout -- VERSION);

# Create an unrelated higher-version tag, then return to the release line.
git qw(branch unrelated 1.0.0);
git qw(checkout -q unrelated);
write_file( 'other.txt', "other branch\n" );
git qw(add other.txt);
git qw(commit -qm unrelated);
git qw(tag 99.0.0);
git qw(checkout -q -);
git qw(checkout -- VERSION);

write_file( 'VERSION', "1.0.2\n" );
write_file( 'source.pm', "newer code\n" );
git qw(add VERSION source.pm);
git qw(commit -qm newer);
git qw(tag 1.0.2);
git qw(tag 100.0.0 HEAD^{tree});

########################################################################
subtest 'invalid release tags' => sub {
########################################################################
  my @cases = (
    { from_tag => 'missing', to_tag => '1.0.1', error => q{Release tag 'missing' does not exist.} },
    { from_tag => '1.0.0', to_tag => 'missing', error => q{Release tag 'missing' does not exist.} },
    { from_tag => '100.0.0', to_tag => '1.0.1', error => q{Release tag '100.0.0' does not refer to a commit.} },
    { from_tag => '1.0.0', to_tag => '100.0.0', error => q{Release tag '100.0.0' does not refer to a commit.} },
  );

  my @artifacts = map { "release-1.0.4.$_" } qw(diffs lst status tar.gz);

  foreach my $case (@cases) {
    my $release = eval {
      Git::ReleaseDiffs->new(
        from_tag        => $case->{from_tag},
        to_tag          => $case->{to_tag},
        release_version => '1.0.4',
      );
    };

    my $error = $EVAL_ERROR;

    ok !$release, 'invalid tag rejected';
    is $error, sprintf( "ERROR: %s\n", $case->{error} ), 'meaningful tag error';

    foreach my $file (@artifacts) {
      ok !-e $file, "$file not created";
    }
  }

  foreach my $file (@artifacts) {
    write_file( $file, "existing artifact\n" );
  }

  my $release = eval { Git::ReleaseDiffs->new( to_tag => 'missing', release_version => '1.0.4' ) };

  ok !$release, 'invalid target rejected with existing artifacts';

  foreach my $file (@artifacts) {
    open my $fh, '<:raw', $file
      or die $OS_ERROR;

    my $content = <$fh>;
    close $fh
      or die $OS_ERROR;

    is $content, "existing artifact\n", "$file unchanged";
  }

  return;
};

########################################################################
subtest 'historical release' => sub {
########################################################################
  my $release = Git::ReleaseDiffs->new( from_tag => '1.0.0', to_tag => '1.0.1' );

  is $release->get_release_version, '1.0.1', 'version read from historical tag';
  is $release->get_from_tag, '1.0.0', 'explicit baseline';
  like $release->get_diffs, qr/^\+staged\ code$/xsm, 'historical patch';
  unlike $release->get_diffs, qr/newer\ code/xsm, 'later commit excluded';
  is archive($release)->get_content('release-1.0.1/source.pm'), "staged code\n", 'historical archive';
  like $release->get_status, qr/^D\tremove[.]txt$/xsm, 'historical status includes deletion';

  my $automatic = Git::ReleaseDiffs->new( to_tag => '1.0.1' );

  is $automatic->get_from_tag, '1.0.0', 'automatic baseline precedes target';

  my $default = Git::ReleaseDiffs->new( release_version => '1.0.3' );

  is $default->get_from_tag, '1.0.2', 'unreachable and non-commit higher tags ignored';

  {
    local $ENV{LAST_TAG} = '1.0.0';

    my $override = Git::ReleaseDiffs->new( release_version => '1.0.3' );

    is $override->get_from_tag, '1.0.0', 'LAST_TAG remains supported';

    $override = Git::ReleaseDiffs->new( from_tag => '1.0.1', release_version => '1.0.3' );

    is $override->get_from_tag, '1.0.1', 'explicit tag takes precedence';
  }

  return;
};

########################################################################
subtest 'deletion only' => sub {
########################################################################
  git qw(rm -q source.pm);

  my $release = Git::ReleaseDiffs->new( release_version => '1.0.3' );

  is_deeply $release->get_diff_list, [], 'no surviving changed files';
  like $release->get_status, qr/^D\tsource[.]pm$/xsm, 'deletion retained in status';
  ok -s $release->write_tarball, 'empty archive written';

  return;
};

chdir $cwd
  or die $OS_ERROR;

done_testing;

1;
