if (place_meeting(x + hspeed, y, obj_floor))
    hspeed *= -1;

if (place_meeting(x, y + vspeed, obj_floor))
    vspeed *= -1;

speed = approach(speed, 0.2, 0.1);

if (alarm[0] < 120)
    visible = alarm[0] % 2;
