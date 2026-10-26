# ./lib/CPAN/Maker/Bootstrapper.pm.in
./lib/CPAN/Maker/Bootstrapper.pm: \
    ./lib/CPAN/Maker/Bootstrapper/Role/Init.pm

# ./lib/CPAN/Maker/Bootstrapper/Role/Init.pm.in
./lib/CPAN/Maker/Bootstrapper/Role/Init.pm: \
    ./lib/CPAN/Maker/Bootstrapper/ConfigReader.pm \
    ./lib/CPAN/Maker/Bootstrapper/Constants.pm

# ./lib/CPAN/Maker/Bootstrapper/Role/ReconcileDeps.pm.in
./lib/CPAN/Maker/Bootstrapper/Role/ReconcileDeps.pm: \
    ./lib/CPAN/Maker/Bootstrapper/Role/DepsFilter.pm

# ./lib/CPAN/Maker/Bootstrapper/Role/Version.pm.in
./lib/CPAN/Maker/Bootstrapper/Role/Version.pm: \
    ./lib/CPAN/Maker/Bootstrapper/Constants.pm

# ./tmp/Bedrock/bin/bedrock-cache.pl.in
./tmp/Bedrock/bin/bedrock-cache.pl: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Cache.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm

# ./tmp/Bedrock/bin/bedrock-lsp.pl.in
./tmp/Bedrock/bin/bedrock-lsp.pl: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/LSP/Tag.pm

# ./tmp/Bedrock/bin/bedrock-miniserver.pl.in
./tmp/Bedrock/bin/bedrock-miniserver.pl: \
    ./tmp/Bedrock/lib/Bedrock/MiniServer/CLI.pm

# ./tmp/Bedrock/bin/bedrock-model-importer.pl.in
./tmp/Bedrock/bin/bedrock-model-importer.pl: \
    ./tmp/Bedrock/lib/Bedrock/Model/Importer.pm

# ./tmp/Bedrock/bin/bedrock-model.pl.in
./tmp/Bedrock/bin/bedrock-model.pl: \
    ./tmp/Bedrock/lib/BLM/DBHandler.pm \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/LoadConfig.pm \
    ./tmp/Bedrock/lib/Bedrock/Model.pm \
    ./tmp/Bedrock/lib/Bedrock/Model/Maker.pm \
    ./tmp/Bedrock/lib/Bedrock/Model/Migration.pm \
    ./tmp/Bedrock/lib/Bedrock/Template.pm

# ./tmp/Bedrock/bin/bedrock-plugin.pl.in
./tmp/Bedrock/bin/bedrock-plugin.pl: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/bin/bedrock-runner.pl.in
./tmp/Bedrock/bin/bedrock-runner.pl: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/LoadConfig.pm \
    ./tmp/Bedrock/lib/Bedrock/Test.pm

# ./tmp/Bedrock/bin/bedrock-site-install.pl.in
./tmp/Bedrock/bin/bedrock-site-install.pl: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Application.pm \
    ./tmp/Bedrock/lib/Bedrock/BedrockConfig.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Install.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Template.pm

# ./tmp/Bedrock/bin/bedrock-test.pl.in
./tmp/Bedrock/bin/bedrock-test.pl: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/LoadConfig.pm \
    ./tmp/Bedrock/lib/Bedrock/XML.pm

# ./tmp/Bedrock/bin/bedrock.pl.in
./tmp/Bedrock/bin/bedrock.pl: \
    ./tmp/Bedrock/lib/Bedrock/Apache/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Apache/Request/Shell.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/bin/brxml2json.pl.in
./tmp/Bedrock/bin/brxml2json.pl: \
    ./tmp/Bedrock/lib/Bedrock/BedrockConfig.pm

# ./tmp/Bedrock/lib/BLM/Awk.pm.in
./tmp/Bedrock/lib/BLM/Awk.pm: \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm

# ./tmp/Bedrock/lib/BLM/Benchmark.pm.in
./tmp/Bedrock/lib/BLM/Benchmark.pm: \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm

# ./tmp/Bedrock/lib/BLM/DBHandler.pm.in
./tmp/Bedrock/lib/BLM/DBHandler.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/DBI/Utils.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm

# ./tmp/Bedrock/lib/BLM/Date.pm.in
./tmp/Bedrock/lib/BLM/Date.pm: \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm

# ./tmp/Bedrock/lib/BLM/FTP.pm.in
./tmp/Bedrock/lib/BLM/FTP.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Handle.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm

# ./tmp/Bedrock/lib/BLM/FileIO.pm.in
./tmp/Bedrock/lib/BLM/FileIO.pm: \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/Handle.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Scalar.pm

