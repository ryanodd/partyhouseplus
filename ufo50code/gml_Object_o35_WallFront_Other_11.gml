var _facing_dir = o35_Game.pDir;
spriteCheckX = o35_Game.pX + lengthdir_x(1, _facing_dir);
spriteCheckY = o35_Game.pY + lengthdir_y(1, _facing_dir);
event_user(0);
Wsprite = spriteCheckDraw;

if (Wsprite == -1)
    visible = false;
else
    visible = true;
