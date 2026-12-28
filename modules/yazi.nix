{
  flake.wrappers.yazi = { pkgs, wlib, ... }: {
    imports = [ wlib.wrapperModules.yazi ];
    plugins = with pkgs.yaziPlugins; {
      git = git;
    };
  };
}