# ./tmp/Bedrock/lib/BLM/Filter.pm.in
./tmp/Bedrock/lib/BLM/Filter.pm: \
    ./tmp/Bedrock/lib/Bedrock/Handle.pm

# ./tmp/Bedrock/lib/BLM/Filter/crypt.pm.in
./tmp/Bedrock/lib/BLM/Filter/crypt.pm: \
    ./tmp/Bedrock/lib/BLM/Filter.pm \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Handle.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm

# ./tmp/Bedrock/lib/BLM/Filter/csv.pm.in
./tmp/Bedrock/lib/BLM/Filter/csv.pm: \
    ./tmp/Bedrock/lib/BLM/Filter.pm \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/Handle.pm

# ./tmp/Bedrock/lib/BLM/Filter/xls.pm.in
./tmp/Bedrock/lib/BLM/Filter/xls.pm: \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/Handle.pm

# ./tmp/Bedrock/lib/BLM/IndexedTableHandler.pm.in
./tmp/Bedrock/lib/BLM/IndexedTableHandler.pm: \
    ./tmp/Bedrock/lib/BLM/DBHandler.pm \
    ./tmp/Bedrock/lib/BLM/IndexedTableHandler/RecordSet.pm \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/HTML/Helper.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Model/Field.pm \
    ./tmp/Bedrock/lib/Bedrock/Role/Config.pm

# ./tmp/Bedrock/lib/BLM/IndexedTableHandler/Common.pm.in
./tmp/Bedrock/lib/BLM/IndexedTableHandler/Common.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm

# ./tmp/Bedrock/lib/BLM/IndexedTableHandler/Form.pm.in
./tmp/Bedrock/lib/BLM/IndexedTableHandler/Form.pm: \
    ./tmp/Bedrock/lib/BLM/IndexedTableHandler.pm \
    ./tmp/Bedrock/lib/BLM/IndexedTableHandler/Common.pm \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/lib/BLM/IndexedTableHandler/RecordSet.pm.in
./tmp/Bedrock/lib/BLM/IndexedTableHandler/RecordSet.pm: \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/HTML/Helper.pm

# ./tmp/Bedrock/lib/BLM/JSON.pm.in
./tmp/Bedrock/lib/BLM/JSON.pm: \
    ./tmp/Bedrock/lib/BLM/Plugin.pm

# ./tmp/Bedrock/lib/BLM/Mail.pm.in
./tmp/Bedrock/lib/BLM/Mail.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/XML.pm

# ./tmp/Bedrock/lib/BLM/Plugin.pm.in
./tmp/Bedrock/lib/BLM/Plugin.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm

# ./tmp/Bedrock/lib/BLM/Recycle.pm.in
./tmp/Bedrock/lib/BLM/Recycle.pm: \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm

# ./tmp/Bedrock/lib/BLM/SMTP.pm.in
./tmp/Bedrock/lib/BLM/SMTP.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Handle.pm

# ./tmp/Bedrock/lib/BLM/Session.pm.in
./tmp/Bedrock/lib/BLM/Session.pm: \
    ./tmp/Bedrock/lib/BLM/IndexedTableHandler.pm

# ./tmp/Bedrock/lib/BLM/ShareDir.pm.in
./tmp/Bedrock/lib/BLM/ShareDir.pm: \
    ./tmp/Bedrock/lib/BLM/Plugin.pm

# ./tmp/Bedrock/lib/BLM/Source.pm.in
./tmp/Bedrock/lib/BLM/Source.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Error.pm

# ./tmp/Bedrock/lib/BLM/Startup/AutoDB.pm.in
./tmp/Bedrock/lib/BLM/Startup/AutoDB.pm: \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm

# ./tmp/Bedrock/lib/BLM/Startup/BaseSession.pm.in
./tmp/Bedrock/lib/BLM/Startup/BaseSession.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/CSRF.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/XML.pm

# ./tmp/Bedrock/lib/BLM/Startup/Bedrock.pm.in
./tmp/Bedrock/lib/BLM/Startup/Bedrock.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Application/Plugin.pm \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm

# ./tmp/Bedrock/lib/BLM/Startup/Config.pm.in
./tmp/Bedrock/lib/BLM/Startup/Config.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/BedrockConfig.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Role/Config.pm

# ./tmp/Bedrock/lib/BLM/Startup/Cookie.pm.in
./tmp/Bedrock/lib/BLM/Startup/Cookie.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm

# ./tmp/Bedrock/lib/BLM/Startup/Env.pm.in
./tmp/Bedrock/lib/BLM/Startup/Env.pm: \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm

