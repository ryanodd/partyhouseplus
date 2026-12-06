function scrGetInputBothStart()
{
    var key_map = global.keyMap;
    var joy_map = global.joyMap;
    var joy_slot = global.joySlot;
    
    for (var p = 1; p >= 0; p--)
    {
        pressStart = keyboard_check_pressed(key_map[p][6]) || gamepad_button_check_pressed(joy_slot[p], joy_map[p][6]) || keyboard_check_pressed(vk_escape);
        bPressStart[p] = pressStart;
    }
}
