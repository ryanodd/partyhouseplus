event_inherited();

if (!active)
    exit;

if (stateDeath == 0)
{
    image_index %= 2;
    
    if (life <= 42)
    {
        with (o38_Mas)
            scrSfx(soundBattleshipDie, 60);
        
        life = -1;
        canDamage = false;
        image_index = 2;
        image_speed = 0;
        
        for (var i = 0; i < 3; i++)
        {
            with (orb[i])
                instance_destroy();
        }
        
        stateDeath = 1;
        exit;
    }
}
else if (stateDeath == 1)
{
    y += (1/3);
    
    if (tDeath++ >= 60)
    {
        life = 1;
        scrUFOeDamageB(99, 0);
    }
    
    exit;
}

if (t++ == 90)
{
    t = 0;
    dir = scrIRandomRange(0, 35) * 10;
    xAim = xstart + lengthdir_x(16, dir);
    yAim = ystart + lengthdir_y(16, dir);
}

if (xAim < x)
{
    if (xsp > -0.2)
        xsp -= acc;
}
else if (xsp < 0.2)
{
    xsp += acc;
}

if (yAim < y)
{
    if (ysp > -0.2)
        ysp -= acc;
}
else if (ysp < 0.2)
{
    ysp += acc;
}

scrMovX(xsp);
scrMovY(ysp);
rot -= 0.5;

if (rot < 0)
    rot += 360;
else if (rot > 359)
    rot -= 360;

for (var i = 0; i < 3; i++)
{
    if (verify(orb[i]))
    {
        orb[i].x = round(x + lengthdir_x(40, rot + (120 * i)));
        orb[i].y = round(y + lengthdir_y(40, rot + (120 * i)));
    }
}

if (state == 0)
{
    if (tt++ == 240)
    {
        tt = 0;
        
        if (verify(o38_Ufo))
        {
            if (point_distance(x, y, o38_Ufo.x, o38_Ufo.y) < 96)
                state = 1;
        }
    }
}
else if (state == 1)
{
    if (tt++ == 24)
    {
        with (o38_Mas)
            scrSfx(soundBattleshipShoot, 50);
        
        tt = 0;
        step++;
        scrFX(s38_WhiteBall, 0.5, x, y + 24);
        bul = instance_create(x, y + 24, o38_eMissile);
        bul.speed = 2;
        bul.direction = 270;
        bul.image_index = 0;
        
        if (step > 2)
        {
            step = 0;
            state = 0;
        }
    }
}
