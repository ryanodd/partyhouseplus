image_speed = 0;
image_index = 0;
var explode = instance_place(x, y, o29__ExplosionBig);

if (explode != -4)
{
    scr29_Explode(s29_Brick);
    instance_destroy();
}
