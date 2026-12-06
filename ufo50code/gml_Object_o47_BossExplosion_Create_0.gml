state = 0;
statetimer = 0;
time = 0;
bonus = 1;
bonusmulti = 0;
var _levelScore = 0;

with (o47_Control)
    _levelScore = level + 1;

scr47PlayerScore(10000 * _levelScore);
var _misstimes = 0;

with (oPlayer)
    _misstimes = levelmiss;

misstimes = _misstimes;
var _levelscore = 0;

with (oPlayer)
    _levelscore = levelscore;

levelscore = _levelscore;
recw = 384;
rech = 1;
hExpandRate = 0.1;
levelchanged = false;
drawwhite = true;
ditherindex = 0;
x = room_width / 2;
y = (round(y / 8) * 8) + 4;
