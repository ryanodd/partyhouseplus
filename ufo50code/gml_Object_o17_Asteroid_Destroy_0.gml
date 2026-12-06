event_inherited();

if (!nullDeath)
{
    var r = scrIRandomRange(1, 3);
    
    repeat (r)
    {
        var fx = instance_create(x + scrIRandomRange(-12, 12), y + scrIRandomRange(-12, 12), o17_Debris);
        fx.sprite_index = s17_AsteroidDebris;
        fx.image_index = scrChoose(0, 1);
    }
}
