if (state == 0)
{
    if (t++ >= 60)
    {
        t = 0;
        speedbonus = min(bonusTimer / 2700, 1) * 5000;
        speedbonus = floor(speedbonus);
        
        if (global.g46_nohit)
            nohitbonus = 4000;
        else
            nohitbonus = 0;
        
        strSpeed = string_format(speedbonus, 4, 0);
        strSpeed = string_replace_all(strSpeed, " ", "0");
        strNohit = string_format(nohitbonus, 4, 0);
        strNohit = string_replace_all(strNohit, " ", "0");
        state++;
    }
}
else if (state == 1)
{
    if (t++ >= 20)
    {
        if (step < 3 && verify(o46_Mas))
            scrSfx(o46_Mas.soundScoreBonusShow, 50);
        
        t = 0;
        step++;
        
        if (step == 4)
            state++;
    }
}
else if (state == 2)
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        if (verify(o46_Mas))
            scrSfx(o46_Mas.soundScoreBonusSum, 50);
        
        var scoreadd = clearbonus + speedbonus + nohitbonus;
        
        if (global.numPlayers == 1)
        {
            scr46_score(scoreadd, 0);
        }
        else
        {
            scr46_score(floor(scoreadd * 0.5), 0);
            scr46_score(floor(scoreadd * 0.5), 1);
        }
        
        strClear = "0000";
        strSpeed = "0000";
        strNohit = "0000";
        strScore1 = string_format(global.g46_score[0], 6, 0);
        strScore1 = string_replace_all(strScore1, " ", "0");
        strScore2 = string_format(global.g46_score[1], 6, 0);
        strScore2 = string_replace_all(strScore2, " ", "0");
        state++;
    }
}
else if (state == 3)
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        if (instance_exists(o46_LevelEnd))
        {
            with (o46_LevelEnd)
                state = 1;
        }
        
        instance_destroy();
    }
}
