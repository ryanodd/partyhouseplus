if (state == 0)
{
    if (camera_get_view_y(view_get_camera(0)) >= 1344)
    {
        with (wall1)
            instance_destroy();
        
        with (wall2)
            instance_destroy();
        
        wall1 = instance_create(x, y, o31_SoftWall);
        wall1.image_yscale = 8;
        wall2 = instance_create(x + 112, y, o31_SoftWall);
        wall2.image_yscale = 8;
        depth = 90;
        state++;
    }
}
