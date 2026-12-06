var _viewx = camera_get_view_x(view_get_camera(0));

if (x < (_viewx - 32) || x > (_viewx + 384 + 32))
    visible = false;
else
    visible = true;

if (frozen)
    exit;

if (sprite_index != objSprite)
    sprite_index = objSprite;

if (objAnimated)
{
    image_speed = 0.1;
}
else
{
    image_speed = 0;
    image_index = objImage;
}
