scr04_ClearLevel();
birdTimer = 0;
matchOver = false;
fruits = 0;
rescuedBaby = false;
sunL = false;
sunR = false;
sunU = false;
sunD = false;
rainL = false;
rainR = false;
rainU = false;
rainD = false;
ds_stack_clear(undoList);

if (lvl == 1)
{
    levelMap = "";
    levelMap += "WWWWWWWWWWWWWWWWWWWWWWWW";
    levelMap += "WB:WW:::O..GW....~FWWWWW";
    levelMap += "WO:'..''..WWW.~1~~~~WWWW";
    levelMap += "W:'........'WWW~~WWWWWWW";
    levelMap += "WWW..........'WWWWWW::WW";
    levelMap += "WW............'''..''::W";
    levelMap += "WW..............'...'::W";
    levelMap += "WW'.......O.....'::::WWW";
    levelMap += "W::'L....::....'::H::WWW";
    levelMap += "WW:::O..:::...':::::::WW";
    levelMap += "WWWW::::::::::fO:::::::W";
    levelMap += "WWWWWWWWWWWWWWWWWWWWWWWW";
    underLiz = ".";
    underHome = ":";
    underBaby = ":";
    underFruit1 = "~";
    underFruit2 = ":";
    enemyList[1][TYPE] = o04_EnemyFrog;
    enemyList[1][LOOK_DIRECTION] = DOWN;
    enemyList[1][UNDER_TILE] = "~";
}

if (lvl == 2)
{
    levelMap = "";
    levelMap += "OOO:::::..~~OO......''O'";
    levelMap += "OO::WWW:.~1~...O.....'''";
    levelMap += "''H''WW..~~~~.:......::'";
    levelMap += "FO''''....~~~::::...2:W:";
    levelMap += "'W~~~'...~f~~WWW::..:WWW";
    levelMap += ":WW~....::~~WWWWW:.::WW:";
    levelMap += ":WW:~...:W:~...WWWBOO::.";
    levelMap += ":WWW:..:WW:......OO..O..";
    levelMap += ".:WW:...:WW:............";
    levelMap += "..::....:GW:......O'.''.";
    levelMap += ".......O:WWO.....'''''L'";
    levelMap += "...O...:::W:O...''''O'''";
    underLiz = "'";
    underHome = "'";
    underBaby = ":";
    underFruit1 = "'";
    underFruit2 = "~";
    enemyList[1][TYPE] = o04_EnemyFrog;
    enemyList[1][LOOK_DIRECTION] = DOWN;
    enemyList[1][UNDER_TILE] = "~";
    enemyList[2][TYPE] = o04_EnemyFrog;
    enemyList[2][LOOK_DIRECTION] = LEFT;
    enemyList[2][UNDER_TILE] = ":";
}

if (lvl == 3)
{
    levelMap = "";
    levelMap += "WWW..OWWf:::::::::::::.'";
    levelMap += "WW~...GW:.::~~WWOWWWW.''";
    levelMap += "~~~'''WWWWW~~WWWWWO.W'''";
    levelMap += ":O''WWWW:.WWWW.....HW'2'";
    levelMap += ":''WW~~::..::..WWW..W'''";
    levelMap += "...WW.~:::::..OW'WWVW'''";
    levelMap += ".O.WW.~::OOOOOWW''WWW'''";
    levelMap += "...WW.~OF...''W'''''''''";
    levelMap += ".L.GW.~~~''''BW''''''3''";
    levelMap += "O..WW..~~~~'''WWWWWW~~~O";
    levelMap += "OWWW...1WWWWWWW''''WOO~~";
    levelMap += "WWOO....GW.......O''''~~";
    underLiz = ".";
    underHome = ".";
    underBaby = "'";
    underFruit1 = ".";
    underFruit2 = ".";
    enemyList[1][TYPE] = o04_EnemyFrog;
    enemyList[1][LOOK_DIRECTION] = UP;
    enemyList[1][UNDER_TILE] = "~";
    enemyList[2][TYPE] = o04_EnemyFrog;
    enemyList[2][LOOK_DIRECTION] = LEFT;
    enemyList[2][UNDER_TILE] = "'";
    enemyList[3][TYPE] = o04_EnemyFrog;
    enemyList[3][LOOK_DIRECTION] = DOWN;
    enemyList[3][UNDER_TILE] = "~";
}

