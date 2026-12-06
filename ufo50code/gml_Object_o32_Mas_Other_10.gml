if (keyboard_check_pressed(ord("0")))
    godMode = !godMode;

if (keyboard_check(ord("U")))
{
    with (o32_Player)
    {
        zHeight += 1;
        zSpeed = 0;
        state = 4;
    }
}

if (keyboard_check_pressed(ord("Y")))
{
    with (o32_Player)
    {
        zSpeed = 4;
        state = 4;
    }
}

if (keyboard_check_pressed(ord("1")) || keyboard_check_pressed(ord("2")) || keyboard_check_pressed(ord("3")) || keyboard_check_pressed(ord("4")) || keyboard_check_pressed(ord("5")) || keyboard_check_pressed(ord("6")) || keyboard_check_pressed(ord("7")))
{
    dayEvent = real(keyboard_lastchar) - 1;
    dayPreview = 0;
    event_user(USER_CLEANUP);
    scr32_GamestateSet(GAMESTATE_NEWS);
    generalTimer = 0;
    player = -4;
}

if (keyboard_check_pressed(ord("9")))
{
    var _checkpointID = checkpointID[checkpointActive];
    
    with (oPlayer)
    {
        xx = _checkpointID.x + 16;
        x = xx;
        yy = _checkpointID.y + 16;
        y = yy;
    }
}

if (keyboard_check_pressed(ord("P")))
    showDebugInfo = !showDebugInfo;

if (keyboard_check_pressed(ord("N")))
    onionsDelivered[dayNumber] = 4;

if (keyboard_check_pressed(ord("O")))
{
    dayNumber = 6;
    onionsDelivered[0] = 5;
    onionsDelivered[1] = 6;
    onionsDelivered[2] = 7;
    onionsDelivered[3] = 8;
    onionsDelivered[4] = 9;
    onionsDelivered[5] = 10;
    onionsDelivered[6] = 11;
}
