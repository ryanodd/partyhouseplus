if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

event_inherited();
var _attacking = scr35_EnemyDecideAttack();

if (_attacking == 1)
{
    attackModNum = (attackModNum + 1) % (attackTypes + 1);
}
else if (_attacking == 0)
{
    if (attackModNum <= 1)
        attackCurr = 0;
    else
        attackCurr = 1;
}

scr35_EnemyDecideJumpIn(3, 2, 1);
scr35_EnemyDecideJumpOut(2, hpMax * 0.25, false, false);

if (state == UnknownEnum.Value_0)
    state = scrChoose(UnknownEnum.Value_1, UnknownEnum.Value_2);

scr35_EnemyStep(false, false, false, false, false, false, false, false);

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2
}
