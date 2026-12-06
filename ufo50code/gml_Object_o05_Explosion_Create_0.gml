event_inherited();
scr05_InitConstants();
image_speed = 0.2;
obj = instance_place(x, y, o05_Piece);

if (obj)
{
    if (obj.type == PIECE_HOLE)
        instance_destroy();
}

depth = room_height - y - 1;
