if (screenTrig == 1)
{
    fruit = instance_nearest(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108, o03_Fruit);
    
    if (verify(fruit))
    {
        xx = fruit.x;
        yy = fruit.y;
    }
    else
    {
        instance_destroy();
        exit;
    }
    
    screenTrig = 2;
    phase = 1;
}

if (phase == 1)
{
    if (instance_place(x, y, o03_Ufo))
    {
        with (o03_Mas)
            scrSfx(soundCoffee, 70);
        
        phase = 2;
    }
}
else if (phase == 2)
{
    if (t < 6)
    {
        t++;
    }
    else
    {
        fruit.phase = 1;
        instance_destroy();
    }
}
