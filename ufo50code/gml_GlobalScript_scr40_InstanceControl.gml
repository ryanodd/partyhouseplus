function scr40_InstanceControl(arg0)
{
    if (arg0 == 0)
    {
        with (oEnemy)
            instance_destroy();
        
        with (o40_Bubble)
            instance_destroy();
        
        with (o40__Projectile)
            instance_destroy();
        
        with (o40_eTurret)
            instance_destroy();
        
        with (o40_Platform)
        {
            if (state == 1)
                state = 2;
        }
        
        with (o40_BlockSpear)
        {
            state = 0;
            t = tRef - 60;
            
            if (instance_exists(spear))
                spear.y = y;
        }
        
        with (o40_BlockSlime)
            state = 0;
        
        with (o40_Skullghost)
            state = 9;
        
        with (o40_Skullbox)
            active = false;
        
        with (o40_Ladder)
            visible = false;
        
        with (o40_Spikes)
            visible = false;
        
        with (o40_Spear)
            visible = false;
        
        with (o40_Chest)
            visible = false;
        
        with (o40_Skullbox)
            visible = false;
    }
    else
    {
        with (oPlayer)
        {
            if (state != 50)
                state = pState;
        }
        
        with (o40_eSpawn)
        {
            if (scr40_OnScreen())
                event_user(EVENT_SPAWN);
        }
        
        with (o40_Skullghost)
        {
            if (scrIRandomRange(0, 1) == 0)
            {
                xm += scrChoose(-1, 1);
                xm = scrWrap(xm, 8);
            }
            else
            {
                ym += scrChoose(-1, 1);
                ym = scrWrap(ym, 8);
            }
            
            x = (xm * 256) + 112;
            y = (ym * 192) + 80;
            t = 0;
            state = 0;
        }
        
        with (o40_Platform)
        {
            if (state == 2)
                state = 1;
        }
        
        with (o40_Skullbox)
        {
            if (scr40_OnScreen())
            {
                active = true;
                visible = true;
            }
        }
        
        with (o40_Chest)
        {
            if (scr40_OnScreen())
                visible = true;
        }
    }
}
