repeat (20)
{
    var ds = instance_create(scrRandom(room_width), scrRandom(480), o41_DustSpeck);
    ds.image_speed = 0;
    ds.image_index = 1;
}

alarm[0] = 30;
