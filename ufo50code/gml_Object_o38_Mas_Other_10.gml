if (tDebug > 0)
{
    tDebug--;
    exit;
}

if (keyboard_check_pressed(ord("1")))
{
    tLvName = 0;
    global.g38_coin = 0;
    global.g38_lives = global.g38_livesMax;
    
    if (global.g38_level == 100)
    {
        global.g38_level = 101;
    }
    else if (global.g38_level == 101)
    {
        global.g38_level = 102;
        global.g38_path[0] = 0;
    }
    else if (global.g38_level == 102)
    {
        global.g38_level = 103;
        global.g38_path[0] = 1;
    }
    else if (global.g38_level == 103)
    {
        global.g38_level = 104;
        global.g38_path[0] = 0;
        global.g38_path[1] = 0;
    }
    else if (global.g38_level == 104)
    {
        global.g38_level = 105;
        global.g38_path[0] = 0;
        global.g38_path[1] = 1;
    }
    else if (global.g38_level == 105)
    {
        global.g38_level = 106;
        global.g38_path[0] = 3;
        global.g38_path[1] = 3;
    }
    else
    {
        global.g38_level = 100;
    }
    
    room_goto(rm38_UFO_II);
}

if (keyboard_check_pressed(ord("2")))
{
    tLvName = 0;
    
    if ((global.g38_level % 2) == 0)
        global.g38_level++;
    else
        global.g38_level--;
    
    global.g38_level = min(global.g38_level, 13);
    room_goto(rm38_UFO_II);
}

if (keyboard_check_pressed(ord("3")))
{
    tLvName = 0;
    global.g38_level = 14;
    global.g38_orbs = 3;
    room_goto(rm38_UFO_II_escape);
}

if (keyboard_check_pressed(ord("4")))
{
    tLvName = 0;
    global.g38_shortcut = true;
    global.g38_level = 14;
    room_goto(rm38_UFO_II_escape);
}

if (keyboard_check_pressed(ord("5")))
{
    scr38_ItemGet(ITEM_KEY);
    
    repeat (3)
        scr38_ItemGet(ITEM_SCROLL);
}

if (keyboard_check_pressed(ord("6")))
{
    with (o38_BG)
        drawBackground = !drawBackground;
}

if (keyboard_check_pressed(ord("7")))
{
    with (o38_OrbMachine)
    {
        state = 0;
        life = 10;
    }
    
    with (o38_eeQueen)
        life = 10;
    
    with (o38_eeKlordHead)
        life = 10;
}

if (keyboard_check_pressed(ord("8")))
{
    scr38_ItemGet(ITEM_COMPASS);
    scr38_ItemGet(ITEM_FRIENDSHIP_BRACELET);
    scr38_ItemGet(ITEM_FUEL_LEECHER);
    scr38_ItemGet(ITEM_ASSIST_SHOT);
    scr38_ItemGet(ITEM_KEY);
}

if (keyboard_check_pressed(ord("9")))
{
    global.g38_lives = global.g38_livesMax;
    scr38_ResourceGet(0, 9999);
    scr38_ResourceGet(1, 9999);
}

if (keyboard_check_pressed(ord("0")))
{
    scrBGM(bgm38_end);
    stateBGM = 2;
    tEnd = -1;
    ghoulSpawn = -1;
    yTextOff = 384;
    state = 50;
    cutsType++;
}
