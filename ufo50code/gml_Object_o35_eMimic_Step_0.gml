if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

event_inherited();
scr35_EnemyDecideAttack();
scr35_EnemyDecideJumpIn(3, 0, 0);
scr35_EnemyStep(false, false, true, false, false, false, false, false);

if (state == UnknownEnum.Value_3)
    event_user(0);

enum UnknownEnum
{
    Value_3 = 3
}
