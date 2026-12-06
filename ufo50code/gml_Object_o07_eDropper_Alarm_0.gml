with (o07_EnemyRespawner)
{
    if (owner == other.id)
    {
        enemyDrop = other.enemyDrop;
        spawnMaxTotal = other.spawnMaxTotal;
        spawnMaxDrop = other.spawnMaxDrop;
    }
}
