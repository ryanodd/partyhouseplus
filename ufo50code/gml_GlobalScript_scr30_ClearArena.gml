function scr30_ClearArena()
{
    with (o30__Enemy)
        instance_destroy();
    
    with (o30_Lava)
        instance_destroy();
    
    with (o30_Player)
        instance_destroy();
    
    with (o30_Landmine)
        instance_destroy();
    
    with (o30_Medkit)
        instance_destroy();
    
    with (o30__Generator)
        instance_destroy();
    
    with (o30_EnemyProjectile)
        instance_destroy();
    
    with (o30_ExplosionRound)
        instance_destroy();
    
    with (o30_BasicShot)
        instance_destroy();
    
    with (o30_ShotBlast)
        instance_destroy();
    
    with (o30_BlastShield)
        instance_destroy();
    
    with (o30_Hologram)
        instance_destroy();
}