# ./tmp/Bedrock/lib/BLM/Startup/Header.pm.in
./tmp/Bedrock/lib/BLM/Startup/Header.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Dump.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/URLEncode.pm

# ./tmp/Bedrock/lib/BLM/Startup/Input.pm.in
./tmp/Bedrock/lib/BLM/Startup/Input.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm

# ./tmp/Bedrock/lib/BLM/Startup/MemorySession.pm.in
./tmp/Bedrock/lib/BLM/Startup/MemorySession.pm: \
    ./tmp/Bedrock/lib/BLM/Startup/BaseSession.pm \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm

# ./tmp/Bedrock/lib/BLM/Startup/MySQLSession.pm.in
./tmp/Bedrock/lib/BLM/Startup/MySQLSession.pm: \
    ./tmp/Bedrock/lib/BLM/Startup/SQLSession.pm \
    ./tmp/Bedrock/lib/Bedrock/DBI/Utils.pm

# ./tmp/Bedrock/lib/BLM/Startup/PostgreSQLSession.pm.in
./tmp/Bedrock/lib/BLM/Startup/PostgreSQLSession.pm: \
    ./tmp/Bedrock/lib/BLM/Startup/SQLSession.pm

# ./tmp/Bedrock/lib/BLM/Startup/REST.pm.in
./tmp/Bedrock/lib/BLM/Startup/REST.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/RegExp.pm

# ./tmp/Bedrock/lib/BLM/Startup/SQLSession.pm.in
./tmp/Bedrock/lib/BLM/Startup/SQLSession.pm: \
    ./tmp/Bedrock/lib/BLM/Startup/SessionManager.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/DBI/Utils.pm \
    ./tmp/Bedrock/lib/Bedrock/Dump.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm

# ./tmp/Bedrock/lib/BLM/Startup/Session.pm.in
./tmp/Bedrock/lib/BLM/Startup/Session.pm: \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/XML.pm

# ./tmp/Bedrock/lib/BLM/Startup/Session/GDBM.pm.in
./tmp/Bedrock/lib/BLM/Startup/Session/GDBM.pm: \
    ./tmp/Bedrock/lib/BLM/Startup/Session.pm

# ./tmp/Bedrock/lib/BLM/Startup/Session/SDBM.pm.in
./tmp/Bedrock/lib/BLM/Startup/Session/SDBM.pm: \
    ./tmp/Bedrock/lib/BLM/Startup/Session.pm

# ./tmp/Bedrock/lib/BLM/Startup/SessionManager.pm.in
./tmp/Bedrock/lib/BLM/Startup/SessionManager.pm: \
    ./tmp/Bedrock/lib/BLM/Startup/BaseSession.pm \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/XML.pm

# ./tmp/Bedrock/lib/BLM/Startup/UserSession.pm.in
./tmp/Bedrock/lib/BLM/Startup/UserSession.pm: \
    ./tmp/Bedrock/lib/BLM/Startup/MySQLSession.pm

# ./tmp/Bedrock/lib/BLM/Stat.pm.in
./tmp/Bedrock/lib/BLM/Stat.pm: \
    ./tmp/Bedrock/lib/BLM/Plugin.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/lib/BLM/Timenow.pm.in
./tmp/Bedrock/lib/BLM/Timenow.pm: \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm

# ./tmp/Bedrock/lib/Bedrock.pm.in
./tmp/Bedrock/lib/Bedrock.pm: \
    ./tmp/Bedrock/lib/Bedrock/Cache.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/lib/Bedrock/Apache/Bedrock.pm.in
./tmp/Bedrock/lib/Bedrock/Apache/Bedrock.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Apache/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Bootstrap.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Error.pm \
    ./tmp/Bedrock/lib/Bedrock/Handler.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Router.pm

# ./tmp/Bedrock/lib/Bedrock/Apache/BedrockAuthenticate.pm.in
./tmp/Bedrock/lib/Bedrock/Apache/BedrockAuthenticate.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Apache/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Apache/HandlerUtils.pm \
    ./tmp/Bedrock/lib/Bedrock/BedrockConfig.pm \
    ./tmp/Bedrock/lib/Bedrock/Context.pm \
    ./tmp/Bedrock/lib/Bedrock/Handler.pm

# ./tmp/Bedrock/lib/Bedrock/Apache/BedrockForm.pm.in
./tmp/Bedrock/lib/Bedrock/Apache/BedrockForm.pm: \
    ./tmp/Bedrock/lib/BLM/IndexedTableHandler/Form.pm \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Apache/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/BedrockConfig.pm \
    ./tmp/Bedrock/lib/Bedrock/Handler.pm