if (lvl == 4)
{
    levelMap = "";
    levelMap += "O:GW''''...WWWWWWW::::WW";
    levelMap += "::WW'O''.O...WWWW::::1WW";
    levelMap += ":'WW''::::....'''':::::W";
    levelMap += ":'WWO''W::BWWW'''''O:''W";
    levelMap += "''W'''WWW::WW''WWWWW''HW";
    levelMap += "'WW.O~~~::WWW:'''WW.'''W";
    levelMap += "'GW...~~O..:::''''f..2OW";
    levelMap += "'WWWW..~~..~~::':::...::";
    levelMap += "'L.....O..~O~O~::O~~~:O:";
    levelMap += "'''....G..~~~~~'~~~~::::";
    levelMap += "W'''.WWW''''~'F'~~'':3::";
    levelMap += "WW'''''''''''O~~~'''::::";
    underLiz = "'";
    underHome = "'";
    underBaby = ".";
    underFruit1 = "'";
    underFruit2 = ".";
    enemyList[1][TYPE] = o04_EnemyFrog;
    enemyList[1][LOOK_DIRECTION] = LEFT;
    enemyList[1][UNDER_TILE] = ":";
    enemyList[2][TYPE] = o04_EnemyFrog;
    enemyList[2][LOOK_DIRECTION] = LEFT;
    enemyList[2][UNDER_TILE] = ".";
    enemyList[3][TYPE] = o04_EnemyFrog;
    enemyList[3][LOOK_DIRECTION] = LEFT;
    enemyList[3][UNDER_TILE] = ":";
}

if (lvl == 5)
{
    levelMap = "";
    levelMap += "WWWWWWWWWWWW~B~WWWWWWWWW";
    levelMap += "WW::W:GW~~~''O~W'''''WWW";
    levelMap += "WW:HO:WWW~~~''...3'O.WWW";
    levelMap += "WW:::WWWWWW~WW...~~....W";
    levelMap += "WW:''OWWWWW''W..O~~~~~.W";
    levelMap += "WW:'F~1~WWWW'~~OO~''~~~W";
    levelMap += "W::'~~~~~...f~~~~'''.~~W";
    levelMap += "WO::~~WW~2..O'~..''O.WWW";
    levelMap += "W::W~.WW....''~...OO..WW";
    levelMap += "WWWW..W....WWW..'''.L.WW";
    levelMap += "WWWW....WWWWWWWWWW''.WWW";
    levelMap += "WWWWWWWWWWWWWWWWWWWWWWWW";
    underLiz = ".";
    underHome = ":";
    underBaby = "~";
    underFruit1 = "~";
    underFruit2 = ".";
    enemyList[1][TYPE] = o04_EnemyFrog;
    enemyList[1][LOOK_DIRECTION] = LEFT;
    enemyList[1][UNDER_TILE] = "~";
    enemyList[2][TYPE] = o04_EnemyCroc;
    enemyList[2][LOOK_DIRECTION] = LEFT;
    enemyList[2][UNDER_TILE] = ".";
    enemyList[2][TURN_AMOUNT] = 180;
    enemyList[3][TYPE] = o04_EnemyCroc;
    enemyList[3][LOOK_DIRECTION] = RIGHT;
    enemyList[3][UNDER_TILE] = ".";
    enemyList[3][TURN_AMOUNT] = -90;
}

if (lvl == 6)
{
    levelMap = "";
    levelMap += "WW:~~~~OOWWW::~~~~~WWWWW";
    levelMap += "W:::~~~~OOW:~~~1~~~~WWWW";
    levelMap += "::L~~~~~2::~~''''~~~WWWW";
    levelMap += ":~~~~~~~~~~~O'''''~~:WWW";
    levelMap += ":~~~~~~~~~~~~'''''~:OWWW";
    levelMap += ":~~~~~~~~~~~~~''''~::WWW";
    levelMap += ":~O~~~~~~~~~~~~FO~~:::BW";
    levelMap += ":~~~~~~~~~~O3~~~~~~:::::";
    levelMap += "::~~~~~~O~~~~~~~~~~O::..";
    levelMap += "W::...~~~~~~''''~~~~~...";
    levelMap += "WWW..H.~~~~~'.''~~~~~.4.";
    levelMap += "WWWW...WWW~~...'f~~~~..O";
    underLiz = ":";
    underHome = ".";
    underBaby = ":";
    underFruit1 = "~";
    underFruit2 = "'";
    enemyList[1][TYPE] = o04_EnemyFrog;
    enemyList[1][LOOK_DIRECTION] = DOWN;
    enemyList[1][UNDER_TILE] = "~";
    enemyList[2][TYPE] = o04_EnemyCroc;
    enemyList[2][LOOK_DIRECTION] = DOWN;
    enemyList[2][UNDER_TILE] = "~";
    enemyList[2][TURN_AMOUNT] = 180;
    enemyList[3][TYPE] = o04_EnemyCroc;
    enemyList[3][LOOK_DIRECTION] = UP;
    enemyList[3][UNDER_TILE] = "~";
    enemyList[3][TURN_AMOUNT] = -90;
    enemyList[4][TYPE] = o04_EnemyFrog;
    enemyList[4][LOOK_DIRECTION] = LEFT;
    enemyList[4][UNDER_TILE] = ".";
}

