if (o10_Game.spawnBosses)
    exit;

event_inherited();

if (global.textboxExists || invincibility < 0 || dying > 0 || !scrTransitionDone())
{
    speed = 0;
    exit;
}

if (global.g10_playerIsDead)
{
    state = 0;
    speed = 0;
}

if (bump > 0 || stun > 0)
{
    if (bump > 0)
        bump--;
    
    if (stun > 0)
        stun--;
    
    speed *= 0.9;
    moveCount = moveCountMax;
    image_angle += 90;
    
    if (instance_place(x + hspeed, y, obj_floor))
    {
        hspeed = 0;
        bump = 0;
        stun = 0;
    }
    
    if (instance_place(x, y + vspeed, obj_floor))
    {
        vspeed = 0;
        bump = 0;
        stun = 0;
    }
    
    exit;
}

var _player_exists = instance_exists(o10_Player);

if (state > 0 && state < 3)
{
    if (state != 3 && _player_exists)
        faceLeft = o10_Player.x < x;
    
    if (shotCount-- <= 0)
    {
        if (faceLeft)
            tx = -8;
        else
            tx = 8;
        
        if (_player_exists)
        {
            scrSfx(sfx_shot11, 30, false, false);
            var _dir = point_direction(x, y, o10_Player.x, o10_Player.y);
            var obj = instance_create(x + lengthdir_x(16, _dir), y + lengthdir_y(16, _dir), o10__EnemyShot);
            obj.direction = point_direction(obj.x, obj.y, o10_Player.x, o10_Player.y);
            obj.speed = 0.2;
            obj.friction = -0.1;
        }
        
        shotCount = scrChoose(shotCountMax, 5, 5);
    }
}

