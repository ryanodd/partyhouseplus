if (!instance_exists(o26_SoccerBall))
    exit;

if (o26_SoccerBall.player == -4 && o26_SoccerBall.speed > 1.5)
{
    with (o26_SoccerBall)
    {
        move_contact_all(direction, 8);
        move_bounce_all(false);
        speed *= 0.5;
        
        if (combo < 3)
            combo++;
    }
    
    if (other.blink == 0)
    {
        with (other)
        {
            hp--;
            
            if (hp > 0)
            {
                with (o26__Game)
                    scrSfx(soundBossDamage, 65);
                
                blink = 60;
            }
            
            vspd = -4;
            
            if (instance_exists(o26_SoccerBall))
            {
                if (o26_SoccerBall.x < x)
                    hspd = 2;
                else
                    hspd = -2;
            }
        }
        
        var _xFx = round(mean(x, other.x));
        var _yFx = round(mean(y, other.y));
        scrFX(s26_FxPow, 1/3, _xFx, _yFx);
    }
}
