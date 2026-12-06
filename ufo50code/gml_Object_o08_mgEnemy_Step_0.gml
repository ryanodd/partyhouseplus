if (o08_mg_Mas.state == o08_mg_Mas.MGSTATE_GAME_OVER)
{
    speed = 0;
    exit;
}

if (!verify(o08_mgPlayer) && !verify(o08_mgScene))
{
    speed = 0;
    exit;
}

if (animated)
{
    if (animTimer > 0)
    {
        animTimer -= 1;
    }
    else
    {
        if (!animToggle)
            image_index += 1;
        else
            image_index -= 1;
        
        animToggle = !animToggle;
        animTimer = animTimerMax;
    }
}

if (disappearTimer > 0)
    disappearTimer -= 1;
else if (disappearTimer == 0)
    visible = false;

if (dying)
{
    if (hp > 0)
        event_user(0);
}

if (blinkPauseTimer > 0)
{
    blinkPauseTimer -= 1;
}
else if (vspeedNext != 0)
{
    blinkToggle = false;
    alarm[0] = -1;
    vspeed = vspeedNext;
}

var player = instance_nearest(x, y, o08_mgPlayer);

if (moveType == MOVE_STATIC)
{
    speed = 0;
}
else if (moveType == MOVE_BULLET)
{
}
else if (moveType == MOVE_BOUNCE)
{
}
else if (moveType == MOVE_4WAY)
{
    if (state == 0)
    {
        if (moveTimer > 0)
        {
            moveTimer -= 1;
        }
        else
        {
            var n = rand(1, 4);
            
            if (seekPlayer)
            {
                if (rand(1, 2) == 1)
                {
                    if (player.y < y)
                        n = 1;
                    else if (player.y > y)
                        n = 2;
                    else if (player.x < x)
                        n = 3;
                    else
                        n = 4;
                }
                else if (player.x < x)
                {
                    n = 3;
                }
                else if (player.x > x)
                {
                    n = 4;
                }
                else if (player.y < y)
                {
                    n = 1;
                }
                else
                {
                    n = 2;
                }
            }
            
            if (n == 1)
            {
                if (!instance_place(x, y - 4, o08_mgEnemy))
                    y -= 4;
            }
            else if (n == 2)
            {
                if (!instance_place(x, y + 4, o08_mgEnemy))
                    y += 4;
            }
            else if (n == 3)
            {
                if (!instance_place(x - 4, y, o08_mgEnemy))
                    x -= 4;
            }
            else if (n == 4)
            {
                if (!instance_place(x + 4, y, o08_mgEnemy))
                    x += 4;
            }
            
            moveTimer = moveSpeed;
        }
    }
}
else if (moveType == MOVE_WEED)
{
    if (moveTimer > 0)
    {
        moveTimer -= 1;
    }
    else
    {
        obj = instance_create(x, y, o08_mgEnemy);
        obj.image_index = 6;
        var n = rand(1, 3);
        
        while (moveTimer == 0)
        {
            if (n == 1 && y > o08_mg_Mas.uly)
            {
                y -= 4;
                moveTimer = moveSpeed;
            }
            else if (n == 2 && y < o08_mg_Mas.dly)
            {
                y += 4;
                moveTimer = moveSpeed;
            }
            else if (n == 3)
            {
                x -= 4;
                moveTimer = moveSpeed;
            }
            
            n++;
            
            if (n > 3)
                n = 1;
        }
    }
}
else if (moveType == MOVE_BAT)
{
    if (state == 0)
    {
        if (x <= o08_mg_Mas.playX)
        {
            x = o08_mg_Mas.playX;
            
            if (hspeed < 0)
                hspeed = -hspeed;
        }
        else if ((x + sprite_width) >= (o08_mg_Mas.playX + o08_mg_Mas.width))
        {
            x = (o08_mg_Mas.playX + o08_mg_Mas.width) - sprite_width;
            
            if (hspeed > 0)
                hspeed = -hspeed;
        }
        else if (rand(1, 30) == 1)
        {
            hspeed = -hspeed;
        }
    }
}
else if (moveType == MOVE_FISH)
{
    if (state == 0)
    {
        if (sprite_index == s08_mg4x4)
        {
            if (dir == DIR_LEFT)
                hspeed = -0.5;
            else
                hspeed = 0.5;
        }
        else if (moveTimer > 0)
        {
            moveTimer -= 1;
        }
        else
        {
            if (dir == DIR_LEFT)
                hspeed = -1;
            else
                hspeed = 1;
            
            state = 1;
        }
    }
    else if (state == 1)
    {
        hspeed = approach(hspeed, 0, 0.05);
        
        if (hspeed == 0)
        {
            state = 0;
            moveTimer = rand(20, 60);
        }
    }
}
else if (moveType == MOVE_CHASE)
{
    if (verify(chaseTarget))
    {
        direction = point_direction(x + 2, y + 2, chaseTarget.x, chaseTarget.y);
        speed = walkSpeed;
    }
}
else if (state == 0)
{
    if (moveTimer > 0)
    {
        moveTimer -= 1;
    }
    else
    {
        var n = rand(1, 4);
        
        if (n == 1)
            vspeed = -1;
        else if (n == 2)
            vspeed = 1;
        else if (n == 3)
            hspeed = -1;
        else if (n == 4)
            hspeed = 1;
        
        state = 1;
        moveTimer = rand(1, 3) * 4;
    }
}
else if (state == 1)
{
    if (moveTimer > 0)
    {
        moveTimer -= 1;
    }
    else
    {
        speed = 0;
        state = 0;
        movetimer = 30;
    }
}

