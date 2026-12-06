if (z == 0 && moveTimer == 0)
{
    if (other.state == -1)
    {
        scrSfx(soundGet[scrIRandomRange(0, 3)], 25);
        ds_list_add(followList, other.id);
        other.historyIndex = ds_list_size(followList) * 16;
        other.state = 0;
        o27__Game.metaCounter = 0;
        
        if (!global.attractMode)
        {
            with (o27__Game)
                event_perform(ev_other, ev_user0);
        }
    }
    else if (!global.attractMode)
    {
        with (o27__Game)
            event_perform(ev_other, ev_user1);
    }
}
