if (o35_Game.gameState != UnknownEnum.Value_1 || instance_exists(oTextBox) || (o35_Game.gameState == UnknownEnum.Value_2 && o35_Game.spellPosCount > 1))
{
    image_index -= image_speed;
    exit;
}

event_inherited();
scr35_EnemyDecideAttack();
scr35_EnemyDecideJumpIn(4, 0.5, -1);
idleTime = hp * 2;

if (!inForeground)
    moveKind = 1;

if (inForeground)
    moveKind = 2;

scr35_EnemyStep(false, false, false, false, false, false, false, false);

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
