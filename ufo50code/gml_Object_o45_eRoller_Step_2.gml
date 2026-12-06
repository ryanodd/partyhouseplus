depth = (camera_get_view_y(view_get_camera(0)) + 216) - y;

if (hp <= 0)
{
    with (instance_create(x, y, o45_eRollerDead))
        sprite_index = s45_hux_eRollerHit;
    
    instance_destroy();
}
