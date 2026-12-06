if (verify(o51_Player))
{
    if (o51_Player.x < (x - 48))
        image_index = 1;
    else if (o51_Player.x > (x + 40))
        image_index = 2;
    else
        image_index = 0;
}
