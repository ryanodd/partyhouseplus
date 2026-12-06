if (!scrOnScreenEx(0))
{
    instance_destroy();
    exit;
}

ysp += 0.05;
ysp = min(ysp, 2);
var f = scrMovGrav(ysp);

if (f > 0)
{
    scrSfx(sfx_burn00, 40, false, false);
    var b = instance_create(x, y - 4, o11_Bullet01);
    b.sprite_index = s11_Fire;
    b.image_speed = 1/3;
    b.depth = 5;
    b.t = 225;
    instance_destroy();
}
