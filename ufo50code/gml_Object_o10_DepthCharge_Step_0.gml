event_inherited();

if (collected || timer == -1 || dropped == -1)
    exit;

if (timer-- <= 0 || explodeNow)
{
    scrSfx(sfx_explosion02, 60);
    
    with (o10_fxBubbleSmall)
        instance_destroy();
    
    var i = 0;
    
    while (i < 360)
    {
        with (instance_create(x + 16 + lengthdir_x(32, i), y + 16 + lengthdir_y(32, i), o10_fxBubbleSmall))
        {
            sprite_index = s10_optionBub;
            speed = 1 + scrIRandom(2);
            life = 30 + scrIRandom(10);
            collide = false;
        }
        
        with (instance_create(x + 16 + lengthdir_x(16, i * 3), y + 16 + lengthdir_y(16, i * 3), oFX_Delay))
        {
            alarm[0] = (i / 360) * 5;
            createSpr = sFX_ExplosionBig;
            createDir = i * 3;
            createSpd = 1;
        }
        
        with (instance_create((x + 16) - lengthdir_x(64, i * 3), (y + 8) - lengthdir_y(64, i * 3), oFX_Delay))
        {
            alarm[0] = ((i / 360) * 5) + 5;
            createSpr = sFX_ExplosionBig;
            createDir = i * 3;
            createSpd = 1;
        }
        
        i += (20 + scrIRandom(20));
    }
    
    with (instance_create(x, y, oFX_Delay))
    {
        alarm[0] = 10;
        createSpr = sFX_ExplosionBig;
    }
    
    var _updateItemDepth = false;
    
    with (o10_Player)
    {
        if (point_distance(x + 8, y + 8, other.x + 8, other.y + 8) >= 80)
            continue;
        
        event_user(0);
    }
    
    with (o10_BigBlock)
    {
        if (point_distance(x + 8, y + 16, other.x + 8, other.y + 8) >= 80)
            continue;
        
        _updateItemDepth = true;
        instance_destroy();
    }
    
    with (o10_FakeWall01)
    {
        if (point_distance(x + 8, y + 8, other.x + 8, other.y + 8) >= 80)
            continue;
        
        _updateItemDepth = true;
        instance_destroy();
    }
    
    with (o10__Enemy)
    {
        if (point_distance(x + 8, y + 8, other.x + 8, other.y + 8) >= 80)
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
    
    if (_updateItemDepth)
    {
        with (o10__Item)
            set_depth();
    }
    
    instance_destroy();
}
