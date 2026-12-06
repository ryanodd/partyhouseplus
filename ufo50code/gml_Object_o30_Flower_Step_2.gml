if (spawnTimer)
{
    if (spawnTimer >= 16)
        image_index = 0;
    else if (spawnTimer >= 8)
        image_index = 1;
    else
        image_index = 2;
}
else if (disappearTimer >= 500)
{
    if (disappearTimer >= 572)
        image_index = 0;
    else if (disappearTimer >= 564)
        image_index = 1;
    else if (disappearTimer >= 556)
        image_index = 2;
    else
        image_index = 4;
}
else if (timer <= 220)
{
    image_index = 3;
}
else if (timer <= 300)
{
    image_index = 4;
}
else
{
    image_index = 5;
}

if (!spawnTimer)
    depth = 400 - y;
else
    depth = 400 - y - 16;
