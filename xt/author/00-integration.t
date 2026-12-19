subtest 'import preserves nested modules without local install' => sub {
  my $source = tempdir( CLEANUP => 1 );
  my $target = tempdir( CLEANUP => 1 );

  make_path(
    "$source/src/main/perl/lib/Bedrock", "$source/src/main/perl/lib/Bedrock/Role",
    "$source/src/main/perl/bin",         "$source/src/main/perl/t",
    "$source/src/main/perl/lib/t",
  );

  write_file( "$source/src/main/perl/lib/Bedrock.pm", "package Bedrock;\n1;\n", );

  write_file( "$source/src/main/perl/lib/Bedrock/Role/Foo.pm", "package Bedrock::Role::Foo;\n1;\n", );

  write_file( "$source/src/main/perl/bin/bedrock", "#!/usr/bin/env perl\n", );

  write_file( "$source/src/main/perl/t/basic.t", "use Test::More tests => 1;\nok 1;\n", );

  local $ENV{SYNTAX_CHECKING} = 'off';

  my $exit = run_cmb(
    '-I', "$source/src/main/perl/lib",   '-I', "$source/src/main/perl/bin", '-I', "$source/src/main/perl/t",
    '-I', "$source/src/main/perl/lib/t", '-i', "$target/Bedrock",           '-m', 'Bedrock',
  );

  is $exit, 0, 'import succeeds';

  ok -e "$target/Bedrock/lib/Bedrock.pm", 'primary module imported';

  ok -e "$target/Bedrock/lib/Bedrock/Role/Foo.pm", 'nested module imported';

  ok !-d "$target/Bedrock/local", 'local dependencies are not installed when syntax checking is off';
};
