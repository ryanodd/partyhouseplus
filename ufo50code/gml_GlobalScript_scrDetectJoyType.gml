function scrDetectJoyType(arg0)
{
    var slot = global.joySlot[arg0];
    var gamepadDesc = gamepad_get_description(slot);
    gamepadDesc = string_lower(gamepadDesc);
    var str_xbox = string_pos("xbox", gamepadDesc);
    var str_microsoft = string_pos("microsoft", gamepadDesc);
    var str_playstation = string_pos("playstation", gamepadDesc);
    var str_sony = string_pos("sony", gamepadDesc);
    
    if (str_playstation || str_sony)
        return global.JOY_TYPE_PLAYSTATION;
    else if (str_xbox || str_microsoft)
        return global.JOY_TYPE_XBOX;
    
    return global.JOY_TYPE_XBOX;
}
