if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

event_inherited();
scr35_EnemyDecideAttack();
scr35_EnemyDecideJumpIn(0, 0, 0);
attackCountMax = 200;
scr35_EnemyStep(false, false, true, false, false, false, false, false);

if (state == 3)
{
    if (attackCurr == 0)
        flyHeight = 128;
    
    event_user(0);
}

if (state == 9)
{
    y -= 4;
    z += 4;
    attackCurr = 1;
    flyHeight = 32;
}
else
{
    flyHeight = approach(flyHeight, 64, 0.1);
}
