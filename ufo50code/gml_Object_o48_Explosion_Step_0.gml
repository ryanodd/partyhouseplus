if (!explosion_collision_checked)
{
    var _tree = collision_line(x, y - 16, x, y, o48_Tree, false, false);
    
    if (instance_exists(_tree))
        _tree.get_exploded();
    
    _tree = collision_line(x, y - 16, x, y, o48_TreeSmall, false, false);
    
    if (instance_exists(_tree))
        _tree.get_exploded();
    
    explosion_collision_checked = true;
}

if (place_meeting(x, y, o48_Hazard))
{
    var n = instance_number(o48_Hazard);
    
    for (var i = 0; i < n; i++)
    {
        var _hazard = instance_place(x, y, instance_find(o48_Hazard, i));
        
        if (instance_exists(_hazard))
            _hazard.get_exploded();
    }
}
