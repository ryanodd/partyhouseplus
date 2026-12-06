event_inherited();
image_speed = 0.2;
face = 1;
ydir = 1;

if (instance_exists(oPlayer))
{
    if (oPlayer.x <= x)
        face = -1;
}
