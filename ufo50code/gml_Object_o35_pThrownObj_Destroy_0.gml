if (createOnDestroyObj != -4)
{
    var _dir = scrIRandom(360);
    
    for (var i = 0; i < createOnDestroyNum; i++)
    {
        with (instance_create(x + lengthdir_x(8, (i / createOnDestroyNum) + _dir), y + lengthdir_x(8, (i / createOnDestroyNum) + _dir), createOnDestroyObj))
        {
        }
    }
}
