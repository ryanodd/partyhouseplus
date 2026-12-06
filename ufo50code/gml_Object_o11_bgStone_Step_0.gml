y += ysp;

if (ysp < 2)
{
    ysp *= 1.1;
    ysp = min(ysp, 2);
}

if (t++ >= 40)
{
    instance_destroy();
    exit;
}
