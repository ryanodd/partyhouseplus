event_inherited();
hp = 5;
on_surface = 0;
moveDir = 0;
gravDir = 270;

if (place_meeting(x, y + 8, obj_floor))
{
    moveDir = 180;
    gravDir = 270;
}
else if (place_meeting(x, y - 8, obj_floor))
{
    moveDir = 180;
    gravDir = 90;
}
else if (place_meeting(x + 8, y, obj_floor))
{
    moveDir = 270;
    gravDir = 0;
}
else if (place_meeting(x - 8, y, obj_floor))
{
    moveDir = 90;
    gravDir = 180;
}

shooting_time = 100;
shooting_dir = 0;
image_speed = 0.2;
worth = 20;
