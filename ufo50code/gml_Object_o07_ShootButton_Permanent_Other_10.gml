on = true;
var _done = true;

if (!unlocked)
{
    alarm[0] = 10;
    
    with (o07_ShootButton_Permanent)
    {
        if (id != other.id && !on && myScreen == other.myScreen)
        {
            _done = false;
            alarm[0] = -1;
        }
    }
}

if (_done)
{
    if (image_index == 0)
    {
        with (o07__Game)
            scrSfx(soundButtonToggleOn, 40);
        
        if (!(o07__Game.permaSwitch[0] == currArea) && !(o07__Game.permaSwitch[1] == currArea) && !(o07__Game.permaSwitch[2] == currArea) && !(o07__Game.permaSwitch[3] == currArea))
        {
            if (o07__Game.permaSwitch[0] == -1)
                o07__Game.permaSwitch[0] = currArea;
            else if (o07__Game.permaSwitch[1] == -1)
                o07__Game.permaSwitch[1] = currArea;
            else if (o07__Game.permaSwitch[2] == -1)
                o07__Game.permaSwitch[2] = currArea;
            else if (o07__Game.permaSwitch[3] == -1)
                o07__Game.permaSwitch[3] = currArea;
        }
    }
    
    alarm[0] = -1;
    image_index = 1;
    
    with (o07_SwitchWall_Permanent)
    {
        if (myScreen == other.myScreen)
            active = false;
    }
    
    with (o07_ShootButton_Permanent)
    {
        if (id != other.id && on && myScreen == other.myScreen)
        {
            alarm[0] = -1;
            image_index = 1;
        }
    }
}
else
{
    image_index = 1;
}
