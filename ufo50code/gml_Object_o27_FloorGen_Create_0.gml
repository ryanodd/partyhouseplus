n = rand(0, 1);
size = rand(0, 7);

while (size == o27__Game.lastFloorStar)
    size = rand(0, 7);

o27__Game.lastFloorStar = size;

if (n == 0)
    strTemp = "11110000001001000000100100000011110000000000000000000000000000000000000000000000";
else if (n == 1)
    strTemp = "01100000001111000000111100000001100000000000000000000000000000000000000000000000";
else if (n == 2)
    strTemp = "01100000001111000000111100000001100000000000000000000000000000000000000000000000";

if (size >= 4)
{
    x = o27__Game.arenaX + (rand(0, o27__Game.arenaWidth - 4) * 16);
    y = o27__Game.arenaY + (rand(0, o27__Game.arenaHeight - 4) * 16);
}

if (size == 0)
{
    for (j = 0; j < o27__Game.arenaHeight; j++)
        instance_create(o27__Game.arenaX + 16, o27__Game.arenaY + (16 * j), o27__FloorStar);
}
else if (size == 1)
{
    for (j = 0; j < o27__Game.arenaHeight; j++)
        instance_create((o27__Game.arenaX + (o27__Game.arenaWidth * 16)) - 32, o27__Game.arenaY + (16 * j), o27__FloorStar);
}
else if (size == 2)
{
    for (i = 0; i < o27__Game.arenaWidth; i++)
        instance_create(o27__Game.arenaX + (16 * i), o27__Game.arenaY + 16, o27__FloorStar);
}
else if (size == 3)
{
    for (i = 0; i < o27__Game.arenaWidth; i++)
        instance_create(o27__Game.arenaX + (16 * i), (o27__Game.arenaY + (o27__Game.arenaHeight * 16)) - 32, o27__FloorStar);
}
else
{
    for (j = 0; j < 8; j += 1)
    {
        for (i = 1; i < 11; i += 1)
        {
            tile = string_char_at(strTemp, i + (j * 10));
            xpos = x + ((i - 1) * 16);
            ypos = y + (j * 16);
            
            if (tile == "1")
                instance_create(xpos, ypos, o27__FloorStar);
        }
    }
}

instance_destroy();
