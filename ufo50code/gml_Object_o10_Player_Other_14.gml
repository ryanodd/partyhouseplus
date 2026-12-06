if (global.textboxExists)
    exit;

if (visible && hurt == 0)
{
    scrSfx(sfx_damage03, 55);
    wallBlink = 0;
    dashing = false;
    dashTime = 0;
    var _dir = point_direction(other.x, other.y, x, y);
    xVel = lengthdir_x(4, _dir);
    yVel = lengthdir_y(4, _dir);
    alarm[11] = 4;
}
