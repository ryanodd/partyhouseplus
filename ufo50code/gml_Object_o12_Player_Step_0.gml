if (shakeCount > 0)
{
    shakeX = randSpace(1);
    shakeY = randSpace(1);
    shakeCount -= 1;
}
else
{
    shakeX = 0;
    shakeY = 0;
}

if (!instance_exists(oGame))
    exit;

if (!instance_exists(o12__Game))
    exit;

if (!visible)
    exit;

if (warpText && partyID == 0 && o12__Game.state != o12__Game.GAMESTATE_WARP && !instance_exists(oTextBox))
{
    with (o12__Game)
    {
        if (area == AREA_ELPASAJE)
            scrSfx(soundTransition, 60, false, false);
    }
    
    oGame.fadeOut = true;
    o12__Game.state = o12__Game.GAMESTATE_WARP;
    o12__Game.warpX = x;
    o12__Game.warpY = y;
    deltaX = 0;
    deltaY = 0;
    
    with (o12_Player)
        warpText = false;
    
    exit;
}
else if (o12__Game.state != o12__Game.GAMESTATE_MAP)
{
    exit;
}

if (instance_exists(oGame))
{
    if (oGame.fadeOut)
    {
        moveTimer = 0;
        deltaX = 0;
        deltaY = 0;
        exit;
    }
}
else
{
    exit;
}

if (skipFrame)
{
    skipFrame = false;
    exit;
}

if (scr12_RidingHorses(false))
    moveAmount = 2;
else
    moveAmount = 1;

