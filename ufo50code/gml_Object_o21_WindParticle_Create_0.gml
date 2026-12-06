if (!verify(o21_Game))
    exit;

timer = 0;
depth = 1000;
image_speed = 0;
image_index = o21_Game.windTheme;

if (o21_Game.windTheme == 4)
    color = scrChoose(2, 3, 7, 9, 12, 14);
else
    color = false;
