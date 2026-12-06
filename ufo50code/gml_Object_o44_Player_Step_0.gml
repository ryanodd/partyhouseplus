if (!instance_exists(o44__Game))
    exit;

if (o44__Game.substate == -1)
{
    sprite_index = s44_CaveGirlCry;
    image_speed = 0.2;
    xFace = 1;
    exit;
}

if (o44__Game.substate == 100)
{
    sprite_index = s44_CaveGirlYay;
    image_speed = 0.2;
    xFace = 1;
    exit;
}

if (state == -1)
    exit;

if (instance_exists(oTextBox))
{
    exit;
}
else if (yesNoWaiting)
{
    if (yesNo != -1)
    {
        if (yesNo == 0)
        {
            if (o44__Game.currLevel == 0 || o44__Game.currLevel == 11 || o44__Game.currLevel == 12)
            {
                scrBGM(bgm44_stingWin, false);
                
                with (o44__Game)
                {
                    substate = SUBSTATE_YOU_WIN;
                    alarm[10] = dispWaveLength;
                    alarm[11] = -1;
                }
                
                state = 0;
                alarm[11] = -1;
            }
            else
            {
                scrBGM(bgm44_stingLose, false);
                
                with (o44__Game)
                {
                    substate = SUBSTATE_GAME_OVER;
                    alarm[10] = dispWaveLength;
                    alarm[11] = -1;
                }
                
                state = 0;
                alarm[11] = -1;
            }
        }
        else
        {
            canInteract = true;
        }
        
        yesNoWaiting = false;
        yesNo = -1;
        exit;
    }
    else
    {
        exit;
    }
}
else if (state == 2)
{
    global.solutionState = false;
    state = 0;
    tCanInteractBuffer = 0;
}

if (tCanInteractBuffer != -1)
{
    if (tCanInteractBuffer++ >= 16)
    {
        tCanInteractBuffer = -1;
        canInteract = true;
    }
}

if (invincibility)
    invincibility--;

if (stunCount > 0)
    stunCount -= 1;

if (state > -1 && invincibility == 0)
{
    if (place_meeting(x, y, o44__Enemy))
    {
        scrSfx(sfx_die09, 80);
        sprite_index = s44_CaveGirlSpin;
        image_index = 0;
        image_speed = 0.2;
        xFace = 1;
        alarm[11] = 60;
        canInteract = false;
        isMoving = false;
        state = -1;
        o44__Game.substate = 0;
    }
}

scrGetInput(0);

if (stunCount == 0)
{
    if (state == 0)
        event_user(2);
    else if (state == 1)
        event_user(1);
}

depth = (camera_get_view_y(view_get_camera(0)) + 216) - y - 8;