# ./tmp/Bedrock/lib/Bedrock/Apache/BedrockModPerl.pm.in
./tmp/Bedrock/lib/Bedrock/Apache/BedrockModPerl.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Apache/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/BedrockConfig.pm \
    ./tmp/Bedrock/lib/Bedrock/Handler.pm

# ./tmp/Bedrock/lib/Bedrock/Apache/BedrockSessionFiles.pm.in
./tmp/Bedrock/lib/Bedrock/Apache/BedrockSessionFiles.pm: \
    ./tmp/Bedrock/lib/Bedrock/Apache/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Apache/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Apache/HandlerUtils.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/lib/Bedrock/Apache/HandlerUtils.pm.in
./tmp/Bedrock/lib/Bedrock/Apache/HandlerUtils.pm: \
    ./tmp/Bedrock/lib/BLM/DBHandler.pm \
    ./tmp/Bedrock/lib/Bedrock/Apache/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Context.pm \
    ./tmp/Bedrock/lib/Bedrock/Handler.pm

# ./tmp/Bedrock/lib/Bedrock/Apache/Request/CGI.pm.in
./tmp/Bedrock/lib/Bedrock/Apache/Request/CGI.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Context.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm

# ./tmp/Bedrock/lib/Bedrock/Apache/Request/Shell.pm.in
./tmp/Bedrock/lib/Bedrock/Apache/Request/Shell.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Context.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/VERSION.pm

# ./tmp/Bedrock/lib/Bedrock/Application.pm.in
./tmp/Bedrock/lib/Bedrock/Application.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm

# ./tmp/Bedrock/lib/Bedrock/Application/Plugin.pm.in
./tmp/Bedrock/lib/Bedrock/Application/Plugin.pm: \
    ./tmp/Bedrock/lib/BLM/DBHandler.pm \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/DBI/Utils.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/XML.pm

# ./tmp/Bedrock/lib/Bedrock/Array.pm.in
./tmp/Bedrock/lib/Bedrock/Array.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/BedrockJSON.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Dumper.pm \
    ./tmp/Bedrock/lib/Bedrock/Iterator.pm \
    ./tmp/Bedrock/lib/Bedrock/Serializer.pm \
    ./tmp/Bedrock/lib/Bedrock/XML.pm

# ./tmp/Bedrock/lib/Bedrock/BedrockCGI.pm.in
./tmp/Bedrock/lib/Bedrock/BedrockCGI.pm: \
    ./tmp/Bedrock/lib/Bedrock/Service.pm

# ./tmp/Bedrock/lib/Bedrock/BedrockConfig.pm.in
./tmp/Bedrock/lib/Bedrock/BedrockConfig.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Dump.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/LoadConfig.pm \
    ./tmp/Bedrock/lib/Bedrock/Serializer.pm \
    ./tmp/Bedrock/lib/Bedrock/XML.pm

# ./tmp/Bedrock/lib/Bedrock/BedrockJSON.pm.in
./tmp/Bedrock/lib/Bedrock/BedrockJSON.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Dump.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm

# ./tmp/Bedrock/lib/Bedrock/Bootstrap.pm.in
./tmp/Bedrock/lib/Bedrock/Bootstrap.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/BedrockConfig.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Context.pm \
    ./tmp/Bedrock/lib/Bedrock/Error.pm \
    ./tmp/Bedrock/lib/Bedrock/Handler.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX.pm

# ./tmp/Bedrock/lib/Bedrock/CSRF.pm.in
./tmp/Bedrock/lib/Bedrock/CSRF.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/lib/Bedrock/Cache/Null.pm.in
./tmp/Bedrock/lib/Bedrock/Cache/Null.pm: \
    ./tmp/Bedrock/lib/Bedrock/Cache/Engine.pm

# ./tmp/Bedrock/lib/Bedrock/Cache/Redis.pm.in
./tmp/Bedrock/lib/Bedrock/Cache/Redis.pm: \
    ./tmp/Bedrock/lib/Bedrock/Cache/Engine.pm \
    ./tmp/Bedrock/lib/Bedrock/XML.pm

# ./tmp/Bedrock/lib/Bedrock/Cache/Shareable.pm.in
./tmp/Bedrock/lib/Bedrock/Cache/Shareable.pm: \
    ./tmp/Bedrock/lib/Bedrock/Cache/Engine.pm

