if (hp <= 0)
{
    with (o45__pHux)
    {
        if (state == -99 || hp < 1)
        {
            other.hp = 1;
            exit;
        }
    }
    
    if (state != -99)
    {
        with (o45_eRoller)
            hp = 0;
        
        with (o45_eToadChain)
            instance_destroy();
        
        var obj = instance_create(x, y, o45_ExplosionGen);
        obj.owner = id;
        alarm[0] = -1;
        alarm[10] = 120;
        alarm[11] = 8;
        invincibility = 9999;
        blink = 9999;
        state = -99;
    }
}
