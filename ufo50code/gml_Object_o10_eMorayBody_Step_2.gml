if (hp < 1)
{
    if (invincibility >= 0 && o10_Game.morayHP <= 0)
    {
        for (var i = 0; i < 8; i += 1)
        {
            with (instance_create(x + lengthdir_x(8, i * 45), y + lengthdir_y(8, i * 45), oFX_Delay))
            {
                alarm[0] = i * 2;
                createSpr = sFX_WhiteBall;
            }
        }
    }
    
    instance_destroy();
}
else if (hp <= 10 && sprite_index == s10_MorayBody)
{
    sprite_index = s10_MorayBodyHurt;
}
