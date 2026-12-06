depth = (camera_get_view_y(view_get_camera(0)) + 216) - y - 12;

if (hp < 1)
{
    n = rand(1, 10);
    
    if (n < 9)
    {
        for (i = 0; i < 5; i++)
        {
            ob = instance_create(x, y, o37___MoonDrop);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
        }
    }
    else if (n == 9)
    {
        ob = instance_create(x, y, o37__MoonIngot);
        ob.direction = rand(1, 360);
        ob.speed = rand(5, 10) * 0.1;
    }
    else
    {
        ob = instance_create(x, y, o37__Meat);
        ob.direction = rand(1, 360);
        ob.speed = rand(5, 10) * 0.1;
    }
    
    instance_destroy();
}
