function scrInputAnyBoth()
{
    if (!global.playbackMode)
    {
        if (holdUp || holdDown || holdLeft || holdRight || fire1 || fire2 || pressStart)
            return true;
        
        return false;
    }
    
    var key_map = global.keyMap;
    var joy_map = global.joyMap;
    var _slot0 = global.joySlot[0];
    var _slot1 = global.joySlot[1];
    
    if (keyboard_check_pressed(key_map[0][0]) || keyboard_check_pressed(key_map[0][1]) || keyboard_check_pressed(key_map[0][2]) || keyboard_check_pressed(key_map[0][3]) || keyboard_check_pressed(key_map[0][4]) || keyboard_check_pressed(key_map[0][5]) || keyboard_check_pressed(key_map[0][6]) || keyboard_check_pressed(vk_escape) || gamepad_button_check_pressed(_slot0, gp_padu) || gamepad_button_check_pressed(_slot0, gp_padd) || gamepad_button_check_pressed(_slot0, gp_padl) || gamepad_button_check_pressed(_slot0, gp_padr) || gamepad_button_check_pressed(_slot0, joy_map[0][4]) || gamepad_button_check_pressed(_slot0, joy_map[0][5]) || gamepad_button_check_pressed(_slot0, joy_map[0][6]) || keyboard_check_pressed(key_map[1][0]) || keyboard_check_pressed(key_map[1][1]) || keyboard_check_pressed(key_map[1][2]) || keyboard_check_pressed(key_map[1][3]) || keyboard_check_pressed(key_map[1][4]) || keyboard_check_pressed(key_map[1][5]) || keyboard_check_pressed(key_map[1][6]) || gamepad_button_check_pressed(_slot1, gp_padu) || gamepad_button_check_pressed(_slot1, gp_padd) || gamepad_button_check_pressed(_slot1, gp_padl) || gamepad_button_check_pressed(_slot1, gp_padr) || gamepad_button_check_pressed(_slot1, joy_map[0][4]) || gamepad_button_check_pressed(_slot1, joy_map[0][5]) || gamepad_button_check_pressed(_slot1, joy_map[0][6]))
        return true;
    
    return false;
}
