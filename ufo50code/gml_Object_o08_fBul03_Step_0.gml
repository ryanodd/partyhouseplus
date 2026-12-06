scr08_perspective();
direction += 5;

if (speed < 2)
    speed += 0.05;

if (t++ >= 75)
{
    instance_destroy();
    exit;
}
