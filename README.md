# Auto Terminal on Startup

A simple VS Code extension that automatically opens a terminal in the editor area when VS Code starts without a folder.

## Features

- Automatically opens a terminal when VS Code launches without a workspace/folder
- Terminal opens in the editor area (based on your `terminal.integrated.defaultLocation` setting)
- Configurable: Can be enabled/disabled via settings
- Option to control whether it only opens when no folder is present

## Requirements

- VS Code 1.84.0 or higher
- Your VS Code settings should have: `"terminal.integrated.defaultLocation": "editor"`

## Installation

### Method 1: Install from VSIX (Recommended)

1. Package the extension:
   ```bash
   cd /path/to/open-terminal-at-vscode-without-folder-specified
   npm install -g @vscode/vsce
   vsce package
   ```

2. Install the VSIX file:
   ```bash
   code --install-extension auto-terminal-on-startup-1.0.0.vsix
   ```

### Method 2: Development Mode

1. Copy the extension folder to VS Code extensions directory:
   ```bash
   cp -r /path/to/open-terminal-at-vscode-without-folder-specified \
         ~/.vscode/extensions/auto-terminal-on-startup-1.0.0
   ```

2. Restart VS Code

3. The extension will be active immediately

## Extension Settings

This extension contributes the following settings:

* `autoTerminal.enabled`: Enable/disable the auto-open terminal feature (default: `true`)
* `autoTerminal.onlyWhenNoFolder`: Only open terminal when no folder is open (default: `true`)

To configure, add to your `settings.json`:

```json
{
  "autoTerminal.enabled": true,
  "autoTerminal.onlyWhenNoFolder": true
}
```

## How It Works

1. Extension activates on `onStartupFinished` event
2. Checks if no folder/workspace is open (if `onlyWhenNoFolder` is true)
3. Waits 500ms for VS Code UI to fully initialize
4. Executes `workbench.action.terminal.new` command
5. Terminal opens in editor area (based on your `terminal.integrated.defaultLocation` setting)

## Troubleshooting

### Terminal opens in panel instead of editor area

Make sure your VS Code settings include:
```json
{
  "terminal.integrated.defaultLocation": "editor"
}
```

### Terminal doesn't open automatically

1. Check that the extension is enabled:
   - Press `Cmd+Shift+P` (macOS) or `Ctrl+Shift+P` (Windows/Linux)
   - Type "Extensions: Show Installed Extensions"
   - Look for "Auto Terminal on Startup"

2. Check the extension settings:
   ```json
   {
     "autoTerminal.enabled": true
   }
   ```

3. Check the Developer Console for errors:
   - Help > Toggle Developer Tools
   - Look in Console tab for any error messages

### Disable the extension temporarily

Set in your `settings.json`:
```json
{
  "autoTerminal.enabled": false
}
```

Or disable the extension completely:
- Press `Cmd+Shift+P` (macOS) or `Ctrl+Shift+P` (Windows/Linux)
- Type "Extensions: Disable"
- Select "Auto Terminal on Startup"

## Uninstallation

```bash
code --uninstall-extension xiaolai.auto-terminal-on-startup
```

Or via VS Code:
1. Go to Extensions view (`Cmd+Shift+X` or `Ctrl+Shift+X`)
2. Find "Auto Terminal on Startup"
3. Click Uninstall

## Development

### Building from Source

```bash
cd /path/to/open-terminal-at-vscode-without-folder-specified
npm install -g @vscode/vsce
vsce package
```

### Testing

1. Press `F5` in VS Code to open Extension Development Host
2. Close all folders/workspaces
3. Terminal should open automatically in editor area

## Known Issues

- The extension cannot detect if a terminal already exists in the editor area, so it will always create a new one on startup
- 500ms delay is hardcoded (may need adjustment for slower systems)

## Release Notes

### 1.0.0

Initial release:
- Auto-open terminal in editor area on VS Code startup
- Configurable via settings
- Only opens when no folder is present (optional)

## License

MIT

## Author

Xiaolai
