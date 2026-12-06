image_speed = 0;
depth = 230;

if (!instance_place(x, y - 16, o29_ElevatorRail))
    image_index = 1;
else
    image_index = 0;

if (!instance_place(x, y + 16, o29_ElevatorRail))
    instance_create(x, y + 16, o29_ElevatorBottom);
