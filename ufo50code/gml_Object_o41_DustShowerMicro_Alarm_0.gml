if (verify(o41_Game) && !o41_Game.timeStop)
{
    repeat (5)
    {
        var ds = instance_create(0 + scrRandom(room_width), 0, o41_DustSpeck);
        ds.image_speed = 0;
        ds.image_index = 1;
    }
}

alarm[0] = 30;
