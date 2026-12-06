if (scrOnScreenEx(0))
{
    for (var i = 0; i < 3; i++)
    {
        var obj = instance_create(x + 8, y + 8, o06_Leaf);
        obj.direction = rand(0, 359);
        obj.speed = 0.1;
    }
    
    if (!instance_position(x + 8, y + 8, o06_Hole))
        instance_create(x, y, o06_BushDead);
}

with (instance_place(x, y, o06_eRhinoBeetle))
{
    with (myBody)
        visible = true;
    
    with (myHead)
        visible = true;
}
