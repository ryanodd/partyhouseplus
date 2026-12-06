image_index += progress;
depth += progress;

if (image_index == sprite_get_number(sprite_index) || image_index < 0)
{
    instance_destroy();
    exit;
}

alarm[0] = 10;
