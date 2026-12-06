if (SPECIAL_THROW == ST_FLAMING)
{
    scr43_Sfx(o43_Game.soundSpecialFireball, 75, 75, 75);
    var thrownBag;
    
    if (team == 1)
        thrownBag = instance_create(x + 8, y + 12, o43_SpecialFlaming);
    else
        thrownBag = instance_create(x - 8, y + 12, o43_SpecialFlaming);
    
    if (verify(thrownBag))
    {
        while (thrownBag.bbox_top <= 66)
            thrownBag.y++;
        
        while (bboxBottom(thrownBag) >= 188)
            thrownBag.y--;
        
        thrownBag.aY = thrownBag.y;
        thrownBag.thrower = id;
        thrownBag.team = team;
        
        if (SPECIAL_TRAIT == TRAIT_LOB_BAGS)
        {
            thrownBag.inAir = true;
            thrownBag.deltaZ = 2;
            thrownBag.zHeight = 8;
        }
        
        if (SPECIAL_TRAIT == TRAIT_WAVY_SHOTS)
        {
            thrownBag.wavy = true;
            var wb = instance_create(thrownBag.x, thrownBag.y, o43_WavyBag);
            
            if (verify(wb))
            {
                wb.myParent = thrownBag.id;
                wb.sprite_index = s43_SpecialFlaming;
            }
        }
        
        scrJTopDown_Accelerate(thrownBag, beanDir, 12, 1, 0);
    }
}

if (SPECIAL_THROW == ST_BOMB || SPECIAL_THROW == ST_BANANA)
{
    var throwObj;
    
    if (SPECIAL_THROW == ST_BOMB)
    {
        scr43_Sfx(o43_Game.soundSpecialThrow, 45, 45, 45);
        throwObj = o43_SpecialBomb;
    }
    else
    {
        scr43_Sfx(o43_Game.soundThrowHard, 45, 45, 45);
        throwObj = o43_SpecialBanana;
    }
    
    var thrownBag;
    
    if (team == 1)
        thrownBag = instance_create(x + 8, y + 12, throwObj);
    else
        thrownBag = instance_create(x - 8, y + 12, throwObj);
    
    if (verify(thrownBag))
    {
        while (thrownBag.bbox_top <= 66)
            thrownBag.y++;
        
        while (bboxBottom(thrownBag) >= 188)
            thrownBag.y--;
        
        thrownBag.aY = thrownBag.y;
        thrownBag.thrower = id;
        thrownBag.team = team;
        
        if (SPECIAL_TRAIT == TRAIT_LOB_BAGS)
        {
            thrownBag.inAir = true;
            thrownBag.deltaZ = 2;
            thrownBag.zHeight = 8;
        }
        
        if (SPECIAL_TRAIT == TRAIT_WAVY_SHOTS)
        {
            thrownBag.wavy = true;
            var wb = instance_create(thrownBag.x, thrownBag.y, o43_WavyBag);
            
            if (verify(wb))
            {
                wb.myParent = thrownBag.id;
                wb.sprite_index = throwObj;
            }
        }
        
        scrJTopDown_Accelerate(thrownBag, beanDir, 6, 1, 0);
    }
}

if (SPECIAL_THROW == ST_BOOMERANG || SPECIAL_THROW == ST_DRONE)
{
    var thrownBag;
    
    if (team == 1)
        thrownBag = instance_create(x + 8, y + 12, o43_SpecialBoomerang);
    else
        thrownBag = instance_create(x - 8, y + 12, o43_SpecialBoomerang);
    
    if (verify(thrownBag))
    {
        while (thrownBag.bbox_top <= 66)
            thrownBag.y++;
        
        while (bboxBottom(thrownBag) >= 188)
            thrownBag.y--;
        
        thrownBag.aY = thrownBag.y;
        thrownBag.home = id;
        thrownBag.thrower = id;
        thrownBag.team = team;
        
        if (SPECIAL_THROW == ST_BOOMERANG)
            scr43_Sfx(o43_Game.soundSpecialBoomerang, 75, 75, 75);
        
        if (SPECIAL_THROW == ST_DRONE)
        {
            scr43_Sfx(o43_Game.soundSpecialThrow, 45, 45, 45);
            thrownBag.image_speed = 0;
            thrownBag.sprite_index = s43_SpecialDrone;
            thrownBag.isDrone = true;
            thrownBag.drawShadow = true;
            thrownBag.drawTrail = false;
            thrownBag.spinning = false;
        }
        
        if (SPECIAL_TRAIT == TRAIT_LOB_BAGS || SPECIAL_TRAIT == TRAIT_ROBOT)
        {
            thrownBag.inAir = true;
            thrownBag.deltaZ = 2;
            thrownBag.zHeight = 8;
        }
        
        if (SPECIAL_TRAIT == TRAIT_WAVY_SHOTS)
        {
            thrownBag.wavy = true;
            var wb = instance_create(thrownBag.x, thrownBag.y, o43_WavyBag);
            
            if (verify(wb))
            {
                wb.myParent = thrownBag.id;
                wb.sprite_index = thrownBag.sprite_index;
            }
        }
        
        scrJTopDown_Accelerate(thrownBag, beanDir, 6, 1, 0);
    }
}

if (SPECIAL_THROW == ST_WAVE)
{
    scr43_Sfx(o43_Game.soundSpecialWaves, 75, 75, 75);
    var xLoc, xDir;
    
    if (team == 1)
    {
        xLoc = x + 16;
        xDir = RIGHT;
    }
    else
    {
        xLoc = x - 16;
        xDir = LEFT;
    }
    
    var thrownBag = instance_create(xLoc, y + 12, o43_SpecialWave);
    
    if (verify(thrownBag))
    {
        thrownBag.thrower = teammate;
        thrownBag.creator = id;
        thrownBag.master = true;
        
        if (team == 1)
            thrownBag.masterSpeed = 1;
        
        if (team == 2)
            thrownBag.masterSpeed = -1;
        
        thrownBag.beanbagCarrier = true;
        thrownBag.team = team;
        scrJTopDown_Accelerate(thrownBag, xDir, 1, 1, 0);
        var i = y + 28;
        
        while (i <= 176)
        {
            thrownBag = instance_create(xLoc, i, o43_SpecialWave);
            
            if (verify(thrownBag))
            {
                thrownBag.thrower = teammate;
                thrownBag.creator = id;
                thrownBag.team = team;
                scrJTopDown_Accelerate(thrownBag, xDir, 1, 1, 0);
            }
            
            i += 16;
        }
        
        i = y - 4;
        
        while (i >= 64)
        {
            thrownBag = instance_create(xLoc, i, o43_SpecialWave);
            
            if (verify(thrownBag))
            {
                thrownBag.thrower = teammate;
                thrownBag.creator = id;
                thrownBag.team = team;
                scrJTopDown_Accelerate(thrownBag, xDir, 1, 1, 0);
            }
            
            i -= 16;
        }
    }
}
