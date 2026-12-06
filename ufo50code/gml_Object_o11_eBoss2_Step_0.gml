if (!active)
    exit;

if (state == 0)
{
    t++;
    
    if (t == 30)
        scrSfx(sfx_spawn00, 40);
    
    if (t >= 90)
    {
        t = 0;
        invincible = 2;
        state = 10;
    }
}

if (state == 10)
{
    if ((face == -1 && x <= (camera_get_view_x(view_get_camera(0)) + 80)) || (face == 1 && x >= ((camera_get_view_x(view_get_camera(0)) + 384) - 80)))
        face *= -1;
    
    xx += (face * spd);
    
    if (face == 1)
        x = ceil(xx);
    else
        x = floor(xx);
    
    sine += sineSpd;
    sine = scrWrap(sine, 360);
    ysin += (dsin(sine) * (2 + (spd * 0.2)));
    y = floor(yy + ysin);
}

if (dHit)
{
    dHit = false;
    life--;
    image_index = 0;
    image_speed = 0;
    spd *= 1.2;
    dangerous = false;
    invincible = 3;
    state = 50;
}

if (state == 50)
{
    if ((tDamage % 3) == 0)
        xShake = scrChoose(-2, -1, -1, 0, 0, 0, 1, 1, 2);
    
    if (life > 0)
    {
        if (tDamage++ >= 75)
        {
            mute(sfx_damage00);
            scrSfx(sfx_magic04, 40);
            
            for (var i = -1; i < 2; i += 2)
            {
                var e = instance_create(x, y, o11_eBoss2);
                e.face = i;
                e.sine = sine;
                e.ysin = ysin;
                e.active = true;
                e.life = life;
                e.spd = spd + 0.2;
                e.yy = yy;
                e.sineSpd = sineSpd + ((i + 2) * 0.5);
                e.state = 10;
                e.invincible = 2;
                
                if (life == 2)
                {
                    e.sprite_index = s11_eBoss2b;
                    e.ybOff = -12;
                }
                else
                {
                    e.sprite_index = s11_eBoss2c;
                    e.ybOff = -8;
                }
            }
            
            instance_destroy();
        }
    }
    else if (tDamage++ >= 150)
    {
        scrSfx(sfx_explosion06, 80);
        scrFX(s11_FxExpl, 0.5, x, y - 8);
        
        if (instance_number(o11_eBoss2) <= 1)
        {
            if (instance_exists(o11_Mas))
            {
                o11_Mas.endType = 1;
                o11_Mas.t = 0;
                o11_Mas.state = 150;
            }
        }
        
        instance_destroy();
    }
}
