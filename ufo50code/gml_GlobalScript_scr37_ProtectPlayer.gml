function scr37_ProtectPlayer()
{
    with (o37_Player)
    {
        invincibility = 56;
        
        with (o37__Enemy)
        {
            if (instance_place(x, y, other))
                instance_destroy();
        }
        
        with (o37__EnemyShot)
        {
            if (instance_place(x, y, other))
                instance_destroy();
        }
    }
}
