NUM_LINES = 7;
NUM_LINES_MULTI = NUM_LINES - 1;
LINE_WIDTH = 20;
var _gameID = global.mGameID[global.selGame];
scrOpenCurrFile();
var n = -1;
hasPage = array_create(0);
PAGE_DESCRIPTION = ++n;
pageIcon[n] = 0;
pageIconSel[n] = 7;
pageName[n] = scrString("info_head_description");
descContent = false;
descType = false;
var _currLine = 0;
strGenres = "";

for (var i = 0; i < global.NUM_GENRES; i++)
{
    if (global.mGameGenre[global.selGame] & (1 << i))
    {
        if (global.language == global.LANG_JAPANESE)
        {
            if (strGenres != "")
                strGenres += " / ";
        }
        else if (strGenres != "")
        {
            strGenres += ", ";
        }
        
        strGenres += global.GENRE_NAMES[i];
    }
}

if (global.language == global.LANG_JAPANESE)
{
    if (_gameID == 14)
        strGenres = "1-3P / " + strGenres;
    else if (global.mGameMultiplayer[global.selGame])
        strGenres = "1-2P / " + strGenres;
    else
        strGenres = "1P / " + strGenres;
}
else if (_gameID == 14)
{
    strGenres = "1-3P, " + strGenres;
}
else if (global.mGameMultiplayer[global.selGame])
{
    strGenres = "1-2P, " + strGenres;
}
else
{
    strGenres = "1P, " + strGenres;
}

strGenres = string_line_breaks(strGenres, LINE_WIDTH, -1);
DESC_GENRES = 1;
strDesc = scrStringManual("game_description_" + string(_gameID), 0);
strDesc = string_line_breaks(strDesc, LINE_WIDTH, -1);
DESC_MAIN = 2;

for (var i = 0; i < array_length(strGenres); i++)
{
    descContent[_currLine] = strGenres[i];
    descType[_currLine] = DESC_GENRES;
    _currLine++;
}

for (var i = 0; i < array_length(strDesc); i++)
{
    descContent[_currLine] = strDesc[i];
    descType[_currLine] = DESC_MAIN;
    _currLine++;
}

hasPage[n] = true;

if (_currLine <= NUM_LINES)
    numSubPages[n] = 1;
else
    numSubPages[n] = floor((_currLine - 1) / NUM_LINES_MULTI) + 1;

PAGE_CONTROLS = ++n;
pageIcon[n] = 1;
pageIconSel[n] = 8;
pageName[n] = scrString("info_head_controls");
ctrlContent = false;
_currLine = 0;

for (var i = 0; i < (NUM_LINES_MULTI * 4); i++)
{
    selControls[i] = scrString("info_controls_" + string(_gameID) + "_" + string(i + 1));
    
    if (selControls[i] != global.EXTERNAL_TEXT_ERROR)
    {
        var _firstLine = string_line_breaks(selControls[i], LINE_WIDTH, 1);
        ctrlContent[_currLine] = _firstLine[0];
        _currLine++;
        var _secondaryLines = selControls[i];
        _secondaryLines = string_delete(_secondaryLines, 1, string_length(_firstLine[0]));
        
        while (string_char_at(_secondaryLines, 1) == " ")
            _secondaryLines = string_delete(_secondaryLines, 1, 1);
        
        _secondaryLines = string_line_breaks(_secondaryLines, LINE_WIDTH - 3, -1);
        
        for (var j = 0; j < array_length(_secondaryLines); j++)
        {
            ctrlContent[_currLine] = "   " + _secondaryLines[j];
            _currLine++;
        }
    }
}

hasPage[n] = true;

if (_currLine <= NUM_LINES)
    numSubPages[n] = 1;
else
    numSubPages[n] = floor((_currLine - 1) / NUM_LINES_MULTI) + 1;

PAGE_TIME_SPENT = ++n;
pageIcon[n] = 2;
pageIconSel[n] = 9;
pageName[n] = scrString("info_head_time_spent");
selPlays = scrReadRealManual(0, "gameRunCount" + string(_gameID), 0);
var _selPlaytimeRaw = scrReadRealManual(0, "gameTimeSum" + string(_gameID), 0);
selPlaytime = scrTimeString(_selPlaytimeRaw);
selPlaytime = string_copy(selPlaytime, 1, string_length(selPlaytime) - 4);
_morePlayedGames = 0;

