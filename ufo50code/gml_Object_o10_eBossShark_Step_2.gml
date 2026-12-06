if (state > 0)
    o10_Game.sharkHP = hp;

if (hp <= 0)
{
    o10_Game.sharkHP = 0;
    scrWin(global.GARDEN_WIN);
    
    if (dying == 0 || ((dying % 15) == 0 && scrIRandomRange(0, 1) == 0))
        scrSfx(sfx_explosion02, 70);
    
    if (dying++ < 120)
    {
        hspeed = 0;
        vspeed = 0;
        state = -1;
        scrFX(sFX_ExplosionSmall, 0.3, x + scrIRandomRange(-40, 40), y + scrIRandomRange(-24, 24));
    }
    else
    {
        scrSfx(sfx_explosion02, 70);
        
        repeat (3)
            scrFX(sFX_ExplosionBig, 0.3, x + scrIRandomRange(-40, 40), y + scrIRandomRange(-24, 24));
        
        for (var i = 0; i < 8; i += 1)
        {
            with (instance_create(x + lengthdir_x(16, i * 45), y + lengthdir_y(16, i * 45), oFX_Delay))
            {
                alarm[0] = i * 3;
                createSpr = sFX_WhiteBall;
            }
            
            with (instance_create(x + lengthdir_x(8, -i * 45), y + lengthdir_y(8, -i * 45), oFX_Delay))
            {
                alarm[0] = i * 2;
                createSpr = sFX_WhiteBall;
            }
        }
        
        with (instance_create(x, y, o10_BossLight))
            droppedStory = UnknownEnum.Value_8;
        
        instance_destroy();
    }
}

enum UnknownEnum
{
    Value_8 = 8
}
