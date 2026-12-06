scrGetInput(0);

if (state == 0)
{
    var ladder = instance_position(x, y + 4, o38_Ladder);
    door = instance_place(x, y, o38_Door);
    
    if (sprite_index == ssShoot)
    {
        if (!fire1)
            sprite_index = ssIdle;
    }
    
    if (verify(door))
    {
        if (door.keylock && global.g38_item[ITEM_KEY])
        {
            with (o38_Mas)
                scrSfx(soundDoorUnlock, 60);
            
            global.g38_item[ITEM_KEY] = false;
            door.open = true;
            door.image_index = 0;
        }
    }
    
    if (fire2pressed)
    {
        with (o38_Mas)
            scrSfx(soundIsabellSmallJump, 21);
        
        sprite_index = ssRun;
        image_index = 3;
        image_speed = 0;
        
        if (holdLeft)
        {
            face = -1;
            movDir = -0.5;
        }
        else if (holdRight)
        {
            face = 1;
            movDir = 0.5;
        }
        else
        {
            movDir = 0;
        }
        
        ySpeed = -2;
        airShot = false;
        warpDly = 6;
        state = 1;
    }
    else if (!place_meeting(x, y + 1, oBlockPar))
    {
        sprite_index = ssRun;
        image_index = 3;
        image_speed = 0;
        movDir = face * 0.5;
        airShot = false;
        warpDly = 6;
        state = 1;
    }
    else if (pressUp)
    {
        var ufoParked = instance_place(x, y, o38_UfoParked);
        ladder = instance_place(x, y, o38_Ladder);
        
        if (verify(ufoParked))
        {
            with (o38_Mas)
                scrSfx(soundEnterUFO, 50);
            
            var ufo = instance_create(ufoParked.x, ufoParked.y, o38_Ufo);
            ufo.bubbled = false;
            ufo.state = 1;
            
            if (!global.g38_item[ITEM_LEGENDARY_ARMOR])
                ufo.sprite_index = sUFOSilver;
            else
                ufo.sprite_index = sUFOArmor;
            
            ufo.image_index = 1;
            
            with (o38_Mas)
                p1 = ufo;
            
            with (ufoParked)
                instance_destroy();
            
            instance_destroy();
            exit;
        }
        
        if (verify(door))
        {
            if (door.open)
            {
                with (o38_Mas)
                {
                    mute(soundVoidState);
                    scrSfx(soundEnterDoor, 80);
                    tLvName = 0;
                    ghoulSpawn = -1;
                    tEnd = -1;
                }
                
                t = 0;
                x = door.x + 8;
                sprite_index = ssIdle;
                aBlink = false;
                movDir = 0;
                
                with (o38__enemyA)
                {
                    if (point_distance(x, y, other.x, other.y) < 48)
                        deletable = true;
                }
                
                scr38_InstanceControl(1);
                state = 50;
                exit;
            }
        }
        else if (ladder)
        {
            x = ladder.x + 8;
            xx = x;
            sprite_index = ssClimb;
            image_speed = 0.25;
            y--;
            movDir = 0;
            state = 5;
        }
    }
    else if (pressDown && ladder)
    {
        x = ladder.x + 8;
        xx = x;
        sprite_index = ssClimb;
        image_speed = 0.25;
        y++;
        movDir = 0;
        state = 5;
    }
    else if (movDir == 0 && !fire1)
    {
        if (holdLeft)
        {
            face = -1;
            movDir = -1;
            sprite_index = ssRun;
            image_speed = 0.25;
        }
        else if (holdRight)
        {
            face = 1;
            movDir = 1;
            sprite_index = ssRun;
            image_speed = 0.25;
        }
    }
    else if ((movDir == -1 && !holdLeft) || (movDir == 1 && !holdRight))
    {
        movDir = 0;
        sprite_index = ssIdle;
        image_speed = 0;
        image_index = 0;
    }
    
    scrMovX(movDir);
}
else if (state == 1)
{
    if (warpDly > 0)
        warpDly--;
    
    if (global.g38_item[ITEM_FRIENDSHIP_BRACELET] && fire2pressed && warpDly == 0)
    {
        with (o38_Mas)
            scrSfx(soundFriendshipWarp, 60);
        
        var ufo = instance_create(x, y, o38_Ufo);
        ufo.state = 0;
        ufo.bubbled = false;
        ufo.xSpeed = movDir;
        ufo.ySpeed = ySpeed;
        ufo.warpIn = 4;
        ufo.damaged = 20;
        ufo.image_index = 1;
        
        if (!global.g38_item[ITEM_LEGENDARY_ARMOR])
            ufo.sprite_index = sUFOSilver;
        else
            ufo.sprite_index = sUFOArmor;
        
        with (o38_Mas)
            p1 = ufo;
        
        with (o38_UfoParked)
            instance_destroy();
        
        instance_destroy();
    }
    
    scrMovX(movDir);
    
    if ((ySpeed + 0.1) < 3)
        ySpeed += 0.1;
    else
        ySpeed = 3;
    
    var land = scrMovGrav(ySpeed);
    
    if (land == 2)
    {
        if (y < (yPlat + 20))
        {
            yPlat = y;
            movDir = 0;
            sprite_index = ssCrouch;
            ySpeed = 0;
            state = 2;
        }
        else
        {
            die = true;
        }
    }
}
else if (state == 2)
{
    if (t++ == 10)
    {
        t = 0;
        sprite_index = ssIdle;
        state = 0;
    }
}
else if (state == 5)
{
    if (holdUp || holdDown)
    {
        if (holdUp)
        {
            y -= 1;
            yy = y;
            image_speed = 0.25;
            
            if (!place_meeting(x, y, o38_Ladder))
            {
                image_speed = 0;
                sprite_index = ssIdle;
                movDir = 0;
                yPlat = y;
                state = 0;
            }
        }
        else
        {
            y += 1;
            yy = y;
            image_speed = 0.25;
            
            if (!position_meeting(x, y + 4, o38_Ladder))
            {
                image_speed = 0;
                sprite_index = ssIdle;
                movDir = 0;
                yPlat = y;
                state = 0;
            }
        }
    }
    else
    {
        image_speed = 0;
        
        if (holdLeft || holdRight)
        {
            var fface;
            
            if (holdLeft)
                fface = -1;
            else
                fface = 1;
            
            yFloor = (floor(y / 16) * 16) + 12;
            
            if (abs(y - yFloor) <= 4 && !place_meeting(x + fface, yFloor, oBlockPar) && place_meeting(x + fface, yFloor + 1, oBlockPar))
            {
                face = fface;
                y = yFloor;
                yy = y;
                x += face;
                xx = x;
                movDir = face;
                yPlat = y;
                image_speed = 0.25;
                sprite_index = ssRun;
                state = 0;
            }
        }
    }
}

