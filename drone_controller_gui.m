function drone_controller_gui()
    fig = uifigure('Name', 'Control de Dron', 'Position', [100 100 400 350]);

    pos_array = [0, 0, 0, 0];
    
    assignin('base', 'drone_xyzpsi', pos_array);
    
    uilabel(fig, 'Position', [100 300 200 30], 'Text', 'Valores de Posición [X, Y, Z]:', ...
        'FontSize', 14, 'HorizontalAlignment', 'center');

    val_label = uilabel(fig, 'Position', [100 270 200 30], 'Text', '[ 0.00,  0.00,  0.00 ]', ...
        'FontSize', 16, 'FontWeight', 'bold', 'HorizontalAlignment', 'center', 'FontColor', 'blue');

    uilabel(fig, 'Position', [30 200 80 22], 'Text', 'X (Roll)', 'FontWeight', 'bold');
    sld_x = uislider(fig, 'Position', [100 210 200 3], 'Limits', [-100 100], 'Value', 0);
    sld_x.ValueChangedFcn = @(sld,event) update_array();

    uilabel(fig, 'Position', [30 140 80 22], 'Text', 'Y (Pitch)', 'FontWeight', 'bold');
    sld_y = uislider(fig, 'Position', [100 150 200 3], 'Limits', [-100 100], 'Value', 0);
    sld_y.ValueChangedFcn = @(sld,event) update_array();

    uilabel(fig, 'Position', [30 80 80 22], 'Text', 'Z (Altura)', 'FontWeight', 'bold');
    sld_z = uislider(fig, 'Position', [100 90 200 3], 'Limits', [-100 100], 'Value', 0); 
    sld_z.ValueChangedFcn = @(sld,event) update_array();

    function update_array()
        x = sld_x.Value;
        y = sld_y.Value;
        z = sld_z.Value;
        psi = 0;

        pos_array = [x, y, z, psi];

        val_label.Text = sprintf('[ %.2f, %.2f, %.2f, %.2f]', x, y, z, psi);
        
        assignin('base', 'drone_xyzpsi', pos_array);
        
    end
end