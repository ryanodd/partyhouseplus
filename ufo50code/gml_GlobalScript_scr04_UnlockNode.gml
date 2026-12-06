function scr04_UnlockNode(arg0, arg1)
{
    var n = arg0;
    
    if (verify(n))
    {
        if (levelPercent[nodeLevel[n.nodeID]] == 100)
            n.image_index = 1;
    }
    else
    {
        return false;
    }
    
    for (var angle = 0; angle < 360; angle += 90)
    {
        for (var r = 8; true; r += 8)
        {
            var path = instance_position(n.x + 4 + (r * dcos(angle)), (n.y + 4) - (r * dsin(angle)), o04__Path);
            
            if (verify(path))
            {
                if (arg1 && path.image_index == 0)
                {
                    path.timer = 160;
                    unlockSound = true;
                }
                
                path.image_index = 1;
            }
            else
            {
                break;
            }
        }
    }
    
    return true;
}
