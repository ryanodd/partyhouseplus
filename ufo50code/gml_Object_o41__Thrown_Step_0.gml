if (!verify(o41_Game))
{
    instance_destroy();
    exit;
}

if (disableMovement)
    exit;

if (type == o41_StickyBlock || type == o41_StickyBlockCollected)
    FRICTION = 10;

if (type == o41_MoldokEye || type == o41_MoldokEyeRare)
{
    bounceX *= 2;
    
    if (bounceX > 8)
        bounceX = 8;
    
    if (bounceX < -8)
        bounceX = -8;
}

event_inherited();

if (jumpDownTimer)
{
    ignoreFloor = true;
    jumpDownTimer -= 1;
    
    if (jumpDownTimer == 0)
        ignoreFloor = false;
}

var proj = scrJPlat_CollisionJT(o41__Projectile);

if (verify(proj))
{
    if (proj.timeAlive >= 16)
    {
        if (acidImmune && proj.object_index == o41_AcidDrop)
        {
            with (proj)
                instance_destroy();
        }
        else if (vulnerable)
        {
            hp -= proj.damage;
            critical = false;
            
            with (proj)
                instance_destroy();
        }
        else
        {
            with (proj)
                instance_destroy();
        }
    }
}

var spring = scrJPlat_CollisionJT(o41__Spring);

if (verify(spring) && deltaY > 0)
{
    with (o41_Game)
        scrSfx(soundSpring, 50);
    
    deltaY = -4 * spring.bounceStrength;
    spring.animationTimer = 30;
}

if (abs(bounceX) > 0 && fragile)
{
    hp = 0;
    critical = false;
}

var pointy = scrJPlat_CollisionJT(o41_Enemy6DamageZone);

if (verify(pointy))
{
    if (vulnerable)
    {
        hp = 0;
    }
    else
    {
        with (pointy)
            hp = 0;
    }
}

if (onGround && !hitGround)
{
    if (!collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, o41__PickupCreature, 0, 0))
    {
        hitGround = true;
        
        if (fragile)
            hp = 0;
        
        if (type == o41_EarthquakeBlock)
        {
            with (o41_Game)
            {
                scrSfx(soundObjectHeavy, 80);
                screenShake = 24;
            }
            
            hp--;
            
            with (o41__Pickup)
            {
                if (!collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, oJPlat___Wall, 0, 1))
                    jumpDownTimer = 20;
            }
            
            with (o41__PickupCreature)
            {
                if (vulnerable && scr41_OnScreen(id))
                {
                    if (onGround || wallGrabber || climber || type == o41_TardigradeWeakPoint)
                    {
                        hp -= (other.throwDamage + 1);
                        hurtTimer = 32;
                    }
                }
            }
        }
        
        if (type == o41_TimeBlock)
        {
            scrBGM(bgm41_timefreeze);
            o41_Game.timeStop = 416;
            hp--;
        }
        
        if (roll)
            rollSpeed = deltaX;
    }
}

if (straightThrow && !willReturn && !gravityOn)
{
    if (collision_rectangle(bbox_left - 1, bbox_top, bbox_left, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true) || collision_rectangle(bbox_right, bbox_top, bbox_right + 1, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true))
    {
        gravityOn = true;
        bounceX *= 0.2;
    }
    else if (deltaX > 0 && x >= (room_width - 16))
    {
        gravityOn = true;
        deltaX *= -0.2;
    }
    else if (deltaX < 0 && x <= 0)
    {
        gravityOn = true;
        deltaX *= -0.2;
    }
}

if (climber)
{
    if (collision_rectangle(bbox_left - 1, bbox_top, bbox_left, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true))
    {
        var realObj = instance_create(x, y, type);
        
        if (verify(realObj))
        {
            scr41_ObjectCopy(id, realObj);
            realObj.climbing = true;
            realObj.faceDirection = LEFT;
            realObj.mode = 0;
            realObj.deltaX = 0;
            realObj.gravityOn = false;
        }
        
        instance_destroy();
        exit;
    }
    
    if (collision_rectangle(bbox_right, bbox_top, bbox_right + 1, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true))
    {
        var realObj = instance_create(x, y, type);
        
        if (verify(realObj))
        {
            scr41_ObjectCopy(id, realObj);
            realObj.climbing = true;
            realObj.faceDirection = RIGHT;
            realObj.mode = 0;
            realObj.deltaX = 0;
            realObj.gravityOn = false;
        }
        
        instance_destroy();
        exit;
    }
}