if (moveTimer > 0)
{
    moveTimer -= 1;
    x += deltaX;
    y += deltaY;
    var _tileCheck = "";
    
    if (moveTimer == 0)
    {
        _tileCheck = scr12_TileCheck(x + 8, y + 8);
        
        if (scr12_RidingHorses(true))
            drawHalf = false;
        else if (_tileCheck == "BRUSH" || _tileCheck == "SWAMP")
            drawHalf = true;
        else
            drawHalf = false;
    }
    
    if (moveTimer == 0 && (partyID == 0 || type == 0))
    {
        if (o12__Game.rideHorse == o12__Game.HORSE_NOT_RENTED || o12__Game.rideHorse == o12__Game.HORSE_RENTED)
        {
            rideHorseToggle = false;
        }
        else if (o12__Game.rideHorse == o12__Game.HORSE_RENTED_RIDING && following == -4)
        {
            rideHorseToggle = !rideHorseToggle;
            o12__Game.horseSteps += 1;
        }
        
        if (!instance_exists(oTextBox))
        {
            var _warpTile = instance_place(x, y, o12__Warp);
            
            if (instance_exists(_warpTile))
            {
                drawHalf = false;
                
                if ((x == 2784 && y == 1920) || (x == 2784 && y == 1936) || (x == 1504 && y == 128) || (x == 1584 && y == 2928) || o12__Game.area == o12__Game.AREA_EASTBRIDGE_BROKEN || o12__Game.area == o12__Game.AREA_EASTBRIDGE_FIXED)
                {
                }
                else
                {
                    with (o12_Player)
                    {
                        if (type > 8)
                            type = origType;
                    }
                    
                    if (o12__Game.rideHorse == o12__Game.HORSE_RENTED_RIDING)
                    {
                        o12__Game.rideHorse = o12__Game.HORSE_RENTED;
                        o12__Game.rideHorseToggle = false;
                    }
                }
                
                var startWarp = true;
                
                if (o12__Game.area == 0)
                {
                    if (type != 0)
                    {
                        startWarp = false;
                    }
                    else if (following == -4 && followedBy == -4)
                    {
                        startWarp = false;
                        scrDrawTextBoxSplit(scrString("fire_05"));
                        moved = true;
                        moveTimer = 16;
                        deltaX = 0;
                        deltaY = -1;
                    }
                }
                
                if (!oGame.fadeOut && o12__Game.state < o12__Game.GAMESTATE_WARP && startWarp)
                {
                    with (o12__Game)
                    {
                        if (!sfxTransitionSuppress)
                        {
                            if (_warpTile.object_index == o12_mapWarp)
                            {
                                scr12_MuteBGM();
                                scrSfx(soundWarp, 80);
                            }
                            else if (_warpTile.object_index == o12_mapWarpPortal)
                            {
                                scrSfx(soundWarpPortal, 80);
                            }
                            else
                            {
                                scrSfx(soundTransition, 60, false, false);
                            }
                        }
                        
                        sfxTransitionSuppress = false;
                        state = GAMESTATE_WARP;
                        enemyGenChance = 0;
                        warpX = other.x;
                        warpY = other.y;
                    }
                    
                    oGame.fadeOut = true;
                    deltaX = 0;
                    deltaY = 0;
                    exit;
                }
            }
            else
            {
                if (o12__Game.camoCount > 0)
                {
                    o12__Game.camoCount -= 1;
                    
                    if (o12__Game.camoCount == 0)
                    {
                        scrDrawTextBoxSplit(scrString("camo_end"));
                        o12__Game.enemyGenChance = 20;
                    }
                }
                
                var _dealDamage = false;
                
                with (o12__Game)
                {
                    for (i = 0; i < numPlayers; i++)
                    {
                        if (party[i].hp > 1 && party[i].poisoned)
                        {
                            _dealDamage = true;
                            party[i].hp -= 1;
                            party[i].shakeCount = 20;
                        }
                    }
                    
                    if (_dealDamage)
                        scrSfx(soundPoisonDamage, 60);
                }
                
                if (instance_place(x, y, o12_mapHeightChange))
                {
                }
                else if (instance_place(x, y, o12_mapHeightChangeRev))
                {
                }
                else if (room == rm12_CowboysMap && type < 10)
                {
                    if (instance_number(o12_mapEnemy) < 6)
                    {
                        if (o12__Game.camoCount > 0)
                            n = rand(o12__Game.enemyGenChance - 3, 100);
                        else
                            n = rand(4, 40);
                        
                        if (n <= o12__Game.enemyGenChance && o12__Game.debugEnemiesOn)
                        {
                            for (i = 0; i < 2; i++)
                            {
                                if (i == 0)
                                {
                                    n = rand(1, 4);
                                }
                                else
                                {
                                    n += rand(1, 3);
                                    
                                    if (n > 4)
                                        n -= 4;
                                }
                                
                                t = rand(4, 12) * 16;
                                
                                if (n == 1 && !instance_place(x, y - t, obj_floor) && !instance_place(x, y - t, o12__Warp))
                                {
                                    if (instance_number(o12_mapEnemy) == 0)
                                        o12__Game.enemyGenChance = max(0, o12__Game.enemyGenChance - 20);
                                    else
                                        o12__Game.enemyGenChance = 0;
                                    
                                    instance_create(x, y - t, o12_mapEnemy);
                                }
                                else if (n == 2 && !instance_place(x, y + t, obj_floor) && !instance_place(x, y + t, o12__Warp))
                                {
                                    if (instance_number(o12_mapEnemy) == 0)
                                        o12__Game.enemyGenChance = max(0, o12__Game.enemyGenChance - 20);
                                    else
                                        o12__Game.enemyGenChance = 0;
                                    
                                    instance_create(x, y + t, o12_mapEnemy);
                                }
                                else if (n == 3 && !instance_place(x - t, y, obj_floor) && !instance_place(x - t, y, o12__Warp))
                                {
                                    if (instance_number(o12_mapEnemy) == 0)
                                        o12__Game.enemyGenChance = max(0, o12__Game.enemyGenChance - 20);
                                    else
                                        o12__Game.enemyGenChance = 0;
                                    
                                    instance_create(x - t, y, o12_mapEnemy);
                                }
                                else if (n == 4 && !instance_place(x + t, y, obj_floor) && !instance_place(x + t, y, o12__Warp))
                                {
                                    if (instance_number(o12_mapEnemy) == 0)
                                        o12__Game.enemyGenChance = max(0, o12__Game.enemyGenChance - 20);
                                    else
                                        o12__Game.enemyGenChance = 0;
                                    
                                    instance_create(x + t, y, o12_mapEnemy);
                                }
                            }
                        }
                        else if (o12__Game.enemyGenChance < 250)
                        {
                            o12__Game.enemyGenChance += 1;
                        }
                    }
                    
                    if (_tileCheck == "BRUSH")
                    {
                        o12__Game.enemyGenChance += 2;
                        drawHalf = true;
                    }
                    else if (_tileCheck == "SWAMP" && o12__Game.rideHorse != 2)
                    {
                        _dealDamage = false;
                        
                        with (o12__Game)
                        {
                            for (i = 0; i < numPlayers; i++)
                            {
                                if (party[i].hp > 1)
                                {
                                    _dealDamage = true;
                                    party[i].hp -= 1;
                                    party[i].shakeCount = 20;
                                }
                            }
                            
                            if (_dealDamage)
                                scrSfx(soundPoisonDamage, 60);
                        }
                    }
                }
                else if (room == rm12_CowboysDun && o12__Game.area != 105 && o12__Game.area != 114 && o12__Game.area != 145)
                {
                    if (instance_number(o12_mapEnemy) < 4)
                    {
                        if (o12__Game.camoCount > 0)
                            n = rand(o12__Game.enemyGenChance - 3, 100);
                        else
                            n = rand(4, 50);
                        
                        if (o12__Game.area == 122)
                            o12__Game.enemyGenChance = 0;
                        
                        if (n <= o12__Game.enemyGenChance && o12__Game.debugEnemiesOn)
                        {
                            if (instance_number(o12_mapEnemy) == 0 && rand(1, 4) != 1)
                            {
                                obj = instance_nearest(x, y, o12_mapGen);
                                
                                if (obj)
                                {
                                    if (distance_to_point(obj.x, obj.y) > 64)
                                    {
                                        instance_create(obj.x, obj.y, o12_mapEnemy);
                                        o12__Game.enemyGenChance = 0;
                                    }
                                }
                            }
                            else
                            {
                                n = rand(1, 4);
                                t = rand(4, 6) * 16;
                                
                                if (n == 1 && !instance_place(x, y - t, obj_floor) && !instance_place(x, y - t, o12__Warp) && (y - t) > (areaY + 32))
                                {
                                    if (instance_number(o12_mapEnemy) == 0)
                                        o12__Game.enemyGenChance = max(0, o12__Game.enemyGenChance - 20);
                                    else
                                        o12__Game.enemyGenChance = 0;
                                    
                                    instance_create(x, y - t, o12_mapEnemy);
                                }
                                else if (n == 2 && !instance_place(x, y + t, obj_floor) && !instance_place(x, y + t, o12__Warp) && (y + t) < ((areaY + areaHeight) - 32))
                                {
                                    if (instance_number(o12_mapEnemy) == 0)
                                        o12__Game.enemyGenChance = max(0, o12__Game.enemyGenChance - 20);
                                    else
                                        o12__Game.enemyGenChance = 0;
                                    
                                    instance_create(x, y + t, o12_mapEnemy);
                                }
                                else if (n == 3 && !instance_place(x - t, y, obj_floor) && !instance_place(x - t, y, o12__Warp) && (x - t) > (areaX + 32))
                                {
                                    if (instance_number(o12_mapEnemy) == 0)
                                        o12__Game.enemyGenChance = max(0, o12__Game.enemyGenChance - 20);
                                    else
                                        o12__Game.enemyGenChance = 0;
                                    
                                    instance_create(x - t, y, o12_mapEnemy);
                                }
                                else if (n == 4 && !instance_place(x + t, y, obj_floor) && !instance_place(x + t, y, o12__Warp) && (x + t) < ((areaX + areaWidth) - 32))
                                {
                                    if (instance_number(o12_mapEnemy) == 0)
                                        o12__Game.enemyGenChance = max(0, o12__Game.enemyGenChance - 20);
                                    else
                                        o12__Game.enemyGenChance = 0;
                                    
                                    instance_create(x + t, y, o12_mapEnemy);
                                }
                                else
                                {
                                    obj = instance_nearest(x, y, o12_mapGen);
                                    
                                    if (obj)
                                    {
                                        if (distance_to_point(obj.x, obj.y) > 48)
                                        {
                                            instance_create(obj.x, obj.y, o12_mapEnemy);
                                            o12__Game.enemyGenChance = 0;
                                        }
                                    }
                                }
                            }
                        }
                        else if (o12__Game.enemyGenChance < 250)
                        {
                            if (o12__Game.area == 113)
                                o12__Game.enemyGenChance += 2;
                            else
                                o12__Game.enemyGenChance += 1;
                        }
                    }
                    
                    if (_tileCheck == "SWAMP")
                    {
                        _dealDamage = false;
                        
                        with (o12__Game)
                        {
                            for (i = 0; i < numPlayers; i++)
                            {
                                if (party[i].hp > 1)
                                {
                                    _dealDamage = true;
                                    party[i].hp -= 1;
                                    party[i].shakeCount = 20;
                                }
                            }
                            
                            if (_dealDamage)
                                scrSfx(soundPoisonDamage, 60);
                        }
                    }
                }
            }
        }
    }
}

if (partyID == 0 && moveTimer == 0)
{
    if (instance_place(x, y, o12_mapHigh))
        o12__Game.partyHeight = 1;
    else if (instance_place(x, y, o12_mapLow))
        o12__Game.partyHeight = 0;
}
