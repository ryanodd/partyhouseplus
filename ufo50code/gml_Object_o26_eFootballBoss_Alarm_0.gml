if (verify(player))
{
    with (o26__Game)
        scrSfx(soundBoss4Attack, 60);
    
    if (o26__Player.x < x)
    {
        var obj = instance_create(x, y - 16, o26_shotFootballBig);
        obj.direction = rand(105, 120);
    }
    else
    {
        var obj = instance_create(x, y - 16, o26_shotFootballBig);
        obj.direction = rand(70, 85);
    }
}

alarm[0] = 120;
