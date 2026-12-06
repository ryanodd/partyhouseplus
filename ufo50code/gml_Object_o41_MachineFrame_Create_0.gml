image_speed = 0;
depth = 80;

for (var i = 0; i < 7; i++)
{
    for (var j = 0; j < 5; j++)
    {
        var part = instance_create(x + (i * 16), y + (j * 16), o41_MachinePart);
        
        if (i == 6 && j == 4)
        {
            with (part)
                sprite_index = scrChoose(s41_MachinePart1, s41_MachinePart2);
        }
        else if (i == 6)
        {
            with (part)
                sprite_index = scrChoose(s41_MachinePart1, s41_MachinePart2, s41_MachinePart3);
        }
        else if (j == 4)
        {
            with (part)
                sprite_index = scrChoose(s41_MachinePart1, s41_MachinePart2, s41_MachinePart4);
        }
        else
        {
            with (part)
                sprite_index = scrChoose(s41_MachinePart1, s41_MachinePart2, s41_MachinePart3, s41_MachinePart4);
        }
    }
}

instance_create(x - 8, y - 8, o41_Platform128);
