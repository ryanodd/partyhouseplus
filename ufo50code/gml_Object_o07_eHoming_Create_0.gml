event_inherited();
destroyOnImpact = true;
damage = 30;
noLeech = true;
state = 0;
target = -4;
turnClockwise = false;

if (x < (camera_get_view_x(view_get_camera(0)) + 192))
    turnClockwise = true;

miscCount = 0;

if (instance_exists(o07_Player))
    direction = point_direction(x, y, o07_Player.x, o07_Player.y);
