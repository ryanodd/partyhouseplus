if (hp <= 0)
{
    scrSfx(o30_Game.soundBossDie, 79);
    var dying = instance_create(x, y, o30_BossDying);
    
    with (dying)
        depth = other.depth;
    
    with (o30_BossSpawn)
        instance_destroy();
}
