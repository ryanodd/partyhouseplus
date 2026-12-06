event_inherited();
sprite_index = s45_eHawk;
var _exit = false;

with (o45__pTop)
{
    if (gui_intro < 100)
    {
        if (place_meeting(x, y, obj_floor))
            y--;
        
        _exit = true;
    }
}

if (instance_exists(oTextBox))
{
    path_end();
    _exit = true;
}

if (_exit)
{
    with (o45_guin_AsimovTop)
    {
        if (y > ((o45__Game.areaY + o45__Game.areaHeight) - 56))
            y--;
    }
    
    speed = 0;
    exit;
}

if (mode == 6)
{
    speed = 0;
    frame = 10;
    z -= 4;
    
    if (z < -216)
        instance_destroy();
    
    exit;
}

z = approach(z, 0, 4);

if (sleepCount > 0)
{
    sleepCount -= 1;
    
    if (sleepCount == 0)
    {
        var obj = instance_create(x, y - 16, o45_Alert);
        obj.img = 2;
        mode = 11;
        state = 0;
        moveCount = 120;
        alarm[1] = spotTime;
    }
}

if (mode != 0)
{
    if (instance_exists(o45_guin_AsimovTop))
    {
        if (sleepCount == 0 && mode != 4 && mode != 3 && mode != 2)
        {
            with (o45_guin_AsimovTop)
            {
                if (sleepCount == 0 && !(other.mode == 10 && other.state == 5))
                {
                    other.mode = 1;
                    path_end();
                }
                else if (other.mode == 1)
                {
                    other.mode = 10;
                    other.state = 0;
                    other.moveCount = 0;
                    other.frame = -1;
                }
            }
        }
    }
    else if (mode < 3)
    {
        mode = 10;
        state = 0;
        moveCount = 0;
        frame = -1;
    }
}

if (o45__Game.bullets == 0 && !instance_exists(o45_guin_AsimovTop) && !instance_exists(o45_pBulletTop) && mode != 3)
{
    speed = 0;
    mode = 1;
    o45__pTop.gui_intro = 0;
    o45__pTop.gui_dialog = 5;
    
    with (instance_create(floor(o45__Game.areaX + (o45__Game.areaWidth * 0.5)), o45__Game.areaY + o45__Game.areaHeight + 16, o45_guin_AsimovTop))
    {
        dir = 1;
        direction = 90;
        mode = 1;
        state = 0;
    }
}

