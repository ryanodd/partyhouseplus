var _viewx = camera_get_view_x(view_get_camera(0));
var _onscreen;

if (x < (_viewx - 64) || x > (_viewx + 384 + 64))
    _onscreen = false;
else
    _onscreen = true;

visible = _onscreen;

if (!_onscreen)
    exit;

var floorLeft = collision_rectangle(x - 8, y + 8, x - 7, y + 9, oJPlat____Floor, 0, 1);
var floorRight = collision_rectangle(x + 24, y + 8, x + 25, y + 9, oJPlat____Floor, 0, 1);

if (floorLeft == -4 && floorRight == -4)
    image_index = 5;
else if (floorLeft == -4)
    image_index = 3;
else if (floorRight == -4)
    image_index = 4;

depth = 100;
