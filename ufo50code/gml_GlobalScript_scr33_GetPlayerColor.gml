function scr33_GetPlayerColor()
{
    if (argument_count == 1 || argument[1] == 0)
    {
        if (argument[0] == 1)
            return scrString("red_player");
        else if (argument[0] == 2)
            return scrString("blue_player");
    }
    else if (argument[0] == 1)
    {
        return scrString("you_player");
    }
    else if (argument[0] == 2)
    {
        return scrString("ai_player");
    }
    
    return "";
}
