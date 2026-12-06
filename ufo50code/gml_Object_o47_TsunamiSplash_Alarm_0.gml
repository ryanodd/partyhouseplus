alarm[0] = 1;
y += ysp;

if (ysp == 0)
    instance_destroy();

if (y > (room_height - 32))
{
    ysp = 0;
    alarm[0] = 5;
}
