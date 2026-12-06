event_inherited();

with (myBody)
{
    sprite_index = s06_RhinoBodyRed;
    image_speed = 0.05;
}

with (myHead)
{
    sprite_index = s06_RhinoHeadRed;
    image_speed = 0;
}

time_source_start(time_source_create(time_source_game, 1, time_source_units_frames, function()
{
    var _inBush = place_meeting(x, y, o06_Bush);
    
    with (myBody)
        visible = !_inBush;
    
    with (myHead)
        visible = !_inBush;
}));
flatX = x;
flatY = y;
