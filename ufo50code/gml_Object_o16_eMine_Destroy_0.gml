var _xview = camera_get_view_x(view_get_camera(0));

if (x < _xview)
    exit;

if (x > (_xview + 384))
    exit;

var _yview = camera_get_view_y(view_get_camera(0));

if (y < _yview)
    exit;

if (y > (_yview + 224))
    exit;

if (dir == 0)
{
    var b = instance_create(x, y + 8, o16_Firetrail);
    b.dir = 180;
    b.face = -1;
    b = instance_create(x + 8, y + 8, o16_Firetrail);
    b.dir = 0;
    b.face = 1;
}
else if (dir == 90)
{
    var b = instance_create(x + 8, y + 8, o16_Firetrail);
    b.dir = 270;
    b.face = -1;
    b = instance_create(x + 8, y, o16_Firetrail);
    b.dir = 90;
    b.face = 1;
}
else if (dir == 180)
{
    var b = instance_create(x + 8, y, o16_Firetrail);
    b.dir = 0;
    b.face = -1;
    b = instance_create(x, y, o16_Firetrail);
    b.dir = 180;
    b.face = 1;
}
else
{
    var b = instance_create(x, y, o16_Firetrail);
    b.dir = 90;
    b.face = -1;
    b = instance_create(x, y + 8, o16_Firetrail);
    b.dir = 270;
    b.face = 1;
}
