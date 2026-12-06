if (substate == 0)
{
    if (verify(o04_Liz))
    {
        var spottedByPredator = o04_Liz.spotted;
        
        if (spottedByPredator && !instance_exists(o04_Bird))
        {
            birdTimer++;
            
            if (birdTimer >= BIRD_ARRIVE_TIME)
            {
                scrSfx(soundBirdArrive, 85);
                instance_create(400, o04_Liz.y, o04_Bird);
            }
        }
    }
}

if (matchOver)
{
    substate = 1;
    
    with (o04_Enemy)
    {
        if (state == ALERT)
            state = STOPPED;
    }
}

if (substate == 1)
{
    stateTimer++;
    
    if (stateTimer >= 75)
    {
        if (matchOver == HOME)
        {
            scrBGM(bgm04_stingWin, false);
            tStinger = 0;
            var per = (fruits * FRUIT_PERCENT) + (rescuedBaby * BABY_PERCENT) + ESCAPE_PERCENT;
        }
        
        scr04_ChangeState(STATE_MATCH_OVER);
        
        if (matchOver == DIED)
        {
            scrSfx(soundNavi, 20);
            deaths++;
            scrSaveGame(0);
        }
    }
}

metaTrigger = false;

if (verify(o04_Liz) && lvl == 3 && o04_Liz.camo == o04_Liz.LOG && o04_Liz.x == 264 && o04_Liz.y == 88)
    metaTrigger = true;

if (verify(o04_Liz) && lvl == 1 && o04_Liz.camo == o04_Liz.LOG && o04_Liz.x == 312 && o04_Liz.y == 40)
    metaTrigger = true;
