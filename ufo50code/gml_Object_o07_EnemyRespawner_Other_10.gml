owner = instance_create(x, y, respawnType);
var _id = id;

with (owner)
{
    image_xscale = other.xscale;
    image_yscale = other.yscale;
    
    if (other.angle != -1)
    {
        image_angle = other.angle;
        movedirDefault = other.angle;
        direction = image_angle + 90;
    }
    
    faceLeft = image_xscale == -1;
    
    if (object_index == o07_eDropper)
    {
        enemyDrop = other.enemyDrop;
        myType = other.myType;
        spawnMaxTotal = other.spawnMaxTotal;
        spawnMaxDrop = other.spawnMaxDrop;
    }
    
    with (o07_EnemyRespawner)
    {
        if (owner == other.id && id != _id)
            instance_destroy();
    }
}

respawnCount = respawnCountMax;
