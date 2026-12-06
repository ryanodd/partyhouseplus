sprite_index = s45_eHackoon;
event_inherited();

with (o45_eGuardTop)
{
    if (y > ((o45__Game.areaY + o45__Game.areaHeight) - 56))
        y--;
}

with (o45__pTop)
{
    if (gui_intro < 100)
        exit;
}

if (instance_exists(oTextBox) || o45__Game.state == -99 || o45__pTop.state == -99)
{
    speed = 0;
    path_speed = 0;
    path_end();
    exit;
}
else
{
    path_speed = 1;
}

if (sleepCount > 0)
{
    sleepCount = min(sleepCount - 1, 120);
    
    if (sleepCount == 0)
    {
        mode = 8;
        state = 0;
        moveCount = 120;
        alarm[1] = spotTime;
        
        with (instance_create(floor(o45__Game.areaX + (o45__Game.areaWidth * 0.5)), o45__Game.areaY + o45__Game.areaHeight + 16, o45_eGuardTop))
        {
            dir = 1;
            direction = 90;
            is_wandering = true;
            mode = 0;
            state = 0;
        }
        
        with (instance_create(floor(o45__Game.areaX + (o45__Game.areaWidth * 0.5)), (o45__Game.areaY + o45__Game.areaHeight) - 48, scrChoose(o45_iBulletsTop)))
        {
            repeat (10)
            {
                var _x = (scrIRandomRange(o45__Game.areaX + 32, (o45__Game.areaX + o45__Game.areaWidth) - 32) div 16) * 16;
                var _y = (scrIRandomRange(o45__Game.areaY + 32, (o45__Game.areaY + o45__Game.areaHeight) - 32) div 16) * 16;
                
                if (!place_meeting(_x, _y, obj_floor))
                {
                    x = _x;
                    y = _y;
                    xstart = x;
                    ystart = y;
                    y -= 16;
                    break;
                }
            }
            
            instance_create(x + 8, y + 8, oFX_CloudPuff);
        }
    }
}

if (o45__Game.bullets == 0 && o45__Game.tranqs == 0 && !instance_exists(o45_iBulletsTop) && !instance_exists(o45_iTranqTop))
{
    with (instance_create(floor(o45__Game.areaX + (o45__Game.areaWidth * 0.5)), (o45__Game.areaY + o45__Game.areaHeight) - 48, scrChoose(o45_iTranqTop)))
    {
        repeat (10)
        {
            var _x = (scrIRandomRange(o45__Game.areaX + 32, (o45__Game.areaX + o45__Game.areaWidth) - 32) div 16) * 16;
            var _y = (scrIRandomRange(o45__Game.areaY + 32, (o45__Game.areaY + o45__Game.areaHeight) - 32) div 16) * 16;
            
            if (!place_meeting(_x, _y, obj_floor))
            {
                x = _x;
                y = _y;
                xstart = x;
                ystart = y;
                y -= 16;
                break;
            }
        }
        
        instance_create(x + 8, y + 8, oFX_CloudPuff);
    }
}

