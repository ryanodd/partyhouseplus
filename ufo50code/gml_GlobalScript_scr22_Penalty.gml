function scr22_Penalty(arg0, arg1, arg2)
{
    with (o22_Game)
    {
        if (arg0 != RT && arg0 != LT)
            return false;
        
        penalties[arg0]++;
        
        with (o22_Ref)
        {
            lookDirection = arg0;
            penaltyTimer = 32;
        }
        
        if (penalties[arg0] >= 3)
        {
            scr22_Score(arg0);
            penalties[arg0] = 0;
            
            with (o22_Ref)
                scrTextPopup(x, y - 32, scrString("penalty_awarded"), 60);
            
            return true;
        }
        else
        {
            if (arg2 != -1)
                scrSfx(arg2, 80);
            
            with (o22_Ref)
                scrTextPopup(x, y - 32, arg1, 60);
            
            return false;
        }
    }
}