if (hp < 1 || sleepCount > 0)
{
    if (speed > 0)
        speed -= 0.2;
    
    if (hp < 1)
    {
        if (!dead)
        {
            dead = true;
            blink = 999;
            alarm[10] = 120;
            alarm[11] = 1;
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
    mode = 9;
    state = 1;
    moveCount = 60;
    
    with (instance_create(o45__Game.areaX, (o45__Game.areaY + o45__Game.areaHeight) - 32, obj_floor))
        image_xscale = 24;
    
    with (o45__pTop)
    {
        gui_intro = 0;
        gui_dialog = 4;
    }
}
else if (mode == 1)
{
    frame = -1;
    var _t = o45_guin_AsimovTop;
    var _d = 48 + lengthdir_x(2, current_time div 10);
    
    if (instance_exists(_t))
    {
        with (o45_guin_AsimovTop)
        {
            if (instance_number(o45_guin_AsimovTop) > 1)
            {
                instance_destroy();
                break;
            }
        }
        
        circling_dir = -_t.circling_dir;
        circling_at = _t.circling_at + 180 + (circling_dir * 2);
        var _xt = lerp(_t.x + lengthdir_x(_d, circling_at), o45__pTop.x, 0.15);
        var _yt = lerp(_t.y + lengthdir_y(_d, circling_at), o45__pTop.y, 0.15);
        var _d1 = point_distance(x, y, _xt, _yt);
        move_towards_point(_xt, _yt, min(_d1, 1));
        
        if ((moveCount % 30) == 0)
            dir = clamp((point_direction(x, y, _t.x, _t.y) + 45) div 90, 0, 3);
        
        if (instance_place(x + hspeed, y, obj_floor) || instance_place(x, y + vspeed, obj_floor))
        {
            circling_dir *= -1;
            _t.circling_dir *= -1;
            speed = 0;
        }
        
        if (moveCount-- <= 0)
        {
            speed = 0;
            mode = scrChoose(2, 2, 4);
            xFrom = x;
            yFrom = y;
            pursuePointX = targeting.x;
            pursuePointY = targeting.y;
            moveCount = 100 - ((mode == 4) * 60);
        }
    }
}
else if (mode == 2)
{
    moveCount--;
    
    if (moveCount <= 0)
    {
        mode = 1;
        frame = -1;
        moveCount = 60 * (scrChoose(3, 3, 4) - (2 * (o45__Game.tranqs == 0)));
        
        for (var i = 0; i < 8; i++)
        {
            with (scrCreateBullet(o45_eBulletTop, x + lengthdir_x(16, i * 45), y + lengthdir_y(16, i * 45), i * 45, -1, -1, bulletSpeed * 0.5))
            {
                sprite_index = sFX_ExplosionSmall;
                alarm[0] = 30;
            }
        }
        
        if (!instance_exists(o45_iTranqTop) && o45__Game.tranqs == 0)
            instance_create(x - 8, y - 8, o45_iTranqTop);
        else if (scrChoose(0, 0, 1) && !instance_exists(o45_iBulletsTop) && o45__Game.bullets == 0)
            instance_create(x - 8, y - 8, o45_iBulletsTop);
        
        path_clear_points(patrolPath);
    }
    else if (moveCount < 60)
    {
        if (moveCount > 30)
            frame = 10;
        else
            frame = 11;
        
        x = lerp(pursuePointX, xFrom, moveCount / 60);
        y = lerp(pursuePointY, yFrom, moveCount / 60);
        z = lengthdir_y(64, (moveCount / 60) * 180);
    }
    else
    {
        frame = 9;
    }
}
else if (mode == 3)
{
    path_end();
    speed = max(speed - 0.1, 0);
    
    if (invincibility == 0 && speed > 1)
    {
        switch (round(direction / 90))
        {
            case 0:
                frame = 14;
                break;
            
            case 1:
                frame = 13;
                break;
            
            case 2:
                frame = 12;
                break;
            
            case 3:
                frame = 15;
                break;
        }
    }
    else if (invincibility > 0)
    {
        frame = 8;
        
        if ((invincibility % 2) == 0)
            dir = (dir + 1) % 4;
    }
    
    if (moveCount-- <= -30)
    {
        mode = 1;
        frame = -1;
        moveCount = 60 * (scrChoose(1, 2) - (2 * (o45__Game.tranqs == 0)));
    }
}
else if (mode == 4)
{
    speed = 0;
    var _t = o45_guin_AsimovTop;
    
    if (instance_exists(_t))
    {
        if (moveCount < 30 && moveCount > 10)
        {
            x = lerp(_t.x, xFrom, (moveCount - 10) / 20);
            y = lerp(_t.y, yFrom, (moveCount - 10) / 20);
        }
        else if (moveCount == 10 && _t.z == 0)
        {
            if (_t.sleepCount > 0 || _t.mode == 3)
            {
                with (o45__Game)
                    scrSfx(soundPlayerDamage, 50);
                
                _t.sleepCount = 360;
                _t.invincibility = 10;
                _t.blink = 10;
                _t.alarm[11] = 1;
            }
            else
            {
                _t.mode = 3;
                _t.direction = point_direction(xFrom, yFrom, other.x, other.y);
                _t.speed = 3;
            }
        }
        else
        {
            xFrom = x;
            yFrom = y;
        }
    }
    
    if (moveCount-- <= 0)
    {
        mode = 1;
        moveCount = 180;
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
            var obj = instance_create(x, y - 16, o45_Alert);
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
    frame = -1;
    
    if (state == 0)
    {
        speed = 0;
        pursuePointX = targeting.x;
        pursuePointY = targeting.y;
        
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
            mp_grid_path(o45__Game.pathGrid, patrolPath, x, y, pursuePointX, pursuePointY, false);
            path_start(patrolPath, 2, path_action_stop, 1);
            state = 1;
            moveCount = rand(120, 200);
        }
    }
    else if (state == 1)
    {
        if ((abs(x - oPlayer.x) < 8 || abs(y - oPlayer.y) < 8) && moveCount < 100 && collision_line(x, y, oPlayer.x, oPlayer.y, obj_floor, false, false) == -4)
            moveCount = 0;
        
        dir = direction div 90;
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            sfxTrig = false;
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
            state = scrChoose(2, 5);
            
            if (state == 5)
            {
                moveCount = 80;
                xFrom = x;
                yFrom = y;
                pursuePointX = targeting.x;
                pursuePointY = targeting.y;
            }
        }
    }
    else if (state >= 2 && state <= 4)
    {
        if (moveCount-- <= 0)
        {
            with (o45__Game)
                scrSfx(soundEnemyShotNormal, 80, false, false);
            
            if (x > camera_get_view_x(view_get_camera(0)) && x < (camera_get_view_x(view_get_camera(0)) + 384) && y > camera_get_view_y(view_get_camera(0)) && y < (camera_get_view_y(view_get_camera(0)) + 216))
            {
                with (scrCreateBullet(o45_eBulletTop, x + lengthdir_x(16, direction), y + lengthdir_y(16, direction), direction, -1, -1, bulletSpeed))
                {
                }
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
    else if (state == 5)
    {
        moveCount--;
        
        if (moveCount <= 0)
        {
            with (o45__Game)
                scrSfx(soundHawkSlam, 50);
            
            frame = -1;
            mode = 8;
            moveCount = 60;
            state = 0;
            
            for (var i = 0; i < 8; i++)
            {
                with (scrCreateBullet(o45_eBulletTop, x + lengthdir_x(16, i * 45), y + lengthdir_y(16, i * 45), i * 45, -1, -1, bulletSpeed * 0.5))
                {
                    sprite_index = sFX_ExplosionSmall;
                    alarm[0] = 30;
                }
            }
            
            if (!instance_exists(o45_iTranqTop) && o45__Game.tranqs == 0)
                instance_create(x - 8, y - 8, o45_iTranqTop);
            else if (instance_exists(o45_guin_AsimovTop) && !instance_exists(o45_iBulletsTop) && o45__Game.bullets == 0)
                instance_create(x - 8, y - 8, o45_iBulletsTop);
        }
        else if (moveCount < 60)
        {
            if (!sfxTrig)
            {
                with (o45__Game)
                    scrSfx(soundHawkJump, 40, false, false);
                
                sfxTrig = true;
            }
            
            if (moveCount > 30)
                frame = 10;
            else
                frame = 11;
            
            x = lerp(pursuePointX, xFrom, moveCount / 60);
            y = lerp(pursuePointY, yFrom, moveCount / 60);
            z = lengthdir_y(64, (moveCount / 60) * 180);
        }
        else
        {
            frame = 9;
        }
    }
}
else if (mode == 11)
{
    if (state == 0)
    {
        moveCount--;
        
        if ((abs(x - pursuePointX) < 2 && abs(y - pursuePointY) < 2) && moveCount < 100)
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
}
