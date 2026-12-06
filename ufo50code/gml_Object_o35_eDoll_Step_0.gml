if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

event_inherited();

if (state == UnknownEnum.Value_4 && hpPrev > hp)
    stunCount = min(stunCount, 20);

scr35_EnemyDecideAttack();
scr35_EnemyDecideJumpIn(3, 2, 0);
scr35_EnemyStep(false, false, false, false, false, false, false, false);
hpPrev = hp;

enum UnknownEnum
{
    Value_4 = 4
}
