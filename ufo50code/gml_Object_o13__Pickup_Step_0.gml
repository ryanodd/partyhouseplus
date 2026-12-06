if (shootSoundTrig)
{
    with (o13_Game)
        scrSfx(soundGatlingGunShot, 80);
    
    shootSoundTrig = false;
}

if (frozen)
    exit;

if (!instance_exists(o13_Game))
    exit;

if (tInvincibleHit > 0)
    tInvincibleHit--;

if (invincibleTimer)
    invincibleTimer--;
else if (objArmed)
    isFlickering = true;
else if (o13_Game.state == o13_Game.STATE_LEVEL_PREVIEW && sprite_index == s13_MoneyBag)
    isFlickering = true;
else
    isFlickering = false;

var explode = instance_place(x, y, o13_Explosion);

if (explode != -4 && !invincibleTimer)
{
    if (objIndex == o13_Barrel)
        objVolatile = true;
    
    objHP = 0;
    invincibleTimer = 24;
    
    with (explode)
        instance_destroy();
}

if (objHP <= 0)
{
    var falling = instance_create(x, y, o13__Thrown);
    scr13_ObjectCopy(id, falling);
    instance_destroy();
    
    with (falling)
        scr13_DestroyObject();
    
    exit;
}

if (!instance_place(x, y + 1, oJPlat____Floor))
{
    var falling = instance_create(x, y, o13__Thrown);
    scr13_ObjectCopy(id, falling);
    
    with (falling)
        dropSoundTrig = true;
    
    with (falling)
        BOUNCEABLE = false;
    
    with (falling)
        harmlessTimer = 16;
    
    scr13_FreezeFrame(2, falling, false);
    instance_destroy();
    exit;
}
