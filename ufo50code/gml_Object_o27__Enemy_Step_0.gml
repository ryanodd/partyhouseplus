if (o27__Game.state == -99 || o27__Game.state == 100)
{
    speed = 0;
    exit;
}

if (o27_Player.eaterCount > 0 && moveTimer == 0)
{
    speed = 0;
    exit;
}

if (stunCount > 0)
{
    stunCount -= 1;
    
    if (stunCount == 0)
    {
        sprite_index = s27_Enemy;
        image_speed = 0.1;
    }
    else
    {
        exit;
    }
}

if (state == 0)
{
    if (moveCount > 0)
    {
        if (!global.attractMode)
            moveCount -= 1;
        
        if (moveCount == 64)
        {
            dir = rand(0, 3);
            td = dir;
            dir++;
            
            if (dir > 3)
                dir = 0;
            
            canMove = true;
            event_user(0);
            
            if (!canMove)
            {
                sprite_index = s27_Enemy;
                state = 0;
                moveCount = 128;
                speed = 0;
                exit;
            }
            
            sprite_index = s27_EnemyLook;
        }
    }
    else
    {
        td = dir;
        canMove = true;
        event_user(0);
        
        if (!canMove)
        {
            sprite_index = s27_Enemy;
            state = 0;
            moveCount = 128;
            speed = 0;
            exit;
        }
        
        state = 1;
        moveTimer = 16;
        
        if (dir == 0)
            direction = 90;
        else if (dir == 1)
            direction = 270;
        else if (dir == 2)
            direction = 180;
        else if (dir == 3)
            direction = 0;
        
        speed = 1;
        
        if (sprite_index == s27_EnemyLook)
            sprite_index = s27_Enemy;
    }
}

if (state == 1)
{
    if (moveTimer > 0)
    {
        moveTimer -= 1;
    }
    else
    {
        state = 0;
        moveCount = 128;
        speed = 0;
    }
}
