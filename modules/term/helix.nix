{ config, ... }: {
  flake.modules.hjem.term.imports = [
    config.flake.modules.hjem.helix
    config.flake.modules.hjem.lsps
  ];
  flake.modules.hjem.helix = {
    environment.sessionVariables.EDITOR = "hx";

    programs.helix = {
      enable = true;
      settings = {
        theme = "tokyonight";
        editor = {
          bufferline = "multiple";
          color-modes = true;
          line-number = "relative";
          cursorline = true;
        };
      };
      settings.editor.cursor-shape = {
        insert = "bar";
        normal = "block";
        select = "underline";
      };

      languages = {
        "use-grammars".only = [ "asm" ];
        language-server = {
          autotools-language-server = {
            command = "autotools-language-server";
          };
          make-language-server = {
            command = "make-language-server";
          };
          flix-lsp = {
            command = "flix";
            args = [ "lsp" ];
          };
        };

        language = [
          {
            name = "make";
            auto-format = true;
            language-servers = [ "autotools-language-server" ];
          }
          {
            name = "nix";
            auto-format = false;
            formatter.command = "nixfmt";
          }
          {
            name = "flix";
            scope = "source.flix";
            file-types = [ "flix" ];
            comment-tokens = [
              "//"
              "///"
            ];
            indent = {
              tab-width = 4;
              unit = "    ";
            };
            language-servers = [ "flix-lsp" ];
          }
          {
            name = "fasm";
            scope = "source.fasm";
            file-types = [ "fasm" ];
            grammar = "asm";
            comment-tokens = ";";
            indent = {
              tab-width = 8;
              unit = "        ";
            };
          }
          {
            name = "masm";
            scope = "source.masm";
            file-types = [
              "asm"
              "ASM"
            ];
            grammar = "asm";
            comment-tokens = ";";
            indent = {
              tab-width = 4;
              unit = "    ";
            };
          }
        ];
        grammar = [
          {
            name = "asm";
            source = {
              git = "https://github.com/RubixDev/tree-sitter-asm";
              rev = "839741fef4dab5128952334624905c82b40c7133";
            };
          }
        ];
      };
    };
    xdg.config.files."helix/runtime/queries/masm/highlights.scm".text = /* scm */ ''
      (label [(ident) (word)] @label)

      (instruction kind: (_) @function.builtin)
      (reg) @variable.builtin
      (meta kind: (_) @function.builtin)

      [
        (line_comment)
        (block_comment)
      ] @comment

      (int) @number
      (float) @number.float
      (string) @string

      [
        "byte"
        "word"
        "dword"
        "qword"
        "ptr"
        "rel"
      ] @keyword
    '';
  };

  flake.modules.hjem.lsps =
    { pkgs, ... }:
    {
      packages = [
        pkgs.autotools-language-server

        # python
        pkgs.ty
        pkgs.ruff

        # typst
        pkgs.tinymist

        # asm
        pkgs.asm-lsp

        # nix
        pkgs.nixd
        pkgs.alejandra
        pkgs.nixfmt
      ];
    };
}
