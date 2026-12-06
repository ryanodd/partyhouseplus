with (o47_Control)
{
    level++;
    checkpoint = -10;
    scrBGM(stageBGM[level]);
    event_user(1);
    
    with (o47___pDamage)
        instance_destroy();
    
    with (o47_EnemyBulletEmitter)
        instance_destroy();
    
    with (o47_WhaleBreach)
        instance_destroy();
    
    with (o47_Tsunami)
        instance_destroy();
    
    scr47_EnemySpawnList(level);
    __background_set(e__BG.Index, 0, levelBackground[level]);
}

with (oPlayer)
{
    levelmiss = 0;
    levelscore = 0;
}

levelchanged = true;

enum e__BG
{
    Visible,
    Foreground,
    Index,
    X,
    Y,
    Width,
    Height,
    HTiled,
    VTiled,
    XScale,
    YScale,
    HSpeed,
    VSpeed,
    Blend,
    Alpha
}
