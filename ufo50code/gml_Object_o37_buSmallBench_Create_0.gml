event_inherited();
num = 0;
active = false;

if (x == 176)
    num = 1;
else if (x == 240)
    num = 2;
else if (x == 304)
    num = 3;
else if (x == 368)
    num = 4;
else if (x == 432)
    num = 5;

level = 0;

if (verify(o37_Game))
    level = o37_Game.benches[num];

createTimeBase = 7200;
createTimeStamin = createTimeBase / 2;
createTime = createTimeBase;
hammerToggle = false;
