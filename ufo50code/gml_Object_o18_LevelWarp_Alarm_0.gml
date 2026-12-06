obj = instance_create(x + 8, y + 8, oFX_Ring);
obj.direction = 90;
obj.speed = 1;
obj.depth = (camera_get_view_y(view_get_camera(0)) + 216) - y - 1;
alarm[0] = 10;
