image_speed = 0.025;

for (var i = 0; i < 4; i++)
{
    var xx = x + 8 + lengthdir_x(16, i * 90);
    var yy = y + 8 + lengthdir_y(16, i * 90);
    var tower = instance_position(xx, yy, o44__Tower);
    
    if (tower)
        tower.tFireBuffFx = tower.tFireBuffFxMax;
}

depth = (camera_get_view_y(view_get_camera(0)) + 216) - y - 16;