if (wallGrabber && !instance_place(x, y, o41_Mini))
{
    if (collision_rectangle(bbox_left - 1, bbox_top + 4, bbox_left, (bbox_bottom + ADDITIONAL_HEIGHT) - 4, oJPlat___Wall, false, true))
    {
        var realObj = instance_create(x, y, type);
        
        if (verify(realObj))
        {
            scr41_ObjectCopy(id, realObj);
            realObj.grabWall = true;
            
            if (realObj.asymmetrical)
                realObj.faceDirection = RIGHT;
            
            realObj.deltaX = 0;
            realObj.deltaY = 0;
            realObj.gravityOn = false;
        }
        
        instance_destroy();
        exit;
    }
    
    if (collision_rectangle(bbox_right, bbox_top + 4, bbox_right + 1, (bbox_bottom + ADDITIONAL_HEIGHT) - 4, oJPlat___Wall, false, true))
    {
        var realObj = instance_create(x, y, type);
        
        if (verify(realObj))
        {
            scr41_ObjectCopy(id, realObj);
            realObj.sprite_index = sprite_index;
            realObj.grabWall = true;
            
            if (realObj.asymmetrical)
                realObj.faceDirection = LEFT;
            
            realObj.deltaX = 0;
            realObj.deltaY = 0;
            realObj.gravityOn = false;
        }
        
        instance_destroy();
        exit;
    }
}

if (returnTimer)
{
    returnTimer--;
    
    if (returnTimer == 0)
        returning = true;
}

if (returning)
{
    returnTimer--;
    ignoreFloor = true;
    ignoreWalls = true;
    returnX = 0;
    returnY = 0;
    
    if (verify(o41_Mini) && verify(global.mmObj))
    {
        if (!global.mmObj.on)
        {
            returnX = o41_Mini.x + shiftX;
            returnY = (o41_Mini.y - 22) + shiftY;
        }
        else if (!instance_place(x, y, oJPlat___Wall))
        {
            returning = false;
            ignoreFloor = false;
            ignoreWalls = false;
            deltaX = 0;
            deltaY = 0;
            gravityOn = true;
        }
    }
    
    var acc = 0.2;
    scrJPlat_AimAt(id, acc, returnX, returnY, true);
    
    if (point_distance(0, 0, deltaX, deltaY) > 4)
        scrJPlat_AimAt(id, 4, returnX, returnY, false);
}

if (rollSpeed != 0)
{
    if (abs(rollSpeed) <= 0.4)
        rollSpeed = 0;
    
    deltaX = rollSpeed;
    rollTimer++;
    
    if (rollTimer >= 4 && deltaX > 0)
    {
        rollTimer = 0;
        rollAngle -= 90;
        
        if (rollAngle < 0)
            rollAngle += 360;
        
        rollSpeed *= 0.97;
    }
    else if (rollTimer >= 4 && deltaX < 0)
    {
        rollTimer = 0;
        rollAngle += 90;
        
        if (rollAngle >= 360)
            rollAngle -= 360;
        
        rollSpeed *= 0.97;
    }
    else if (rollTimer >= 4)
    {
        rollTimer = 0;
        rollAngle = 0;
        rollSpeed = 0;
    }
    
    if ((deltaX < 0 && collision_rectangle(bbox_left - 1, bbox_top, bbox_left, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true)) || (deltaX > 0 && collision_rectangle(bbox_right, bbox_top, bbox_right + 1, bbox_bottom + ADDITIONAL_HEIGHT, oJPlat___Wall, false, true)) || (deltaX < 0 && x <= 0) || (deltaX > 0 && x >= (room_width - 16)))
        rollSpeed *= -0.7;
    
    if (image_number > 1)
        rollAngle = 0;
}

