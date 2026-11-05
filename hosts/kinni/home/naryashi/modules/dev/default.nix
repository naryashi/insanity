{...}: {
  # Development toolchains, utilities and the VS Code template.
  imports = [
    ./languages.nix # Language toolchains
    ./tools.nix # Build, debug and Nix tools
    ./vscode.nix # VS Code extensions and settings
  ];
}
