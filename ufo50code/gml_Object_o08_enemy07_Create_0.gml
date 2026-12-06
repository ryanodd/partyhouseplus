event_inherited();
shrapnel = 1;
explosionType = 1;
tt = 0;
mov = false;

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
    
    with (tail[i])
        scr08_perspective();
}