if (lvl == 7)
{
    levelMap = "";
    levelMap += "5WOOOOOOOOOOOOOOOOOOOOOO";
    levelMap += "WW:...~~~~~~2O..6..O...O";
    levelMap += ":::L.OOO~~~~~O3..H....4O";
    levelMap += "O:.O...O.OOO~~~O::''..'O";
    levelMap += "::.OO....'''~~~~~G:''''O";
    levelMap += ":O...'''''''OOO::OOO'O'O";
    levelMap += "V1''''O7'''''''':O~~~''O";
    levelMap += "WWOOO'OO'OOO''O.OO~~:''O";
    levelMap += "BWWWW'.O'O''''..f~~:'''O";
    levelMap += "....W'.O'O8''''.O~::''.O";
    levelMap += "O~~..''''''''''~~~:''..O";
    levelMap += "OFOOOOOOOOOOOOOOOOOOOOOO";
    underLiz = ".";
    underHome = ":";
    underBaby = ".";
    underFruit1 = "~";
    underFruit2 = ".";
    enemyList[1][TYPE] = o04_EnemyCroc;
    enemyList[1][LOOK_DIRECTION] = RIGHT;
    enemyList[1][TURN_AMOUNT] = -90;
    enemyList[1][UNDER_TILE] = "W";
    enemyList[2][TYPE] = o04_EnemyFrog;
    enemyList[2][LOOK_DIRECTION] = LEFT;
    enemyList[2][UNDER_TILE] = "~";
    enemyList[3][TYPE] = o04_EnemyFrog;
    enemyList[3][LOOK_DIRECTION] = DOWN;
    enemyList[3][UNDER_TILE] = "~";
    enemyList[4][TYPE] = o04_EnemyCroc;
    enemyList[4][LOOK_DIRECTION] = UP;
    enemyList[4][TURN_AMOUNT] = 90;
    enemyList[4][UNDER_TILE] = ".";
    enemyList[5][TYPE] = o04_EnemyFrog;
    enemyList[5][LOOK_DIRECTION] = DOWN;
    enemyList[5][UNDER_TILE] = "~";
    enemyList[6][TYPE] = o04_EnemyFrog;
    enemyList[6][LOOK_DIRECTION] = DOWN;
    enemyList[6][UNDER_TILE] = ".";
    enemyList[7][TYPE] = o04_EnemyCroc;
    enemyList[7][LOOK_DIRECTION] = UP;
    enemyList[7][TURN_AMOUNT] = -90;
    enemyList[7][UNDER_TILE] = "'";
    enemyList[8][TYPE] = o04_EnemyFrog;
    enemyList[8][LOOK_DIRECTION] = RIGHT;
    enemyList[8][UNDER_TILE] = "'";
}

