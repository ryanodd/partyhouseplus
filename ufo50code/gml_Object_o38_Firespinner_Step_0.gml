rot += ((1/3) * rdir);

if (rot < 0)
    rot += 360;

if (rot >= 360)
    rot -= 360;

for (var i = 0; i < 8; i++)
{
    var odir = rot + (i * 45);
    var xo = round(x + lengthdir_x(72, odir));
    var yo = round(y + lengthdir_y(72, odir));
    
    if (instance_exists(orb[i]))
    {
        orb[i].x = xo;
        orb[i].y = yo;
    }
    else if (t[i]++ >= 210)
    {
        t[i] = 0;
        orb[i] = instance_create(xo, yo, o38_Bullet13);
        orb[i].free = false;
    }
}