if (shootType != SHOOT_NONE)
{
    if (shootTimer > 0)
    {
        shootTimer -= 1;
    }
    else
    {
        event_user(9);
        shootTimer = shootTimerMax;
    }
}

if (moveType == MOVE_BULLET)
{
    if (hspeed < 0 && x <= (o08_mg_Mas.playX - sprite_width))
        instance_destroy();
    else if (hspeed > 0 && x > (o08_mg_Mas.playX + o08_mg_Mas.width))
        instance_destroy();
    
    if (vspeed < 0 && y <= (o08_mg_Mas.playY - sprite_height))
        instance_destroy();
    else if (vspeed > 0 && y > (o08_mg_Mas.playY + o08_mg_Mas.height))
        instance_destroy();
}
else if (moveType == MOVE_BOUNCE)
{
    if (x < o08_mg_Mas.playX)
    {
        x = o08_mg_Mas.playX;
        
        if (hspeed < 0)
            hspeed = -hspeed;
    }
    else if ((x + sprite_width) > (o08_mg_Mas.playX + o08_mg_Mas.width))
    {
        x = (o08_mg_Mas.playX + o08_mg_Mas.width) - sprite_width;
        
        if (hspeed > 0)
            hspeed = -hspeed;
    }
    
    if (y < o08_mg_Mas.playY)
    {
        y = o08_mg_Mas.playY;
        
        if (vspeed < 0)
            vspeed = -vspeed;
    }
    else if ((y + sprite_height) > (o08_mg_Mas.playY + o08_mg_Mas.height))
    {
        y = (o08_mg_Mas.playY + o08_mg_Mas.height) - sprite_width;
        
        if (vspeed > 0)
            vspeed = -vspeed;
    }
}
else if (moveType == MOVE_FISH)
{
    if (x <= o08_mg_Mas.playX)
    {
        x = o08_mg_Mas.playX;
        
        if (hspeed < 0)
        {
            hspeed = -hspeed;
            dir = DIR_RIGHT;
        }
    }
    else if ((x + sprite_width) >= (o08_mg_Mas.playX + o08_mg_Mas.width))
    {
        x = (o08_mg_Mas.playX + o08_mg_Mas.width) - sprite_width;
        
        if (hspeed > 0)
        {
            hspeed = -hspeed;
            dir = DIR_LEFT;
        }
    }
    
    if (y <= o08_mg_Mas.playY)
    {
        instance_destroy();
    }
    else if ((y + sprite_height) >= (o08_mg_Mas.playY + o08_mg_Mas.height))
    {
        y = (o08_mg_Mas.playY + o08_mg_Mas.height) - sprite_height;
        
        if (vspeed > 0)
            vspeed = 0;
    }
}
else
{
    if (x <= o08_mg_Mas.playX)
    {
        x = o08_mg_Mas.playX;
        
        if (hspeed < 0)
            hspeed = 0;
    }
    else if ((x + sprite_width) >= (o08_mg_Mas.playX + o08_mg_Mas.width))
    {
        x = (o08_mg_Mas.playX + o08_mg_Mas.width) - sprite_width;
        
        if (hspeed > 0)
            hspeed = 0;
    }
    
    if (y <= o08_mg_Mas.playY)
    {
        y = o08_mg_Mas.playY;
        
        if (vspeed < 0)
            vspeed = 0;
    }
    else if ((y + sprite_height) >= (o08_mg_Mas.playY + o08_mg_Mas.height))
    {
        y = (o08_mg_Mas.playY + o08_mg_Mas.height) - sprite_height;
        
        if (vspeed > 0)
            vspeed = 0;
    }
}
