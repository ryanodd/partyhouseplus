event_inherited();

if (vspeed < 3)
    vspeed += 0.05;

if (direction > 240)
    image_index = 1;

if (place_meeting(x, y, oBlockPar))
{
    x += lengthdir_x(speed, -direction);
    y += lengthdir_y(speed, -direction);
    instance_create(x, y, o46_eSpear);
    instance_destroy();
}
