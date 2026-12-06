if (!visible && image_speed != 0)
{
    image_index = lerp(0, image_number - 1, reversed);
    exit;
}
else if (!image_loop && floor(image_index) == lerp(image_number - 1, 0, reversed) && image_speed != 0)
{
    image_speed = 0;
    image_index = lerp(image_number - 1, 0, reversed);
}
else if (reversed)
{
    image_speed = -abs(image_speed);
}

if (floor(frameLast) != floor(image_index))
{
    if (floor(image_index) == soundImageFrame && soundImage != -1)
        scrSfx(soundImage, 50, false);
}

frameLast = image_index;
