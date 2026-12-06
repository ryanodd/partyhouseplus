function scrGetInput(arg0)
{
    var key_map = global.keyMap[arg0];
    var joy_map = global.joyMap[arg0];
    var _slot = global.joySlot[arg0];
    
    if (global.playbackMode && is_array(global.inputPlayback) && instance_exists(oGame))
    {
        pressStart = keyboard_check_pressed(key_map[6]) || gamepad_button_check_pressed(_slot, joy_map[6]) || keyboard_check_pressed(vk_escape);
        
        if (pressStart)
        {
            global.inputFrame--;
            exit;
        }
        
        scrPlaybackInputs();
        exit;
    }
    
    holdUp = keyboard_check(key_map[0]);
    holdDown = keyboard_check(key_map[1]);
    holdLeft = keyboard_check(key_map[2]);
    holdRight = keyboard_check(key_map[3]);
    pressUp = keyboard_check_pressed(key_map[0]);
    pressDown = keyboard_check_pressed(key_map[1]);
    pressLeft = keyboard_check_pressed(key_map[2]);
    pressRight = keyboard_check_pressed(key_map[3]);
    var padCount = gamepad_get_device_count();
    
    if (padCount > 0)
    {
        var deadzone = 0.45;
        var vaxis = gamepad_axis_value(_slot, gp_axislv);
        var haxis = gamepad_axis_value(_slot, gp_axislh);
        
        if (vaxis < -deadzone)
        {
            holdUp = true;
            
            if (joyTiltV[arg0] != -1)
            {
                pressUp = true;
                joyTiltV[arg0] = -1;
            }
        }
        else if (vaxis > deadzone)
        {
            holdDown = true;
            
            if (joyTiltV[arg0] != 1)
            {
                pressDown = true;
                joyTiltV[arg0] = 1;
            }
        }
        else
        {
            joyTiltV[arg0] = 0;
        }
        
        if (haxis < -deadzone)
        {
            holdLeft = true;
            
            if (joyTiltH[arg0] != -1)
            {
                pressLeft = true;
                joyTiltH[arg0] = -1;
            }
        }
        else if (haxis > deadzone)
        {
            holdRight = true;
            
            if (joyTiltH[arg0] != 1)
            {
                pressRight = true;
                joyTiltH[arg0] = 1;
            }
        }
        else
        {
            joyTiltH[arg0] = 0;
        }
        
        if (joyTiltV[arg0] != 0 || joyTiltH[arg0] != 0)
            joyTiltAny[arg0] = true;
        else
            joyTiltAny[arg0] = false;
        
        if (gamepad_button_check(_slot, joy_map[0]))
            holdUp = 1;
        
        if (gamepad_button_check(_slot, joy_map[1]))
            holdDown = 1;
        
        if (gamepad_button_check(_slot, joy_map[2]))
            holdLeft = 1;
        
        if (gamepad_button_check(_slot, joy_map[3]))
            holdRight = 1;
        
        if (gamepad_button_check_pressed(_slot, joy_map[0]))
            pressUp = 1;
        
        if (gamepad_button_check_pressed(_slot, joy_map[1]))
            pressDown = 1;
        
        if (gamepad_button_check_pressed(_slot, joy_map[2]))
            pressLeft = 1;
        
        if (gamepad_button_check_pressed(_slot, joy_map[3]))
            pressRight = 1;
    }
    
    if (!global.doubledUpButtons[arg0])
    {
        fire1 = keyboard_check(key_map[4]) || gamepad_button_check(_slot, joy_map[4]);
        fire2 = keyboard_check(key_map[5]) || gamepad_button_check(_slot, joy_map[5]);
        fire1pressed = keyboard_check_pressed(key_map[4]) || gamepad_button_check_pressed(_slot, joy_map[4]);
        fire2pressed = keyboard_check_pressed(key_map[5]) || gamepad_button_check_pressed(_slot, joy_map[5]);
        fire1released = keyboard_check_released(key_map[4]) || gamepad_button_check_released(_slot, joy_map[4]);
        fire2released = keyboard_check_released(key_map[5]) || gamepad_button_check_released(_slot, joy_map[5]);
    }
    else
    {
        var alt_fire1 = global.altFire1[arg0];
        var alt_fire2 = global.altFire2[arg0];
        fire1 = keyboard_check(key_map[4]) || gamepad_button_check(_slot, joy_map[4]) || gamepad_button_check(_slot, alt_fire1);
        fire2 = keyboard_check(key_map[5]) || gamepad_button_check(_slot, joy_map[5]) || gamepad_button_check(_slot, alt_fire2);
        fire1pressed = keyboard_check_pressed(key_map[4]) || gamepad_button_check_pressed(_slot, joy_map[4]) || gamepad_button_check_pressed(_slot, alt_fire1);
        fire2pressed = keyboard_check_pressed(key_map[5]) || gamepad_button_check_pressed(_slot, joy_map[5]) || gamepad_button_check_pressed(_slot, alt_fire2);
        fire1released = keyboard_check_released(key_map[4]) || gamepad_button_check_released(_slot, joy_map[4]) || gamepad_button_check_released(_slot, alt_fire1);
        fire2released = keyboard_check_released(key_map[5]) || gamepad_button_check_released(_slot, joy_map[5]) || gamepad_button_check_released(_slot, alt_fire2);
    }
    
    pressStart = keyboard_check_pressed(key_map[6]) || gamepad_button_check_pressed(_slot, joy_map[6]) || keyboard_check_pressed(vk_escape);
    
    if (holdLeft && holdRight)
    {
        holdLeft = false;
        holdRight = false;
        pressLeft = false;
        pressRight = false;
    }
    
    if (holdUp && holdDown)
    {
        holdUp = false;
        holdDown = false;
        pressUp = false;
        pressDown = false;
    }
    
    if (arg0 == 0)
    {
        if (!global.joyConnected && gamepad_is_connected(0))
        {
            global.joyConnected = true;
            global.inputFocus = 2;
        }
        else if (global.joyConnected && !gamepad_is_connected(0))
        {
            global.joyConnected = false;
            global.inputFocus = 1;
        }
        else if (keyboard_key != vk_nokey)
        {
            global.inputFocus = 1;
        }
        else if (scrJoyCheck(0) != -1)
        {
            global.inputFocus = 2;
        }
    }
    
    if (global.ON_STEAM_DECK)
        global.inputFocus = 2;
}
