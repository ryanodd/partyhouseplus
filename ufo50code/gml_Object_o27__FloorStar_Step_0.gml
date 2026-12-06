if (o27__Game.state == -1 || o27__Game.state == -99)
    exit;

if (life > 0)
{
    life -= 1;
}
else
{
    if (!winFlash)
    {
        with (o27__Game)
            makeMush = true;
    }
    
    instance_destroy();
}

if (life <= 120)
    active = true;
