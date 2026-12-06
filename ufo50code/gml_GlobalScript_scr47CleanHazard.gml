function scr47CleanHazard()
{
    with (o47___pDamage)
    {
        if (destroyOnScreenClear)
        {
            scr47Fx(x, y, s47_Smoke, 0.2, 1, 1, 0, 180, 3, 0.05, 0);
            instance_destroy();
        }
    }
    
    with (o47_EnemyBulletEmitter)
        instance_destroy();
    
    with (o47_KingInkEmitter)
        instance_destroy();
}
