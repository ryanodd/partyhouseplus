rotation = scrWrap(rotation + ROTATION_SPEED, 360);
stretch_sin = scrWrap(stretch_sin + STRETCH_SPEED, 360);
stretch = STRETCH_BASE + (dcos(stretch_sin) * STRETCH_RANGE);
