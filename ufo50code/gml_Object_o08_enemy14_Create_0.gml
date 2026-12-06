event_inherited();
shrapnel = 7;
explosionType = 1;
msp = 0.8;
acc = 0;
aimOff = scrIRandom(7) * 45;

if (instance_exists(oPlayer))
{
    var _dir = point_direction(oPlayer.x, oPlayer.y, x, y);
    xsp = lengthdir_x(1, _dir);
    ysp = lengthdir_y(1, _dir);
}

for (var i = 15; i >= 0; i--)
{
    xTail[i] = x;
    yTail[i] = y;
    zTail[i] = z;
}

for (var i = 0; i < 2; i++)
{
    tail[i] = instance_create(x, y, o08_enemy07tail);
    tail[i].x = x;
    tail[i].y = y;
    tail[i].z = z;
    tail[i].dad = id;
    tail[i].shrapnel = shrapnel;
    tail[i].sprite_index = s08_enemy14tail;
    
    with (tail[i])
        scr08_perspective();
}
