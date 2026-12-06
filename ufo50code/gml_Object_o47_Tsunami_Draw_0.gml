if (imgindex >= 0 && imgindex <= 20)
    draw_sprite(sprite_index, clamp(imgindex, 0, 6), x, y + (clamp(imgindex, 0, 15) * 3.5));

if (imgindex >= 6.5)
{
    instance_create(x, y + 6, o47_TsunamiSplash);
    instance_destroy();
}

if (imgindex <= 2)
    imgindex += 0.05;
else
    imgindex += 0.075;