if (lvl == 8)
{
    levelMap = "";
    levelMap += "::::~6~~~~~~WWWO~~~F.H.~";
    levelMap += ":f:~~~~''OO~~GW~~~...1~~";
    levelMap += "::'~~~'O''O~~WW~~~..~~~~";
    levelMap += "''''~~OO:''''WW~''.O~OOO";
    levelMap += "''''~~O::::''GW''''O~~~8";
    levelMap += "VWW''~O:::''OWW'O''O~~O~";
    levelMap += "WWWWVWWB:4WWWWW''''''~~~";
    levelMap += "...WWWWWWWW:2:WWWW''OWVW";
    levelMap += ".O...'''WWW~::::WWWWWWWW";
    levelMap += "..LO5''''~~~~::::OWW:::.";
    levelMap += "W..O''''~~~~~..:::GW:O.3";
    levelMap += "WW'''''~~~~~...OWWWW....";
    underLiz = ".";
    underHome = ".";
    underBaby = ":";
    underFruit1 = ".";
    underFruit2 = ":";
    enemyList[1][TYPE] = o04_EnemyFrog;
    enemyList[1][LOOK_DIRECTION] = LEFT;
    enemyList[1][UNDER_TILE] = ".";
    enemyList[2][TYPE] = o04_EnemyFrog;
    enemyList[2][LOOK_DIRECTION] = DOWN;
    enemyList[2][UNDER_TILE] = ":";
    enemyList[3][TYPE] = o04_EnemyFrog;
    enemyList[3][LOOK_DIRECTION] = LEFT;
    enemyList[3][UNDER_TILE] = ".";
    enemyList[4][TYPE] = o04_EnemyFrog;
    enemyList[4][LOOK_DIRECTION] = UP;
    enemyList[4][UNDER_TILE] = ":";
    enemyList[5][TYPE] = o04_EnemyCroc;
    enemyList[5][LOOK_DIRECTION] = RIGHT;
    enemyList[5][UNDER_TILE] = ".";
    enemyList[5][TURN_AMOUNT] = 180;
    enemyList[6][TYPE] = o04_EnemyCroc;
    enemyList[6][LOOK_DIRECTION] = LEFT;
    enemyList[6][UNDER_TILE] = "~";
    enemyList[6][TURN_AMOUNT] = 90;
    enemyList[8][TYPE] = o04_EnemyCroc;
    enemyList[8][LOOK_DIRECTION] = LEFT;
    enemyList[8][UNDER_TILE] = "~";
    enemyList[8][TURN_AMOUNT] = 90;
}

if (lvl == 9)
{
    levelMap = "";
    levelMap += ":::::::::::::::::'O'':::";
    levelMap += "::O:::::1:OOOO::::'O':::";
    levelMap += "::::::::...OO...:::'2'::";
    levelMap += ":::::::.......S.:::'''::";
    levelMap += ":::::::...WW....:::::'O:";
    levelMap += ":::::::F.WWWW~~..::::O':";
    levelMap += "''':::....W~~~~~.:::::::";
    levelMap += "fO':::.....~~H~~3.::::::";
    levelMap += "':::::...:~~~~~...::::::";
    levelMap += ":::O::::::::O4::::::::::";
    levelMap += ":L:::::::::::::::::''OO:";
    levelMap += ":::::::::::::::::::O''BO";
    underLiz = ":";
    underHome = "~";
    underBaby = "'";
    underFruit1 = ".";
    underFruit2 = "'";
    sunD = true;
    sunL = true;
    enemyList[1][TYPE] = o04_EnemyFrog;
    enemyList[1][LOOK_DIRECTION] = DOWN;
    enemyList[1][UNDER_TILE] = ".";
    enemyList[2][TYPE] = o04_EnemyFrog;
    enemyList[2][LOOK_DIRECTION] = DOWN;
    enemyList[2][UNDER_TILE] = "'";
    enemyList[3][TYPE] = o04_EnemyFrog;
    enemyList[3][LOOK_DIRECTION] = LEFT;
    enemyList[3][UNDER_TILE] = "~";
    enemyList[4][TYPE] = o04_EnemyFrog;
    enemyList[4][LOOK_DIRECTION] = UP;
    enemyList[4][UNDER_TILE] = "~";
}

