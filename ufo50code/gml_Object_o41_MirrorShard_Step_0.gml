event_inherited();
lifeTimer++;

if (lifeTimer == 1)
{
    with (o41_Game)
        scrSfx(soundMirrorShatterB, 50);
}

if (lifeTimer == 20)
{
    var child1 = instance_create(x, y, o41_MirrorShard);
    var child2 = instance_create(x, y, o41_MirrorShard);
    
    if (verify(child1) && verify(child2))
    {
        child1.deltaX = -deltaX;
        child1.lifeTimer = lifeTimer + 1;
        child1.image_index = 1;
        child2.lifeTimer = lifeTimer + 1;
        child2.image_index = 1;
    }
    
    instance_destroy();
}

if (lifeTimer == 40)
{
    var child1 = instance_create(x, y, o41_MirrorShard);
    var child2 = instance_create(x, y, o41_MirrorShard);
    
    if (verify(child1) && verify(child2))
    {
        child1.deltaX = -deltaX;
        child1.lifeTimer = lifeTimer + 1;
        child1.image_index = 2;
        child2.lifeTimer = lifeTimer + 1;
        child2.image_index = 2;
    }
    
    instance_destroy();
}

if (lifeTimer == 60)
    instance_destroy();
