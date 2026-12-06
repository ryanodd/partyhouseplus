if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

event_inherited();

if (state != UnknownEnum.Value_4 && state != UnknownEnum.Value_5)
    attackCount = 0;

scr35_EnemyDecideAttack();
idleTime = hp * 2;

if (!inForeground)
    moveKind = 1;

if (inForeground)
    moveKind = 2;

scr35_EnemyDecideJumpIn(3, 2, 2);
scr35_EnemyStep(false, false, false, false, false, false, false, false);

enum UnknownEnum
{
    Value_4 = 4,
    Value_5
}