for (var i = 1; i <= global.NUM_LIBRARY_GAMES; i++)
{
    var _getPlaytime = scrReadRealManual(0, "gameTimeSum" + string(i), 0);
    
    if (_getPlaytime > _selPlaytimeRaw)
        _morePlayedGames++;
}

selPlayRanking = _morePlayedGames + 1;
hasPage[n] = true;

if (global.arcadeCabinetMode)
    hasPage[n] = false;

numSubPages[n] = 1;
PAGE_STATISTICS = ++n;
pageIcon[n] = 3;
pageIconSel[n] = 10;
pageName[n] = scrString("info_head_statistics");
selDetails = scrGetDetails(_gameID);
statContent = false;
_currLine = 0;

for (var i = 0; i < array_length(selDetails); i++)
{
    if (selDetails[i] != "")
    {
        if ((i % 2) == 0)
        {
            var _attribute;
            
            if (global.language != global.LANG_JAPANESE)
                _attribute = string_line_breaks(selDetails[i] + ":", LINE_WIDTH - 1, 0);
            else
                _attribute = string_line_breaks(selDetails[i] + "：", LINE_WIDTH - 1, 0);
            
            if ((_currLine % NUM_LINES_MULTI) == (NUM_LINES_MULTI - array_length(_attribute)))
            {
                do
                {
                    statContent[_currLine] = "";
                    statAlignRight[_currLine] = false;
                    _currLine++;
                }
                until ((_currLine % NUM_LINES_MULTI) == 0);
            }
            
            for (var j = 0; j < array_length(_attribute); j++)
            {
                statContent[_currLine] = _attribute[j];
                statAlignRight[_currLine] = false;
                _currLine++;
            }
        }
        else
        {
            var _value = string_line_breaks(selDetails[i], LINE_WIDTH, 0);
            
            for (var j = 0; j < array_length(_value); j++)
            {
                statContent[_currLine] = _value[j];
                statAlignRight[_currLine] = true;
                _currLine++;
            }
        }
    }
}

if (_currLine <= NUM_LINES)
    numSubPages[n] = 1;
else
    numSubPages[n] = floor((_currLine - 1) / NUM_LINES_MULTI) + 1;

hasPage[n] = true;

if (global.arcadeCabinetMode)
    hasPage[n] = false;

PAGE_AWARDS = ++n;
pageIcon[n] = 4;
pageIconSel[n] = 11;
pageName[n] = scrString("info_head_awards");
var _goldGoal = scrGetGoal(_gameID, global.GOLD_WIN);
var _goldTime = scrReadRealManual(0, "goldTime" + string(_gameID), -1);
var _cherryGoal = scrGetGoal(_gameID, global.CHERRY_WIN);
var _cherryTime = scrReadRealManual(0, "cherryTime" + string(_gameID), -1);
awdContent = false;
awdType = false;
_currLine = 0;

if (_goldGoal != "" || _goldTime != -1 || _cherryGoal != "" || _cherryTime != -1)
{
    if (_goldTime != -1)
    {
        awdContent[_currLine] = scrString("info_awd_gold_time");
        awdType[_currLine] = global.GOLD_WIN;
        _currLine++;
        awdContent[_currLine] = scrTimeFormat(_goldTime, 4);
        awdType[_currLine] = global.GOLD_WIN;
        _currLine++;
    }
    else if (_goldGoal != "")
    {
        awdContent[_currLine] = scrString("info_awd_gold_goal");
        awdType[_currLine] = global.GOLD_WIN;
        _currLine++;
        _content = string_line_breaks(_goldGoal, LINE_WIDTH, 0);
        
        for (var i = 0; i < array_length(_content); i++)
        {
            awdContent[_currLine] = _content[i];
            awdType[_currLine] = global.GOLD_WIN;
            _currLine++;
        }
    }
    
    if (winStatus[global.selGame] >= global.GOLD_WIN)
    {
        if (_cherryTime != -1)
        {
            awdContent[_currLine] = scrString("info_awd_cherry_time");
            awdType[_currLine] = global.CHERRY_WIN;
            _currLine++;
            awdContent[_currLine] = scrTimeFormat(_cherryTime, 4);
            awdType[_currLine] = global.CHERRY_WIN;
            _currLine++;
        }
        else if (_cherryGoal != "")
        {
            awdContent[_currLine] = scrString("info_awd_cherry_goal");
            awdType[_currLine] = global.CHERRY_WIN;
            _currLine++;
            _content = string_line_breaks(_cherryGoal, LINE_WIDTH, 0);
            
            for (var i = 0; i < array_length(_content); i++)
            {
                awdContent[_currLine] = _content[i];
                awdType[_currLine] = global.CHERRY_WIN;
                _currLine++;
            }
        }
    }
}

