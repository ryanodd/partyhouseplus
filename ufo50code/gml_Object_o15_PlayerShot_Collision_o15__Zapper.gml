with (other)
{
    scrSfx(sfx_elec00, 70);
    
    if (state == 0)
    {
        sprite_index = s15_ZapperVert;
        offTimer = OFF_TIME;
        state = 1;
    }
    else
    {
        sprite_index = s15_ZapperHorz;
        offTimer = OFF_TIME;
        state = 0;
    }
}

instance_destroy();
