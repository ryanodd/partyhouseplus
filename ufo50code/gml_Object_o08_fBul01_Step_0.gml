scr08_perspective();
depth -= 1;

if (speed < 0.5)
    speed += 0.01;

if (t++ == 120)
{
    instance_destroy();
    exit;
}
