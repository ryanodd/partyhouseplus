event_inherited();
type = ENEMY_MEGA;
hpStart = 70;
hp = hpStart;
damage = 12;
minionGen = 0;
canBlock = true;
myBloodSprite = s09_fxBloodBlack;

if (!instance_exists(o09__Game))
    exit;

if (!o09__Game.survivalMode)
{
    alarm[9] = 1800;
    alarm[10] = 120;
}
