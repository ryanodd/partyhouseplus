if (!place_meeting(x, y - 1, o40_Ladder))
    instance_create(x, y, oCliff);

with (instance_place(x, y + 1, oCliff))
    instance_destroy();

depth = 110;
visible = false;
