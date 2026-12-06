scr08_perspective();
depth -= 1;

if (y < -256 || y > (room_height + 256) || x < -256 || x > (room_width + 256))
{
    instance_destroy();
    exit;
}
