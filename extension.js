const vscode = require('vscode');

/**
 * Opens a terminal in the editor area
 */
function openTerminalInEditor() {
    vscode.commands.executeCommand('workbench.action.terminal.toggleTerminal', {
        // This opens terminal in the default location (which should be 'editor' from settings)
    }).then(() => {
        console.log('Terminal opened in editor area');
    }).catch(err => {
        console.error('Failed to open terminal:', err);
    });
}

/**
 * @param {vscode.ExtensionContext} context
 */
function activate(context) {
    console.log('Auto Terminal on Startup extension is now active');

    // Register command for opening terminal in editor area
    let disposable = vscode.commands.registerCommand('autoTerminal.openInEditor', () => {
        openTerminalInEditor();
    });
    context.subscriptions.push(disposable);

    // Get configuration for auto-open on startup
    const config = vscode.workspace.getConfiguration('autoTerminal');
    const enabled = config.get('enabled', true);
    const onlyWhenNoFolder = config.get('onlyWhenNoFolder', true);

    // Check if we should open a terminal on startup
    const shouldOpen = enabled && (!onlyWhenNoFolder || !vscode.workspace.workspaceFolders);

    if (shouldOpen) {
        // Wait a short moment for VS Code to fully initialize
        setTimeout(() => {
            openTerminalInEditor();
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
