if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

event_inherited();

if (hpPrev > hp && !canBlock)
{
    y -= 8;
    z = (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground) - y;
    attackCurr = 2;
}

if (hp < (hpMax * 0.75))
    attackTypes = 2;

if (hp < (hpMax * 0.5))
    attackTypes = 3;

scr35_EnemyDecideAttack();
scr35_EnemyDecideJumpIn(2, 0, 0);
scr35_EnemyStep(false, false, true, false, false, false, false, false);

if (state == UnknownEnum.Value_3)
{
    event_user(0);
}
else
{
    xLast = x;
    yLast = y;
    
    if (verify(target))
        attackSide = lerp(-1, 1, target.x < 192);
}

hpPrev = hp;

enum UnknownEnum
{
    Value_3 = 3
}
