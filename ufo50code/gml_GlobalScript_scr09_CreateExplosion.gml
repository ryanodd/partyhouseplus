function scr09_CreateExplosion(arg0, arg1)
{
    with (o09__Game)
        scrSfx(soundExplosion[scrIRandom(2)], 70);
    
    instance_create(arg0, arg1, o09_Explosion);
}
