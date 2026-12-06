if (isFlying)
{
    depth = 0;
    sprite_index = s06_EagleFly;
    image_speed = 0;
    
    if (z < 24)
    {
        image_index = 0;
        z += 0.25;
    }
    else if (z < 160)
    {
        if (image_index == 0)
        {
            scrSfx(sfx_boost00c, 70);
            image_index = 1;
        }
        
        z = (round(z / 4) * 4) + 4;
    }
    else
    {
        with (scr06_GainStrokes(val))
        {
            x = other.xstart;
            y = other.ystart;
        }
        
        scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -100, scrString("eagle_found"), scrStringFormat(scrString("strokes_gain_x"), val), "");
        instance_destroy();
    }
}
