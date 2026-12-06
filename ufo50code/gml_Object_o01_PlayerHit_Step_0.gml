if (instance_exists(o01__Player))
{
    if (faceLeft)
    {
        x = o01__Player.x - xOff;
        y = o01__Player.y;
    }
    else
    {
        x = o01__Player.x + xOff;
        y = o01__Player.y;
    }
}
