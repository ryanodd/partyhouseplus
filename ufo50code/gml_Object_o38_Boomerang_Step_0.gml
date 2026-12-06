sine += 2;
spd -= dec;
xdist += lengthdir_x(spd, dir);
ydist += lengthdir_y(spd, dir);
var distSin = dsin(sine) * 20;
var xside = lengthdir_x(distSin, dir + (90 * face));
var yside = lengthdir_y(distSin, dir + (90 * face));
x = round(xstart + xside + xdist);
y = round(ystart + yside + ydist);

if (verify(dad))
{
    if (spd < 0)
        dir -= (angle_difference(dir, point_direction(dad.x, dad.y, x - xside, y - yside)) * 0.05);
    
    if (sine >= 330)
    {
        var ll = (sine - 330) / 30;
        x = lerp(x, dad.x, ll);
        y = lerp(y, dad.y, ll);
    }
}

if (td++ == 2)
    td = 0;

for (var i = 12; i > 0; i--)
{
    xd[i] = xd[i - 1];
    yd[i] = yd[i - 1];
    imgd[i] = imgd[i - 1];
}

xd[0] = x;
yd[0] = y;
imgd[0] = image_index;

if (sine > 350)
{
    with (dad)
        shot = false;
    
    instance_destroy();
}
