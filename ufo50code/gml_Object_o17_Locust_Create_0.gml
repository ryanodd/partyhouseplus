event_inherited();
depth = 60;
hp = 900;
big = true;
scoreVal = 200;
blinkSprite = s17_LocustDamage;
fireTimerMax = 9;
fireTimer = fireTimerMax;
stopY = 16;

if (x < 108)
    moveCount2 = 1.5707963267948966;

if (x < (camera_get_view_x(view_get_camera(0)) + 96))
    x = camera_get_view_x(view_get_camera(0)) + 96;

if (x > ((camera_get_view_x(view_get_camera(0)) + 384) - 96))
    x = (camera_get_view_x(view_get_camera(0)) + 384) - 96;

depth = 70;
