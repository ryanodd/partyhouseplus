var _viewx = camera_get_view_x(view_get_camera(0));
var _onscreen;

if (x < (_viewx - 64) || x > (_viewx + 384 + 64))
    _onscreen = false;
else
    _onscreen = true;

visible = _onscreen;

if (!_onscreen)
    exit;

var floorAbove = collision_rectangle(x + 8, y - 8, x + 9, y - 7, oJPlat____Floor, 0, 1);
var floorBelow = collision_rectangle(x + 8, y + 24, y + 9, y + 25, oJPlat____Floor, 0, 1);

if (floorAbove == -4 && floorBelow == -4)
    image_index = 5;
else if (floorAbove == -4)
    image_index = 3;
else if (floorBelow == -4)
    image_index = 4;
