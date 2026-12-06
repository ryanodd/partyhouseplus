if (!visible || state == -1 || o27__Game.state == -99)
{
    speed = 0;
    exit;
}

if (o27__Game.state == -2)
{
    if (o27__Game.tutFreeze)
    {
        speed = 0;
        exit;
    }
}

if (instance_exists(oTextBox))
{
    skipFrame = true;
    exit;
}

if (skipFrame)
{
    skipFrame = false;
    exit;
}
