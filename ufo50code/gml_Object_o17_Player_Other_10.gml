scrInputClear();
visible = true;
blink = 160;
alarm[11] = 1;
state = -1;
x = 192;
y = (camera_get_view_y(view_get_camera(0)) + 216) - 4;
direction = 90;
speed = 4;
specialShotCount = 0;
passiveCharge = 0;
p3bombs = 0;

with (o17__EnemyShot)
    instance_destroy();