if (lvl == 10)
{
    levelMap = "";
    levelMap += "OOOO.OOOOOO'::'''BOOO'''";
    levelMap += "O::::LOO..'':::''OOO''O'";
    levelMap += "O:1::::::O::::2:OOO'''''";
    levelMap += "'::.::::::::::::O~'''O''";
    levelMap += "~''...'~~:~~~::::~~~~3~'";
    levelMap += "~~'''''O~~~.~~~~~~4~~~.O";
    levelMap += "~~~~''..~~~.~~....~~~...";
    levelMap += "W~~HWO~~~...~~~WWWWWWVWF";
    levelMap += "W5~~WW~'''fWW~~GW~~~WWWW";
    levelMap += "WO~WWW~'WW6~WWWWW~S~~~WW";
    levelMap += "WWWWWW''W~O~WWOWW~~~~~WW";
    levelMap += "WWWWWWWWWWWWWWWWWWWWWWWW";
    underLiz = ".";
    underHome = "~";
    underBaby = "'";
    underFruit1 = ".";
    underFruit2 = "'";
    sunD = true;
    sunL = true;
    enemyList[1][TYPE] = o04_EnemyFrog;
    enemyList[1][LOOK_DIRECTION] = DOWN;
    enemyList[1][UNDER_TILE] = ":";
    enemyList[2][TYPE] = o04_EnemyFrog;
    enemyList[2][LOOK_DIRECTION] = UP;
    enemyList[2][UNDER_TILE] = ":";
    enemyList[3][TYPE] = o04_EnemyFrog;
    enemyList[3][LOOK_DIRECTION] = DOWN;
    enemyList[3][UNDER_TILE] = "~";
    enemyList[4][TYPE] = o04_EnemyFrog;
    enemyList[4][LOOK_DIRECTION] = LEFT;
    enemyList[4][UNDER_TILE] = "~";
    enemyList[5][TYPE] = o04_EnemyFrog;
    enemyList[5][LOOK_DIRECTION] = RIGHT;
    enemyList[5][UNDER_TILE] = "~";
    enemyList[6][TYPE] = o04_EnemyFrog;
    enemyList[6][LOOK_DIRECTION] = UP;
    enemyList[6][UNDER_TILE] = "~";
}

if (lvl == 11)
{
    levelMap = "";
    levelMap += "OOOO.2'OOOOOOOOOOOOOOOOO";
    levelMap += "O::..'''O'WW:'''''1..H.O";
    levelMap += "O::...''''WW::''O'~~...O";
    levelMap += "O:WW...'''GW:::::~~~::.O";
    levelMap += "OFW:::''''WW:''':~~::::O";
    levelMap += "WWW:O:~~''GW'''O::~::6:O";
    levelMap += "WW::::~~WVWW~''O::'''.OO";
    levelMap += "WW::'~~WWWW~~O'~~:'''.3O";
    levelMap += "O.:'''8W::O~..f~~~'''..O";
    levelMap += "O.O'''W::OOO..'5~~:'~O~O";
    levelMap += "OL.O'~~4O7O:.'''':::~~~O";
    levelMap += "OOOO~~~GW::B:''''''::~~O";
    underLiz = ".";
    underHome = ".";
    underBaby = ":";
    underFruit1 = ":";
    underFruit2 = "~";
    enemyList[1][TYPE] = o04_EnemyFrog;
    enemyList[1][LOOK_DIRECTION] = DOWN;
    enemyList[1][UNDER_TILE] = "'";
    enemyList[2][TYPE] = o04_EnemyFrog;
    enemyList[2][LOOK_DIRECTION] = DOWN;
    enemyList[2][UNDER_TILE] = "'";
    enemyList[3][TYPE] = o04_EnemyFrog;
    enemyList[3][LOOK_DIRECTION] = LEFT;
    enemyList[3][UNDER_TILE] = ".";
    enemyList[4][TYPE] = o04_EnemyCroc;
    enemyList[4][LOOK_DIRECTION] = LEFT;
    enemyList[4][UNDER_TILE] = ":";
    enemyList[4][TURN_AMOUNT] = -90;
    enemyList[5][TYPE] = o04_EnemyCroc;
    enemyList[5][LOOK_DIRECTION] = RIGHT;
    enemyList[5][UNDER_TILE] = "'";
    enemyList[5][TURN_AMOUNT] = 180;
    enemyList[6][TYPE] = o04_EnemyCroc;
    enemyList[6][LOOK_DIRECTION] = LEFT;
    enemyList[6][UNDER_TILE] = ":";
    enemyList[6][TURN_AMOUNT] = -90;
    enemyList[7][TYPE] = o04_EnemyFrog;
    enemyList[7][LOOK_DIRECTION] = DOWN;
    enemyList[7][UNDER_TILE] = ":";
    enemyList[8][TYPE] = o04_EnemyFrog;
    enemyList[8][LOOK_DIRECTION] = RIGHT;
    enemyList[8][UNDER_TILE] = "W";
}

