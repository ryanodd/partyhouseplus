if (place_meeting(x, y, o01__Enemy) || place_meeting(x, y, o01__EnemyMoveable))
{
    with (o01_Teleporter)
        sprite_index = s01_TeleporterDanger;
}
else
{
    with (o01_Teleporter)
        sprite_index = s01_Teleporter;
}
