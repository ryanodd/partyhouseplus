event_inherited();

if (!nullDeath)
{
    var rot = scrIRandomRange(0, 35) * 10;
    
    for (var i = 0; i < 5; i++)
    {
        var rdir = rot + (72 * i);
        var xs = round(x + lengthdir_x(16, rdir));
        var ys = round(y + lengthdir_y(16, rdir));
        var obj = instance_create(xs, ys, o17_Asteroid);
        obj.direction = rdir;
        obj.speed = scrRandomRange(0.5, 1.5);
    }
    
    var r = scrIRandomRange(2, 5);
    
    repeat (r)
    {
        var fx = instance_create(x + scrIRandomRange(-12, 12), y + scrIRandomRange(-12, 12), o17_Debris);
        fx.sprite_index = s17_AsteroidDebris;
        fx.image_index = scrChoose(0, 1);
    }
}
