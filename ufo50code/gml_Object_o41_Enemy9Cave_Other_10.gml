if (scr41_OnScreen(id))
{
    with (o41_Game)
        scrSfx(soundEnemy9Spit, 60);
}

throwObj = scr41_ObjectThrow(obj, x + obj.shiftX + (faceDirection * 16), (y + obj.shiftY) - 12, 3 * faceDirection, -4, faceDirection);

with (throwObj)
{
    throwDamage += 2;
    owner = other.id;
    explosive = true;
    hp = 0;
    critical = true;
    fragile = false;
}

scrJPlat_ObjectExitWall(throwObj, true);
throwTimer = -50;

if (obj.type == o41_Enemy6)
{
    with (throwObj)
        instance_destroy();
    
    var six = instance_create(x, y, o41_Enemy6);
    scr41_ObjectCopy(obj, six);
    
    with (six)
        hopTimer = 199;
    
    hp = 0;
    willExplode = true;
}

if (obj.type == o41_JarAcid)
{
    with (throwObj)
        instance_destroy();
    
    hp = 0;
}

scr41_ObjectClear(obj);