if (lvl == 12)
{
    levelMap = "";
    levelMap += "OOOOOOOOOOOOOOOOOOOOOOOO";
    levelMap += ";;OOOOOO;;;;OOOO::'OO:B:";
    levelMap += ";;;::OO;;;;OOO::::'FO:1:";
    levelMap += ";L:::O2;;;:::::::R;'':::";
    levelMap += "::::;''';;:::::::;;;':::";
    levelMap += "::;;;'';;::O:::OO;;;;:''";
    levelMap += ":O;;;;;;::::::'OOO;;;'''";
    levelMap += ":3;'';~~~:::~f'O:::''''O";
    levelMap += ":;''''~~~~::~''O::''''''";
    levelMap += "::O'O'~~O::::::::OO4OO'H";
    levelMap += "::O''~~~OO:::OOOOOOOOOOO";
    levelMap += "OOOOOOOOOOOOOOOOOOOOOOOO";
    rainU = true;
    rainD = true;
    underLiz = ":";
    underHome = "'";
    underBaby = ":";
    underFruit1 = "'";
    underFruit2 = "~";
    enemyList[1][TYPE] = o04_EnemyFrog;
    enemyList[1][LOOK_DIRECTION] = DOWN;
    enemyList[1][UNDER_TILE] = ":";
    enemyList[2][TYPE] = o04_EnemyFrog;
    enemyList[2][LOOK_DIRECTION] = DOWN;
    enemyList[2][UNDER_TILE] = "'";
    enemyList[3][TYPE] = o04_EnemyFrog;
    enemyList[3][LOOK_DIRECTION] = RIGHT;
    enemyList[3][UNDER_TILE] = ";";
    enemyList[4][TYPE] = o04_EnemyFrog;
    enemyList[4][LOOK_DIRECTION] = UP;
    enemyList[4][UNDER_TILE] = "'";
}

if (lvl == 13)
{
    levelMap = "";
    levelMap += "OO''..:WWWWWWWWWWWWWWWWW";
    levelMap += "O1.'..:::GW:R:WWWW~~H~WW";
    levelMap += "...''..BOWW:::::W~3~~~WW";
    levelMap += "'...'OWVWWW:::O:::~~WWWW";
    levelMap += "W'..'WWWWWW::::::~~...WW";
    levelMap += "W'.''W''WWWO::::O...WVWW";
    levelMap += "WO~~'W''.FWW.::''.WWWWWW";
    levelMap += "W4~~~W'..OWWW.:.''WW..WW";
    levelMap += "'...~WW.WWW...:.''W'''5W";
    levelMap += "''O..GW:::WS.:::.GW''':W";
    levelMap += "'L'..WWWW6::WO:::WWWW:fW";
    levelMap += "WW''..GW:::WW..::WWWWWWW";
    underLiz = "'";
    underHome = "~";
    underBaby = ":";
    underFruit1 = ".";
    underFruit2 = ":";
    rainL = true;
    sunD = true;
    sunU = true;
    enemyList[1][TYPE] = o04_EnemyCroc;
    enemyList[1][LOOK_DIRECTION] = RIGHT;
    enemyList[1][UNDER_TILE] = ".";
    enemyList[1][TURN_AMOUNT] = 180;
    enemyList[2][TYPE] = o04_EnemyFrog;
    enemyList[2][LOOK_DIRECTION] = LEFT;
    enemyList[2][UNDER_TILE] = "~";
    enemyList[3][TYPE] = o04_EnemyFrog;
    enemyList[3][LOOK_DIRECTION] = DOWN;
    enemyList[3][UNDER_TILE] = "~";
    enemyList[4][TYPE] = o04_EnemyFrog;
    enemyList[4][LOOK_DIRECTION] = RIGHT;
    enemyList[4][UNDER_TILE] = ".";
    enemyList[5][TYPE] = o04_EnemyFrog;
    enemyList[5][LOOK_DIRECTION] = LEFT;
    enemyList[5][UNDER_TILE] = "'";
    enemyList[6][TYPE] = o04_EnemyFrog;
    enemyList[6][LOOK_DIRECTION] = DOWN;
    enemyList[6][UNDER_TILE] = ":";
}

