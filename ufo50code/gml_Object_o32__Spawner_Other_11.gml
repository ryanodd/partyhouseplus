active = false;

for (var i = 0; i < spawnCount; i++)
{
    with (spawned[i])
        instance_destroy();
}

spawnCount = 0;
