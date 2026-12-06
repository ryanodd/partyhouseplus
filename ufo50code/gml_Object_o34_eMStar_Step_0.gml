if (global.halfTime == 0)
    dir += 1;

dir += 1;

if (dir >= 360)
    dir -= 360;

if (loopP == 0)
{
    for (i = 0; i < 2; i++)
    {
        if (instance_exists(mine[i]))
        {
            mine[i].x = x + lengthdir_x(40, dir + (180 * i));
            mine[i].y = y + lengthdir_y(40, dir + (180 * i));
        }
    }
}
else
{
    for (i = 0; i < 3; i++)
    {
        if (instance_exists(mine[i]))
        {
            mine[i].x = x + lengthdir_x(40, dir + (120 * i));
            mine[i].y = y + lengthdir_y(40, dir + (120 * i));
        }
    }
}
