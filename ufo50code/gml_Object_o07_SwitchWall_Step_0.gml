var _clearMe = false;

with (o07_ClearRoomBlocks)
{
    if (place_meeting(x, y, o07_Player))
    {
        if (other.active)
        {
            other.active = false;
            
            if (other.alarm[0] == -1)
                other.alarm[0] = 5;
        }
        
        _clearMe = true;
    }
}

if (_clearMe)
{
    doSmoke = false;
    event_perform(ev_alarm, 0);
    exit;
}
else
{
    visible = true;
}

if (active)
    alarm[0] = 20 + scrIRandom(20);
