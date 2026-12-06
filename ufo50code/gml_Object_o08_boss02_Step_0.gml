if (state == 0)
{
    if (tWarp > 1)
    {
        tWarp *= 0.9;
    }
    else
    {
        scrBGM(bgm08_boss);
        arm[0] = instance_create(-32, 64, o08_boss02b);
        arm[0].z = 40;
        arm[0].side = -1;
        arm[1] = instance_create(224, 64, o08_boss02b);
        arm[1].z = 40;
        arm[1].side = 1;
        
        with (arm[0])
            scr08_perspective();
        
        with (arm[1])
            scr08_perspective();
        
        z = 60;
        state = 10;
    }
}
else if (state == 10)
{
    if (!move)
    {
        if (t++ == 90)
        {
            t = 0;
            move = true;
        }
    }
    else
    {
        x += lengthdir_x(spd, dir);
        y += lengthdir_y(spd, dir);
        
        if (dir == 0)
        {
            if (x >= 160)
            {
                x = 160;
                
                if (y == 32)
                    dir = scrChoose(180, 270);
                else
                    dir = scrChoose(90, 180);
                
                move = false;
            }
        }
        else if (dir == 90)
        {
            if (y <= 32)
            {
                y = 32;
                
                if (x == 32)
                    dir = scrChoose(0, 270);
                else
                    dir = scrChoose(180, 270);
                
                move = false;
            }
        }
        else if (dir == 180)
        {
            if (x <= 32)
            {
                x = 32;
                
                if (y == 32)
                    dir = scrChoose(0, 270);
                else
                    dir = scrChoose(0, 90);
                
                move = false;
            }
        }
        else if (y >= 96)
        {
            y = 96;
            
            if (x == 32)
                dir = scrChoose(0, 90);
            else
                dir = scrChoose(90, 180);
            
            move = false;
        }
    }
    
    if (tShoot++ == 240)
    {
        tShoot = scrChoose(0, 15, 30, 90);
        
        if (verify(oPlayer))
            scr08_enemyShoot(0, x, y + 48, z, oPlayer.x, oPlayer.y, xP, yP + 16);
    }
    
    if (instance_exists(arm[0]) && instance_exists(arm[1]))
    {
        if ((arm[0].x + 16) >= (arm[1].x - 16))
        {
            with (o08_boss02b)
            {
                xsp = 4 * side;
                ysp = 0;
                yDly = 60;
            }
        }
    }
}

if (iimg == 0)
{
    if (image_index >= 2)
        image_index = 0;
    
    if (life <= 50)
    {
        iimg = 2;
        image_index += 2;
        
        if (image_index >= 4)
            image_index = 2;
    }
}
else if (image_index >= 4)
{
    image_index = 2;
}

scr08_perspective();
