for (var i = 0; i <= 3; i++)
{
    if (instance_exists(car[i]))
    {
        var yOff = (yDrawOffset + 1 + i) % 2;
        car[i].x = x + 24 + (16 * i);
        car[i].yDrawOffset = yOff;
    }
}
