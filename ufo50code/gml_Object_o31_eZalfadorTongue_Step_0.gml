if (!init)
{
    for (var i = 0; i < 8; i++)
    {
        tail[i] = instance_create(x, y, o31_eZalfadorTongue);
        tail[i].state = 50;
        tail[i].init = true;
        tail[i].invincible = 2;
        tail[i].image_index = 2;
        tail[i].depth = (depth + 20) - (i * 2);
    }
    
    init = true;
}

if (state == 0)
{
    tImg = ++tImg % 6;
    
    if (tImg == 0)
        image_index = ++image_index % 2;
    
    t = ++t % 4;
    
    if (t == 0)
    {
        var p = scr31_pFind(x, y, 0);
        
        if (p != -1)
        {
            var ddir = point_direction(x, y, p.x, p.y - 8);
            var ddif = angle_difference(dir, ddir);
            
            if (abs(ddif) > 15)
                dir -= (sign(ddif) * 15);
            
            dir = scrWrap(dir, 360);
            
            if (lengthdir_x(1, dir) < 0)
                face = -1;
            else
                face = 1;
        }
        
        if (invincible != 0)
        {
            if (step++ >= 5)
                invincible = 0;
        }
    }
    
    xt[siz] = x;
    yt[siz] = y;
    siz++;
    xx += lengthdir_x(0.75, dir);
    yy += lengthdir_y(0.75, dir);
    xx = clamp(xx, camera_get_view_x(view_get_camera(0)) + 48, (camera_get_view_x(view_get_camera(0)) + 384) - 48);
    y = min(y, camera_get_view_y(view_get_camera(0)) + 208);
    
    if (life < lifep)
    {
        siz = floor(siz * 0.8);
        lifep = life;
        xx = xt[siz];
        yy = yt[siz];
    }
    
    if (life <= 88)
    {
        with (o31_Mas)
            scrSfx(soundZalfadorTongueDie, 50);
        
        state = 1;
    }
}
else if (state == 1)
{
    if (siz > 5)
    {
        siz = floor(siz * 0.8);
        xx = xt[siz];
        yy = yt[siz];
    }
    else
    {
        with (dad)
        {
            state = 24;
            t = 0;
            image_index = 1;
        }
        
        with (o31_eZalfadorTongue)
        {
            state = 99;
            instance_destroy();
        }
    }
}

if (state < 10)
{
    x = round(xx);
    y = round(yy);
    
    for (var i = 0; i < 8; i++)
    {
        var ssiz = floor(((siz - 1) / 8) * i);
        tail[i].x = lerp(xt[ssiz], xr, 0.8 - (i * 0.1));
        tail[i].y = lerp(yt[ssiz], yr, 0.8 - (i * 0.1));
    }
}
