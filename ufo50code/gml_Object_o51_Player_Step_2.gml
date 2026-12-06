event_inherited();
var _flood = false;

with (o51_Toilet)
{
    if (saveState[0] >= 2)
        _flood = true;
}

if (instance_place(x, y, o51_FloodTop) && _flood)
    sprite_index = s51_PlayerSwim;
else
    sprite_index = s51_Player;
