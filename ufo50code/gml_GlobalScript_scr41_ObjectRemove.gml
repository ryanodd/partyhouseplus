function scr41_ObjectRemove(arg0)
{
    if (!verify(o41_Game))
        return false;
    
    var arraySize;
    
    if (is_array(o41_Game.removedObjects))
        arraySize = array_length(o41_Game.removedObjects);
    else
        arraySize = 0;
    
    o41_Game.removedObjects[arraySize] = arg0.seed;
}