# ./tmp/Bedrock/lib/Bedrock/Context.pm.in
./tmp/Bedrock/lib/Bedrock/Context.pm: \
    ./tmp/Bedrock/lib/BLM/DBHandler.pm \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/DBI/Locator.pm \
    ./tmp/Bedrock/lib/Bedrock/Dump.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Request.pm \
    ./tmp/Bedrock/lib/Bedrock/Request/Upload.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/URLEncode.pm

# ./tmp/Bedrock/lib/Bedrock/DBI/Locator.pm.in
./tmp/Bedrock/lib/Bedrock/DBI/Locator.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm

# ./tmp/Bedrock/lib/Bedrock/DBI/Utils.pm.in
./tmp/Bedrock/lib/Bedrock/DBI/Utils.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/XML.pm

# ./tmp/Bedrock/lib/Bedrock/Dump.pm.in
./tmp/Bedrock/lib/Bedrock/Dump.pm: \
    ./tmp/Bedrock/lib/Bedrock/Dumper.pm

# ./tmp/Bedrock/lib/Bedrock/Dumper.pm.in
./tmp/Bedrock/lib/Bedrock/Dumper.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/lib/Bedrock/Error.pm.in
./tmp/Bedrock/lib/Bedrock/Error.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Exception.pm

# ./tmp/Bedrock/lib/Bedrock/FauxHandler.pm.in
./tmp/Bedrock/lib/Bedrock/FauxHandler.pm: \
    ./tmp/Bedrock/lib/Bedrock/Test/FauxHandler.pm

# ./tmp/Bedrock/lib/Bedrock/HTML/Helper.pm.in
./tmp/Bedrock/lib/Bedrock/HTML/Helper.pm: \
    ./tmp/Bedrock/lib/BLM/IndexedTableHandler/Common.pm

# ./tmp/Bedrock/lib/Bedrock/Handler.pm.in
./tmp/Bedrock/lib/Bedrock/Handler.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Apache/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/BedrockConfig.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Context.pm

# ./tmp/Bedrock/lib/Bedrock/Hash.pm.in
./tmp/Bedrock/lib/Bedrock/Hash.pm: \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/BedrockJSON.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Dumper.pm \
    ./tmp/Bedrock/lib/Bedrock/Serializer.pm \
    ./tmp/Bedrock/lib/Bedrock/XML.pm

# ./tmp/Bedrock/lib/Bedrock/Install.pm.in
./tmp/Bedrock/lib/Bedrock/Install.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Application.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/lib/Bedrock/Iterator.pm.in
./tmp/Bedrock/lib/Bedrock/Iterator.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/lib/Bedrock/LSP/Tag.pm.in
./tmp/Bedrock/lib/Bedrock/LSP/Tag.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/lib/Bedrock/LoadConfig.pm.in
./tmp/Bedrock/lib/Bedrock/LoadConfig.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/XML.pm

# ./tmp/Bedrock/lib/Bedrock/Log.pm.in
./tmp/Bedrock/lib/Bedrock/Log.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm

# ./tmp/Bedrock/lib/Bedrock/Logger.pm.in
./tmp/Bedrock/lib/Bedrock/Logger.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/lib/Bedrock/MiniServer.pm.in
./tmp/Bedrock/lib/Bedrock/MiniServer.pm: \
    ./tmp/Bedrock/lib/Bedrock/Apache/Request/CGI.pm \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/BedrockConfig.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Error.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/MiniServer/Context.pm \
    ./tmp/Bedrock/lib/Bedrock/Router.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/URLEncode.pm

# ./tmp/Bedrock/lib/Bedrock/MiniServer/CLI.pm.in
./tmp/Bedrock/lib/Bedrock/MiniServer/CLI.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/LoadConfig.pm \
    ./tmp/Bedrock/lib/Bedrock/MiniServer.pm \
    ./tmp/Bedrock/lib/Bedrock/XML.pm

# ./tmp/Bedrock/lib/Bedrock/MiniServer/Context.pm.in
./tmp/Bedrock/lib/Bedrock/MiniServer/Context.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm

# ./tmp/Bedrock/lib/Bedrock/Model.pm.in
./tmp/Bedrock/lib/Bedrock/Model.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Model/Migration.pm \
    ./tmp/Bedrock/lib/Bedrock/Model/Role.pm

# ./tmp/Bedrock/lib/Bedrock/Model/Field.pm.in
./tmp/Bedrock/lib/Bedrock/Model/Field.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm

# ./tmp/Bedrock/lib/Bedrock/Model/Handler.pm.in
./tmp/Bedrock/lib/Bedrock/Model/Handler.pm: \
    ./tmp/Bedrock/lib/BLM/DBHandler.pm \
    ./tmp/Bedrock/lib/BLM/IndexedTableHandler.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Model.pm \
    ./tmp/Bedrock/lib/Bedrock/Model/Field.pm \
    ./tmp/Bedrock/lib/Bedrock/Model/Role.pm

