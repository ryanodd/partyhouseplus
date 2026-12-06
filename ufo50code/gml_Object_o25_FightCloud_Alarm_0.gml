obj = instance_create(x + randSpace(8), y - rand(0, 8), oFX_StarRotate);
obj.image_speed = 0.2;
obj.direction = rand(10, 170);
obj.speed = 2;

if (a1hp > 0 && a2hp > 0)
{
    a1hp -= 1;
    a2hp -= 1;
}

if (a1hp <= 0 || a2hp <= 0)
{
    if (a1hp <= 0 && a2hp <= 0)
    {
        if (a1food)
            instance_create(a1x, a1y, o25__Food);
        
        if (a2food)
            instance_create(a2x, a2y, o25__Food);
    }
    
    if (a1hp > 0)
    {
        if (a1player)
        {
            obj = instance_create(a1x, a1y, o25_Player);
        }
        else
        {
            obj = instance_create(a1x, a1y, o25_AntBlack);
            obj.class = a1class;
        }
        
        obj.hp = a1hp;
        obj.command = a1command;
        obj.state = a1state;
        obj.ai = a1ai;
        obj.carryFood = a1food;
        
        if (a2food)
            instance_create(a2x, a2y, o25__Food);
    }
    else
    {
        if (a1player)
        {
            with (o25_AntBlackQueen)
            {
                if (o25__Game.respawnCount[0] == 0)
                {
                    alarm[1] = birthTimePlayer;
                    o25__Game.respawnCount[0] = birthTimePlayer;
                }
            }
        }
        
        instance_create(a1x, a1y, o25_AntCorpse);
    }
    
    if (a2hp > 0)
    {
        if (a2player)
        {
            obj = instance_create(a1x, a1y, o25_PlayerR);
        }
        else
        {
            obj = instance_create(a2x, a2y, o25_AntRed);
            obj.class = a2class;
        }
        
        obj.hp = a2hp;
        obj.command = a2command;
        obj.state = a2state;
        obj.ai = a2ai;
        obj.carryFood = a2food;
        
        if (a1food)
            instance_create(a1x, a1y, o25__Food);
    }
    else
    {
        if (a2player)
        {
            with (o25_AntRedQueen)
            {
                if (o25__Game.respawnCount[1] == 0)
                {
                    alarm[1] = birthTimePlayer;
                    o25__Game.respawnCount[1] = birthTimePlayer;
                }
            }
        }
        
        instance_create(a2x, a2y, o25_AntCorpse);
    }
    
    if (instance_number(o25_FightCloud) <= 1)
        mute(sfx_fight_loop00);
    
    instance_destroy();
}
else
{
    alarm[0] = 40;
}
