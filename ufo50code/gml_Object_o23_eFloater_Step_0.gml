if (!active)
    exit;

sine = scrWrap(sine + 2, 360);
ysp = dsin(sine);
y += (ysp * 0.8);
