if (place_meeting(x + (xsp * face), y, oBlockPar))
    face *= -1;

xsin = scrWrap(xsin - 2, 360);
xsp += (dsin(xsin) * 0.005);
xsp = max(xsp, 0);
x += (xsp * face);
