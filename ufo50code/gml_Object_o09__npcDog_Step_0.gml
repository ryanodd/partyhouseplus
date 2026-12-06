if (!instance_exists(o09__Game))
{
    speed = 0;
    exit;
}

var _xv = camera_get_view_x(view_get_camera(0));

if (state == 999 || o09__Game.state == o09__Game.GAMESTATE_DIED)
{
    scr09_SetAnim(UnknownEnum.Value_2, 1, 4, 5);
    faceLeft = true;
    vspeed = 0;
    hspeed = -4;
    state += 1;
    exit;
}
else if (state == 1000)
{
    if (x < (_xv - 192))
        instance_destroy();
    
    exit;
}

dist = 99999;
targetNearest = instance_nearest(x, y, o09__eGrunt);

if (instance_exists(targetNearest))
{
    if (targetNearest.x > (_xv + 16))
        dist = point_distance(x, y, targetNearest.x, targetNearest.y);
}

if (!instance_exists(targetNearest) || dist > 128 || targetNearest.hp < 1 || targetNearest.x < (_xv + 16) || targetNearest.x > ((_xv + 384) - 16))
{
    target = instance_nearest(x, y, oPlayer);
    goodBoy = true;
}
else if (targetNearest.type == ENEMY_TENTACLE)
{
    if (!goodBoy)
    {
        target = instance_nearest(x, y, oPlayer);
        goodBoy = true;
    }
}
else
{
    target = targetNearest;
    goodBoy = false;
}

if (animState != UnknownEnum.Value_15 && !instance_exists(target))
{
    speed = 0;
    exit;
}

if (deathDrop)
{
    if (animState != UnknownEnum.Value_15)
        scr09_SetAnim(UnknownEnum.Value_14, 15, 15, -1);
    
    zVel = 0;
    
    if (vspeed < 6)
        vspeed += grav;
    
    if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 32))
        instance_destroy();
    
    exit;
}

if (chargeCount > 0)
    chargeCount -= 1;

if (animState != UnknownEnum.Value_13 && stunCount > 0)
{
    scr09_SetAnim(UnknownEnum.Value_14, 15, 15, -1);
    stunCount -= 1;
    
    if (stunCount == 0)
        scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
    else
        exit;
}

if (animState == UnknownEnum.Value_13 || animState == UnknownEnum.Value_14)
    exit;

if (hp <= 0 && animState != UnknownEnum.Value_15 && z == 0)
{
    speed = 0;
    scr09_SetAnim(UnknownEnum.Value_16, 18, 18, -1);
}

