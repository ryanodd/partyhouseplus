if (spooked)
{
    failSafeTimer++;
    
    if (failSafeTimer >= 600)
        spooked = false;
}
else
{
    failSafeTimer = 0;
}

if (frozen)
    exit;

event_inherited();

if (!onGround && !spooked && !onTracks)
    event_user(0);

if (spooked)
{
    scrJPlat_Accelerate(id, 0.5, 0, faceDirection, true);
    
    if (abs(deltaX) > 4)
        deltaX = 4 * faceDirection;
}

if (spooked)
{
    if (tSpookedSound != -1)
    {
        if (tSpookedSound++ >= 10)
        {
            with (o13_Game)
                scrSfx(soundCowSpooked, 80);
            
            tSpookedSound = -1;
        }
    }
    
    var obstacle = instance_place(x + (faceDirection * abs(deltaX)), y, o13__Destructible);
    
    with (obstacle)
        hp = 0;
    
    obstacle = instance_place(x + (faceDirection * abs(deltaX)), y, o13__Pickup);
    
    with (obstacle)
    {
        if (objVolatile && objHP > 0)
        {
            sprite_index = s13_Explosion;
            image_index = 0;
            scr13_FreezeFrame(24, -4, false);
            scr13_CameraGotoAction(x + 24, y + 16);
        }
        
        objHP = 0;
    }
}

if (spooked)
{
    var character = collision_rectangle(bbox_left - 1, bbox_top, bbox_right + 1, bbox_bottom, o13__Character, false, true);
    
    if (verify(character))
    {
        if (character.hp > 0)
        {
            with (o13_Game)
                scrSfx(soundCharacterDie, 80);
            
            with (character)
                scr13_TakeDamage(1, 3 * other.faceDirection, -5);
            
            var powX = true_round((x + 24 + (faceDirection * 24) + character.x) / 2);
            var powY = true_round((y + 16 + (character.bbox_top + 8)) / 2);
            var fx = scrFX(s13_Pow, 0.5, powX, powY);
            
            with (fx)
            {
                image_index = 1;
                depth = 35;
            }
        }
    }
}

if (spooked)
{
    var otherCow = collision_rectangle(bbox_left - 1, bbox_top, bbox_right + 1, bbox_bottom, o13_Cow, false, true);
    
    if (verify(otherCow))
    {
        if (!otherCow.spooked && !ignoreFloor)
        {
            with (otherCow)
                event_user(0);
        }
    }
}

distanceTraveled += abs(aX - oldX);
oldX = aX;

if (distanceTraveled >= 472 && onGround)
{
    distanceTraveled = 0;
    spooked = false;
    x = scrQuantize(x, 8);
    aX = x;
}

var _otherCow = collision_rectangle(bbox_left + faceDirection, bbox_top, bbox_right + faceDirection, bbox_bottom, o13_Cow, false, true);

if (verify(_otherCow))
{
    if (faceDirection != _otherCow.faceDirection)
    {
        ignoreWalls = true;
        ignoreFloor = true;
        deltaX = 0;
    }
}

if (y > (room_height - 72))
{
    onTracks = true;
    gravityOn = false;
    ignoreWalls = true;
    spooked = false;
    deltaY = 0;
    
    with (o13_Game)
        other.deltaX = -trainSpeed;
}

if (x < -16)
    instance_destroy();
