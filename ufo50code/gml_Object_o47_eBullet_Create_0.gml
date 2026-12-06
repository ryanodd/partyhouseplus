event_inherited();
depth = -1000;
speed = 2;
maxspeed = 4;
direction = 270;
var _level = 0;

with (o47_Control)
    _level = level;

if (_level == 0)
    sprite_index = s47_Bul1;
else if (_level == 1)
    sprite_index = s47_Bul2;
else if (_level == 2)
    sprite_index = s47_Bul3;
else if (_level == 3)
    sprite_index = s47_Bul4;

image_speed = 0.25;
