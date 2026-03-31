-- Solo ejecutar si estamos en VS Code
if vim.g.vscode then
    local vscode = require('vscode-neovim')
    
    -- Configurar el Space como Leader
    vim.g.mapleader = " "

    -- Mapeos de Navegación y Edición
    vim.keymap.set('n', '<leader>f', function() vscode.call('workbench.action.quickOpen') end)
    vim.keymap.set('n', '<leader>w', function() vscode.call('workbench.action.files.save') end)
    vim.keymap.set('n', '<leader>q', function() vscode.call('workbench.action.closeActiveEditor') end)

    -- Mover líneas (Tus J y K personalizados)
    -- vim.keymap.set('n', 'J', function() vscode.call('editor.action.moveLinesDownAction') end)
    -- vim.keymap.set('n', 'K', function() vscode.call('editor.action.moveLinesUpAction') end)
    
    -- Visual mode: mantener selección al indentar
    vim.keymap.set('v', '>', '>gv')
    vim.keymap.set('v', '<', '<gv')

    -- Clipboard: usar el de Windows
    vim.opt.clipboard = "unnamedplus"

    -- Comentar BLOQUE (estilo /* */)
    -- En modo Normal: gb
    vim.keymap.set('n', 'gb', function() vscode.call('editor.action.blockComment') end)
    
    -- En modo Visual / Bloque: Seleccionas y presionas gb
    vim.keymap.set('v', 'gb', function() 
        vscode.call('editor.action.blockComment') 
    end)

    -- Comentar selección (Visual Mode)
    -- Seleccionas con 'v' y luego 'gc' comenta todo el bloque
    vim.keymap.set('v', 'gc', function() vscode.notify('editor.action.commentLine') end)

    -- Navegar entre cambios (Hunks)
    -- Estilo LazyVim: ]h y [h
    vim.keymap.set('n', ']h', function() vscode.call('workbench.action.editor.nextChange') end)
    vim.keymap.set('n', '[h', function() vscode.call('workbench.action.editor.previousChange') end)

    -- Acciones de Hunk (Leader gh...)
    -- Revertir el cambio en la línea actual (Hunk)
    vim.keymap.set('n', '<leader>ghr', function() vscode.call('git.revertSelectedRanges') end)
    
    -- Abrir el "Diff" lateral para ver qué cambiaste
    vim.keymap.set('n', '<leader>ghd', function() vscode.call('git.openChange') end)

    -- Stagear el archivo actual (Equivalente a ga o gs)
    vim.keymap.set('n', '<leader>gs', function() vscode.call('git.stage') end)

    -- Deshabilitar 's' para que no entre en modo insert por accidente
    vim.keymap.set('n', 's', '<nop>')

    -- O mejor aún, úsala para algo útil como buscar (estilo Flash/Hop)
    -- Si extrañas el 's' de LazyVim para saltar a caracteres:
    vim.keymap.set('n', 's', function() vscode.call('editor.action.nextMatchFindAction') end)

    -- Buscar Símbolo en el archivo actual (Métodos, Clases, Propiedades)
    -- Es el equivalente al "Document Symbols" de LazyVim
    vim.keymap.set('n', '<leader>ss', function() 
        vscode.call('workbench.action.gotoSymbol') 
    end)

    -- Buscar Símbolo en TODO el proyecto (Workspace)
    -- Ideal para saltar a una clase de C# o un controlador de Laravel sin saber dónde está
    vim.keymap.set('n', '<leader>sS', function() 
        vscode.call('workbench.action.showAllSymbols') 
    end)
    -- Activar números de línea y números relativos
    vim.opt.number = true
    vim.opt.relativenumber = true
    -- Abrir/Cerrar el explorador de archivos de VS Code usando el motor de Neovim
    vim.keymap.set('n', '<leader>e', [[<cmd>call VSCodeNotify('workbench.action.toggleSidebarVisibility')<CR>]], { desc = 'Toggle Explorer' })

    -- Ejecutar test bajo el cursor (Test Nearest)
    vim.keymap.set('n', '<leader>tn', function()
        require('vscode').call('testing.runAtCursor')
    end)

    -- Ejecutar tests del archivo actual (Test File)
    vim.keymap.set('n', '<leader>tf', function()
	require('vscode').call('testing.runCurrentFile')
    end)

    -- Debuguear test bajo el cursor (Test Debug)
    vim.keymap.set('n', '<leader>td', function()
	require('vscode').call('testing.runAtCursor') -- O testing.debugAtCursor
    end)
end
