exit;

if (state == STATE_GAMES && global.selSort == global.SORT_PET)
    exit;

for (var _currLang = 0; _currLang < global.NUM_LANG; _currLang++)
{
    scrCSVtoJSON("00-library.csv", "0", _currLang);
    scrCSVtoJSON("00-meta.csv", "m", _currLang);
    
    for (var i = 1; i <= global.NUM_LIBRARY_GAMES; i++)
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
            
            scrCSVtoJSON(_filename, string(_id), _currLang);
        }
    }
}

show_message("JSONs created!");