hasPage[n] = true;

if (global.arcadeCabinetMode)
    hasPage[n] = false;

if (_currLine <= NUM_LINES)
    numSubPages[n] = 1;
else
    numSubPages[n] = floor((_currLine - 1) / NUM_LINES_MULTI) + 1;

PAGE_GARDEN = ++n;
pageIcon[n] = 5;
pageIconSel[n] = 12;
pageName[n] = scrString("info_head_garden");
var _goalStr = scrGetGoal(_gameID, global.GARDEN_WIN);
var _timeStr = scrReadRealManual(0, "gardenTime" + string(_gameID), -1);
var _giftStr;

if (instance_exists(oPet_Buddy) && _gameID >= 1 && _gameID <= global.NUM_GAMES)
    _giftStr = oPet_Buddy.itemName[_gameID];
else
    _giftStr = "GIFT";

gardenContent = false;
gardenWinIcon = false;
_currLine = 0;

if (_goalStr != "" || _timeStr != -1)
{
    if (_goalStr != "")
    {
        gardenContent[_currLine] = scrString("info_garden_goal");
        gardenWinIcon[_currLine] = global.GARDEN_WIN;
        _currLine++;
        _content = string_line_breaks(_goalStr, LINE_WIDTH, 0);
        
        for (var i = 0; i < array_length(_content); i++)
        {
            gardenContent[_currLine] = _content[i];
            gardenWinIcon[_currLine] = 0;
            _currLine++;
        }
    }
    
    gardenContent[_currLine] = "";
    gardenWinIcon[_currLine] = 0;
    _currLine++;
    
    if (_timeStr != -1)
    {
        gardenContent[_currLine] = scrStringVal("info_garden_gift", _giftStr);
        gardenWinIcon[_currLine] = global.GENERIC_WIN;
        _currLine++;
    }
}

hasPage[n] = true;

if (global.arcadeCabinetMode)
    hasPage[n] = false;

if (_currLine <= NUM_LINES)
    numSubPages[n] = 1;
else
    numSubPages[n] = floor((_currLine - 1) / NUM_LINES_MULTI) + 1;

PAGE_HISTORY = ++n;
pageIcon[n] = 6;
pageIconSel[n] = 13;
pageName[n] = scrString("info_head_history");
histContent = false;
histType = false;
_currLine = 0;
var _justTheYear = floor(global.mGameYear[global.selGame]);
var _dateDecimal = global.mGameYear[global.selGame] - _justTheYear;
var _monthNum = round(lerp(1, 12, _dateDecimal));
var _monthStr = scrString("month_" + string(_monthNum));

if (global.language != global.LANG_JAPANESE)
    strDate = _monthStr + ", " + string(_justTheYear);
else
    strDate = string(_justTheYear) + "ねん" + string(_monthStr);

strDate = string_line_breaks(strDate, LINE_WIDTH, -1);
HIST_DATE = 1;
strHistory = scrString("game_history_" + string(_gameID));
strHistory = string_line_breaks(strHistory, LINE_WIDTH, -1);
HIST_MAIN = 2;

for (var i = 0; i < array_length(strDate); i++)
{
    histContent[_currLine] = strDate[i];
    histType[_currLine] = HIST_DATE;
    _currLine++;
}

for (var i = 0; i < array_length(strHistory); i++)
{
    histContent[_currLine] = strHistory[i];
    histType[_currLine] = HIST_MAIN;
    _currLine++;
}

hasPage[n] = true;

if (_currLine <= NUM_LINES)
    numSubPages[n] = 1;
else
    numSubPages[n] = floor((_currLine - 1) / NUM_LINES_MULTI) + 1;

scrCloseCurrFile();
NUM_PAGES = n + 1;
