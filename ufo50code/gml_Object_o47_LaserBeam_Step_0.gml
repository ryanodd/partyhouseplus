if (state == 0)
{
    if (image_index >= 4)
    {
        with (o47_Control)
            scrSfx(soundLaserPyramidShoot, 61);
        
        image_index = 4;
        image_speed = 0.5;
        mask_index = sprite_index;
        state = 1;
    }
}
else
{
    image_index = max(image_index, 4);
}