if (animState == UnknownEnum.Value_15)
{
}
else if (animState == UnknownEnum.Value_16)
{
    if (z == 0 && zVel == 0)
    {
        speed = 0;
        
        if (floorCount > 0)
        {
            floorCount -= 1;
        }
        else if (hp < 1)
        {
            with (o09__Game)
                scrSfx(soundDogRunAway, 70);
            
            state = 999;
            exit;
        }
        else
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
            state = 0;
            moveCount = 30;
            target = -4;
        }
    }
}
else if (state == 0)
{
    speed = 0;
    
    if (instance_exists(target))
    {
        if (target.visible)
        {
            if (x > target.x)
                faceLeft = true;
            else
                faceLeft = false;
            
            if (x < o09__Game.areaX || x < (camera_get_view_x(view_get_camera(0)) - 32))
            {
                state = 1;
            }
            else if (dist < 64 && target.z != 0)
            {
                state = 4;
                moveCount = 30;
            }
            else if (goodBoy && point_distance(x, y, target.x, target.y) < 48 && target.z == 0)
            {
                state = 5;
                moveCount = 60;
            }
            else if (!goodBoy && abs(target.x - x) < 32 && abs(target.y - y) < 12 && target.animState != UnknownEnum.Value_15 && target.z == 0)
            {
                image_index = 0;
                
                if (combo < 3)
                {
                    scr09_SetAnim(UnknownEnum.Value_4, 5, 6, 10);
                }
                else if (combo == 3)
                {
                    scr09_SetAnim(UnknownEnum.Value_5, 7, 9, 10);
                }
                else
                {
                    scr09_SetAnim(UnknownEnum.Value_6, 10, 12, 10);
                    combo = 0;
                }
                
                state = 100;
            }
            else if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                target = instance_nearest(x, y, oPlayer);
                goodBoy = true;
                state = 1;
                moveCount = 80;
            }
            
            if (instance_place(x + hspeed, y, obj_floor))
                hspeed = 0;
            
            if (instance_place(x, y + vspeed, obj_floor))
                vspeed = 0;
        }
    }
}
else if (state == 1)
{
    if (target == -4 || !instance_exists(target))
    {
        state = 0;
    }
    else if (animState != UnknownEnum.Value_4 && animState != UnknownEnum.Value_13)
    {
        if (x > (target.x + 16))
            direction = point_direction(x, y, target.x + 16, target.y);
        else
            direction = point_direction(x, y, target.x - 16, target.y);
        
        speed = walkSpeed * 2;
        
        if (abs(target.x - x) < 20 && abs(target.y - y) < 8)
        {
            state = 0;
            moveCount = 10;
        }
        else if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            state = 0;
            moveCount = rand(30, 50);
        }
    }
}
else if (state == 2)
{
    if (target == -4 || !instance_exists(target))
    {
        state = 0;
    }
    else if (animState != UnknownEnum.Value_4 && animState != UnknownEnum.Value_13)
    {
        speed = walkSpeed;
        vspeed = rand(0, 3) - rand(0, 3);
        
        if (x < (target.x - 32))
            state = 21;
        else if (x > (target.x + 32))
            state = 22;
        else
            state = 1;
    }
}
else if (state == 21)
{
    if (target == -4 || !instance_exists(target))
    {
        state = 0;
    }
    else if (animState != UnknownEnum.Value_4 && animState != UnknownEnum.Value_13)
    {
        speed = walkSpeed;
        
        if (x < (target.x + 64))
            direction = 0;
        else
            state = 0;
        
        if (x > target.x)
            faceLeft = true;
        else
            faceLeft = false;
    }
}
else if (state == 22)
{
    if (target == -4 || !instance_exists(target))
    {
        state = 0;
    }
    else if (animState != UnknownEnum.Value_4 && animState != UnknownEnum.Value_13)
    {
        speed = walkSpeed;
        
        if (x > (target.x - 64))
            direction = 180;
        else
            state = 0;
        
        if (x > target.x)
            faceLeft = true;
        else
            faceLeft = false;
    }
}
else if (state == 3)
{
    if (target == -4 || !instance_exists(target))
    {
        state = 0;
        exit;
    }
    else
    {
        speed = 1;
        
        if (y > target.y)
            direction = 90;
        else
            direction = 270;
    }
    
    state = 31;
}
else if (state == 31)
{
    if (moveCount > 0)
        moveCount -= 1;
    else
        state = 0;
}
else if (state == 4)
{
    if (target == -4 || !instance_exists(target))
    {
        state = 0;
        exit;
    }
    else
    {
        speed = 1;
        direction = point_direction(target.x, target.y, x, y);
    }
    
    moveCount = 30;
    state = 31;
}
else if (state == 5)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        state = rand(2, 4);
        moveCount = 80;
    }
}
else if (state == 100)
{
    if (animState == UnknownEnum.Value_0)
    {
        chargeCount = chargeCountMax;
        moveCount = 60;
        state = 0;
    }
}
else if (state == 200)
{
    speed = 0;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        direction = point_direction(x, y, target.x, target.y);
        speed = 4;
        moveCount = 80;
        state = 201;
    }
}
else if (state == 201)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
        chargeCount = chargeCountMax;
        moveCount = 60;
        state = 0;
    }
}
else if (state == 300)
{
    speed = 0;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        direction = point_direction(x, y, target.x, target.y);
        zVel = 4;
        z = 1;
        scr09_SetAnim(UnknownEnum.Value_8, 26, 26, -1);
        speed = 2;
        state = 301;
    }
}
else if (state == 301)
{
    if (z <= 0)
    {
        scr09_SetAnim(UnknownEnum.Value_9, 27, 27, -1);
        speed = 0;
        chargeCount = chargeCountMax;
        moveCount = 60;
        state = 302;
    }
}
else if (state == 302)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
        chargeCount = chargeCountMax;
        moveCount = 60;
        state = 0;
    }
}

if (zVel > -6)
    zVel -= grav;

z += zVel;

if (z <= 0)
{
    z = 0;
    zVel = 0;
    
    if (abs(zVel) < 2)
        zVel = 0;
    else
        zVel = -zVel * 0.5;
    
    if (animState == UnknownEnum.Value_15)
        scr09_SetAnim(UnknownEnum.Value_16, 18, 18, -1);
    
    if (animState == UnknownEnum.Value_16)
    {
        if (abs(hspeed) < 0.2)
            hspeed = 0;
        else
            hspeed = approach(hspeed, 0, 0.5);
    }
}
else if (animState == UnknownEnum.Value_16)
{
    scr09_SetAnim(UnknownEnum.Value_15, 17, 17, -1);
}

if (hspeed > 0 && instance_place(x + 16 + hspeed, y, obj_floor))
    hspeed = 0;

if (hspeed < 0 && instance_place((x - 16) + hspeed, y, obj_floor))
    hspeed = 0;

if (vspeed > 0 && instance_place(x, y + 8 + vspeed, obj_floor))
    vspeed = 0;

if (vspeed < 0 && instance_place(x, (y - 8) + vspeed, obj_floor))
    vspeed = 0;

if (z == 0)
{
    if (instance_place(x + hspeed, y, o09___Hole))
        hspeed = 0;
    
    if (instance_place(x, y + vspeed, o09___Hole))
        vspeed = 0;
}

if (comboCount > 0)
    comboCount -= 1;
else
    combo = 0;

if (animState != UnknownEnum.Value_15 && state < 100)
{
    if (speed > 0)
    {
        if (animState == UnknownEnum.Value_0)
            scr09_SetAnim(UnknownEnum.Value_2, 1, 4, 10);
    }
    else if (animState == UnknownEnum.Value_2)
    {
        scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
    }
}

enum UnknownEnum
{
    Value_0,
    Value_2 = 2,
    Value_4 = 4,
    Value_5,
    Value_6,
    Value_8 = 8,
    Value_9,
    Value_13 = 13,
    Value_14,
    Value_15,
    Value_16
}
