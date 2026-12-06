if (state == STATE_DEAD)
{
    visible = false;
    speed = 0;
    qSpeed = 0;
    tripCount = 0;
    alarm[0] = 1000;
    x = 0;
    exit;
}

if (tTripSfx != -1)
{
    if (tTripSfx-- <= 0)
    {
        tripSfx = -1;
        tTripSfx = -1;
    }
}

if (tripCount)
{
    if (z >= 0)
    {
        z = 0;
        zVel = 0;
        speed = approach(speed, 0, 0.01);
        
        if (poison && x > (camera_get_view_x(view_get_camera(0)) + 192) && speed == 0)
        {
            var deadObj = instance_create(x, y, o14_QDead);
            deadObj.depth = depth;
            deadObj.body = body;
            deadObj.nose = nose;
            deadObj.drugs = drugs;
            state = STATE_DEAD;
        }
        else if (state == STATE_RACING && speed == 0)
        {
            if (stunCount)
                stunCount--;
            else
                tripCount--;
        }
    }
    else
    {
        zVel = approach(zVel, 3, 0.1);
        z += zVel;
    }
    
    if (y < 80)
    {
        y = 80;
        direction -= 90;
    }
    else if (y > 192)
    {
        y = 192;
        direction += 90;
    }
}
else if (state == STATE_FINISHED)
{
    speed = approach(speed, 0, 0.001);
}
else if (state == STATE_STARTING)
{
    speed = 0;
}
else if (state == STATE_RACING)
{
    if (drugs)
    {
        if (changeDirCount > 0)
        {
            changeDirCount--;
        }
        else
        {
            direction = rand(-70, 70);
            changeDirCount = 100;
        }
    }
    else
    {
        direction = 0;
    }
    
    var spd = qSpeed / 100;
    
    if (spd < 0.1)
        spd = 0.1;
    
    speed = spd;
}

if (y < 80)
{
    y = 80;
    direction -= 90;
}
else if (y > 192)
{
    y = 192;
    direction += 90;
}

var otherRacer = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, o14_QRacer, 0, 1);

if (otherRacer != -4)
{
    if (!tripCount)
    {
        scrSfx(sfx_bonk00, 40);
        alarm[0] = 1;
        direction = point_direction(otherRacer.x, otherRacer.y, x, y);
        instance_create(x, y, oFX_Pow);
    }
}

var obst = instance_place(x, y, o14_Obstacle);

if (obst != -4)
{
    if (z == 0 && !obst.safe && !tripCount)
    {
        tripSfx = obst.type;
        tTripSfx = 5;
        
        if (obst.speed > 0)
        {
            obst.direction = point_direction(x, y, obst.x, obst.y);
            obst.speed *= 0.5;
            
            if (obst.type == 2)
                obst.speed *= 0.25;
            
            obst.z = -1;
            obst.zVel = -3;
            
            if (obst.speed > 0)
                direction = point_direction(obst.x, obst.y, x, y);
            
            alarm[0] = 1;
        }
        else
        {
            obst.direction = rand(-89, 89);
            
            if (obst.type == 2)
                obst.direction = rand(-45, 45);
            
            obst.speed = rand(6, 8);
            obst.z = -1;
            obst.zVel = -3;
            var r = rand(0, 10);
            
            if (r < clumsy)
            {
                if (obst.speed > 0)
                    direction = point_direction(obst.x, obst.y, x, y);
                
                alarm[0] = 1;
            }
        }
        
        instance_create(obst.x, obst.y, oFX_Pow);
        obst.safe = true;
        
        with (obst)
            alarm[0] = 3;
    }
}

var explode = collision_rectangle(bbox_left - 8, bbox_top - 8, bbox_right + 8, bbox_bottom + 8, o14_Explosion, 0, 0);

if (explode != -4 && !tripCount && alarm[0] > 1)
{
    direction = point_direction(explode.x, explode.y, x, y);
    alarm[0] = 1;
    instance_create(x, y, oFX_Pow);
}
