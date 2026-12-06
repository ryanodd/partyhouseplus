var debugReset = false;

if (keyboard_check_pressed(ord("1")))
{
    if (global.g11_level > LAYER_A_START)
    {
        global.g11_level--;
        
        if (global.g11_level == (LAYER_B_START - 1))
            global.g11_level = LAYER_A_END;
        
        if (global.g11_level == (LAYER_C_START - 1))
            global.g11_level = LAYER_B_END;
        
        debugReset = true;
    }
}

if (keyboard_check_pressed(ord("2")))
{
    if (global.g11_level < LAYER_C_END)
    {
        global.g11_level++;
        
        if (global.g11_level == (LAYER_A_END + 1))
            global.g11_level = LAYER_B_START;
        
        if (global.g11_level == (LAYER_B_END + 1))
            global.g11_level = LAYER_C_START;
        
        debugReset = true;
    }
}

if (keyboard_check_pressed(ord("3")))
{
    with (o11_eBoss1)
        life = 0;
    
    with (o11_eBoss2)
        life = 0;
    
    with (o11_eBoss3)
        life = 0;
}

if (keyboard_check_pressed(ord("5")))
{
    if (global.g11_level == 20)
        global.g11_level = 104;
    else if (global.g11_level == 104)
        global.g11_level = 106;
    else
        global.g11_level = 20;
    
    debugReset = true;
}

if (keyboard_check_pressed(ord("8")))
{
    if (global.numPlayers == 1)
        global.numPlayers = 2;
    else
        global.numPlayers = 1;
    
    debugReset = true;
}

if (keyboard_check_pressed(ord("9")))
{
    if (global.g11_input[0] == 0)
        global.g11_input[0] = 1;
    else
        global.g11_input[0] = 0;
    
    if (global.g11_input[1] == 0)
        global.g11_input[1] = 1;
    else
        global.g11_input[1] = 0;
    
    debugReset = true;
}

if (debugReset)
{
    mute(sfx_engine_loop00);
    muteBGM();
    global.g11_bgmTrig = false;
    global.g11_transition = 0;
    
    if (global.g11_level < 50)
        room_goto(rm11_MooncatA);
    else
        room_goto(rm11_MooncatB);
}
