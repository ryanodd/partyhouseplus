if (shotSpeed <= 0)
    exit;

if (other.sprite_index == s10_OctoVanish)
    exit;

if (other.object_index == o10_eAngler && other.inDarkness)
    exit;

if (other.object_index == o10_eAlien)
    damage = ceil(damage * 0.5);

if (other.invincibility == 0 || object_index == o10_pShotBuster)
{
    other.hp -= damage;
    
    if (other.doesStun)
        other.stun = 10;
    
    with (other)
    {
        if (boss)
        {
            o10_Game.boss = id;
            o10_Game.bossCount = 480;
            visible = true;
        }
        
        invincibility = 10;
        blink = 10;
        alarm[11] = 1;
    }
    
    event_user(0);
}
else
{
    if (other.shielder)
    {
        scrSfx(sfx_glass00, 30);
        
        with (instance_create(x, y, oFX_TimedSprite))
        {
            sprite_index = other.sprite_index;
            image_index = other.image_index;
            image_angle = other.image_angle;
            image_speed = 0;
            speed = 1;
            direction = other.shotDir + scrChoose(135, -135);
        }
    }
    
    instance_destroy();
}
