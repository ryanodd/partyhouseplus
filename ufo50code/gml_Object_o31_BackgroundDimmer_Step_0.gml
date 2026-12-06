sine = scrWrap(sine + 2, 360);
alpha += (dsin(sine) * 0.02);
alpha = clamp(alpha, 0, 1);
