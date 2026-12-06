if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

event_inherited();
scr35_EnemyDecideAttack();

if (state == UnknownEnum.Value_6)
{
    with (o35_eBroodQueenArm)
    {
        if (state != UnknownEnum.Value_6)
        {
            state = UnknownEnum.Value_6;
            img = 0;
            animCount = other.animCount;
        }
    }
}

scr35_EnemyStep(false, false, false, false, false, false, false, false);

enum UnknownEnum
{
    Value_6 = 6
}
