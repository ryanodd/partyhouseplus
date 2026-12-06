if (t++ >= 6)
{
    t = 0;
    rot = scrWrap(rot - (90 * face), 360);
}

x += (face * 0.5);
ySpeed += 0.2;
y += ySpeed;

if (y > ((camera_get_view_y(view_get_camera(0)) + 216) - 8))
    instance_destroy();
