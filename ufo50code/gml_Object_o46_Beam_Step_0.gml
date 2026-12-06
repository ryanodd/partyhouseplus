event_inherited();

if (hitDly != -1)
{
    if (hitDly-- == 0)
    {
        hitDly = -1;
        
        for (var i = 0; i < 4; i++)
        {
            with (beam[i])
            {
                sprite_index = s46_Beam;
                image_index = 0;
            }
        }
    }
}

var bul = instance_place(x, y, o46_pFire1);

if (verify(bul))
{
    var pp = scr46_RandomPlayer();
    
    if (verify(pp) && instance_number(o46_eBullet3) < 8)
    {
        if (verify(o46_Mas))
            scrSfx(o46_Mas.soundBeamRecoil, 30);
        
        with (o46_Beam)
        {
            hitDly = 3;
            sprite_index = s46_BeamHit;
            image_index = 0;
        }
        
        hitDly--;
        var bdir = point_direction(bul.x, bul.y, pp.x, pp.y);
        bdir += scrIRandomRange(-20, 20);
        bdir = round(bdir / 10) * 10;
        var obul = instance_create(bul.x, bul.y, o46_eBullet3);
        obul.direction = bdir;
        obul.speed = 0.5;
        obul.sprite_index = s46_eBulletRevenger;
        obul.image_speed = 1/3;
    }
    
    with (bul)
        instance_destroy();
}

bul = instance_place(x, y, o46_pFire2);

if (verify(bul))
{
    with (bul)
        instance_destroy();
}
