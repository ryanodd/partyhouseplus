if (sprite_index == s30_PlayerDie2)
{
    instance_destroy();
}
else
{
    sprite_index = s30_PlayerDie2;
    x += 16;
    y += 24;
    image_index = 0;
    image_speed = 0.2;
}
