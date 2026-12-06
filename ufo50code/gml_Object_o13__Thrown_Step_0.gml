if (shootSoundTrig)
{
    with (o13_Game)
        scrSfx(soundGatlingGunShot, 80);
    
    shootSoundTrig = false;
}

if (dropSoundTrig && y > dropSoundYRef)
{
    with (o13_Game)
        scrSfx(soundObjectDrop, 40);
    
    dropSoundTrig = false;
}

if (!verify(o13_Game))
    exit;

if (frozen)
    exit;

event_inherited();

if (harmlessTimer)
    harmlessTimer--;

var hitChar = instance_place(x, y, o13__Character);

if (verify(hitChar) && point_distance(0, 0, deltaX, deltaY) != 0 && !harmlessTimer && !alreadyCollided)
{
    if (thrower != hitChar.id && hitChar.hp > 0 && !hitChar.invincibleTimer)
    {
        bounceX = deltaX * -0.35;
        
        if (objHeavy)
            bounceX /= 2;
        
        if (point_distance(0, 0, deltaX, deltaY) >= 1.5)
        {
            with (hitChar)
            {
                scr13_TakeDamage(other.objLethal, -2 * other.bounceX, -1);
                
                if (!hasHat)
                {
                    with (o13_Game)
                        scrSfx(soundObjectLand, 50);
                }
            }
            
            alreadyCollided = true;
            
            if (objFragile)
                objHP = 0;
            
            var powX = true_round((x + 8 + hitChar.x) / 2);
            var powY = true_round((y + 8 + (hitChar.y - 8)) / 2);
            var fx = scrFX(s13_Pow, 0.5, powX, powY);
            
            with (fx)
            {
                image_index = 1;
                depth = 35;
            }
            
            with (hitChar)
                depth = 36;
            
            scr13_FreezeFrame(24, -4, false);
        }
    }
}

if (objFragile)
{
    if (touchRight && deltaX >= 4.5)
        objHP = 0;
    
    if (touchLeft && deltaX <= -4.5)
        objHP = 0;
}

if (objHP > 0 && deltaX == 0 && deltaY == 0 && onGround)
{
    with (o13__Collectable)
    {
        if (instance_place(x, y, other))
        {
            depth = 65;
            ignoreWalls = true;
            gravityOn = false;
        }
    }
    
    var overlapping = instance_place(x, y, o13__Character);
    
    if (objVolatile && !defused)
    {
        objHP = 0;
    }
    else if (objDelayedReversion && delayTimer)
    {
        delayTimer--;
    }
    else if (verify(overlapping))
    {
        depth = 60;
        isFlickering = false;
        
        if (overlapping.hp > 0)
        {
            if (overlapping.x < (x + 8))
                deltaX = 1;
            else
                deltaX = -1;
        }
    }
    else
    {
        var pickup = instance_create(x, y, objIndex);
        scr13_ObjectCopy(id, pickup);
        
        if (isFlickering)
        {
            pickup.x = scrQuantize(pickup.x, 4);
            pickup.aX = pickup.x;
        }
        
        if (isFlickering && !BOUNCEABLE)
        {
            with (o13_Game)
                scrSfx(soundObjectLand, 50);
        }
        
        instance_destroy();
        
        with (pickup)
        {
            if (!instance_place(x, y, o13__Collectable))
                scrJPlat_ObjectExitWall(id, false);
            
            scrJPlat_ObjectExitWall(id, true);
        }
        
        exit;
    }
}

if (objHP <= 0)
{
    scr13_DestroyObject();
    exit;
}

if (y >= (room_height - 56))
{
    onTracks = true;
    
    if (objFragile)
    {
        onTracks = true;
        scr13_DestroyObject();
    }
    else if (verify(o13_Game))
    {
        deltaX -= o13_Game.trainSpeed;
        deltaY = 0;
    }
}

if (onTracks && x <= (camera_get_view_x(view_get_camera(0)) - 80))
{
    instance_destroy();
    exit;
}
