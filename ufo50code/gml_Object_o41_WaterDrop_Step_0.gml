event_inherited();

if (!madeSound && y >= (camera_get_view_y(view_get_camera(0)) - 160))
{
    with (o41_Game)
        scrSfx(soundWaterDrop, 60);
    
    madeSound = true;
}

if (y >= 900)
    breakOnGround = true;