if (lvl == 14)
{
    levelMap = "";
    levelMap += "::::WWWW1~~~~~~WWOF:..2W";
    levelMap += ":H:3WWWWO~~S.4~WWWO~:..O";
    levelMap += ":::|WWWW|=|~...WWWOO....";
    levelMap += "|=||''''|=||=||WWWW.....";
    levelMap += "|=|''''''.'|=||;WWW.5.OL";
    levelMap += "''''R6....'''';7WWWW....";
    levelMap += "=|'O''..'''O'''fWWWWWW..";
    levelMap += "=||''..B'|=|||||WW......";
    levelMap += ";;||=|||||=|||||O......:";
    levelMap += ";;8|=||||.............:~";
    levelMap += ";;........O..9.....~~~~O";
    levelMap += "W.....WW.....G.....WWWWW";
    underLiz = ".";
    underHome = ":";
    underBaby = ".";
    underFruit1 = "~";
    underFruit2 = ";";
    rainD = true;
    sunL = true;
    sunR = true;
    sunD = true;
    enemyList[1][TYPE] = o04_EnemyFrog;
    enemyList[1][LOOK_DIRECTION] = RIGHT;
    enemyList[1][UNDER_TILE] = "~";
    enemyList[2][TYPE] = o04_EnemyFrog;
    enemyList[2][LOOK_DIRECTION] = LEFT;
    enemyList[2][UNDER_TILE] = "W";
    enemyList[3][TYPE] = o04_EnemyFrog;
    enemyList[3][LOOK_DIRECTION] = LEFT;
    enemyList[3][UNDER_TILE] = ":";
    enemyList[4][TYPE] = o04_EnemyFrog;
    enemyList[4][LOOK_DIRECTION] = DOWN;
    enemyList[4][UNDER_TILE] = ".";
    enemyList[5][TYPE] = o04_EnemyFrog;
    enemyList[5][LOOK_DIRECTION] = DOWN;
    enemyList[5][UNDER_TILE] = ".";
    enemyList[6][TYPE] = o04_EnemyFrog;
    enemyList[6][LOOK_DIRECTION] = DOWN;
    enemyList[6][UNDER_TILE] = "'";
    enemyList[7][TYPE] = o04_EnemyFrog;
    enemyList[7][LOOK_DIRECTION] = LEFT;
    enemyList[7][UNDER_TILE] = ";";
    enemyList[8][TYPE] = o04_EnemyFrog;
    enemyList[8][LOOK_DIRECTION] = LEFT;
    enemyList[8][UNDER_TILE] = ";";
    enemyList[9][TYPE] = o04_EnemyCroc;
    enemyList[9][LOOK_DIRECTION] = RIGHT;
    enemyList[9][UNDER_TILE] = ".";
    enemyList[9][TURN_AMOUNT] = 180;
}

if (lvl == 15)
{
    levelMap = "";
    levelMap += "WWWWWWWWWWWWWWWWWWWWWWWW";
    levelMap += "WWWWWWWWW'''''WWWWWWWWWW";
    levelMap += "WWWWWWWWW'S'R'WWWWWWWWWW";
    levelMap += "WWWWWWWWW''U''WWWWWWWWWW";
    levelMap += "WWWWWWWWW||=||WWWWWWWWWW";
    levelMap += "WWW::::WW||=||WWWWWWWWWW";
    levelMap += "W:LS::..W||=||WW::::~RWW";
    levelMap += "W:::..S..||=||::~2~~~~~W";
    levelMap += "WW.......||=||:'''~~R~::";
    levelMap += "WW.......||=||'''~~~~:::";
    levelMap += "WW~~S......''''''...1:::";
    levelMap += "WWW~~~................RW";
    underLiz = ":";
    underHome = ".";
    underBaby = "~";
    underFruit1 = "~";
    underFruit2 = ":";
    enemyList[1][TYPE] = o04_EnemyFrog;
    enemyList[1][LOOK_DIRECTION] = LEFT;
    enemyList[1][UNDER_TILE] = ".";
    enemyList[2][TYPE] = o04_EnemyCroc;
    enemyList[2][LOOK_DIRECTION] = LEFT;
    enemyList[2][UNDER_TILE] = "~";
    enemyList[2][TURN_AMOUNT] = 90;
}

scr04_CreateLevel();
ds_stack_push(undoList, scr04_SaveGameState());

if (prevState == STATE_MAP_SCREEN)
    scrTransition(15, 32, 0, -1, true);

if (lvl != 15)
    scrBGM(bgm04_gameplay);

levelTried[lvl] = true;
scr04_ChangeState(STATE_PLAY);
