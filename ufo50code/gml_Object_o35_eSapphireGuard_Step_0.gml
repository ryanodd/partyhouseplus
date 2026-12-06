if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

event_inherited();
scr35_EnemyDecideAttack();
scr35_EnemyDecideJumpIn(2, 3, 1);
scr35_EnemyDecideJumpOut(2, hpMax * 0.5, true, false);
scr35_EnemyStep(false, false, false, false, false, false, false, false);
