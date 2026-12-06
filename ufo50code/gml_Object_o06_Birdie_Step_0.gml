if (isFlying)
{
    depth = 0;
    sprite_index = s06_BirdieFly;
    image_speed = 0.2;
    
    if (z < 160)
    {
        z += 2;
        x += (image_xscale * 2);
    }
    else
    {
        with (scr06_GainStrokes(val))
        {
            x = other.xstart;
            y = other.ystart;
        }
        
        scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -100, scrString("birdie_found"), scrStringFormat(scrString("strokes_gain_x"), val), "");
        instance_destroy();
    }
}