if (flying)
{
    if (deltaY >= 0)
    {
        deltaY = 0;
        var realObj = instance_create(x, y, type);
        
        if (verify(realObj))
        {
            scr41_ObjectCopy(id, realObj);
            
            if (deltaX > 0)
            {
                realObj.faceDirection = RIGHT;
                realObj.moveDirection = 0;
            }
            else
            {
                realObj.faceDirection = LEFT;
                realObj.moveDirection = 180;
            }
            
            if (!asymmetrical)
                realObj.faceDirection = RIGHT;
        }
        
        instance_destroy();
        exit;
    }
}

if (onGround && deltaX == 0 && deltaY == 0 && !rollSpeed)
{
    if (singleThrow)
    {
        hp = 0;
    }
    else
    {
        x = scrQuantize(x, 8);
        aX = x;
        var willRevert = true;
        
        if (category == CAT_PICKUP)
        {
            var overlapCheck = instance_place(x, y, o41_Mini);
            
            if (!verify(overlapCheck))
                overlapCheck = instance_place(x, y, o41__Item);
            
            if (!verify(overlapCheck))
            {
                with (o41__PickupCreature)
                {
                    if (scrJPlat_CollisionJT(other))
                        overlapCheck = id;
                }
            }
            
            if (verify(overlapCheck))
                willRevert = false;
        }
        
        if (willRevert)
        {
            var realObj = instance_create(x, y, type);
            
            if (verify(realObj))
            {
                scr41_ObjectCopy(id, realObj);
                scrJPlat_ObjectExitWall(realObj, true);
                
                if (!asymmetrical)
                    realObj.faceDirection = RIGHT;
                
                realObj.deltaX = 0;
                realObj.deltaY = 0;
                
                if (realObj.object_index == o41_Max)
                    realObj.mode = realObj.PATROL;
            }
            
            instance_destroy();
            exit;
        }
        else
        {
            dormant = true;
            isFlickering = false;
            depth = 50;
        }
    }
}

if (hp <= 0 && vulnerable)
{
    if (!critical || hitGround || fragile)
    {
        if (type == o41_Max)
        {
            var die = instance_create(x, y, o41_DyingMax);
            die.faceDirection = faceDirection;
            
            with (o41_Game)
            {
                maxX = 232;
                maxY = 148;
                maxRoom = rm41_Regular;
                maxDir = LEFT;
                maxHomeX = maxX;
                maxHomeY = maxY;
                maxHomeRoom = maxRoom;
                maxHomeDir = maxDir;
            }
            
            instance_destroy();
            exit;
        }
        else
        {
            x = scrQuantize(x, 8);
            aX = x;
            
            if (spawnObj != -4)
            {
                repeat (spawnCount)
                {
                    var child = instance_create(x + spawnShiftX, y + spawnShiftY, spawnObj);
                    
                    with (child)
                    {
                        if (category == CAT_CREATURE)
                            hurtTimer = 32;
                        
                        image_index = other.spawnImage;
                        seed = other.seed;
                        
                        if (script_exists(other.spawnScript))
                            script_execute(other.spawnScript, other.spawnVar);
                    }
                }
            }
            
            if (explosive)
            {
                with (o41_Game)
                    scrSfx(soundExplosionBig, 75);
                
                for (var i = -32; i <= 32; i += 16)
                {
                    for (var j = -32; j <= 32; j += 16)
                        var explode = instance_create(x + i, y + j, o41_Explosion);
                }
            }
            
            if (nuclear)
            {
                with (o41_Game)
                {
                    scrSfx(soundExplosionNuclear, 76);
                    nuclearBlast = 160;
                }
            }
            
            if (!noShards && !explosive)
            {
                if (scr41_OnScreen(id))
                {
                    if (category == CAT_CREATURE)
                    {
                        with (o41_Game)
                            scrSfx(soundEnemyDamage, 45);
                    }
                    else
                    {
                        with (o41_Game)
                            scrSfx(soundObjectBreak[scrChoose(0, 1, 2)], 45);
                    }
                }
                
                scr41_ObjectExplode(id);
            }
            
            if (stayDead)
                scr41_ObjectRemove(id);
            
            instance_destroy();
            exit;
        }
    }
}

if (y >= (room_height + 32))
{
    if (stayDead)
        scr41_ObjectRemove(id);
    
    instance_destroy();
    exit;
}
