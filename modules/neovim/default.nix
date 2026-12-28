{ self, ... }:
{
  flake.wrappers.neovim =
    {
      pkgs,
      wlib,
      config,
      ...
    }:
    let
      nvimConfig = import ./config.nix { inherit pkgs; };
    in
    {
      imports = [
        wlib.wrapperModules.neovim
        ./spec-mods.nix
      ];

      config.settings.config_directory = "${nvimConfig}";

      config.specs.lze = with pkgs.vimPlugins; [
        lze
        lzextras
      ];

      config.specs.core = {
        data = with pkgs.vimPlugins; [
          nui-nvim
          plenary-nvim
          which-key-nvim
          mini-icons
          oil-nvim
          neogit
          vim-startuptime
          dial-nvim
          nvim-window-picker
          edgy-nvim
          nvim-web-devicons
          snacks-nvim
          neo-tree-nvim
          lualine-nvim
          noice-nvim
        ];
        runtimePkgs = with pkgs; [
          sqlite
        ];
      };

      config.specs.editing = {
        data = with pkgs.vimPlugins; [
          flash-nvim
          grug-far-nvim
          gitsigns-nvim
          trouble-nvim
          todo-comments-nvim
        ];
        runtimePkgs = with pkgs; [
          ripgrep
          ast-grep
        ];
      };

      config.specs.coding = {
        data = with pkgs.vimPlugins; [
          conform-nvim
          nvim-treesitter.withAllGrammars
          nvim-treesitter-context
          mini-surround
          mini-comment
          comment-nvim
          blink-cmp
          mini-pairs
          mini-ai
          trouble-nvim
          todo-comments-nvim
          ts-comments-nvim
          nfnl
          nvim-paredit
          conjure
          nvim-lint
        ];
        runtimePkgs = with pkgs; [
          eslint_d
          prettierd
          nixd
          nixfmt
          fennel-ls
          fnlfmt
          babashka
          luaPackages.tree-sitter-cli
        ];
      };

      config.specs.colorscheme = {
        data = with pkgs.vimPlugins; [
          onedarkpro-nvim
          everforest
          catppuccin-nvim
          kanagawa-nvim
          rose-pine
        ];
      };

      config.specs.yazi = {
        data = with pkgs.vimPlugins; [
          yazi-nvim
        ];
        runtimePkgs = [ (self.wrappers.yazi.wrap { inherit pkgs; }) ];
      };
      config.specs.dap = {
        data = with pkgs.vimPlugins; [
          nvim-dap
          nvim-dap-ui
          nvim-dap-virtual-text
        ];
        runtimePkgs = with pkgs; [
          vscode-js-debug
        ];
      };

      config.specs.test = {
        data = with pkgs.vimPlugins; [
          neotest
          neotest-vitest
        ];
      };

      config.runtimePkgs = [ ] ++ config.specCollect (acc: v: acc ++ v.runtimePkgs or [ ]) [ ];
    };
}
