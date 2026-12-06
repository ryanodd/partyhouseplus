if (other.hittable && other.z == 0 && other.x > camera_get_view_x(view_get_camera(0)))
{
    scr09_CreatePow(other.x, other.y - 16);
    other.x += 8;
    other.hspeed = 8;
    other.z = 4;
    other.zVel = 4;
}
