TYPE_CAVEMAN = 0;
TYPE_SPEAR_I = 1;
TYPE_ROCK_I = 2;
TYPE_FIREBALL_I = 3;
TYPE_SPEAR_II = 4;
TYPE_BOW = 5;
TYPE_ROCK_II = 6;
TYPE_WHEEL = 7;
TYPE_FIREBALL_II = 8;
TYPE_TAR = 9;
scr44_SetupEntities(1, -1, -4);
type = 0;
active = true;
faceLeft = false;
fireBuff = 0;
enemyTracked = -4;
t = 16;
tUpgradeFx = 0;
tFireBuffFx = 0;
tFireBuffFxMax = 40;

for (var i = 0; i < 4; i++)
{
    var xx = x + 8 + lengthdir_x(16, i * 90);
    var yy = y + 8 + lengthdir_y(16, i * 90);
    
    if (position_meeting(xx, yy, o44__Fire))
    {
        tFireBuffFx = tFireBuffFxMax;
        break;
    }
}

depth = (camera_get_view_y(view_get_camera(0)) + 216) - y - 16;
macross = 0;