if (tShoot > 0)
    tShoot--;

if (state == 0 || state == 1)
{
    if (fire1 && tShoot == 0)
    {
        if (instance_number(o38_PBeam) < 2)
        {
            with (o38_Mas)
                scrSfx(soundIsabellShotDefault, 20);
            
            tShoot = 8;
            sprite_index = ssShoot;
            var shot = instance_create(x + (9 * face), y - 1, o38_PBeam);
            shot.face = face;
            shot.damage = 0.5;
            
            if (global.g38_item[ITEM_PHANTOM_FIRE])
            {
                with (o38_Mas)
                    scrSfx(soundIsabellPhantomFire, 21);
                
                shot.phantom = true;
                shot.image_index = 1;
            }
            
            if (global.g38_item[ITEM_CRAWL_BOMBS])
            {
                shot.bomb = true;
                shot.bombdir = bcrawldir;
                bcrawldir *= -1;
            }
            
            if (global.g38_item[ITEM_SNIPE_SHOT] && global.g38_coin > 0 && fire1pressed)
            {
                with (o38_Mas)
                    scrSfx(soundIsabellSnipeShot, 22);
                
                scr38_ResourceSpend(0, 1);
                shot.damage = shot.damage * 3;
                shot.image_index = 2;
                
                with (instance_create(x, y, o38_CoinFX))
                {
                    sprite_index = s38_CoinFX;
                    size = 0;
                }
            }
            
            if (global.g38_item[ITEM_ASSIST_SHOT])
            {
                if (instance_number(o38_PShot) == 0)
                {
                    var sdir;
                    
                    if (face == -1)
                        sdir = 180;
                    else
                        sdir = 0;
                    
                    for (var i = -1; i < 2; i += 2)
                    {
                        shot = instance_create(x + (9 * face), y - 1, o38_PShot);
                        shot.direction = sdir + (45 * i);
                        shot.speed = 2.5;
                    }
                }
            }
            
            scrFX(s38_Flash, 1, x + (9 * face), y - 1);
            
            if (state == 0)
                state = 20;
        }
    }
}
else if (state == 20)
{
    if (tShoot == 0)
    {
        movDir = 0;
        state = 0;
    }
}
else if (state == 50)
{
    if (t++ == 50)
    {
        if (verify(door))
        {
            with (door)
                event_user(0);
            
            var _doorEntering = door;
            
            with (o38_Mas)
            {
                gameMode = MODE_CAVE;
                currCave = _doorEntering.num;
                xRespawn = _doorEntering.x + 8;
                yRespawn = _doorEntering.y + 12;
                state = 20;
            }
            
            instance_destroy();
        }
    }
    
    exit;
}
else if (state == 51)
{
}

scr38_Player();

if (tArrow++ == 20)
{
    tArrow = 0;
    
    if (aBlink == false)
        aBlink = true;
    else
        aBlink = false;
}

var harm = instance_place(x, y, o38__hazard);

if (verify(harm))
{
    if (harm.damageValue != 0)
        die = true;
}

if (instance_place(x, y, oEnemy))
    die = true;

if (die)
{
    with (o38_Mas)
        scrSfx(soundIsabellDie, 80);
    
    global.g38_lives = 0;
    var fx = scrFX(s38_IsaDie, 0.01, x, y);
    fx.flickerMode = true;
    fx.vspeed = -0.1;
    fx.image_xscale = face;
    fx.depth = -100;
    instance_destroy();
}
