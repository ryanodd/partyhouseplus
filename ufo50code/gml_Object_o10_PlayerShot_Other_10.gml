mute(soundExplode[0]);
mute(soundExplode[1]);
mute(soundExplode[2]);
scrSfx(soundExplode[scrChoose(0, 1, 2)], 30, false, false);
instance_create(x, y, oFX_WhiteBall);

with (o10_fxBubbleSmall)
    instance_destroy();

if (object_index == o10_pShotBuster)
{
    var i = 0;
    
    while (i < 360)
    {
        with (instance_create(x + lengthdir_x(12, i), y + lengthdir_y(12, i), o10_fxBubbleSmall))
        {
            direction = i;
            speed = 1;
            friction = 0.1;
            life = 10 + scrIRandom(4);
        }
        
        i += (40 + scrIRandom(20));
    }
}
else
{
    var i = 0;
    
    while (i < 360)
    {
        with (instance_create(x + lengthdir_x(8, i), y + lengthdir_y(8, i), o10_fxBubbleSmall))
        {
            speed = 1 + scrIRandom(2);
            friction = 0.1;
            life = 10 + scrIRandom(4);
        }
        
        i += (20 + scrIRandom(20));
    }
}

instance_destroy();