if (hp < 1 || sleepCount > 0)
{
    path_end();
    
    if (speed > 0)
        speed -= 0.2;
    
    if (hp < 1)
    {
        if (!dead)
        {
            alarm[10] = 60;
            dead = true;
        }
        
        with (o45_entityRespawn)
        {
            if (spawnFrom == other.id)
                spawnFully = false;
        }
    }
}
else if (invincibility > 0)
{
    if (speed > 0)
        speed -= 0.2;
    
    state = 0;
    moveCount = 20;
}
else if (mode == 0)
{
    if (is_wandering)
    {
        repeat (10)
        {
            pursuePointX = (scrIRandomRange(o45__Game.areaX + 32, (o45__Game.areaX + o45__Game.areaWidth) - 32) div 16) * 16;
            pursuePointY = (scrIRandomRange(o45__Game.areaY + 32, (o45__Game.areaY + o45__Game.areaHeight) - 32) div 16) * 16;
            
            if (place_free(pursuePointX, pursuePointY))
                break;
        }
        
        mode = 11;
        moveCount = 60;
        exit;
    }
    
    if (state == 0)
    {
        pursuePointCurr = 0;
        speed = 0;
        
        if (moveCount == floor(pauseTime * 0.75) || moveCount == floor(pauseTime * 0.5))
        {
            with (instance_place(x, y, o45__Patrol))
            {
                if (type == 0)
                {
                    if (abs(angle_difference(dir * 90, other.dir * 90)) <= 90)
                        other.dir = dir;
                    else
                        other.dir += 1;
                }
                
                if (type == 1)
                    other.dir -= 1;
            }
        }
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            with (instance_place(x, y, o45__Patrol))
            {
                if (type == 0)
                {
                    other.dir = dir;
                    other.moveCount = 8;
                    other.state = 1;
                }
                
                if (type == 1)
                {
                    other.moveCount = 8;
                    other.state = 1;
                }
                
                if (type == 2)
                    other.dir = dir;
                
                if (type == 3)
                    other.is_wandering = true;
                
                other.patrolLast = id;
                other.patrolLastFacing = other.dir;
            }
        }
        
        if (dir < 0)
            dir = 3;
        
        if (dir > 3)
            dir = 0;
        
        direction = dir * 90;
    }
    else if (state == 1)
    {
        speed = 1;
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            obj = instance_place(x, y, o45__Patrol);
            
            if (instance_exists(obj))
            {
                patrolLast = obj;
                patrolLastFacing = dir - 180;
                
                if (x == (obj.x + 8) && y == (obj.y + 8))
                {
                    state = 0;
                    moveCount = pauseTime;
                    speed = 0;
                }
            }
        }
    }
}
else if (mode == 8)
{
    speed = 0;
    
    if (moveCount == 40 && state == 0)
    {
        with (o45__Game)
            scrSfx(soundEnemyCurious, 30, false, false);
        
        with (instance_create(x, y - 16, o45_Alert))
            img = 2;
        
        o45__Game.spotted = max(o45__Game.spotted, 1);
    }
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else if (distance_to_point(o45__pTop.x, o45__pTop.y) < 32)
    {
        direction = (point_direction(x, y, o45__pTop.x, o45__pTop.y) div 90) * 90;
        dir = direction div 90;
        
        if (state == 0)
        {
            state = -1;
            moveCount = 30;
        }
        else
        {
            mode = 9;
            moveCount = 20;
            obj = instance_create(x, y - 16, o45_Alert);
            obj.img = 0;
            state = 0;
        }
    }
    else
    {
        path_position = 0;
        pursuePointCurr = 0;
        path_end();
        
        if (state <= 0)
        {
            mode = 11;
            moveCount = 60;
        }
        else
        {
            repeat (16)
            {
                pursuePointX = ((scrIRandomRange(o45__Game.areaX + 32, (o45__Game.areaX + o45__Game.areaWidth) - 32) div 16) * 16) + 8;
                pursuePointY = ((scrIRandomRange(o45__Game.areaY + 32, (o45__Game.areaY + o45__Game.areaHeight) - 32) div 16) * 16) + 8;
                
                if (!place_meeting(pursuePointX, pursuePointY, obj_floor))
                    break;
            }
            
            mode = 11;
            moveCount = 60;
        }
        
        state = 0;
    }
}
else if (mode == 9)
{
    speed = 0;
    path_end();
    
    if (state == 0)
    {
        with (o45__Game)
            scrSfx(soundEnemyAlerted, 40, false, false);
        
        instance_create(x, y - 16, o45_Alert);
        state = 1;
        o45__Game.spotted = 2;
    }
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        mode = 10;
        state = 2;
    }
}
else if (mode == 10)
{
    if (state == 0)
    {
        speed = 0;
        pursuePointX = o45__pTop.x;
        pursuePointY = o45__pTop.y;
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            pursuePointCurr = 1;
            dir = direction div 90;
            path_position = 0;
            path_set_precision(patrolPath, 1);
            
            if (mp_grid_path(o45__Game.pathGrid, patrolPath, x, y, pursuePointX, pursuePointY, false))
            {
                path_start(patrolPath, 2 + (hp < (hpMax * 0.25)), path_action_stop, 1);
            }
            else
            {
                path_speed = 0;
                path_end();
            }
            
            state = 1;
            moveCount = max(24, scrIRandomRange(hp * 12, hp * 20));
        }
    }
    else if (state == 1)
    {
        if (((abs(x - oPlayer.x) < 8 || abs(y - oPlayer.y) < 8) && moveCount < 100 && collision_line(x, y, oPlayer.x, oPlayer.y, obj_floor, false, false) == -4) || (abs(x - pursuePointX) < 2 || abs(y - pursuePointY) < 2))
            moveCount = 0;
        
        dir = direction div 90;
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else if (collision_line(x, y, o45__pTop.x, o45__pTop.y, obj_floor, false, false) == -4)
        {
            path_end();
            
            if (abs(x - oPlayer.x) < abs(y - oPlayer.y))
            {
                if (oPlayer.y < y)
                {
                    direction = 90;
                    dir = 1;
                }
                else
                {
                    direction = 270;
                    dir = 3;
                }
            }
            else if (oPlayer.x < x)
            {
                direction = 180;
                dir = 2;
            }
            else
            {
                direction = 0;
                dir = 0;
            }
            
            speed = 0;
            state = 2;
        }
        else
        {
            state = 0;
            moveCount = 30;
        }
    }
    else if (state >= 2 && state <= 4)
    {
        if (moveCount-- <= 0)
        {
            if (scrOnScreenEx(0))
            {
                with (o45__Game)
                    scrSfx(soundEnemyShotNormal, 80, false, false);
                
                scrCreateBullet(o45_eBulletTop, x + lengthdir_x(16, direction), y + lengthdir_y(16, direction), direction, -1, -1, bulletSpeed);
            }
            
            if (state < 4)
            {
                state++;
                moveCount = 20;
            }
            else
            {
                state = 0;
                moveCount = 30;
            }
        }
    }
}
else if (mode == 11)
{
    if (state == 0)
    {
        moveCount--;
        
        if (abs(x - pursuePointX) < 2 && abs(y - pursuePointY) < 2)
        {
            mode = 8;
            state = 1;
            moveCount = 120;
            path_end();
            exit;
        }
        
        if ((pursuePointCurr >= path_get_number(patrolPath) || pursuePointCurr == 0) && o45__Game.pathGrid != -1)
        {
            if (path_position >= 1)
            {
                state = 1;
                moveCount = 120;
                mode = 8;
                path_position = 0;
                pursuePointCurr = 0;
                path_end();
                exit;
            }
            else
            {
                pursuePointCurr = 1;
                dir = direction div 90;
                path_position = 0;
                
                if (mp_grid_path(o45__Game.pathGrid, patrolPath, x, y, pursuePointX, pursuePointY, false))
                {
                    path_start(patrolPath, 1, path_action_stop, 1);
                }
                else
                {
                    mode = 8;
                    state = 1;
                    moveCount = 120;
                    exit;
                }
            }
        }
        else
        {
            if (place_meeting(pursuePointX, pursuePointY, obj_floor))
            {
                path_end();
                mode = 8;
                moveCount = 60;
                state = 1;
            }
            
            pursuePointCurr = path_position * path_get_number(patrolPath);
            dir = direction div 90;
            
            if (path_index == -1)
                pursuePointCurr = 0;
        }
    }
    else if (state == 1)
    {
    }
}

var obj = instance_place(x + hspeed, y, obj_floor);

if (verify(obj))
{
    if (hspeed > 0)
    {
        x = obj.x - 16;
        
        if (mode == 0)
            dir = 2;
    }
    else if (hspeed < 0)
    {
        x = obj.x + obj.sprite_width + 16;
        
        if (mode == 0)
            dir = 0;
    }
    
    speed = 0;
}

obj = instance_place(x, y + vspeed, obj_floor);

if (verify(obj))
{
    if (vspeed > 0)
    {
        y = obj.y - 8;
        
        if (mode == 0)
            dir = 1;
    }
    else if (vspeed < 0)
    {
        y = obj.y + obj.sprite_height + 24;
        
        if (mode == 0)
            dir = 3;
    }
    
    speed = 0;
}

if (instance_place(x + hspeed, y, obj_floor) || (x + hspeed) < o45__Game.areaX || (x + hspeed) > (o45__Game.areaX + o45__Game.areaWidth))
    speed = 0;

if (instance_place(x, y + vspeed, obj_floor) || (y + vspeed) < o45__Game.areaY || (y + vspeed) > (o45__Game.areaY + o45__Game.areaHeight))
    speed = 0;
