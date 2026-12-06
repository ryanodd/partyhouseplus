depth = 90;
image_speed = 0;
ang = 0;
var con = 0;

if (place_meeting(x - 1, y, o46_Railroad))
    con += 2;

if (place_meeting(x, y - 1, o46_Railroad))
    con += 4;

if (place_meeting(x + 1, y, o46_Railroad))
    con += 8;

if (place_meeting(x, y + 1, o46_Railroad))
    con += 16;

if (con == 10)
{
    image_index = 1;
}
else if (con == 20)
{
    image_index = 2;
}
else if (con == 24)
{
    image_index = 3;
    ang = 1;
}
else if (con == 18)
{
    image_index = 4;
    ang = 2;
}
else if (con == 6)
{
    image_index = 5;
    ang = 3;
}
else if (con == 12)
{
    image_index = 6;
    ang = 4;
}
else
{
    image_index = 7;
}

if (y == 0 || y == (room_height - 16))
    image_index = 2;
