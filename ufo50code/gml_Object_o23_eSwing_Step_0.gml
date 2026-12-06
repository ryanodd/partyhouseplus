if (!active)
    exit;

if (!init)
{
    if (!(y >= camera_get_view_y(view_get_camera(0)) && y < (camera_get_view_y(view_get_camera(0)) + 384)))
    {
        instance_destroy();
        exit;
    }
    
    init = true;
}

var swingScale = 16;
time += timeAdd;
xrad = 4 * swingScale;
yrad = 1 * swingScale;
x = xstart + (xrad * sin(time));
y = (ystart - yrad) + (yrad * cos(time * 2));

if (x > xprevious)
    image_index = approach(image_index, 4, 0.05);
else if (x < xprevious)
    image_index = approach(image_index, 0, 0.05);
