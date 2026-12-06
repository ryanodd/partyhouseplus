event_inherited();

if (state == 0)
{
    if (life < 21 && image_index == 0)
    {
        with (o38_Mas)
            scrSfx(soundOrbMachineCrack, 80);
        
        image_index = 1;
    }
    
    if (life < 11)
    {
        with (o38_Mas)
        {
            muteBGM();
            stateBGM = 2;
            scrSfx(soundOrbMachineShatter, 80);
        }
        
        for (var i = 0; i < 16; i++)
        {
            iShard[i] = scrChoose(0, 1, 2);
            xShard[i] = x + 24 + lengthdir_x(22, 22.5 * i);
            yShard[i] = y + 24 + lengthdir_y(22, 22.5 * i);
        }
        
        x += 32;
        
        if (verify(oPlayer))
        {
            plx = oPlayer.x;
            ply = oPlayer.y;
            plf = oPlayer.face;
            pls = oPlayer.sprite_index;
            pli = oPlayer.image_index;
            
            with (oPlayer)
                instance_destroy();
        }
        
        with (oEnemy)
        {
            if (object_index != o38_OrbMachine)
                instance_destroy();
        }
        
        with (oHarm)
            instance_destroy();
        
        state = 1;
    }
}
else if (state == 1)
{
    spd *= 0.98;
    iShard[scrIRandomRange(0, 15)] = scrChoose(0, 1, 2);
    
    for (var i = 0; i < 16; i++)
    {
        xShard[i] += lengthdir_x(spd, 22.5 * i);
        yShard[i] += lengthdir_y(spd, 22.5 * i);
    }
    
    if (t++ >= 180)
    {
        t = 0;
        state = 2;
    }
}
else if (state == 2)
{
    if (t++ >= 60)
    {
        t = 0;
        depth = -500;
        set_yview(-1000);
        
        if (global.g38_level == 1)
            lights = 3;
        else if (global.g38_level == 3 || global.g38_level == 5)
            lights = 2;
        else
            lights = 1;
        
        global.g38_orbs += 1;
        state = 10;
    }
}
else if (state == 10)
{
    if (t++ >= 60)
    {
        if (lights != 1)
            scrBGM(bgm38_stingCutsceneA, false);
        else
            scrBGM(bgm38_stingCutsceneB, false);
        
        t = 0;
        state++;
    }
}
else if (state == 11)
{
    if (t++ >= 30)
    {
        t = 0;
        state++;
    }
}
else if (state == 12)
{
    if (t++ >= 60)
    {
        t = 0;
        state++;
    }
}
else if (state == 13)
{
    if (t++ >= 120)
    {
        t = 0;
        
        if (lights == 1)
            state = 14;
        else
            state = 20;
    }
}
else if (state == 14)
{
    if (t++ >= 120)
    {
        t = 0;
        state = 20;
    }
}
else if (state == 20)
{
    if (t++ >= 30)
    {
        t = 0;
        state++;
    }
}
else if (state == 21)
{
    if (t++ >= 60)
    {
        t = 0;
        state++;
    }
}
else if (state == 22)
{
    if (t++ >= 30)
    {
        t = 0;
        state++;
    }
}
else if (state == 23)
{
    if (t++ >= 90)
    {
        t = 0;
        state++;
    }
}
else if (state == 24)
{
    if (t++ >= 30)
    {
        var _door = id;
        
        with (o38_Mas)
        {
            gameMode = MODE_OVERWORLD;
            door = _door;
            state = 21;
        }
        
        state++;
    }
}
