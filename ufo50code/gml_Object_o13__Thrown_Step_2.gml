sprite_index = objSprite;

if (frozen)
    exit;

event_inherited();

if (objAnimated)
{
    image_speed = 0.1;
}
else
{
    image_speed = 0;
    image_index = objImage;
}
