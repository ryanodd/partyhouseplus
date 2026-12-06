var _leveltext = " ";

with (o47_Control)
{
    if (level == 0)
        _leveltext = scrString("level_name_1");
    else if (level == 1)
        _leveltext = scrString("level_name_2");
    else if (level == 2)
        _leveltext = scrString("level_name_3");
    else if (level == 3)
        _leveltext = scrString("level_name_4");
}

leveltext = _leveltext;
alarm[0] = 150;
