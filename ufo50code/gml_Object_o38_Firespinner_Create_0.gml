depth = 30;
rot = 0;
rdir = scrChoose(-1, 1);

for (var i = 0; i < 8; i++)
{
    t[i] = 0;
    var odir = i * 45;
    var xo = round(x + lengthdir_x(72, odir));
    var yo = round(y + lengthdir_y(72, odir));
    orb[i] = instance_create(xo, yo, o38_Bullet13);
    orb[i].free = false;
}
