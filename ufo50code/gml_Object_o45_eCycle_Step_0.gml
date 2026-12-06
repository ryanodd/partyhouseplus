event_inherited();

if (state == -99)
{
    sprite_index = s45_hux_eShmupCycleCrash;
    image_speed = 0;
    
    if (x < (camera_get_view_x(view_get_camera(0)) + 192))
    {
        if (image_index == 0)
        {
            if (hp <= 0)
            {
                with (instance_create(x, y - 16, o45_eRollerDead))
                {
                    sprite_index = s45_hux_eShmupCycleDie;
                    depth = other.depth - 1;
                }
                
                image_index = 1;
            }
        }
    }
    else
    {
        image_index = 0;
    }
    
    direction = 180;
    speed = 2;
    exit;
}
else if (state == 0)
{
    sprite_index = s45_hux_eShmupCycle;
    
    if (x > (camera_get_view_x(view_get_camera(0)) + 288))
    {
        direction = 180;
        speed = 1;
    }
    else
    {
        speed = 0;
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            state = 100;
            moveCount = 30;
        }
    }
}
else if (state == 1)
{
    sprite_index = s45_hux_eShmupCycle;
    speed = 1;
    
    if (place_meeting(x - 64, y, o45__EnemyRoad))
        speed = 0.25;
}
else if (state == 100)
{
    sprite_index = s45_hux_eShmupCycleShoot;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        with (o45__Game)
            scrSfx(soundEnemyShotNormal, 80, false, false);
        
        state = 101;
        moveCount = 30;
        
        with (instance_create(x - 24, y, o45_eBullet))
        {
            direction = point_direction(x, y, o45__pHux.x, o45__pHux.y);
            
            if (direction < 150)
                direction = 150;
            else if (direction > 210)
                direction = 210;
            
            speed = 4;
            z = 40;
            image_blend = c_black;
        }
    }
}
else if (state == 101)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        state = 1;
        
        if (mode == 1)
            direction = 200;
        else if (mode == 2)
            direction = 160;
        
        moveCount = 60;
    }
}
