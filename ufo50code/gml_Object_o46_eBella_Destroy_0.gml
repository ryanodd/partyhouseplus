if (ds_exists(dsBul, ds_type_list))
    ds_list_destroy(dsBul);

dsBul = -1;

if (life < 1)
{
    if (verify(o46_Mas))
        scrSfx(o46_Mas.soundBossDie, 80);
    
    var dfx = instance_create(x, y, o46_BossDeath);
    dfx.sprite_index = sprite_index;
    dfx.image_index = image_index;
}
