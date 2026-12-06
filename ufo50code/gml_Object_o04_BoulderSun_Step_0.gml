if (!o04_Game)
    exit;

if (timer)
{
    timer--;
    image_index = 1;
    
    if (timer == 0)
    {
        image_index = 0;
        
        with (o04_LandSwamp)
        {
            scrSfx(o04_Game.soundLandChange, 60);
            var n = instance_create(x, y, o04_LandSwampDried);
            n.image_index = 0;
            instance_destroy();
        }
    }
}

if (lightUp)
{
    lightUp--;
    image_index = 1;
    
    if (lightUp == 0)
    {
        image_index = 0;
        
        with (o04_Game)
            scr04_ChangeState(STATE_ENDING);
    }
}
