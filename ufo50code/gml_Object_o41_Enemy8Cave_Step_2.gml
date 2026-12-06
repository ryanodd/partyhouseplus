if (disableMovement)
    exit;

event_inherited();

if (commandStop)
    image_speed = 0;
else
    image_speed = 0.1;

if (verify(obj))
{
    if (obj.on)
    {
        obj.sprite_index = obj.carrySprite;
        objShiftY = (obj.y - obj.bbox_top) + 8;
    }
}
