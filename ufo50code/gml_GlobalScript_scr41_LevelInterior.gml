function scr41_LevelInterior()
{
    if (o41_Game.smallX == 0 && o41_Game.smallY == 0)
    {
        map = "";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        map += "                                                                        ";
        sub[0].map = map;
        sub[0].starting = true;
        sub[0].reward = 0;
        return true;
    }
    
    return false;
}
