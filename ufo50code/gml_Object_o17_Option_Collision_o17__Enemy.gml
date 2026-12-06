if (mode == 0)
{
    if (other.invincibility == 0)
    {
        other.hp -= 100;
        
        with (other)
        {
            if (blink == 0)
            {
                blink = 10;
                alarm[11] = 1;
            }
        }
    }
    
    if (instance_exists(o17_Player))
    {
        if (tough)
        {
            if (other.hp < 1)
                hp -= 8;
        }
        
        if (!tough || hp < 1)
        {
            if (pos == -1)
                o17_Player.option0 = -1;
            else
                o17_Player.option1 = -1;
            
            var d = instance_create(x, y, o17_Debris);
            d.sprite_index = sprite_index;
            instance_destroy();
        }
    }
}
