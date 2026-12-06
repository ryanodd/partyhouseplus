event_inherited();
depth = 200;
maxHP = 50;
hp = maxHP;
damage = 10;
image_speed = 0.2;
direction = 90;
maxSpeed = 0.5;
speed = maxSpeed;
shotCountMax = 180;
shotCount = shotCountMax;
alarm[0] = 200;

with (instance_create(x, y, o07_EnemyRespawner))
{
    respawnType = other.object_index;
    respawnCount = 5;
    owner = other.id;
    xscale = other.image_xscale;
}

faceLeft = image_xscale == -1;
