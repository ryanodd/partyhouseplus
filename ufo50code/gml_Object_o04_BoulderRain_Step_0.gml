if (!o04_Game)
    exit;

if (timer)
{
    timer--;
    image_index = 1;
    
    if (timer == 0)
    {
        image_index = 0;
        
        with (o04_LandSwampDried)
        {
            scrSfx(o04_Game.soundLandChange, 60);
            n = instance_create(x, y, o04_LandSwamp);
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
        image_index = 0;
}
