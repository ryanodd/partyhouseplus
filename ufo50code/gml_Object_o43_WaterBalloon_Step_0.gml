event_inherited();

if (zHeight <= 0)
{
    scrSfx(o43_Game.soundSplash, 75);
    var xx = (floor(x / 16) * 16) + 8;
    var yy = (floor(y / 16) * 16) + 8;
    var prePuddle = instance_position(xx, yy, o43_WaterPuddle);
    
    if (prePuddle)
    {
        with (prePuddle)
            instance_destroy();
    }
    
    instance_create(xx, yy, o43_WaterPuddle);
    scrFX(s43_Tears, 1/3, xx, yy);
    instance_destroy();
}
