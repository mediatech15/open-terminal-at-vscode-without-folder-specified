const vscode = require('vscode');

/**
 * @param {vscode.ExtensionContext} context
 */
function activate(context) {
    console.log('Auto Terminal on Startup extension is now active');

    // Get configuration
    const config = vscode.workspace.getConfiguration('autoTerminal');
    const enabled = config.get('enabled', true);
    const onlyWhenNoFolder = config.get('onlyWhenNoFolder', true);

    // Check if we should open a terminal
    const shouldOpen = enabled && (!onlyWhenNoFolder || !vscode.workspace.workspaceFolders);

    if (shouldOpen) {
        // Wait a short moment for VS Code to fully initialize
        setTimeout(() => {
            // Check if terminal already exists in editor area
            const terminals = vscode.window.terminals;
            const hasTerminalInEditor = terminals.some(t => {
                // Note: VS Code doesn't provide direct API to check terminal location
                // but we'll open one anyway if none exist
                return false;
            });

            // Open a new terminal in the editor area
            vscode.commands.executeCommand('workbench.action.terminal.new', {
                // This opens terminal in the default location (which should be 'editor' from settings)
            }).then(() => {
                console.log('Terminal opened in editor area');
            }).catch(err => {
                console.error('Failed to open terminal:', err);
            });
        }, 500); // 500ms delay to ensure VS Code UI is ready
    }
}

function deactivate() {
    console.log('Auto Terminal on Startup extension is now deactivated');
}

module.exports = {
    activate,
    deactivate
};
