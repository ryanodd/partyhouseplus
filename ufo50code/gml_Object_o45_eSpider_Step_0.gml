event_inherited();

if (instance_exists(oTextBox))
{
    speed = 0;
    path_end();
    exit;
}

if (sleepCount > 0)
{
    sleepCount -= 1;
    
    if (sleepCount == 0)
    {
        obj = instance_create(x, y - 16, o45_Alert);
        obj.img = 2;
        mode = 8;
        state = 0;
        moveCount = 120;
        alarm[1] = spotTime;
    }
}

if (hp < 1 || sleepCount > 0)
{
    path_end();
    
    if (speed > 0)
        speed -= 0.2;
    
    if (hp < 1)
    {
        with (o45_entityRespawn)
        {
            if (spawnFrom == other.id)
                spawnFully = false;
        }
        
        event_user(0);
    }
}
else if (invincibility > 0)
{
    if (speed > 0)
        speed -= 0.2;
    
    state = 0;
    moveCount = 20;
}
else if (state == 0)
{
    sprite_index = s45_eSpider;
    speed = 0;
}
else if (state == 1)
{
    if (!sfxTrig)
    {
        with (o45__Game)
            scrSfx(soundSpiderAlerted, 40, false, false);
        
        sfxTrig = true;
    }
    
    sprite_index = s45_eSpiderAlert;
    
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        sfxTrig = false;
        state = 2;
    }
}
else if (state == 2)
{
    sprite_index = s45_eSpiderMove;
    speed = 4;
}

obj = instance_place(x + hspeed, y, obj_floor);

if (verify(obj))
{
    if (hspeed > 0)
        x = obj.x - 8;
    else if (hspeed < 0)
        x = obj.x + obj.sprite_width + 8;
    
    state = 0;
    speed = 0;
    alarm[1] = 1;
}

obj = instance_place(x, y + vspeed, obj_floor);

if (verify(obj))
{
    if (vspeed > 0)
        y = obj.y - 8;
    else if (vspeed < 0)
        y = obj.y + obj.sprite_height + 8;
    
    state = 0;
    speed = 0;
    alarm[1] = 1;
}

if (instance_place(x + hspeed, y, obj_floor) || (x + hspeed) < o45__Game.areaX || (x + hspeed) > (o45__Game.areaX + o45__Game.areaWidth))
{
    state = 0;
    speed = 0;
    alarm[1] = 1;
}

if (instance_place(x, y + vspeed, obj_floor) || (y + vspeed) < o45__Game.areaY || (y + vspeed) > (o45__Game.areaY + o45__Game.areaHeight))
{
    state = 0;
    speed = 0;
    alarm[1] = 1;
}
