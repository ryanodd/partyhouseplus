image_speed = 0;
image_index = 0;
temporary = false;
portal = false;
linkedPortal = -4;
noPortalTimer = 40;
scr48_SetDepth(101);

destroy_if_overlapping = function()
{
    if (instance_place(x, y - 16, oJTopDown_Wall))
        instance_destroy();
    else if (instance_place(x, y - 32, o48_Entrance))
        instance_destroy();
};

get_exploded = function()
{
    if (portal)
        exit;
    
    if (noPortalTimer)
        exit;
    
    with (o48_Hazard)
    {
        image_index = 0;
        image_speed = 0;
        portal = false;
    }
    
    portal = true;
    image_speed = 0.1;
    var loops = 0;
    
    do
    {
        linkedPortal = instance_find(o48_Hazard, scrIRandomRange(0, instance_number(o48_Hazard) - 1));
        loops++;
        
        if (loops >= 10)
            portal = false;
    }
    until (linkedPortal != id && (linkedPortal.xPos != xPos || linkedPortal.yPos != yPos));
    
    linkedPortal.portal = true;
    linkedPortal.linkedPortal = id;
    linkedPortal.image_speed = 0.1;
};
