if (state == 0)
{
}
else if (state == 5)
{
    if (verify(oPlayer))
    {
        if (point_distance(x + 24, y + 8, oPlayer.x, oPlayer.y) < 96)
        {
            state++;
            
            for (var i = 0; i < 60; i++)
            {
                if (num == 0)
                    cx[i] = 64;
                else
                    cx[i] = 1192;
                
                cy[i] = 1160;
                ci[i] = 1;
                
                if ((i % 5) == 0)
                    ct[i] = true;
                else
                    ct[i] = false;
            }
            
            with (o38_Bossgate)
            {
                if (state != 6)
                    state = 9;
            }
        }
    }
}
else if (state == 6)
{
    if (t++ >= 30)
    {
        t = 0;
        img++;
        
        if (img == 1)
        {
            with (o38_Mas)
                scrSfx(soundBossgateOpenA, 80);
        }
        
        if (img == 3)
        {
            with (o38_Mas)
                scrSfx(soundBossgateOpenB, 80);
            
            state = 7;
        }
    }
}
else if (state == 7)
{
    if (t++ >= 5)
    {
        t = 0;
        img++;
        
        with (o38_Mas)
            scrSfx(soundBossgateOpenB, 80);
        
        if (img == 5)
        {
            with (wall)
                instance_destroy();
        }
        
        if (img >= 8)
            state = 10;
    }
}
else if (state == 10)
{
    if (verify(oPlayer))
    {
        if (oPlayer.y <= (y - 16))
        {
            with (o38_Mas)
            {
                muteBGM();
                stateBGM = 2;
                scrSfx(soundBreakStarSeal, 85);
                tEnd = 2970;
                screenshake = 120;
            }
            
            with (o38_Door)
            {
                open = false;
                image_index = 1;
            }
            
            with (o38_TimeRing)
            {
                state = 1;
                visible = true;
            }
            
            with (oPlayer)
                canLand = false;
            
            state = 20;
        }
    }
}
else if (state == 20)
{
    if (instance_exists(oPlayer))
    {
        if (oPlayer.y <= 264)
        {
            with (o38_Mas)
            {
                scrBGM(bgm38_end);
                stateBGM = 2;
                
                if (!cherry)
                {
                    scrWin(global.GOLD_WIN);
                    
                    if (global.g38_orbs < 3)
                        cutsType = 3;
                    else
                        cutsType = 1;
                }
                else
                {
                    scrWin(global.CHERRY_WIN);
                    cutsType = 2;
                }
                
                scr38_SaveGame(0);
                tEnd = -1;
                ghoulSpawn = -1;
                yTextOff = 384;
                state = 50;
            }
            
            with (oPlayer)
            {
                fuelUse = false;
                human = false;
                scrInputClear();
                fire2 = true;
            }
            
            with (o38_Veil)
                instance_destroy();
            
            with (o38_eEggerB)
                instance_destroy();
            
            state++;
        }
    }
}

if (pilotState == 0)
{
    var _rescue = false;
    
    if (global.g38_orbs == 3)
        _rescue = true;
    
    with (o38_Mas)
    {
        if (cherry)
            _rescue = true;
    }
    
    if (!_rescue)
    {
        pilotState = 9;
    }
    else if (state >= 10 && instance_exists(oUFO))
    {
        if (oPlayer.y <= 1048)
            pilotState = 1;
    }
}
else if (pilotState == 1)
{
    if (instance_exists(oUFO))
    {
        for (var i = 59; i > 0; i--)
        {
            cx[i] = cx[i - 1];
            cy[i] = cy[i - 1];
            ci[i] = ci[i - 1];
            ct[i] = ct[i - 1];
        }
        
        cx[0] = oUFO.x;
        cy[0] = oUFO.y;
        ci[0] = oUFO.image_index;
        
        if (pilotLerp < 60)
        {
            px = round(lerp(cx[59], cx[pilotLerp], pilotLerp / 60));
            py = round(lerp(cy[59], cy[pilotLerp], pilotLerp / 60));
            pilotLerp++;
        }
        
        if (oUFO.thtime == 5 && oUFO.fire2 && oUFO.fuel > 0)
            ct[0] = true;
        else
            ct[0] = false;
        
        if (ct[59] == true)
        {
            var tfx;
            
            if (pilotLerp < 60)
                tfx = instance_create(px, py + 4, oUFOThruster);
            else
                tfx = instance_create(cx[59], cy[59] + 4, oUFOThruster);
            
            tfx.depth = depth + 1;
        }
    }
}
