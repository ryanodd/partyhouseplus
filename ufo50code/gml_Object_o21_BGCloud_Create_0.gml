if (!verify(o21_Game))
    exit;

foreground = false;
timer = 0;
image_speed = 0;
image_index = scrChoose(0, 1, 2);
event_user(0);
dir = scrChoose(-1, 1);
oldWind = o21_Game.windDirection;

if (o21_Game.psychedelicClouds)
    color = scrChoose(2, 3, 4, 7, 9, 12, 14);
else
    color = false;

depth = 400;
