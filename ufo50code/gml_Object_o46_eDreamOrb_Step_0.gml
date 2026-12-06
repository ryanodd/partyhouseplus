if (tPhotoDamage > 0)
    tPhotoDamage--;

if (state == 0)
{
    if (photoed)
        photoed = false;
    
    if (x > 320)
    {
        x -= 0.5;
    }
    else
    {
        x = 320;
        state = 10;
    }
}

sine++;

if (sine >= 360)
    sine -= 360;

ysin = dsin(sine) * 32;
y = round(yy + ysin);

if (state <= 10)
{
    rot += 3;
    
    if (rot >= 360)
        rot -= 360;
    
    for (var i = 0; i < 8; i++)
    {
        if (instance_exists(snake[i]))
        {
            snake[i].x = round(x + lengthdir_x(24, rot - (45 * i)));
            snake[i].y = round(y + lengthdir_y(24, rot - (45 * i)));
            snake[i].dir = (rot + 90) - (45 * i);
            
            while (snake[i].dir < 0)
                snake[i].dir += 360;
        }
    }
    
    if (instance_exists(snake[0]))
    {
        with (snake[0])
        {
            for (var i = stretch; i > 0; i--)
            {
                xBody[i] = xBody[i - 1];
                yBody[i] = yBody[i - 1];
            }
            
            xBody[0] = x;
            yBody[0] = y - other.ysin;
        }
    }
}

if (state == 10)
{
    if (t++ >= 300)
    {
        t = 0;
        
        for (var i = 2; i < 8; i += 2)
        {
            if (instance_exists(snake[i]))
                snake[i].state = 10;
        }
    }
    
    if (photoed)
    {
        if (instance_exists(snake[0]))
        {
            with (snake[0])
            {
                for (var i = 0; i <= stretch; i++)
                    yBody[i] += other.ysin;
                
                xx = x;
                yy = y;
                tShot = 0;
                state = 20;
            }
        }
        
        rot = 270;
        t = 0;
        state = 20;
    }
}
else if (state == 20)
{
    if (t++ >= 300)
    {
        t = 0;
        
        if (instance_exists(snake[0]))
            snake[0].state = 21;
        
        state = 21;
    }
}
else if (state == 21)
{
    if (instance_exists(snake[0]))
    {
        if (point_distance(x, y + 24, snake[0].x, snake[0].y) < 24)
        {
            t = 0;
            snake[0].state = 0;
            
            for (var i = 0; i < 8; i++)
            {
                if (instance_exists(snake[i]))
                {
                    xPrev[i] = snake[i].x;
                    yPrev[i] = snake[i].y;
                    dirPrev[i] = snake[i].dir;
                }
            }
            
            state = 22;
        }
    }
}
else if (state == 22)
{
    rot += 3;
    
    if (rot >= 360)
        rot -= 360;
    
    for (var i = 0; i < 8; i++)
    {
        if (instance_exists(snake[i]))
        {
            xPrev[i] += lengthdir_x(1.5, dirPrev[i]);
            yPrev[i] += lengthdir_x(1.5, dirPrev[i]);
            var xAim = x + lengthdir_x(24, rot - (45 * i));
            var yAim = y + lengthdir_y(24, rot - (45 * i));
            snake[i].x = lerp(xPrev[i], xAim, t / 40);
            snake[i].y = lerp(yPrev[i], yAim, t / 40);
            snake[i].dir = (rot + 90) - (45 * i);
            
            while (snake[i].dir < 0)
                snake[i].dir += 360;
        }
    }
    
    if (t++ >= 40)
    {
        t = 0;
        
        if (instance_exists(snake[0]))
        {
            with (snake[0])
            {
                for (var i = stretch; i >= 0; i--)
                {
                    xBody[i] = round(other.x + lengthdir_x(24, other.rot - (2 * i)));
                    yBody[i] = round(other.y + lengthdir_y(24, other.rot - (2 * i)));
                    yBody[i] -= other.ysin;
                }
                
                state = 10;
            }
        }
        
        photoed = false;
        tDraw = 90;
        state = 10;
    }
}

if (stateShot == 0)
{
    if (tShot++ >= 600)
    {
        tShot = 0;
        sDir = choose(-1, 1);
        stateShot = 1;
    }
}
else if (stateShot == 1)
{
    if (tShot++ >= 5)
    {
        if (stepShot == 0 && verify(o46_Mas))
            scrSfx(o46_Mas.soundDinolordShotB, 45);
        
        tShot = 0;
        var bullet = instance_create(x, y, o46_eBullet1b);
        bullet.direction = (180 + (33.75 * sDir)) - (7.5 * stepShot * sDir);
        bullet.speed = -2;
        bullet.sprite_index = s46_eBullet5;
        bullet.image_index = 4;
        
        if (stepShot++ >= 7)
        {
            stepShot = 0;
            tShot = choose(0, 60, 120);
            stateShot = 0;
        }
    }
}

if (state >= 10)
{
    if (tToast++ >= 120)
    {
        tToast = 0;
        
        if (irandom_range(0, 1) == 0)
        {
            var toast = instance_create((irandom_range(2, 17) * 16) + 8, 184, o46_Toast);
            toast.rot = 270;
            toast.state = 10;
            toast.sprite_index = s46_CloudDust;
            toast.image_speed = 0.25;
        }
        else
        {
            var toast = instance_create((irandom_range(2, 17) * 16) + 8, 24, o46_Toast);
            toast.rot = 90;
            toast.state = 20;
            toast.sprite_index = s46_CloudDust;
            toast.image_speed = 0.25;
        }
    }
}

if (state >= 10)
{
    if (bonusTimer > 0)
        bonusTimer--;
}

if (tDraw > 0)
    tDraw--;
