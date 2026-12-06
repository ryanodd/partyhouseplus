with (o26__Game)
    scrSfx(soundExtendGet, 80);

if (verify(obj))
    obj.val = 1100;

var _x;

if (type == CHAR_BOY)
    _x = camera_get_view_x(view_get_camera(0));
else
    _x = (camera_get_view_x(view_get_camera(0)) + 384) - 64;

repeat (4)
    instance_create(_x + rand(0, 64), camera_get_view_y(view_get_camera(0)), o26_fxConfetti);

myLives++;
livesProgress++;
