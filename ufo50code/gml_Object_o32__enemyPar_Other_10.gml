var xt = floor((x - 16) / 8) * 8;
var yt = floor((y - 16) / 8) * 8;
var hole = instance_create(xt, yt, o32_FxPothole);

with (hole)
{
    if (!place_meeting(x, y, oBlockPar) && !place_meeting(x, y, o32_dWaterWay) && !place_meeting(x, y, o32_FxPothole))
        visible = true;
}

var edir = scrIRandomRange(0, 23) * 15;

for (var i = 0; i < 4; i++)
{
    var ddir = edir + (90 * i);
    var xfx = round(x + lengthdir_x(6, ddir));
    var yfx = round(y + lengthdir_y(6, ddir));
    var fx = scrFX(sFX_ExplosionSmall, 1/3, xfx, yfx);
    fx.direction = ddir;
    fx.speed = 1;
}

instance_destroy();