# ./tmp/Bedrock/lib/Bedrock/Model/Importer.pm.in
./tmp/Bedrock/lib/Bedrock/Model/Importer.pm: \
    ./tmp/Bedrock/lib/Bedrock/Model.pm \
    ./tmp/Bedrock/lib/Bedrock/Model/Field.pm \
    ./tmp/Bedrock/lib/Bedrock/Model/Handler.pm \
    ./tmp/Bedrock/lib/Bedrock/Model/ReservedWords/MySQL.pm

# ./tmp/Bedrock/lib/Bedrock/Model/Maker.pm.in
./tmp/Bedrock/lib/Bedrock/Model/Maker.pm: \
    ./tmp/Bedrock/lib/Bedrock/Model.pm \
    ./tmp/Bedrock/lib/Bedrock/Model/Handler.pm

# ./tmp/Bedrock/lib/Bedrock/Model/Migration.pm.in
./tmp/Bedrock/lib/Bedrock/Model/Migration.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm

# ./tmp/Bedrock/lib/Bedrock/Model/ReservedWords/MySQL.pm.in
./tmp/Bedrock/lib/Bedrock/Model/ReservedWords/MySQL.pm: \
    ./tmp/Bedrock/lib/Bedrock/Model/ReservedWords.pm

# ./tmp/Bedrock/lib/Bedrock/Model/Role.pm.in
./tmp/Bedrock/lib/Bedrock/Model/Role.pm: \
    ./tmp/Bedrock/lib/BLM/DBHandler.pm \
    ./tmp/Bedrock/lib/Bedrock/Model.pm

# ./tmp/Bedrock/lib/Bedrock/Model/Serializer/MySQL.pm.in
./tmp/Bedrock/lib/Bedrock/Model/Serializer/MySQL.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Model/Field.pm

# ./tmp/Bedrock/lib/Bedrock/Object.pm.in
./tmp/Bedrock/lib/Bedrock/Object.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm

# ./tmp/Bedrock/lib/Bedrock/Plugin.pm.in
./tmp/Bedrock/lib/Bedrock/Plugin.pm: \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm

# ./tmp/Bedrock/lib/Bedrock/RecordSet.pm.in
./tmp/Bedrock/lib/Bedrock/RecordSet.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/lib/Bedrock/RegExp.pm.in
./tmp/Bedrock/lib/Bedrock/RegExp.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/lib/Bedrock/Request/Upload.pm.in
./tmp/Bedrock/lib/Bedrock/Request/Upload.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Dump.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm

# ./tmp/Bedrock/lib/Bedrock/Role/Config.pm.in
./tmp/Bedrock/lib/Bedrock/Role/Config.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/XML.pm

# ./tmp/Bedrock/lib/Bedrock/Role/DocFinder.pm.in
./tmp/Bedrock/lib/Bedrock/Role/DocFinder.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/lib/Bedrock/Serializer.pm.in
./tmp/Bedrock/lib/Bedrock/Serializer.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm

# ./tmp/Bedrock/lib/Bedrock/Serializer/BedrockXML.pm.in
./tmp/Bedrock/lib/Bedrock/Serializer/BedrockXML.pm: \
    ./tmp/Bedrock/lib/Bedrock/Serializer.pm \
    ./tmp/Bedrock/lib/Bedrock/XML.pm

# ./tmp/Bedrock/lib/Bedrock/Serializer/CSV.pm.in
./tmp/Bedrock/lib/Bedrock/Serializer/CSV.pm: \
    ./tmp/Bedrock/lib/Bedrock/Serializer.pm

# ./tmp/Bedrock/lib/Bedrock/Serializer/JSON.pm.in
./tmp/Bedrock/lib/Bedrock/Serializer/JSON.pm: \
    ./tmp/Bedrock/lib/Bedrock/BedrockJSON.pm \
    ./tmp/Bedrock/lib/Bedrock/Serializer.pm

# ./tmp/Bedrock/lib/Bedrock/Serializer/XML.pm.in
./tmp/Bedrock/lib/Bedrock/Serializer/XML.pm: \
    ./tmp/Bedrock/lib/Bedrock/Serializer.pm

# ./tmp/Bedrock/lib/Bedrock/Serializer/YAML.pm.in
./tmp/Bedrock/lib/Bedrock/Serializer/YAML.pm: \
    ./tmp/Bedrock/lib/Bedrock/Serializer.pm

