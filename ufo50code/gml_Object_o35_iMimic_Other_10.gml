with (o35_Game)
{
    scrSfx(soundEncounter, 80);
    gameState = UnknownEnum.Value_1;
    essenceGained = 0;
}

instance_create(192, camera_get_view_y(view_get_camera(0)) + 216 + 48, o35_Player);
var _enemyObj = instance_create(192, (camera_get_view_y(view_get_camera(0)) + 216) - 64, o35_eMimic);
_enemyObj.state = UnknownEnum.Value_m1;
_enemyObj.inForeground = true;
_enemyObj.depth = 10;
used = true;

if (contain_specific >= 0)
    o35_Game.fightReward = contain_specific;
else
    o35_Game.essenceGained = abs(contain_specific);

instance_destroy();

enum UnknownEnum
{
    Value_m1 = -1,
    Value_1 = 1
}
