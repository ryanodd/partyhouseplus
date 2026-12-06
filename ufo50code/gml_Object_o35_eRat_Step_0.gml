if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

event_inherited();
var _attackOkay = true;

with (o35__Enemy)
{
    if (state == UnknownEnum.Value_3)
        _attackOkay = false;
}

if (_attackOkay)
    scr35_EnemyDecideAttack();

if (state == UnknownEnum.Value_7 || state == UnknownEnum.Value_8)
    idleTime = 0;
else
    idleTime = 40;

scr35_EnemyDecideJumpIn(4, 2, -1);

if (hp == 0 && y < (152 - (16 * !inForeground)))
{
    y += 2;
    z = (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground) - y;
    image_index = min(image_index, image_number - 2);
}

scr35_EnemyStep(false, false, false, false, false, false, false, false);

enum UnknownEnum
{
    Value_3 = 3,
    Value_7 = 7,
    Value_8
}
