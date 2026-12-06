event_inherited();

if (tInvisible)
    tInvisible--;

if (drawTrail)
{
    for (var i = 10; i > 0; i--)
    {
        xTrail[i] = xTrail[i - 1];
        yTrail[i] = yTrail[i - 1];
        iTrail[i] = iTrail[i - 1];
    }
    
    xTrail[0] = x;
    yTrail[0] = y;
    iTrail[0] = imageAngle;
}

if (!isDrone && deltaX == 0 && deltaY == 0)
    returning = true;

if (isDrone && !returning && deltaX == 0 && deltaY == 0)
{
    if (explodeTimer == 0)
    {
        scrSfx(o43_Game.soundExplosionWarn, 70);
        image_speed = 1/3;
    }
    
    explodeTimer++;
    
    if (explodeTimer >= 50)
    {
        scrSfx(o43_Game.soundExplosion, 75);
        var ex = instance_create(x, y, o43_SpecialExplosion);
        var rad = 32;
        var diag = rad / sqrt(2);
        instance_create(x + diag, y - diag, o43_SpecialExplosion);
        instance_create(x, y - rad, o43_SpecialExplosion);
        instance_create(x - diag, y - diag, o43_SpecialExplosion);
        instance_create(x - rad, y, o43_SpecialExplosion);
        instance_create(x - diag, y + diag, o43_SpecialExplosion);
        instance_create(x, y + rad, o43_SpecialExplosion);
        instance_create(x + diag, y + diag, o43_SpecialExplosion);
        instance_create(x + rad, y, o43_SpecialExplosion);
        tInvisible = 15;
        drawShadow = false;
        drawTrail = true;
        
        for (var i = 0; i <= 10; i++)
        {
            xTrail[i] = x;
            yTrail[i] = y;
            iTrail[i] = imageAngle;
        }
        
        returning = true;
        sprite_index = s43_SpecialDronePropellor;
        image_speed = 0.3;
    }
}

if (returning)
{
    thrower = home.id;
    var dir = scrJTopDown_AimAt(id, home.x, home.y, 2);
    
    if (y == 71)
    {
        if (dir == 4.5 || dir == 4)
            dir = 5;
        
        if (dir == 1.5 || dir == 2)
            dir = 1;
    }
    
    var spd = point_distance(0, 0, deltaX, deltaY);
    spd += 0.2;
    scrJTopDown_Accelerate(id, dir, spd, true, 7);
    
    if (!verify(home))
    {
        instance_create(x, y, o43_Beanbag);
        instance_destroy();
    }
    else if (scr43_HandsFull(home) || home.knockDownTimer)
    {
        instance_create(x, y, o43_Beanbag);
        instance_destroy();
    }
    else if (instance_place(x, y, home))
    {
        home.hasBeanbag++;
        instance_destroy();
    }
}
