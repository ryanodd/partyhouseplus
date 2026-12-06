function scr47EnemyBullet(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
{
    var emitx = arg0;
    var emity = arg1;
    var emitdir = arg2;
    var bulsp = arg3;
    var burstamt = arg4;
    var burstint = arg5;
    var stickto = arg6;
    var emitter = instance_create(emitx, emity, o47_EnemyBulletEmitter);
    
    with (emitter)
    {
        shotdir = emitdir;
        shotsp = bulsp;
        bultype = 0;
        mom = other.id;
    }
}
