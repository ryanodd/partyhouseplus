event_inherited();

if (onGround && inWater)
{
    scr29_Explode(s29_PlantPart);
    instance_destroy();
    exit;
}

if (onGround)
{
    scr29_Explode(s29_PlantPart);
    instance_destroy();
    exit;
}

timer++;

if (timer % 4)
    image_angle += 90;

scr29_Swim();
var _xv = camera_get_view_x(view_get_camera(0));

if (x < (_xv - 8) || x > (_xv + 384 + 8) || y > (camera_get_view_y(view_get_camera(0)) + 216 + 8))
    instance_destroy();
