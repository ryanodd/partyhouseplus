event_inherited();
x -= 2;

if (drop == 0)
{
    var p = scr34_playerfind(x, y);
    
    if (p != -1)
    {
        if (abs(p.x - (x + 16)) < 16 && p.y > y)
            drop = 1;
    }
}
else if (drop == 1)
{
    if (((x - 8) % 16) == 0)
    {
        var bomb = instance_create(x + 16, y + 24, o34_eBomb);
        drop = 2;
    }
}
