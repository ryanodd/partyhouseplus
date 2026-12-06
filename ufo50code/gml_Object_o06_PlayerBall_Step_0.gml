if (global.g06_game_state == UnknownEnum.Value_100)
{
    if (o06_pTeeHole.state == 1)
    {
        if (tee_lerp >= 4 && !sfxTrig)
        {
            muteBGM();
            scrSfx(sfx_magic03, 80);
            sfxTrig = true;
        }
        
        if (global.textboxExists || o06_zPlayer.speed > 0 || o06_zPlayer.zVel != 0)
            exit;
        
        if (round(tee_lerp * 100) < 100)
            tee_lerp = lerp(tee_lerp, 1, 0.1);
        else if (tee_lerp < 4)
            tee_lerp = approach(tee_lerp, 4, 0.025);
        else
            tee_lerp = approach(tee_lerp, 100, 1);
        
        if (tee_lerp < 4)
        {
            x = lerp(last_x, o06_pTeeHole.x - 1, min(1, max(0, tee_lerp - 1) / 2));
            y = lerp(last_y, o06_pTeeHole.y - 60, min(1, max(0, tee_lerp - 1)));
        }
        else
        {
            x = lerp(last_x, o06_pTeeHole.x - 1, min(1, max(0, tee_lerp - 1) / 2));
            y -= 16;
            
            repeat (2)
            {
                var fx = instance_create(x + scrIRandomRange(-8, 8), y + scrIRandomRange(-8, 8), oFX_StarRotate);
                fx.direction = 270;
                fx.speed = scrRandom(2);
                fx.depth = -5;
            }
        }
        
        with (o06_zPlayer)
        {
            x = lerp(other.last_x, o06_pTeeHole.x - 1, min(1, max(0, other.tee_lerp - 1) / 2));
            y = lerp(other.last_y + 2, o06_pTeeHole.y, min(1, max(0, other.tee_lerp - 1)));
        }
        
        if (tee_lerp == 100)
        {
            tee_lerp = 0;
            o06__Game.golfStrokes = o06__Game.golfStrokesMax;
            global.g06_game_state = UnknownEnum.Value_0;
            o06__Game.golfX = 488;
            o06__Game.golfY = 552;
            o06__Game.golfZ = 64;
            
            for (var i = 0; i < 15; i++)
                o06__Game.npcHelp[i] = o06__Game.npcRescue[i];
            
            room_goto(rm06_Golfania3);
        }
    }
    else if (!global.textboxExists)
    {
        if (tee_lerp == 0)
            scrSfx(sfx_transition07, 80);
        
        tee_lerp = approach(tee_lerp, 1440, clamp(tee_lerp / 4, 1, 10));
        
        if (tee_lerp == 1440)
        {
            o06_pTeeHole.state = 1;
            tee_lerp = 0;
        }
    }
    else
    {
        last_x = x;
        last_y = y;
    }
}
else
{
    last_x = x;
    last_y = y;
}

wobble = max(wobble - 1, 0);

enum UnknownEnum
{
    Value_0,
    Value_100 = 100
}
