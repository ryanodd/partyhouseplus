scrInitRoom();

if (!instance_exists(o12__Game))
{
    instance_create(room_width + 16, 0, o12__Game);
}
else
{
    with (oGame)
    {
        sprite_index = sFadeBlack;
        image_index = 0;
        image_speed = 0.2;
        fadeOut = false;
    }
}

with (oGame)
    fadeStyle = 1;
