function scrJoyCheck(arg0)
{
    var _slot = global.joySlot[arg0];
    
    if (gamepad_button_check(_slot, gp_padu))
        return 32781;
    
    if (gamepad_button_check(_slot, gp_padd))
        return 32782;
    
    if (gamepad_button_check(_slot, gp_padl))
        return 32783;
    
    if (gamepad_button_check(_slot, gp_padr))
        return 32784;
    
    if (gamepad_button_check(_slot, gp_face1))
        return 32769;
    
    if (gamepad_button_check(_slot, gp_face2))
        return 32770;
    
    if (gamepad_button_check(_slot, gp_face3))
        return 32771;
    
    if (gamepad_button_check(_slot, gp_face4))
        return 32772;
    
    if (gamepad_button_check(_slot, gp_shoulderl))
        return 32773;
    
    if (gamepad_button_check(_slot, gp_shoulderr))
        return 32774;
    
    if (gamepad_button_check(_slot, gp_shoulderlb))
        return 32775;
    
    if (gamepad_button_check(_slot, gp_shoulderrb))
        return 32776;
    
    if (gamepad_button_check(_slot, gp_select))
        return 32777;
    
    if (gamepad_button_check(_slot, gp_start))
        return 32778;
    
    return -1;
}