if (state == 0)
{
    var _attackMode = false;
    var _px = path_get_point_x(myPath, myPathCurrPoint);
    var _py = path_get_point_y(myPath, myPathCurrPoint);
    moveCount = 120;
    
    if (abs(_px - x) < 4 && abs(_py - y) < 4)
    {
        myPathCurrPoint = (myPathCurrPoint + 1) % path_get_number(myPath);
        _px = path_get_point_x(myPath, myPathCurrPoint);
        _py = path_get_point_y(myPath, myPathCurrPoint);
    }
    
    var _dir = point_direction(x, y, _px, _py);
    var _vx = lengthdir_x(1, _dir);
    var _vy = lengthdir_y(1, _dir);
    
    if (_px > (x + 2))
    {
        faceLeft = false;
        xVel = approach(xVel, _vx, 0.1);
    }
    else if (_px < (x - 2))
    {
        faceLeft = true;
        xVel = approach(xVel, _vx, 0.1);
    }
    
    if (_py > (y + 2))
        yVel = approach(yVel, _vy, 0.1);
    else if (_py < (y - 2))
        yVel = approach(yVel, _vy, 0.1);
    else
        yVel = approach(yVel, 0, 0.2);
    
    x += xVel;
    y += yVel;
    direction -= clamp(angle_difference(direction, point_direction(0, 0, xVel, yVel)) * 0.5, -2, 2);
    
    if (scrOnScreenEx(128) && warningRange == 0)
    {
        scr10_DrPopup(warningTextNear, 3, -1, false);
        warningRange = 1;
    }
    else if (!scrOnScreenEx(64) && warningRange == 2)
    {
        scr10_DrPopup(warningTextSafe, 7, -1, false);
        warningRange = -1;
    }
    
    if (scrOnScreenEx(-32))
    {
        if (warningRange == 1)
            scr10_DrPopup(warningTextOnScreen, 4, -1, false);
        
        warningRange = 2;
    }
    
    if (scrOnScreenEx(16) && o10_Game.currFuel > 0)
    {
        if (hp < o10_Game.morayHP)
        {
            _attackMode = true;
            warningTime = 310;
        }
        else
        {
            with (o10_Player)
            {
                if (abs(angle_difference(other.direction, point_direction(other.x, other.y, x, y))) < 60 && point_distance(x, y, other.x, other.y) < 120 && collision_line(x, y, other.x, other.y, obj_floor, 0, 0) == -4)
                {
                    other.warningTime++;
                    
                    if (other.warningTime > 300)
                        _attackMode = true;
                }
            }
        }
    }
    
    if (_attackMode)
    {
        o10_Game.boss = id;
        o10_Game.bossCount = 480;
        scr10_DrPopup(warningTextSpotted, 4, -1, true);
        state = 1;
    }
}
else if (state == 1)
{
    if (_player_exists)
    {
        target = o10_Player;
        var pdir = point_direction(x, y, target.x, target.y);
        var dir = direction;
        
        while (pdir > 360)
            pdir -= 360;
        
        while (dir > 360)
            dir -= 360;
        
        speed = approach(speed, clamp((scrDistToPlayer() - 64) * 0.02, 1, 2), 0.1);
        direction -= clamp(angle_difference(direction, pdir) * 0.5, -2, 2);
        
        if (abs(angle_difference(pdir, direction)) < 12 || moveCount-- <= 0)
        {
            moveCount = moveCountMax;
            state = 2;
        }
    }
}
else if (state == 2)
{
    speed = approach(speed, clamp((scrDistToPlayer() - 64) * 0.02, 0, 5), 0.1);
    
    if (moveCount-- <= 0)
    {
        moveCount = moveCountMax;
        state = 1;
        
        if (scrDistToPlayer() < 96)
            state = scrChoose(state, state, 3);
        else if (scrDistToPlayer() < 160)
            state = scrChoose(state, state, 4);
        else
            state = 4;
        
        if (state == 3)
        {
            sfxTrig = 0;
            lerpTime = 0;
            moveCount = 120;
            var _avgx = x;
            var _avgy = y;
            var _avgct = 1;
            
            for (var i = 0; i < 8; i++)
            {
                with (bodySegs[i])
                {
                    _avgx += x;
                    xstart = x;
                    _avgy += y;
                    ystart = y;
                    _avgct += 1;
                }
            }
            
            _avgx /= _avgct;
            _avgy /= _avgct;
            spinStart = round(point_direction(x, y, _avgx, _avgy) / 45) * 45;
        }
        else if (state == 4)
        {
            moveCount = 90;
        }
    }
}
else if (state == 3)
{
    var _spincount = moveCount * 12 * sign(faceLeft - 0.5);
    lerpTime = min(lerpTime + 0.05, 1);
    
    if (moveCount > 60)
    {
        speed = approach(speed, 0, 0.05);
        
        if (lerpTime < 0.5)
            spinStart = round(point_direction(o10_Player.x, o10_Player.y, x, y) / 45) * 45;
    }
    else
    {
        direction = _spincount * sign(faceLeft - 0.5);
        speed = 2;
    }
    
    if (moveCount > 30)
    {
        for (var i = 0; i < 8; i++)
        {
            with (bodySegs[i])
            {
                x = lerp(xstart, target.x + lengthdir_x(16, other.spinStart + (i * max(-60, 120 - other.moveCount) * sign(other.faceLeft - 0.5) * 0.5)), other.lerpTime);
                y = lerp(ystart, target.y + lengthdir_y(16, other.spinStart + (i * max(-60, 120 - other.moveCount) * sign(other.faceLeft - 0.5) * 0.5)), other.lerpTime);
            }
        }
    }
    else
    {
        if (!sfxTrig)
        {
            scrSfx(sfx_slash10, 55);
            sfxTrig = true;
        }
        
        for (var i = 0; i < 8; i++)
        {
            with (bodySegs[i])
            {
                x = lerp(x, target.x + lengthdir_x(16, other.spinStart + _spincount + (i * 20 * sign(other.faceLeft - 0.5))), 0.5);
                y = lerp(y, target.y + lengthdir_y(16, other.spinStart + _spincount + (i * 20 * sign(other.faceLeft - 0.5))), 0.5);
            }
        }
    }
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        moveCount = 60;
        state = 1;
    }
}
else if (state == 4)
{
    if (moveCount == 30)
    {
        direction = point_direction(x, y, o10_Player.x, o10_Player.y);
    }
    else if (moveCount < 30)
    {
        direction -= clamp(angle_difference(direction, point_direction(x, y, o10_Player.x, o10_Player.y)), -2, 2);
        
        if (moveCount > 25 || speed > 0)
            speed = approach(speed, 4, 1);
    }
    else
    {
        hspeed = 0;
        vspeed = lengthdir_x(1, moveCount * 10);
    }
    
    if (moveCount-- <= 0)
    {
        moveCount = moveCountMax;
        state = 1;
    }
}

var _ramwall = false;

if (instance_place(x + hspeed, y, obj_floor))
{
    hspeed = 0;
    
    if (state == 4 && moveCount < 30)
        _ramwall = true;
}

if (instance_place(x, y + vspeed, obj_floor))
{
    vspeed = 0;
    
    if (state == 4 && moveCount < 30)
        _ramwall = true;
}

if (_ramwall)
{
    moveCount = 25;
    speed = 0;
    
    for (var i = 0; i < 8; i++)
    {
        with (bodySegs[i])
            shake = 8 * sign((i % 2) - 0.5);
    }
}
