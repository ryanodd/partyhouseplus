if (scr07_CheckEnemyFreeze(false, false, false))
    exit;

if (exploding > 0)
{
    exploding--;
    image_index = exploding div 5;
    
    if (exploding == 0)
    {
        event_perform(ev_destroy, 0);
        instance_deactivate_object(id);
        exploding = -1;
    }
}
