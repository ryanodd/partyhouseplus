if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

event_inherited();
scr35_EnemyDecideAttack();
scr35_EnemyDecideJumpIn(3, 2, 1);
scr35_EnemyDecideJumpOut(2, hpMax * 0.25, true, true);
scr35_EnemyStep(false, false, false, false, false, false, false, false);
