if (x < (camera_get_view_x(view_get_camera(0)) + 384))
{
    with (o09_eCoolDance)
    {
        obj = instance_create(x, y, o09_eCool);
        obj.state = 0;
        obj.moveCount = 40;
        instance_destroy();
    }
    
    with (o09__eGruntDance)
    {
        obj = instance_create(x, y, o09__eGrunt);
        obj.state = 0;
        obj.moveCount = 40;
        instance_destroy();
    }
    
    instance_destroy();
}
