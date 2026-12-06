active = !active;

if (active)
{
    if (place_meeting(x, y, o45__pTop) || place_meeting(x, y, o45__EnemyTop) || place_meeting(x, y, o45__ItemTop))
    {
        active = false;
        exit;
    }
    
    with (instance_create(x - 16, y - 24, obj_floor))
    {
        image_xscale = 2;
        image_yscale = 2;
    }
    
    active_time = 120;
    visible = true;
    mp_grid_add_rectangle(o45__Game.pathGrid, x - 8, y - 16, x + 8, y + 4);
    
    with (o45__EnemyTop)
    {
        if (is_undefined(patrolPath))
            continue;
        
        if (path_exists(patrolPath) && path_get_number(patrolPath) > 1)
        {
            for (var i = 1; i < path_get_number(patrolPath); i++)
            {
                if (collision_line(path_get_point_x(patrolPath, i), path_get_point_y(patrolPath, i), path_get_point_x(patrolPath, i - 1), path_get_point_y(patrolPath, i - 1), other.id, false, false))
                {
                    state = 0;
                    moveCount = min(moveCount, 20);
                    path_end();
                }
            }
        }
    }
}
else
{
    with (instance_place(x, y, obj_floor))
        instance_destroy();
    
    visible = false;
    mp_grid_clear_rectangle(o45__Game.pathGrid, x - 8, y - 16, x + 8, y + 4);
}