# ./tmp/Bedrock/lib/Bedrock/Service.pm.in
./tmp/Bedrock/lib/Bedrock/Service.pm: \
    ./tmp/Bedrock/lib/Bedrock/Apache/Request/CGI.pm \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Context.pm \
    ./tmp/Bedrock/lib/Bedrock/Error.pm \
    ./tmp/Bedrock/lib/Bedrock/Exception.pm \
    ./tmp/Bedrock/lib/Bedrock/Handler.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/LoadConfig.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Router.pm \
    ./tmp/Bedrock/lib/Bedrock/Service/CLI.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Output.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/URLEncode.pm

# ./tmp/Bedrock/lib/Bedrock/Service/Autocomplete.pm.in
./tmp/Bedrock/lib/Bedrock/Service/Autocomplete.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Service.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/URLEncode.pm

# ./tmp/Bedrock/lib/Bedrock/Service/CLI.pm.in
./tmp/Bedrock/lib/Bedrock/Service/CLI.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Template.pm

# ./tmp/Bedrock/lib/Bedrock/Service/DirectoryIndex.pm.in
./tmp/Bedrock/lib/Bedrock/Service/DirectoryIndex.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Role/TemplateHelper.pm \
    ./tmp/Bedrock/lib/Bedrock/Service.pm

# ./tmp/Bedrock/lib/Bedrock/Service/Docs.pm.in
./tmp/Bedrock/lib/Bedrock/Service/Docs.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Cache.pm \
    ./tmp/Bedrock/lib/Bedrock/Cache/Memory.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/PodWriter.pm \
    ./tmp/Bedrock/lib/Bedrock/Role/DocFinder.pm \
    ./tmp/Bedrock/lib/Bedrock/Service.pm \
    ./tmp/Bedrock/lib/Bedrock/Template.pm \
    ./tmp/Bedrock/lib/Bedrock/VERSION.pm

# ./tmp/Bedrock/lib/Bedrock/Service/ServerStatus.pm.in
./tmp/Bedrock/lib/Bedrock/Service/ServerStatus.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Service.pm

# ./tmp/Bedrock/lib/Bedrock/Snippet.pm.in
./tmp/Bedrock/lib/Bedrock/Snippet.pm: \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm

# ./tmp/Bedrock/lib/Bedrock/Template.pm.in
./tmp/Bedrock/lib/Bedrock/Template.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/BedrockConfig.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Output.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX.pm

# ./tmp/Bedrock/lib/Bedrock/Template/Email.pm.in
./tmp/Bedrock/lib/Bedrock/Template/Email.pm: \
    ./tmp/Bedrock/lib/Bedrock/Template.pm

# ./tmp/Bedrock/lib/Bedrock/Test.pm.in
./tmp/Bedrock/lib/Bedrock/Test.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/BedrockConfig.pm \
    ./tmp/Bedrock/lib/Bedrock/Bootstrap.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Context.pm \
    ./tmp/Bedrock/lib/Bedrock/Test/Utils.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX.pm

# ./tmp/Bedrock/lib/Bedrock/Test/FauxContext.pm.in
./tmp/Bedrock/lib/Bedrock/Test/FauxContext.pm: \
    ./tmp/Bedrock/lib/Bedrock/Cache.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Context.pm \
    ./tmp/Bedrock/lib/Bedrock/Test/FauxHandler.pm

# ./tmp/Bedrock/lib/Bedrock/Test/FauxHandler.pm.in
./tmp/Bedrock/lib/Bedrock/Test/FauxHandler.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Test/FauxLogger.pm

