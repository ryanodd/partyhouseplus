if (!instance_exists(o10_Game))
    exit;

if (collectTime == 0)
{
    with (o10_Game)
    {
        muteBGM();
        bgmTrig = false;
        bgmState = BGM_STATE_AFTERMATH;
    }
}

collectTime++;

if (collectTime > 200)
{
    x = lerp(x, oPlayer.x, clamp((collectTime - 205) / 20, -0.1, 1));
    y = lerp(y, oPlayer.y, clamp((collectTime - 205) / 20, -0.1, 1));
}
else
{
    if (collectTime > 120)
    {
        x = lerp(x, lerp(xstart, oPlayer.x, clamp((collectTime - 120) / 60, 0, 0.5)), 0.2);
        y = lerp(y, lerp(ystart, oPlayer.y, clamp((collectTime - 120) / 60, 0, 0.5)), 0.2);
    }
    
    if (point_distance(x, y, oPlayer.x, oPlayer.y) < 32)
    {
        x = lerp(x, oPlayer.x + lengthdir_x(32, point_direction(oPlayer.x, oPlayer.y, x, y)), 0.8);
        y = lerp(y, oPlayer.y + lengthdir_y(32, point_direction(oPlayer.x, oPlayer.y, x, y)), 0.8);
    }
}

if (collectTime >= 220)
{
    if (collectTime == 220)
    {
        o10_Game.bossWins += 1;
        o10_Game.itemCapacity = min(o10_Game.itemCapacity + 0.5, 4);
        ds_queue_clear(o10_Game.dialog_queue);
        scr10_DrPopup(scrStringSplit("bossLight" + string(clamp(o10_Game.bossWins, 1, 5)) + "_A", 30, 2), 1, -1, true);
        scr10_DrPopup(scrStringSplit("bossLight" + string(clamp(o10_Game.bossWins, 1, 5)) + "_B", 30, 2), 1, -1, false);
        scr10_DrPopup(scrStringSplit("bossLight" + string(clamp(o10_Game.bossWins, 1, 5)) + "_C", 30, 2), 10, -1, false);
    }
    
    o10_Game.currFuel = o10_Game.fuelMax;
    o10_Game.fuelTanks = o10_Game.fuelTanksMax;
    
    if (ds_queue_size(o10_Game.dialog_queue) == 0 && o10_Game.dialog_curr[0] == "")
    {
        if (collectTime == 300)
        {
            with (o10_Game)
            {
                muteBGM();
                bgmState = BGM_STATE_TRANSITION;
                bgmTrig = false;
                tBgm = 0;
                scrSfx(sfx_transition01, 80);
            }
            
            scrTransition(8, 20, global.palette[0], -10000, false);
        }
        else if (collectTime > 300 && scrTransitionDone())
        {
            if (droppedStory != -1)
                o10_Game.storyCurr = droppedStory;
            
            scrSaveGame(0);
            o10_Game.postBossTransition = true;
            o10_Game.postStoryTransition = 2;
            o10_Game.roomPrev = rm10_SubHunt;
            global.g10_playerIsDead = true;
            room_goto(rm10_SubHunt);
        }
    }
    else
    {
        collectTime = min(collectTime, 250);
    }
}
else
{
    visible = true;
}
