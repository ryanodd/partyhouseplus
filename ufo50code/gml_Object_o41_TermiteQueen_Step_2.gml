event_inherited();

if (!verify(o41_Game))
    exit;

var isDepressed = true;

if (is_array(o41_Game.npcMemory))
{
    for (var i = 0; i < array_length(o41_Game.npcMemory); i++)
    {
        if (o41_Game.npcMemory[i] == completedMemory)
            isDepressed = false;
    }
}

if (isDepressed)
{
    image_index = 0;
    image_speed = 0;
}
