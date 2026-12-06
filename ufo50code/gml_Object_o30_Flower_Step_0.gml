deltaX = 0;
deltaY = 0;
state = STOPPED;
event_inherited();

if (spawnTimer)
    spawnTimer--;

disappearTimer++;

if (state == STOPPED && !spawnTimer && disappearTimer < 500)
{
    timer++;
    
    if (timer == 300 && verify(o30_Player))
    {
        scrSfx(o30_Game.soundEnemyShot, 55);
        var tX = o30_Player.x + 16;
        var tY = o30_Player.y + 20;
        var proj = instance_create(x, y - 10, o30_EnemyProjectile);
        
        with (proj)
        {
            var fireDir = point_direction(x, y, tX, tY);
            fireDir = round(fireDir / 15) * 15;
            var fireSpd = 2.2;
            deltaX = fireSpd * dcos(fireDir);
            deltaY = -fireSpd * dsin(fireDir);
        }
    }
    
    if (timer >= 340)
        timer = 0;
}

if (disappearTimer == 500)
{
}

if (disappearTimer >= 580)
{
    with (o30_Game)
        numEnemies[FLOWER]++;
    
    instance_destroy();
}
