if (scr07_CheckEnemyFreeze(true, true, false))
    exit;

invincibility = 9999;
speed = origSpeed;

if (direction == 0)
{
    if (!instance_place(x + checkDist, y, o07_Path))
    {
        if (instance_place(x, y - checkDist, o07_Path))
            direction = 90;
        else if (instance_place(x, y + checkDist, o07_Path))
            direction = 270;
        else
            direction = 180;
    }
}
else if (direction == 90)
{
    if (!instance_place(x, y - checkDist, o07_Path))
    {
        if (instance_place(x + checkDist, y, o07_Path))
            direction = 0;
        else if (instance_place(x - checkDist, y, o07_Path))
            direction = 180;
        else
            direction = 270;
    }
}
else if (direction == 180)
{
    if (!instance_place(x - checkDist, y, o07_Path))
    {
        if (instance_place(x, y - checkDist, o07_Path))
            direction = 90;
        else if (instance_place(x, y + checkDist, o07_Path))
            direction = 270;
        else
            direction = 0;
    }
}
else if (direction == 270)
{
    if (!instance_place(x, y + checkDist, o07_Path))
    {
        if (instance_place(x + checkDist, y, o07_Path))
            direction = 0;
        else if (instance_place(x - checkDist, y, o07_Path))
            direction = 180;
        else
            direction = 90;
    }
}
