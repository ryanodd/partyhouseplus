if (o08_mg_Mas.state == o08_mg_Mas.MGSTATE_GAME_OVER)
{
    speed = 0;
    exit;
}

if (pauseInput > 0)
{
    pauseInput -= 1;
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

scrGetInput(1);

if (moveType == MOVE_STATIC)
{
    speed = 0;
}
else if (moveType == MOVE_4WAY)
{
    var xo = x;
    var yo = y;
    
    if (pressUp)
    {
        y -= 4;
        dir = DIR_UP;
    }
    else if (pressDown)
    {
        y += 4;
        dir = DIR_DOWN;
    }
    
    if (pressLeft)
    {
        x -= 4;
        dir = DIR_LEFT;
    }
    else if (pressRight)
    {
        x += 4;
        dir = DIR_RIGHT;
    }
    
    enemy = instance_place(x, y, o08_mgEnemy);
    
    if (verify(enemy))
    {
        if (enemy.isWall)
        {
            x = xo;
            y = yo;
        }
    }
}
else if (moveType == MOVE_4WAY_AUTO)
{
    var xo = x;
    var yo = y;
    
    if (moveTimer > 0)
    {
        moveTimer -= 1;
    }
    else
    {
        if (dir == DIR_UP)
            y -= 4;
        else if (dir == DIR_DOWN)
            y += 4;
        else if (dir == DIR_LEFT)
            x -= 4;
        else if (dir == DIR_RIGHT)
            x += 4;
        
        moveTimer = moveTimerMax;
    }
    
    if (pressUp)
        dir = DIR_UP;
    else if (pressDown)
        dir = DIR_DOWN;
    else if (pressLeft)
        dir = DIR_LEFT;
    else if (pressRight)
        dir = DIR_RIGHT;
}
else if (moveType == MOVE_HORZ_SMOOTH)
{
    if (holdLeft)
        hspeed = -1;
    else if (holdRight)
        hspeed = 1;
    else
        hspeed = 0;
}
else if (moveType == MOVE_4WAY_SMOOTH)
{
    if (holdUp)
    {
        dir = DIR_UP;
        vspeed = -1;
    }
    else if (holdDown)
    {
        dir = DIR_DOWN;
        vspeed = 1;
    }
    else
    {
        vspeed = 0;
    }
    
    if (holdLeft)
    {
        dir = DIR_LEFT;
        hspeed = -1;
    }
    else if (holdRight)
    {
        dir = DIR_RIGHT;
        hspeed = 1;
    }
    else
    {
        hspeed = 0;
    }
}
else if (moveType == MOVE_PLATFORMER)
{
    if (holdLeft)
    {
        dir = DIR_LEFT;
        
        if (hspeed == 0)
        {
            image_index = origImageIndex;
            animToggle = false;
            animTimer = 1;
        }
        
        hspeed = -1;
    }
    else if (holdRight)
    {
        dir = DIR_RIGHT;
        
        if (hspeed == 0)
        {
            image_index = origImageIndex;
            animToggle = false;
            animTimer = 1;
        }
        
        hspeed = 1;
    }
    else
    {
        hspeed = 0;
    }
    
    if (holdUp)
        dir = DIR_UP;
    else if (hspeed == -1)
        dir = DIR_LEFT;
    else if (hspeed == 1)
        dir = DIR_RIGHT;
}
else if (moveType == MOVE_CHOOSE_MORE)
{
    if (dir == DIR_NONE)
    {
        if (pressUp)
        {
            dir = DIR_UP;
            image_index = 1;
            
            if (instance_number(o08_mgPlayerShot) > instance_number(o08_mgEnemy))
            {
                with (o08_mg_Mas)
                {
                    timer = timerMax;
                    event_user(2);
                }
            }
            else
            {
                with (o08_mg_Mas)
                    event_user(1);
            }
        }
        else if (pressDown)
        {
            dir = DIR_DOWN;
            image_index = 6;
            
            if (instance_number(o08_mgEnemy) > instance_number(o08_mgPlayerShot))
            {
                with (o08_mg_Mas)
                {
                    timer = timerMax;
                    event_user(2);
                }
            }
            else
            {
                with (o08_mg_Mas)
                    event_user(1);
            }
        }
    }
}
else if (moveType == MOVE_OBEY)
{
    var win = false;
    var pressed = false;
    
    if (state == 0)
    {
        if (pressUp)
        {
            if (image_index == 1)
                win = true;
            
            pressed = true;
        }
        else if (pressDown)
        {
            if (image_index == 2)
                win = true;
            
            pressed = true;
        }
        else if (pressLeft)
        {
            if (image_index == 3)
                win = true;
            
            pressed = true;
        }
        else if (pressRight)
        {
            if (image_index == 4)
                win = true;
            
            pressed = true;
        }
        else if (fire1pressed || fire2pressed)
        {
            if (image_index == 9)
                win = true;
            
            pressed = true;
        }
        
        if (pressed)
        {
            if (win)
            {
                state = 1;
                
                if (image_index == 9)
                    image_index = 10;
                
                moveTimer = 10;
            }
            else
            {
                with (o08_mg_Mas)
                    event_user(1);
                
                instance_destroy();
            }
        }
    }
    else if (moveTimer > 0)
    {
        moveTimer -= 1;
    }
    else
    {
        with (o08_mg_Mas)
        {
            event_user(2);
            timerMax = max(timerMax - 1, 4);
            timer = timerMax;
        }
        
        var prevImg = image_index;
        image_index = rand(1, 5);
        
        if (image_index == prevImg)
            image_index += 1;
        
        if (image_index >= 5)
            image_index = 9;
        
        state = 0;
    }
}
else if (moveType == MOVE_MASH)
{
    if (fire1pressed || fire2pressed)
    {
        with (o08_mg_Mas)
            event_user(2);
    }
    
    if (fire1 || fire2)
        image_index = 10;
    else
        image_index = 9;
}
else if (moveType == MOVE_POOLBALL)
{
    if (speed == 0)
    {
        if (holdLeft)
            direction += 4;
        else if (holdRight)
            direction -= 4;
        
        if (fire1pressed || fire2pressed)
            speed = 3;
    }
    else
    {
        if (fire1 || fire2)
            speed = approach(speed, 0, 0.1);
        else
            speed = approach(speed, 0, 0.05);
        
        if (speed == 0)
        {
            if (!hasCollected)
            {
                with (o08_mg_Mas)
                    event_user(1);
                
                instance_destroy();
            }
            
            hasCollected = false;
        }
    }
}
else if (moveType == MOVE_SKATER)
{
    if (holdLeft)
    {
        if (direction > 170)
            direction -= 2;
    }
    else if (holdRight)
    {
        if (direction < 350)
            direction += 2;
    }
    
    x += (0.01 * (direction - 270));
    
    with (o08_mgEnemy)
    {
        if (blinkPauseTimer == 0)
            vspeed = -0.8 + (0.01 * (abs(other.direction - 270) / 50));
    }
    
    with (o08_mgPlayerShot)
        vspeed = -0.8 + (0.01 * (abs(other.direction - 270) / 50));
}
else if (moveType == MOVE_CHERRY)
{
    if (fire1pressed || fire2pressed)
    {
        if (image_index == 16)
        {
        }
        else if (image_index == 13)
        {
            with (o08_mg_Mas)
                event_user(2);
            
            image_index = 16;
            timer = 120;
        }
        else
        {
            with (o08_mg_Mas)
                event_user(1);
            
            instance_destroy();
        }
    }
}
else if (moveType == MOVE_TELEPORT)
{
    if (pressUp)
    {
        y -= (rand(3, 4) * 4);
        dir = DIR_UP;
    }
    else if (pressDown)
    {
        y += (rand(3, 4) * 4);
        dir = DIR_DOWN;
    }
    
    if (pressLeft)
    {
        x -= (rand(3, 4) * 4);
        dir = DIR_LEFT;
    }
    else if (pressRight)
    {
        x += (rand(3, 4) * 4);
        dir = DIR_RIGHT;
    }
}
else if (moveType == MOVE_BOUNCY)
{
    if (holdLeft)
        hspeed = -1;
    else if (holdRight)
        hspeed = 1;
    else
        hspeed = 0;
    
    if (vspeed < 4)
        vspeed = approach(vspeed, 4, 0.05);
}
else if (moveType == MOVE_FLAP)
{
    if (holdLeft)
        hspeed = -0.5;
    else if (holdRight)
        hspeed = 0.5;
    else
        hspeed = 0;
    
    if (fire1pressed || fire2pressed)
        vspeed = -0.8;
    
    if (vspeed < 4)
        vspeed = approach(vspeed, 4, 0.05);
}
else if (moveType == MOVE_WORM)
{
    if (holdLeft)
        direction += 4;
    else if (holdRight)
        direction -= 4;
    
    speed = 0.5;
}
else if (moveType == MOVE_TURRET)
{
    if (speed == 0)
    {
        if (holdLeft)
            direction += 4;
        else if (holdRight)
            direction -= 4;
        
        if (fire1pressed || fire2pressed)
        {
            if (instance_number(o08_mgPlayerShot) < 1)
            {
                obj = instance_create(x + (cos(degtorad(direction)) * 4), y - (sin(degtorad(direction)) * 4), o08_mgPlayerShot);
                obj.direction = point_direction(x, y, x + (cos(degtorad(direction)) * 4), y - (sin(degtorad(direction)) * 4));
                
                with (obj)
                {
                    speedMax = 1;
                    speed = speedMax;
                }
            }
        }
    }
    else
    {
        speed = approach(speed, 0, 0.05);
        
        if (speed == 0)
        {
            if (!hasCollected)
            {
                with (o08_mg_Mas)
                    event_user(1);
                
                instance_destroy();
            }
            
            hasCollected = false;
        }
    }
}

if (fire2pressed)
{
    if (moveType == MOVE_PLATFORMER)
    {
        if (onFloor)
        {
            vspeed = -2;
            onFloor = false;
        }
    }
    else if (shootType == SHOOT_UP)
    {
        dir = DIR_UP;
        event_user(9);
    }
    else if (shootType == SHOOT_RIGHT)
    {
        dir = DIR_RIGHT;
        event_user(9);
    }
    else if (shootType == SHOOT_4WAY)
    {
        event_user(9);
    }
}

if (rapidFire)
{
    if (reloadTimer > 0)
        reloadTimer -= 1;
}

if (rapidFire && (fire1 || (fire2 && moveType != MOVE_PLATFORMER)))
{
    if (reloadTimer == 0)
    {
        if (shootType == SHOOT_UP)
        {
            dir = DIR_UP;
            event_user(9);
        }
        else if (shootType == SHOOT_RIGHT)
        {
            dir = DIR_RIGHT;
            event_user(9);
        }
        else if (shootType == SHOOT_4WAY)
        {
            event_user(9);
        }
        
        reloadTimer = reloadTimerMax;
    }
}
else if (fire1pressed)
{
    if (shootType == SHOOT_UP)
    {
        dir = DIR_UP;
        event_user(9);
    }
    else if (shootType == SHOOT_RIGHT)
    {
        dir = DIR_RIGHT;
        event_user(9);
    }
    else if (shootType == SHOOT_4WAY)
    {
        event_user(9);
    }
}

if (!verify(o08_mg_Mas))
    exit;

var enemy = -4;

if (moveType == MOVE_PLATFORMER)
{
    if (hspeed != 0 && verify(instance_place(x + hspeed, y, o08_mgEnemy)))
        hspeed = 0;
}

if (moveType == MOVE_PLATFORMER)
{
    if (vspeed < 2 && !onFloor)
        vspeed += 0.1;
}

enemy = instance_place(x, y, o08_mgEnemy);

if (moveType == MOVE_PLATFORMER || moveType == MOVE_BOUNCY)
    enemy = instance_place(x, y + vspeed, o08_mgEnemy);

if (verify(enemy))
{
    if (moveType == MOVE_PLATFORMER && enemy.isWall)
    {
        if (y <= ((enemy.y - sprite_height) + 2))
        {
            y = enemy.y - sprite_height;
            vspeed = 0;
            onFloor = true;
            
            if (enemy.isFragile)
                enemy.dying = true;
        }
    }
    else if (moveType == MOVE_BOUNCY && vspeed > 0 && enemy.isWall)
    {
        y = enemy.y - sprite_height;
        vspeed = -1 * bounceHeight;
        
        if (enemy.isFragile)
            enemy.dying = true;
    }
    else
    {
        if (o08_mg_Mas.scoreType == o08_mg_Mas.SCORE_BY_ENEMY_COLLISION)
            o08_mg_Mas.currScore = enemy.val;
        
        with (o08_mg_Mas)
        {
            if (scoreType == SCORE_DECREMENT)
                currScore = 0;
            
            event_user(1);
        }
        
        instance_destroy();
    }
}

if (moveType == MOVE_POOLBALL || moveType == MOVE_WORM)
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
    else if (moveType != MOVE_PLATFORMER && (y + sprite_height) >= (o08_mg_Mas.playY + o08_mg_Mas.height))
    {
        y = (o08_mg_Mas.playY + o08_mg_Mas.height) - sprite_height;
        
        if (vspeed > 0)
            vspeed = 0;
    }
    else if (moveType == MOVE_PLATFORMER && y >= (o08_mg_Mas.playY + o08_mg_Mas.height))
    {
        with (o08_mg_Mas)
            event_user(1);
        
        instance_destroy();
    }
    
    if (hasSword && verify(o08_mgPlayerShot))
    {
        o08_mgPlayerShot.x = x;
        o08_mgPlayerShot.y = y;
        
        if (dir == DIR_UP)
            o08_mgPlayerShot.y = y - 4;
        else if (dir == DIR_DOWN)
            o08_mgPlayerShot.y = y + 4;
        else if (dir == DIR_LEFT)
            o08_mgPlayerShot.x = x - 4;
        else
            o08_mgPlayerShot.x = x + 4;
    }
}
