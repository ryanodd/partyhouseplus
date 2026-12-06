if (state == 0)
{
    if (verify(oPlayer))
    {
        if (oPlayer.bubbled)
        {
            tShot = 0;
            tGulp = 0;
        }
    }
    
    if (tImg++ >= 20)
    {
        tImg = 0;
        
        if (image_index == 0)
            image_index = 1;
        else
            image_index = 0;
    }
    
    if (verify(oPlayer))
    {
        if (face == -1)
        {
            if (oPlayer.x > x)
            {
                if (tTurn++ >= 30)
                {
                    tTurn = 0;
                    face = 1;
                }
            }
            else
            {
                tTurn = 0;
            }
        }
        else if (oPlayer.x < x)
        {
            if (tTurn++ >= 30)
            {
                tTurn = 0;
                face = -1;
            }
        }
        else
        {
            tTurn = 0;
        }
    }
    
    if (tGulp++ >= 240)
    {
        tGulp = 0;
        image_index = 2;
        state = 1;
    }
}
else if (state == 1)
{
    if (tGulp++ >= 12)
    {
        tGulp = 0;
        
        if ((step % 2) == 0)
        {
            with (o03_Mas)
                scrSfx(soundQueenGulp, 60);
            
            image_index = 3;
            var fdir = (90 - (25 * face)) + scrIRandomRange(-15, 15);
            var furball;
            
            if (scrIRandomRange(0, rnd) == 0)
            {
                furball = instance_create(x + (8 * face), y - 8, o03_eFurballB);
                rnd = 8;
            }
            else
            {
                furball = instance_create(x + (8 * face), y - 8, o03_eFurballA);
                
                if (rnd > 0)
                    rnd--;
            }
            
            furball.xsp = lengthdir_x(2, fdir);
            furball.ysp = lengthdir_y(2, fdir);
        }
        else
        {
            image_index = 2;
        }
        
        step++;
        
        if ((step == 6 && scrIRandomRange(0, 2) == 0) || (step == 8 && scrIRandomRange(0, 1) == 0) || step >= 10)
        {
            image_index = 0;
            step = 0;
            state = 0;
        }
    }
}
else if (state == 10)
{
    tShot = 0;
    yy += 0.5;
    
    if (tDamage++ >= 30)
    {
        if (life > 0)
        {
            tDamage = 0;
            image_index = 0;
            state = 0;
        }
        else
        {
            with (o03_Mas)
                ufoFuelUse = false;
            
            with (o03_Ufo)
                fuelUse = false;
            
            var _levelEnd = instance_create(x, y, o03_LevelEnd);
            _levelEnd.tDelay = 180;
            
            with (myUfo)
                instance_destroy();
            
            instance_destroy();
            exit;
        }
    }
}

if (tShot++ >= 180)
{
    with (o03_Mas)
        scrSfx(soundQueenShot, 58);
    
    tShot = scrChoose(0, 0, 0, 30, 30, 120);
    tTurn = 0;
    scrFX(s03_Circle, 0.5, (x + (20 * face)) - 8, (y + 26) - 8);
    
    for (var i = -1; i < 2; i++)
    {
        var b = instance_create(x + (20 * face), y + 26, o03_eBullet6);
        b.direction = (90 - (90 * face)) + (30 * i);
        b.speed = 0.75;
    }
}

if (t++ >= 10)
{
    t = 0;
    var adir = point_direction(x, (y - ysin) + 8, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108);
    
    if (verify(oPlayer))
    {
        if (!oPlayer.bubbled)
            adir = point_direction(x, (y - ysin) + 8, oPlayer.x, oPlayer.y);
    }
    
    var adif = angle_difference(dir, adir);
    
    if (abs(adif) > 20)
        dir = scrWrap(dir - (sign(adif) * 20), 360);
}

if (state < 10)
{
    xx += lengthdir_x(0.25, dir);
    yy += lengthdir_y(0.25, dir);
    sine = scrWrap(sine + 2.5, 360);
    ysin += (dsin(sine) * 0.2);
}

x = round(xx);
y = floor(yy + ysin);

if (verify(myUfo))
{
    myUfo.x = x;
    myUfo.y = y + 24;
    myUfo.face = face;
}
