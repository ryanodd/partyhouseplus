function scr41_HasVisited(arg0, arg1)
{
    with (o41_Game)
    {
        if (is_array(microVisited))
        {
            for (var i = 0; i < array_length(microVisited); i++)
            {
                if (microVisited[i][0] == arg0 && microVisited[i][1] == arg1)
                    return true;
            }
        }
        
        return false;
    }
}
