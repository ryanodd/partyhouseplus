if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

event_inherited();

if (hp == 0)
{
    with (o35_eBroodQueenArm)
        hp = 0;
}

if (scr35_EnemyDecideAttack() == 1)
{
    if (inForeground && instance_number(o35_eFormid) < 2 && instance_number(o35_eEgg) < 2 && instance_number(o35_eLarva) < 2)
    {
        if (scrIRandom(10) > 1)
        {
            with (instance_create(x, y - 16, o35_eEgg))
            {
                inForeground = false;
                depth = 21;
            }
        }
        else if (scrIRandom(10) > 1)
        {
            with (instance_create(x, -96, o35_eFormid))
            {
                inForeground = true;
                isWhirled = 240;
            }
        }
    }
    else if (scrIRandom(10) > 1 && instance_number(o35_eFormid) < 2)
    {
        with (instance_create(x, -96, o35_eFormid))
        {
            inForeground = true;
            isWhirled = 240;
        }
    }
}

if (!instance_exists(o35_eEgg))
    scr35_EnemyDecideJumpIn(2, 0.5, 0);

if (instance_exists(o35_eLarva) || instance_exists(o35_eFormid))
    scr35_EnemyDecideJumpOut(2, hpMax, false, true);

scr35_EnemyStep(false, false, false, false, false, false, false, false);
