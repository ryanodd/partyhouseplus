event_inherited();

if (!active)
    exit;

xsp *= 0.95;

if (xsp < 0.1)
    xsp = scrChoose(1.8, 2, 2.2);

if (place_meeting(x + (ceil(xsp) * face), y, oBlockPar))
    face *= -1;

x += (xsp * face);
