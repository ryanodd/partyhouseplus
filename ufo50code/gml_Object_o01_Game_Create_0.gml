hiddenMessage = false;
state = -3;
substate = 0;
miscCount = 0;
introDrawFrame = 0;
viewOrigX = camera_get_view_x(view_get_camera(0));
viewOrigY = camera_get_view_y(view_get_camera(0));
set_xview(2400);
instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o01_IntroBG);
arrowBlink = 0;
blackTransitionLength = 45;
numPlayers = global.numPlayers;

if (numPlayers == 1)
    currPlayer = 0;
else
    currPlayer = 1;

playerType = 0;
numLives = 99;
keys = 0;
yellow = false;
blue = false;
green = false;

for (var i = 0; i < 5; i++)
    classesAvail[i] = true;

keysFound = 0;
doorsUnlocked = 0;
CHERRY_GOAL = 50;
scrLoadGame();
scrInputClear();
bgmTrig = 0;
scr01_AttractMode();

if (global.cheatID == 1)
{
    var i = rand(0, 4);
    var j;
    
    do
        j = rand(0, 4);
    until (j != i);
    
    classesAvail[i] = false;
    classesAvail[j] = false;
    
    do
        playerType++;
    until (classesAvail[playerType] == true);
    
    state = 0;
    alarm[0] = 1;
}
