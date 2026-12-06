function scrGetInputMergedFire1()
{
    var key_map = global.keyMap;
    var joy_map = global.joyMap;
    var joy_slot = global.joySlot;
    
    for (var p = 1; p >= 0; p--)
    {
        var _slot = joy_slot[p];
        
        if (!global.doubledUpButtons[p])
            fire1 = keyboard_check(key_map[p][4]) || gamepad_button_check(_slot, joy_map[p][4]);
        else
            fire1 = keyboard_check(key_map[p][4]) || gamepad_button_check(_slot, joy_map[p][4]) || gamepad_button_check(_slot, global.altFire1[p]);
        
        bFire1[p] = fire1;
        fire1 = bFire1[0] || bFire1[1];
    }
}
