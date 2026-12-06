if (tInvincibleHit > 0)
    tInvincibleHit--;

if (frozen)
    exit;

if (isFlickering && timeSpentFlickering >= 10)
    scrFlickerInit(id);

if (invincibleTimer)
    invincibleTimer--;

if (instance_place(x, y, o13_Explosion) && !invincibleTimer)
{
    hp -= 64;
    invincibleTimer = 16;
}

if (hp <= 0)
{
    scr13_CreateShrapnel(x + 8, y + 8, shrapnelSprite, 4);
    instance_destroy();
}
