t = 0;
rot = 90;
spread = 0;
yy = y;
ytop = y - 16;
ysp = 0;
spin = 40;
spindir = 1;

if (verify(oPlayer))
{
    if (oPlayer.x < x)
        spindir = -1;
}

for (var i = 0; i < 3; i++)
{
    witem[i] = instance_create(x, y, o24_Item);
    witem[i].type = "WEAPON";
    witem[i].num = i;
    witem[i].dad = id;
    witem[i].hubbed = true;
    witem[i].visible = false;
    
    if (verify(o24_Player))
    {
        if (o24_Player.weaponCurr == i)
        {
            witem[i].type = "SCORE";
            witem[i].num = 2;
            witem[i].canCollect = false;
        }
    }
}

depth = 5;
