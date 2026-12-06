if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

event_inherited();

if (attackCount > 0 || attackDelay > 0 || y == (room_height - 64 - (16 * !inForeground)))
    scr35_EnemyDecideAttack();

if (y == (room_height - 64 - (16 * !inForeground)))
{
    if (instance_number(o35_eDoll) < 1)
        scr35_EnemyDecideJumpIn(2, 4, 0);
    
    scr35_EnemyDecideJumpOut(3, hpMax * 0.8, false, false);
}

scr35_EnemyStep(false, false, false, false, false, false, false, false);
