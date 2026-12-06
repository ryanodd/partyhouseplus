var enemy = instance_place(x, y, oEnemy);

if (instance_exists(enemy))
{
    if (enemy.invincible < 2)
    {
        with (enemy)
        {
            if (invincible == 0)
                scr31_eDamage(other.damage, other.rngSeed);
        }
        
        event_user(EVENT_HIT_FX);
        instance_destroy();
        exit;
    }
}

var destructible = collision_rectangle(x - 4, y - 12, x + 4, y + 4, o31__Destructible, 0, 1);

if (instance_exists(destructible))
{
    with (destructible)
        scr31_eDamage(1, other.rngSeed);
    
    event_user(EVENT_HIT_FX);
    instance_destroy();
    exit;
}

var wall = instance_place(x, y, oBlockPar);

if (instance_exists(wall))
{
    if (wall.object_index != o31_SoftWall)
    {
        event_user(EVENT_HIT_FX);
        instance_destroy();
        exit;
    }
}

var ticket = instance_place(x, y, o31_Ticket);

if (instance_exists(ticket))
{
    if (ticket.state == 0)
    {
        with (o31_Mas)
            scrSfx(soundTicketHit, 50);
        
        with (ticket)
        {
            life--;
            
            if (life <= 0)
            {
                with (o31_Mas)
                    scrSfx(soundTicketUnveil, 50);
                
                state = 1;
            }
        }
        
        event_user(EVENT_HIT_FX);
        instance_destroy();
        exit;
    }
}

if (t++ >= 18)
{
    instance_destroy();
    exit;
}

if (!scr31_OnScreen())
    instance_destroy();
