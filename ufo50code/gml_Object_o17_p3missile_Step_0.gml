event_inherited();

if (t++ >= 6)
{
    t = 0;
    var xfx = round(x + lengthdir_x(4, direction + 180));
    var yfx = round(y + lengthdir_y(4, direction + 180));
    scrFX(sFX_HitSmall, 0.5, xfx, yfx);
}

if (homeDelay > 0)
{
    homeDelay--;
    exit;
}

var enemy = instance_nearest(x, y, oEnemy);
var dist = 9999;

if (instance_exists(enemy))
{
    if (enemy.x >= 0 && enemy.x <= 384 && enemy.y >= 0 && enemy.y <= 216)
        dist = distance_to_point(enemy.x, enemy.y);
}

if (dist < 32)
    move_towards_point(enemy.x, enemy.y, 2);
else if (dist < 64)
    move_towards_point(enemy.x, enemy.y, 3);
else if (dist < 96)
    move_towards_point(enemy.x, enemy.y, 4);
else if (dist < 128)
    move_towards_point(enemy.x, enemy.y, 5);

if (direction < 23 || direction > 337)
    image_index = 0;
else if (direction < 68)
    image_index = 1;
else if (direction < 113)
    image_index = 2;
else if (direction < 158)
    image_index = 3;
else if (direction < 203)
    image_index = 4;
else if (direction < 248)
    image_index = 5;
else if (direction < 293)
    image_index = 6;
else if (direction < 338)
    image_index = 7;
