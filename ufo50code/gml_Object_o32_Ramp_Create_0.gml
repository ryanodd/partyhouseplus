dir = image_angle;

if (image_angle == 90)
{
    y -= 16;
}
else if (image_angle == 180)
{
    y -= 16;
    x -= 16;
}
else if (image_angle == 270)
{
    x -= 16;
}

image_index = image_angle div 90;
image_angle = 0;
image_speed = 0;
visible = false;
