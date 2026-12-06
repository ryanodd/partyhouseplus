repeat (50)
{
    var ds = instance_create(scrRandom(room_width), scrRandom(room_height), o41_DustSpeck);
    ds.image_speed = 0;
    ds.image_index = 0;
}

alarm[0] = 30;
