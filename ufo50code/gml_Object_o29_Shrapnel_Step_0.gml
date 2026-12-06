event_inherited();
timer++;

if ((timer % 4) == 0)
    image_angle += 90;

if (instance_place(x, y, o29__Water))
    scrJPlat_ChangePhysics(id, 0.08, 2, 0, 0.74, 0.04, 1, 1.3);
else
    scrJPlat_RestorePhysics(id);

if (instance_place(x, y, o29__Water) && sprite_index == s29_WaterDrop)
    instance_destroy();

if (instance_place(x, y, o29__Water) && instance_place(x, y, oJPlat___Wall))
    instance_destroy();

var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

if (x > (_xv + 384 + 16))
    instance_destroy();

if (x < (_xv - 16))
    instance_destroy();

if (y > (_yv + 216 + 16))
    instance_destroy();

if (y < (_yv - 16))
    instance_destroy();

if (timer > 40)
    instance_destroy();

while (instance_number(o29_Shrapnel) > limit)
{
    var obj = instance_find(o29_Shrapnel, 0);
    
    with (obj)
        instance_destroy();
}
