if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

event_inherited();
scr35_EnemyDecideAttack();
scr35_EnemyDecideJumpIn(3, 2, 2);

if (!instance_exists(o35_eBroodQueen))
    scr35_EnemyDecideJumpOut(3, hpMax * 0.5, true, true);

scr35_EnemyStep(false, false, false, false, false, false, false, false);
