if (fightMode >= 4)
    bgFade = min(bgFade + 0.04, fightMode - 2);
else
    bgFade = 0;

event_inherited();

if (o35_Game.debugOn)
    draw_text(x, y, fightMode);
