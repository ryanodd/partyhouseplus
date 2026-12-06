if (!instance_exists(oGame))
    exit;

if (bgmRetrigTimer != -1)
{
    if (bgmRetrigTimer-- == 0)
    {
        bgmRetrigTimer = -1;
        scr12_BGM(true);
    }
}

var _p = party[0];
global.solutionState = false;

if (instance_exists(_p))
{
    if (room == rm12_Cowboys && _p.x == 1824 && _p.y == 784)
        global.solutionState = true;
}

if (state == -1)
{
    if (substate == 0)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedSplit(scrString("fire_04"));
            state = GAMESTATE_MAP;
        }
    }
    else
    {
        state = GAMESTATE_MAP;
    }
    
    exit;
}

if (state == GAMESTATE_ENTER_NAME)
{
    if (!instance_exists(oTextBox))
    {
        currPlayer = 0;
        currNameChar = 0;
        mx = 0;
        my = 0;
        instance_create(camera_get_view_x(view_get_camera(0)) + 24 + 64 + 32 + 8, camera_get_view_y(view_get_camera(0)) + 16 + 64, o12_NameChar);
        state = 501;
    }
}
else if (state == GAMESTATE_ENTER_NAME_ENTRY)
{
    event_user(2);
}

if (state == GAMESTATE_BATTLE)
    event_user(3);

if (state == GAMESTATE_MENU && !skipFrame)
    event_user(4);

if ((state == GAMESTATE_SHOP || state == GAMESTATE_BANK || state == GAMESTATE_TRAIN) && !skipFrame)
    event_user(5);

if (state == GAMESTATE_WARP || state == GAMESTATE_WARP_FINISH || state == GAMESTATE_CUTSCENE_FINISH || state == GAMESTATE_CUTSCENE_FINISH)
    event_user(6);

if (state == GAMESTATE_HOTEL_SLEEP || state == GAMESTATE_HOTEL_WAKEUP || state == GAMESTATE_FRANCESCO_SLEEP || state == GAMESTATE_FRANCESCO_WAKEUP || state == GAMESTATE_GUNSMITH_FINISH || state == GAMESTATE_BRIDGE_FIXED_1 || state == GAMESTATE_BRIDGE_FIXED_2 || state == GAMESTATE_CAMP_SLEEP || state == GAMESTATE_CAMP_WAKEUP)
    event_user(7);

if (state == GAMESTATE_BATTLE_ALERT)
{
}

if (state == GAMESTATE_BATTLE)
    event_user(8);

if (state == GAMESTATE_ENDING)
    event_user(9);

if (state == GAMESTATE_INTRO)
    event_user(10);
