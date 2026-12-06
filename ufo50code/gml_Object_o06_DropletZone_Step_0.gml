var _xv = camera_get_view_x(view_get_camera(0));

if (x > (_xv + 384 + 64) || (x + (image_xscale * 16)) < (_xv - 64))
{
    visible = false;
    exit;
}

var _yv = camera_get_view_y(view_get_camera(0));

if (y > (_yv + 216 + 64) || (y + (image_yscale * 16)) < (_yv - 64))
{
    visible = false;
    exit;
}

visible = true;
var spawnDrops = false;

with (o06_zPlayer)
{
    if (isMoving)
    {
        other.tracking_player = true;
    }
    else if (other.tracking_player)
    {
        spawnDrops = true;
        other.tracking_player = false;
    }
}

if (!spawnDrops)
    exit;

for (var i = 0; i < (ds_list_size(dropletChosen) - 1); i++)
    instance_create(x + (ds_list_find_value(dropletListX, ds_list_find_value(dropletChosen, i)) * 16) + 8, y + (ds_list_find_value(dropletListY, ds_list_find_value(dropletChosen, i)) * 16) + 8, o06_WaterDroplet);

event_user(0);
