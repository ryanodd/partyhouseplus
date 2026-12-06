function scr29_WaterPhysics()
{
    if (object_index == o29_EnemyRammer || object_index == o29_EnemyPatroller || object_index == o29_EnemyRoller)
        return scrJPlat_ChangePhysics(id, 0.07, 1, 0, 0.74, 0.15, 0.3, 1);
    else
        return scrJPlat_ChangePhysics(id, 0.07, 1, 0, 0.74, 0.15, 1, 1);
}
