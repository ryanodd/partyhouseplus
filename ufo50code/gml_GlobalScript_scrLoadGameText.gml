function scrLoadGameText()
{
    var _errorFound = false;
    var _langHeader = global.LANG_HEADERS[global.language];
    
    for (var i = 1; i <= global.NUM_GAMES; i++)
    {
        if (global.mGameRoom[i] == -1)
            continue;
        
        var _gameID = global.mGameID[i];
        trace("Getting data for game #" + string(_gameID));
        global.TEXT_GAME[_gameID] = undefined;
        global.TEXT_GAME[_gameID] = {};
        var gameFile = string_replace(global.EXTERNAL_TEXT_FILE, "*", string(_gameID));
        gameFile = string_replace(gameFile, "#", _langHeader);
        
        if (!file_exists(gameFile))
        {
            _errorFound = true;
            trace("GAME TEXT DOESN'T EXIST", string(_gameID), string(gameFile));
        }
        else
        {
            var gameBuffer = buffer_load(gameFile);
            var gameContent = buffer_read(gameBuffer, buffer_string);
            
            if (global.decoding[_gameID] == 1)
                gameContent = base64_decode(gameContent);
            
            buffer_delete(gameBuffer);
            global.TEXT_GAME[_gameID] = json_parse(gameContent);
            
            if (is_undefined(global.TEXT_GAME[_gameID]))
            {
                _errorFound = true;
                trace("GAME TEXT UNDEFINED", string(_gameID));
            }
            else
            {
            }
        }
    }
    
    return !_errorFound;
}
