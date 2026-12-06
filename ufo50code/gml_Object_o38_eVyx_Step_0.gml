event_inherited();

if (!active)
    exit;

if (stateDeath == 0)
{
    image_index %= 2;
    
    if (life <= 42)
    {
        with (o38_Mas)
            scrSfx(soundVyxDie, 60);
        
        life = -1;
        canDamage = false;
        image_index = 2;
        image_speed = 0;
        stateDeath++;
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

if (place_meeting(x + hdir, y, oBlockPar))
    hdir *= -1;

xx += (hdir * 0.15);
x = round(xx);
sine += 1;

if (sine > 360)
    sine -= 360;

ysp += (sin(degtorad(sine)) * 0.001);
scrMovY(ysp);

if (tt++ == 6)
{
    tt = 0;
    
    if (verify(oPlayer))
    {
        for (var i = 0; i < 6; i++)
        {
            var _dir = round(point_direction(x + px[i], y + py[i], oPlayer.x, oPlayer.y) / 22.5);
            _dir += scrChoose(-1, 0, 0, 0, 1);
            
            while (_dir < 0)
                _dir += 16;
            
            _dir = _dir % 16;
            pimg[i] = _dir;
            prot[i] = floor(_dir * 0.25) * 90;
            pdir[i] = _dir * 22.5;
        }
    }
}

if (state == 0)
{
    if (t++ == 120)
    {
        t = 0;
        
        if (verify(oPlayer))
        {
            if (point_distance(x, y, oPlayer.x, oPlayer.y) < 128)
            {
                shotmax = scrChoose(4, 6, 6);
                pnumprev = -1;
                t = 20;
                state = 1;
            }
        }
    }
}
else if (state == 1)
{
    if (t-- == 0)
    {
        with (o38_Mas)
            scrSfx(soundVyxShoot, 50);
        
        t = scrChoose(5, 10, 20);
        step++;
        var pnum = scrIRandomRange(0, 5);
        
        while (pnum == pnumprev)
            pnum = scrIRandomRange(0, 5);
        
        pnumprev = pnum;
        var bx = x + px[pnum] + lengthdir_x(4, pdir[pnum]);
        var by = y + py[pnum] + lengthdir_y(4, pdir[pnum]);
        var bul = instance_create(bx, by, o38_Bullet01);
        bul.direction = pdir[pnum];
        bul.speed = 0.5;
        bul.t = -180;
        bul.sprite_index = s38_Bullet08;
        bul.image_speed = 1/3;
        var fx = scrFX(s38_WhiteBall, 0.5, bx, by);
        fx.depth = -10;
        
        if (step >= shotmax)
        {
            t = 0;
            step = 0;
            state = 0;
        }
    }
}
