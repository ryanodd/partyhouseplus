event_inherited();
state = 0;
t = 0;
image_speed = 0;
extendedRange = true;
miscCount = 0;
turnClockwise = false;

if (x < (camera_get_view_x(view_get_camera(0)) + 192))
    turnClockwise = true;

trail = true;

for (var i = 10; i >= 0; i--)
{
    xTrail[i] = x;
    yTrail[i] = y;
}
