if (!instance_exists(o44__Game))
    exit;

if (!active)
    exit;

if (!init)
{
    for (var i = 0; i < 4; i++)
    {
        var cdir = 90 * i;
        var xc = x + 8 + lengthdir_x(16, cdir);
        var yc = y + 8 + lengthdir_y(16, cdir);
        
        if (position_meeting(xc, yc, o44_Path))
        {
            dir = cdir;
            break;
        }
    }
    
    init = true;
}

if (numGroups > 0)
{
    mons += 1;
    
    if (mons < (groupNum[group] + 1))
    {
        var xc = x + 8 + lengthdir_x(16, dir);
        var yc = y + 8 + lengthdir_y(16, dir);
        var ob = instance_create(xc, yc, o44__Enemy);
        ob.activeCave = o44__Game.activeCave;
        scr44_SetupEntities(2, groupType[group], ob);
        alarm[0] = groupTimer[group];
    }
    else
    {
        mons = 0;
        group++;
        o44__Game.group++;
        
        if (group < numGroups)
            alarm[0] = 150;
        else
            waveDone = true;
    }
}
