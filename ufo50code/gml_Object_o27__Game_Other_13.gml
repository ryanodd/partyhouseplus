if (state != 0)
    exit;

for (i = 0; i < 10; i++)
{
    tx = arenaX + (rand(0, arenaWidth - 2) * 16);
    ty = arenaY + (rand(0, arenaHeight - 2) * 16);
    
    if (!instance_position(tx + 8, ty + 8, o27__Active))
    {
        instance_create(tx, ty, o27_EnemyAppear);
        break;
    }
}
