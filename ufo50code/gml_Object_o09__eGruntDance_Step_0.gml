if (instance_exists(oPlayer))
{
    if (point_distance(x, y, oPlayer.x, oPlayer.y) < 128)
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
}
