if (!verify(o48_Game))
    exit;

if (disabled)
    exit;

event_inherited();

if (distanceTraveled >= 64)
{
    scrFX(s48_EnemyDieSmall, 0.3, other.x, other.y);
    instance_destroy();
}

if (x <= (camera_get_view_x(view_get_camera(0)) + o48_Game.BORDER_LEFT) || x >= ((camera_get_view_x(view_get_camera(0)) + 384) - o48_Game.BORDER_RIGHT) || y <= (camera_get_view_y(view_get_camera(0)) + o48_Game.BORDER_TOP) || y >= ((camera_get_view_y(view_get_camera(0)) + 216) - o48_Game.BORDER_BOTTOM))
{
    instance_destroy();
    exit;
}

with (o48_Crystals)
{
    var nail = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom + 16, other.id, 0, 1);
    
    if (verify(nail))
    {
        hp--;
        hurtTimer = 24;
        
        if (hp > 0)
        {
            with (o48_Game)
                scrSfx(soundEnemyHit, 45);
        }
        
        scrFX(s48_EnemyDieSmall, 0.3, other.x, other.y);
        
        with (other)
            instance_destroy();
    }
}

var hitWall = instance_place(x, y, oJTopDown_Wall);

if (verify(hitWall))
{
    if (hitWall.object_index != o48_MountainFalse)
    {
        scrFX(s48_EnemyDieSmall, 0.3, x, y);
        instance_destroy();
    }
}
