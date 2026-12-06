var flickerColor = false;

if (onFire)
{
    isFlickering = false;
    image_index = 1;
}
else if (timer >= (TIME_TO_SPAWN - 88) && (floor(timer / 8) % 2) == 1)
{
    isFlickering = false;
    var spawnObj = ds_list_find_value(threatBag, threatIndex);
    
    if (spawnObj == o29_Seed)
        image_index = 2;
    else if (spawnObj == o29_Fireball)
        image_index = 1;
    else
        image_index = 3;
}
else
{
    isFlickering = false;
    flickerColor = false;
    image_index = 0;
}

if (faceDirection == -1)
    scrFlicker(id, flickerColor, 8, 8, x, y, 1, 1, 0);
else
    scrFlicker(id, flickerColor, 8, 8, x + 16, y, -1, 1, 0);
