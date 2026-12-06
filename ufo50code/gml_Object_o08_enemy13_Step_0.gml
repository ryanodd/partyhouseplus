if (state == 0)
{
    zsp -= 0.01;
    
    if (z < 30)
    {
        tFlick = 0;
        z += zsp;
    }
    else
    {
        xsp = -((x - xStop) / 60);
        ysp = -((y - yStop) / 60);
        tFlick = 0;
        state++;
    }
}
else if (state == 1)
{
    zsp -= 0.01;
    z += zsp;
    
    if (zsp <= 0)
        sprite_index = s08_enemy13;
    
    if (!(x == xStop && y == yStop))
    {
        var _t;
        
        if (t < 60)
            _t = t / 60;
        else
            _t = 1 - ((t - 60) / 60);
        
        x += lerp(0, xsp, _t);
        y += lerp(0, ysp, _t);
        
        if (t++ == 120)
        {
            t = 0;
            x = xStop;
            y = yStop;
        }
    }
    else if (z <= 24)
    {
        t = 0;
        z = 24;
        state = 10;
    }
}
else if (state == 10)
{
    if (t++ == 16)
    {
        t = 0;
        
        for (var i = -1; i < 2; i += 2)
            scr08_enemyShoot(1, x, y, z, x, y + (32 * i));
        
        state++;
    }
}
else if (state == 11)
{
    if (t++ == 80)
    {
        if (x < 96)
            xDir = -2;
        else
            xDir = 2;
        
        mSpeed = 0;
        sprite_index = s08_enemy13back;
        state++;
    }
}
else if (state == 12)
{
    x += xDir;
    
    if (mSpeed < 2)
        mSpeed += 0.05;
    
    z += mSpeed;
    x += (mSpeed * xDir);
    
    if (z > 96)
    {
        instance_destroy();
        exit;
    }
}

if (state != 10 && state != 11)
{
    if (tThrust++ == 10)
    {
        tThrust = 0;
        var tr = instance_create(x, y, o08_Thruster);
        tr.z = z - sign(zsp);
        
        with (tr)
            scr08_perspective();
    }
}
else
{
    tThrust = 0;
}

event_inherited();
