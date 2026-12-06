scrSfx(sfx_explosion02, 60);

with (o10_fxBubbleSmall)
    instance_destroy();

var i = 0;

while (i < 360)
{
    with (instance_create(x + lengthdir_x(16, i), y + lengthdir_y(16, i), o10_fxBubbleSmall))
    {
        speed = 1 + scrIRandom(2);
        life = 30 + scrIRandom(10);
        collide = false;
    }
    
    with (instance_create(x + lengthdir_x(8, i * 3), y + lengthdir_y(8, i * 3), oFX_Delay))
    {
        alarm[0] = (i / 360) * 5;
        createSpr = sFX_ExplosionSmall;
        createDir = i * 3;
        createSpd = 1;
    }
    
    with (instance_create(x - lengthdir_x(32, i * 3), y - lengthdir_y(32, i * 3), oFX_Delay))
    {
        alarm[0] = ((i / 360) * 5) + 5;
        createSpr = sFX_ExplosionSmall;
        createDir = i * 3;
        createSpd = 1;
    }
    
    i += (20 + scrIRandom(20));
}

if (vspeed < 0)
{
    var _updateItemDepth = false;
    
    with (o10_BigBlock)
    {
        if (point_distance(x + 16, y + 16, other.x, other.y) >= 32)
            continue;
        
        _updateItemDepth = true;
        instance_destroy();
    }
    
    with (o10_FakeWall01)
    {
        if (point_distance(x + 8, y + 8, other.x, other.y) >= 32)
            continue;
        
        _updateItemDepth = true;
        instance_destroy();
    }
    
    if (_updateItemDepth)
    {
        with (o10__Item)
            set_depth();
    }
}

with (o10__Enemy)
{
    if (point_distance(x, y, other.x, other.y) >= 32)
        continue;
    
    hp -= other.damage;
    
    if (doesStun)
        stun = 20;
    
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

instance_destroy();
