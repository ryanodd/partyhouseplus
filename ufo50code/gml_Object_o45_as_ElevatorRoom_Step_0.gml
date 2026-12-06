if (o45__Game.currLevel != 2)
    exit;

elevator_BG_pos = (elevator_BG_pos + elevator_speed) % 216;
visible = true;

if (elevator_spawn_number < 18)
{
    if (o45__Game.modeTransition == 0)
        elevator_speed = approach(elevator_speed, 2, 0.1);
}
else if (instance_number(o45__EnemyMoveable) < 1)
{
    var _n = -4;
    instance_activate_object(o45_as_ElevatorDoor);
    
    with (o45_as_ElevatorDoor)
    {
        if (x > o45__Game.areaX && x < (o45__Game.areaX + o45__Game.areaWidth))
            _n = id;
    }
    
    if (_n != -4)
    {
        if (_n.y > (camera_get_view_y(view_get_camera(0)) + 216))
            _n.y = 0;
        
        if (_n.y < camera_get_view_y(view_get_camera(0)))
            elevator_speed = approach(elevator_speed, 2, 1);
        else if (_n.y < ((camera_get_view_y(view_get_camera(0)) + 216) - 88))
            elevator_speed = approach(elevator_speed, 1, 1);
        else
            elevator_speed = 0;
    }
}

if (elevator_spawn_count < 100)
{
    if (o45__Game.state == 1 && o45__Game.hp > 0)
        elevator_spawn_count++;
}
else if (elevator_spawn == 0 && instance_number(o45__EnemyMoveable) < 4 && (camera_get_view_y(view_get_camera(0)) + ((other.elevator_BG_pos + 70) % 216)) < (camera_get_view_y(view_get_camera(0)) + 162))
{
    elevator_distance_curr = 0;
    elevator_spawn = 0;
    
    if (elevator_spawn_number == 5 || elevator_spawn_number == 12)
    {
        if (instance_number(o45_eJetpacker) < 1)
        {
            var _eType = o45_eJetpacker;
            var _count = 1;
            var _xoff = 0;
            
            if (elevator_spawn_number == 12)
            {
                _count = 2;
                _xoff = -1;
            }
            
            repeat (_count)
            {
                with (instance_create(camera_get_view_x(view_get_camera(0)) + 192 + (96 * _xoff), camera_get_view_y(view_get_camera(0)) + 32, _eType))
                {
                    faceLeft = x != camera_get_view_x(view_get_camera(0));
                    state = 0;
                    hspd = 1;
                    image_speed = 0;
                    _xoff = -_xoff;
                    array_push(other.spawned_enemies, id);
                }
            }
            
            elevator_spawn_number++;
        }
    }
    else if (elevator_spawn_number < 18)
    {
        var _eType = scrChoose(o45_eGrunt, o45_eNader);
        
        with (instance_create(camera_get_view_x(view_get_camera(0)) + scrChoose(0, 384), camera_get_view_y(view_get_camera(0)) + ((elevator_BG_pos + 70) % 216), _eType))
        {
            faceLeft = x != camera_get_view_x(view_get_camera(0));
            state = -1;
            hspd = 1;
            
            if (_eType == o45_eGrunt)
                sprite_index = s45_eGruntWalk;
            else
                sprite_index = s45_eNaderWalk;
            
            image_speed += 0.2;
            array_push(other.spawned_enemies, id);
        }
        
        elevator_spawn_number++;
    }
}

elevator_distance_total += elevator_speed;
elevator_spawn = approach(elevator_spawn, 2, 0.02);

with (o45_as_ElevatorDoor)
{
    y += other.elevator_speed;
    depth = other.depth - 1;
}

with (o45__pAsimov)
{
    x = clamp(x, camera_get_view_x(view_get_camera(0)) + 80, (camera_get_view_x(view_get_camera(0)) + 384) - 108);
    y = clamp(y, camera_get_view_y(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 216);
    xprevious = x;
    yprevious = y;
}

with (o45__EnemyMoveable)
{
    if (hp > 0 && sprite_index != s45_eJetpacker)
    {
        if (x < (camera_get_view_x(view_get_camera(0)) + 80) || x > ((camera_get_view_x(view_get_camera(0)) + 384) - 108) || (other.elevator_spawn < 1 && state == -1))
        {
            hspd = lerp(-1, 1, xstart == camera_get_view_x(view_get_camera(0)));
            vspd = 0;
            var _m = lerp(camera_get_view_x(view_get_camera(0)) + 80, (camera_get_view_x(view_get_camera(0)) + 384) - 108, xstart != camera_get_view_x(view_get_camera(0)));
            x = lerp(xstart, _m, other.elevator_spawn);
            
            if (other.elevator_spawn < 0.5)
            {
                y = camera_get_view_y(view_get_camera(0)) + ((other.elevator_BG_pos + 70) % 216);
                ystart = y;
            }
            else
            {
                y = lerp(ystart, (camera_get_view_y(view_get_camera(0)) + 216) - 48, (other.elevator_spawn - 0.5) * 2) + lengthdir_y(32, 180 * ((other.elevator_spawn - 0.5) * 2));
                
                if (sprite_index == s45_eGruntJump || sprite_index == s45_eGruntWalk || sprite_index == s45_eGruntStand)
                    sprite_index = s45_eGruntJump;
                else if (sprite_index == s45_eNaderJump || sprite_index == s45_eNaderWalk || sprite_index == s45_eNaderStand)
                    sprite_index = s45_eNaderJump;
            }
            
            if (other.elevator_spawn >= 1)
                state = 1;
            
            yprevious = y;
        }
        else
        {
            x = clamp(x, camera_get_view_x(view_get_camera(0)) + 86, (camera_get_view_x(view_get_camera(0)) + 384) - 112);
            y = clamp(y, camera_get_view_y(view_get_camera(0)) + 96, (camera_get_view_y(view_get_camera(0)) + 216) - 48);
            xprevious = x;
        }
    }
}

with (o45__EnemyMoveable)
{
    if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 128))
        instance_destroy();
}

if (elevator_spawn == 2)
    elevator_spawn = 0;
