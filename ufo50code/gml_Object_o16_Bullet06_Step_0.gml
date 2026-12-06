ysp += 0.075;
ysp = min(ysp, 4);
var wall1 = instance_place(x + xsp, y, oBlockPar);
var wall2 = instance_place(x, y + ysp, oBlockPar);

if (instance_exists(wall1))
{
    if (wall1.object_index != o16_SoftplatA && wall1.object_index != o16_SoftplatB)
    {
        blink = 2;
        xsp *= -1;
    }
}

if (instance_exists(wall2))
{
    if (wall2.object_index != o16_SoftplatA && wall2.object_index != o16_SoftplatB)
    {
        ysp = -(ysp * 0.7);
        ysp = max(ysp, -1.8);
        blink = 2;
        
        if (bounce++ == 2)
        {
            instance_destroy();
            exit;
        }
    }
}

x += xsp;
y += ysp;

if (y > (camera_get_view_y(view_get_camera(0)) + 224))
    instance_destroy();
