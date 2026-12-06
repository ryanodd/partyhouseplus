event_inherited();
gravityTimer++;

if (gravityTimer >= 32)
    gravityOn = true;

timer++;

if (timer >= 40)
{
    timer = 0;
    imageAngle -= 90;
}
else if (timer >= 4)
{
    timer = 0;
    imageAngle += 90;
}
else if (timer >= 4)
{
    timer = 0;
    imageAngle = 0;
}

if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 64))
    instance_destroy();
