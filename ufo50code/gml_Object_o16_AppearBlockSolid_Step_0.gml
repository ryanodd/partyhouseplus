t++;

if (t == 3)
{
    image_index = 1;
    
    for (var i = 0; i < 4; i++)
    {
        var xx = lengthdir_x(16, 90 * i);
        var yy = lengthdir_y(16, 90 * i);
        var o = instance_place(x + xx, y + yy, o16_AppearBlock);
        
        with (o)
        {
            if (state == 0)
            {
                instance_create(x, y, o16_AppearBlockSolid);
                instance_destroy();
            }
        }
    }
}

if (t > 300)
{
    var obj = instance_create(x, y, o16_AppearBlock);
    obj.state = 10;
    obj.visible = true;
    instance_destroy();
}
