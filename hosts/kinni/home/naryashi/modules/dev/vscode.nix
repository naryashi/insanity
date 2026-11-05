{pkgs, ...}: {
  # Default template for declaring VS Code.
  # Add extensions/settings here, then keep this module imported by ./default.nix.
  programs.vscode = {
    enable = true;

    # `false` keeps the extension list fully managed by Nix.
    # Set it to `true` if you prefer installing extensions from the marketplace.
    mutableExtensionsDir = false;

    profiles.default = {
      # sorted alphabetically
      extensions = with pkgs.vscode-extensions; [
        arrterian.nix-env-selector
        catppuccin.catppuccin-vsc
        charliermarsh.ruff
        dbaeumer.vscode-eslint
        editorconfig.editorconfig
        esbenp.prettier-vscode
        jnoortheen.nix-ide
        ms-python.debugpy
        ms-python.python
        ms-vscode.cpptools
        pkief.material-icon-theme
        redhat.vscode-yaml
        rust-lang.rust-analyzer
        tamasfe.even-better-toml
        vadimcn.vscode-lldb
      ];

      userSettings = {
        "editor.fontFamily" = "Fira Code, monospace";
        "editor.fontLigatures" = true;
        "editor.formatOnSave" = true;
        "editor.minimap.enabled" = false;
        "editor.tabSize" = 2;
        "files.autoSave" = "onFocusChange";
        "telemetry.telemetryLevel" = "off";
        "terminal.integrated.fontFamily" = "Fira Code, monospace";
        "workbench.colorTheme" = "Catppuccin Mocha";
        "workbench.iconTheme" = "material-icon-theme";

        "nix.enableLanguageServer" = true;
        "nix.formatterPath" = "alejandra";
        "nix.serverPath" = "nil";

        "[nix]" = {
          "editor.defaultFormatter" = "jnoortheen.nix-ide";
          "editor.tabSize" = 2;
        };
        "[python]" = {
          "editor.defaultFormatter" = "charliermarsh.ruff";
        };
        "[rust]" = {
          "editor.defaultFormatter" = "rust-lang.rust-analyzer";
        };
      };
    };
  };
}