# ./tmp/Bedrock/lib/Bedrock/Test/FauxLogger.pm.in
./tmp/Bedrock/lib/Bedrock/Test/FauxLogger.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Error.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Output.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Symtab.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Container.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/Error.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/Error.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/Expr.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/Expr.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/RegExp.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/Expr/Evaluator.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/Expr/Evaluator.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/RegExp.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/Func.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/Func.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Scalar.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/Log.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/Log.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/Parser.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/Parser.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Expr.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Func.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Term/String.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Term/Var.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/Scalar.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/Scalar.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/BedrockJSON.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/URLEncode.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG.pm: \
    ./tmp/Bedrock/lib/Bedrock/BedrockJSON.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Parser.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm: \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Array.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Array.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/BedrockJSON.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/XML.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Case.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Case.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Comment.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Comment.pm: \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Flush.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Flush.pm: \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Hash.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Hash.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Iif.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Iif.pm: \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Expr/Evaluator.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Include.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Include.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Error.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/NULL.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/NULL.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/BedrockJSON.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Dump.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Object.pm \
    ./tmp/Bedrock/lib/Bedrock/Serializer.pm \
    ./tmp/Bedrock/lib/Bedrock/XML.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Open.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Open.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Pebble.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Pebble.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/BufferStream.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Dump.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Plugin.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Plugin.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Dump.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Plugin.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Raise.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Raise.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/RecordSet.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/RecordSet.pm: \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Array.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/SQL.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/SQL.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/SQLHandler.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/SQLCommit.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/SQLCommit.pm: \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/SQLHandler.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/SQLConnect.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/SQLConnect.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/SQLConnector.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/SQLRollback.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/SQLRollback.pm: \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/SQLHandler.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/SQLTable.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/SQLTable.pm: \
    ./tmp/Bedrock/lib/BLM/IndexedTableHandler.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/HTML/Helper.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/SQLHandler.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Trace.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Trace.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Dump.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Var.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody/Var.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/BedrockJSON.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Dump.pm \
    ./tmp/Bedrock/lib/Bedrock/HTML/Helper.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/NoBody.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/URLEncode.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/SQLConnector.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/SQLConnector.pm: \
    ./tmp/Bedrock/lib/Bedrock/DBI/Locator.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/SQLHandler.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/SQLHandler.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/SQLConnector.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody.pm: \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Cache.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Cache.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Catch.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Catch.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/RegExp.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Container.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Container.pm: \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/If.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/If.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/RegExp.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Expr/Evaluator.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/If/Else.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/If/Else.pm: \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/If.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Loop.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Loop.pm: \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Loop/Foreach.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Loop/Foreach.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Loop.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Loop/SQLSelect.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Loop/SQLSelect.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/SQLHandler.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Loop.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Loop/While.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Loop/While.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Loop.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/NoExec.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/NoExec.pm: \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/PebbleDef.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/PebbleDef.pm: \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Sink.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Sink.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/BedrockJSON.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/URLEncode.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Snippet.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Snippet.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Dump.pm \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Snippet.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Try.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Try.pm: \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Unless.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/Unless.pm: \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/TAG/WithBody/If.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/Term.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/Term.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/Term/String.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/Term/String.pm: \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Term.pm

# ./tmp/Bedrock/lib/Bedrock/Text/TagX/Term/Var.pm.in
./tmp/Bedrock/lib/Bedrock/Text/TagX/Term/Var.pm: \
    ./tmp/Bedrock/lib/Bedrock/Logger.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX/Term.pm

# ./tmp/Bedrock/lib/Bedrock/Text/URLEncode.pm.in
./tmp/Bedrock/lib/Bedrock/Text/URLEncode.pm: \
    ./tmp/Bedrock/lib/Bedrock.pm

# ./tmp/Bedrock/lib/Bedrock/XML.pm.in
./tmp/Bedrock/lib/Bedrock/XML.pm: \
    ./tmp/Bedrock/lib/Bedrock/Constants.pm \
    ./tmp/Bedrock/lib/Bedrock/XML/Container/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/XML/Container/Object.pm \
    ./tmp/Bedrock/lib/Bedrock/XML/Container/Scalar.pm

# ./tmp/Bedrock/lib/Bedrock/XML/Container/Array.pm.in
./tmp/Bedrock/lib/Bedrock/XML/Container/Array.pm: \
    ./tmp/Bedrock/lib/Bedrock/Array.pm \
    ./tmp/Bedrock/lib/Bedrock/XML/Container.pm

# ./tmp/Bedrock/lib/Bedrock/XML/Container/Object.pm.in
./tmp/Bedrock/lib/Bedrock/XML/Container/Object.pm: \
    ./tmp/Bedrock/lib/Bedrock/Hash.pm \
    ./tmp/Bedrock/lib/Bedrock/XML/Container.pm

# ./tmp/Bedrock/lib/Bedrock/XML/Container/Scalar.pm.in
./tmp/Bedrock/lib/Bedrock/XML/Container/Scalar.pm: \
    ./tmp/Bedrock/lib/Bedrock/XML/Container.pm

# ./tmp/Bedrock/share/config/startup.pl.in
./tmp/Bedrock/share/config/startup.pl: \
    ./tmp/Bedrock/lib/Bedrock.pm \
    ./tmp/Bedrock/lib/Bedrock/Cache.pm \
    ./tmp/Bedrock/lib/Bedrock/Text/TagX.pm

# ./tmp/Bedrock/xt/author/test-matches.pl.in
./tmp/Bedrock/xt/author/test-matches.pl: \
    ./tmp/Bedrock/lib/Bedrock/Array.pm

