scrOpenCurrFile();

with (o18_LevelWarp)
{
    if (level > 50)
    {
        if (scrReadSavedItemStatus("customLevel" + string(level)))
            completed = 0;
        else
            completed = 2;
    }
}

scrCloseCurrFile();
