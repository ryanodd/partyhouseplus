event_inherited();
scr35_EnemyInit();
scr35_EnemyDetails("QUEEN", 20, 150);
depth = 10;

with (instance_create(x, y, o35_eBroodQueenArm))
{
    owner = other.id;
    enemy_type = 17;
}

with (instance_create(x, y, o35_eBroodQueenArm))
{
    owner = other.id;
    image_xscale = -1;
    enemy_type = 18;
}
