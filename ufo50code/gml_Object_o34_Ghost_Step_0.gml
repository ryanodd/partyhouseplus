scrGetInput(num);

if (!instance_exists(o34_Mas))
    exit;

tflick++;

if (state == 0)
{
    if (o34_Mas.scroll == 1)
    {
        if (global.halfTime == 0)
            x++;
    }
    
    if (y < (camera_get_view_y(view_get_camera(0)) + 60))
        y += 1;
    else
        state = 1;
}
else if (state == 1)
{
    if (o34_Mas.scroll == 1)
    {
        if (holdLeft == false)
        {
            if (global.halfTime == 0)
                x++;
        }
    }
    
    if (holdLeft)
    {
        if ((xSpeed - 0.05) > -1)
            xSpeed -= 0.05;
        
        face = -1;
    }
    else if (holdRight)
    {
        if ((xSpeed + 0.05) < 1)
            xSpeed += 0.05;
        
        face = 1;
    }
    else if (abs(xSpeed) > 0.1)
    {
        xSpeed *= 0.95;
    }
    else
    {
        xSpeed = 0;
    }
    
    if (holdUp)
    {
        if ((ySpeed - 0.05) > -1)
            ySpeed -= 0.05;
    }
    else if (holdDown)
    {
        if ((ySpeed + 0.05) < 1)
            ySpeed += 0.05;
    }
    else if (abs(ySpeed) > 0.1)
    {
        ySpeed *= 0.95;
    }
    else
    {
        ySpeed = 0;
    }
    
    x += xSpeed;
    y += ySpeed;
    
    if (tShot > 0)
    {
        tShot--;
    }
    else if (fire1)
    {
        if (instance_number(myWpn) == 0)
        {
            for (var i = -1; i < 2; i += 2)
            {
                scrSfx(sfx_shot03, 21);
                tShot = 15;
                var shuri = instance_create(x + (12 * face), y + 6 + (4 * i), myWpn);
                
                if (verify(shuri))
                {
                    if (face == -1)
                        shuri.direction = 180;
                    else
                        shuri.direction = 0;
                    
                    shuri.speed = 4;
                    shuri.face = face;
                    shuri.num = num;
                    shuri.dad = id;
                    
                    if (myWpn == o34_Shuriken)
                        shuri.sprite_index = s34_Gshot;
                    else
                        shuri.sprite_index = s34_Gshot2;
                }
            }
        }
    }
    
    if (x < (camera_get_view_x(view_get_camera(0)) + 8))
        x = camera_get_view_x(view_get_camera(0)) + 8;
    else if (x > ((camera_get_view_x(view_get_camera(0)) + 384) - 8))
        x = (camera_get_view_x(view_get_camera(0)) + 384) - 8;
    
    if (y < (camera_get_view_y(view_get_camera(0)) + 8))
        y = camera_get_view_y(view_get_camera(0)) + 8;
    else if (y > ((camera_get_view_y(view_get_camera(0)) + 216) - 16))
        y = (camera_get_view_y(view_get_camera(0)) + 216) - 16;
    
    t++;
    
    if (fire2pressed || t > 300)
    {
        scrSfx(sfx_revive00, 70);
        spawn = instance_create(x, y, o34_Player);
        spawn.num = num;
        spawn.face = face;
        
        if (num == 0)
        {
            spawn.spriteRun = s34_NinjaRun;
            spawn.spriteJump = s34_NinjaJump2;
            spawn.myWpn = o34_Shuriken;
        }
        else
        {
            spawn.spriteRun = s34_P2Run;
            spawn.spriteJump = s34_P2Jump2;
            spawn.myWpn = o34_Shuriken2;
        }
        
        spawn.sprite_index = spawn.spriteRun;
        spawn.image_index = 1;
        o34_Mas.p[num] = spawn;
        var fx = scrFX(sWCircle, 1, x, y);
        fx.depth = -100;
        instance_destroy();
    }
}
