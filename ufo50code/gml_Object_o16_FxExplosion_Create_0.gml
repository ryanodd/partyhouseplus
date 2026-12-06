depth = 50;
image_speed = 1/3;

for (var i = 0; i < 4; i++)
{
    var fxdir = 45 + (90 * i);
    var fx = instance_create(round(x + 8 + lengthdir_x(8, fxdir)), round(y + 8 + lengthdir_y(8, fxdir)), o16_FxExplosionSpark);
    fx.direction = fxdir;
    fx.t = 2 + (i * 3);
}
