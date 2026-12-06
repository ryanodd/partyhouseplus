event_inherited();

if (hurtTimer)
{
    hurtTimer--;
    isFlickering = true;
    
    if (hurtTimer == 0)
        scrFlickerInit(id);
}

var explode = instance_place(x, y, o41_Explosion);

if (verify(explode) && !hurtTimer)
{
    if (explode.damage > 0)
    {
        hurtTimer = 32;
        hp -= explode.damage;
        explode.damage = 0;
    }
}

var pointyLeap = instance_place(x, y, o41_Enemy6DamageZone);

if (verify(pointyLeap) && !hurtTimer)
{
    hurtTimer = 32;
    hp -= pointyLeap.damage;
    childBlockOwner = pointyLeap.owner;
}

var proj = instance_place(x, y, o41__Projectile);

if (verify(proj) && !hurtTimer)
{
    if (proj.owner != id)
    {
        hurtTimer = 32;
        hp -= proj.damage;
        
        with (proj)
            instance_destroy();
        
        with (o41_Game)
            scrSfx(soundObjectDamage, 40);
    }
}

if (hp <= 0)
{
    scr41_CreateShrapnel(sprite_index, image_index, x + 16, y + 16, -3, -3);
    scr41_CreateShrapnel(sprite_index, image_index, x + 16, y + 16, 3, -3);
    scr41_CreateShrapnel(sprite_index, image_index, x + 16, y + 16, -2, -4);
    scr41_CreateShrapnel(sprite_index, image_index, x + 16, y + 16, 2, -4);
    scr41_CreateShrapnel(sprite_index, image_index, x + 16, y + 16, -2, -2);
    scr41_CreateShrapnel(sprite_index, image_index, x + 16, y + 16, 2, -2);
    scr41_CreateShrapnel(sprite_index, image_index, x + 16, y + 16, -1, -3);
    scr41_CreateShrapnel(sprite_index, image_index, x + 16, y + 16, 1, -3);
    var blockAbove = collision_rectangle(bbox_left, bbox_top - 1, bbox_right, bbox_top, o41__WallBreakable, false, true);
    
    with (blockAbove)
    {
        hp = 0;
        childBlockOwner = other.childBlockOwner;
        createChild = other.createChild;
    }
    
    if (createChild)
    {
        var childX = x + (scrChoose(0, 1) * 16);
        var childY = y + (scrChoose(0, 1) * 16);
        var source = instance_create(childX, childY, o41_BlockMicro);
        var child = scr41_ObjectThrow(source, childX, childY, 0, 0, 1);
        
        with (source)
            instance_destroy();
        
        with (child)
        {
            image = other.childBlock;
            image_index = other.childBlock;
            owner = other.childBlockOwner;
        }
    }
    
    if (scr41_OnScreen(id))
    {
        with (o41_Game)
            scrSfx(soundObjectBreak[scrChoose(0, 1, 2)], 45);
    }
    
    instance_destroy();
}
