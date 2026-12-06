function scr07_PlayerDie(arg0, arg1, arg2)
{
    var fromx = arg0;
    var fromy = arg1;
    var towards = arg2;
    
    with (o07__Game)
        scrSfx(soundPlayerDie, 60);
    
    sprite_index = s07_pDead;
    instance_create(x, y, o07_pDeadElec);
    dead = true;
    invincibility = 999;
    blink = 999;
    alarm[11] = 1;
    alarm[10] = 120;
    hspd = 0;
    vspd = 0;
    mask_index = s07_pMaskStand;
}
