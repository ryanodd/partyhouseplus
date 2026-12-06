depth = (camera_get_view_y(view_get_camera(0)) + 216) - y - 8;
x = clamp(x, o45__Game.areaX + 40, (o45__Game.areaX + o45__Game.areaWidth) - 40);
y = clamp(y, o45__Game.areaY + 64, (o45__Game.areaY + o45__Game.areaHeight) - 40);
