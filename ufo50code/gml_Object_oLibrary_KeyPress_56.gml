exit;

if (state == STATE_GAMES && global.selSort == global.SORT_PET)
    exit;

scrJSONtoCSV("00-library.csv", "0");
scrJSONtoCSV("00-meta.csv", "m");

for (var i = 1; i <= global.NUM_GAMES; i++)
{
    if (global.mGameRoom[i] != -1)
    {
        var _id = global.mGameID[i];
        var _name = string_lower(global.mGameTitle[i]);
        _name = string_replace_all(_name, " ", "-");
        var _filename;
        
        if (_id < 10)
            _filename = "0" + string(_id) + "-" + string(_name) + ".csv";
        else
            _filename = string(_id) + "-" + string(_name) + ".csv";
        
        scrJSONtoCSV(_filename, string(_id));
    }
}

show_message("CSVs created!");
