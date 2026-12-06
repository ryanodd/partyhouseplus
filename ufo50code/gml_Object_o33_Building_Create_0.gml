var w = instance_create(x, y, o33_WallUpLeft);

with (w)
    owner = other.id;

w = instance_create(x + 32, y, o33_WallUp);

with (w)
    owner = other.id;

w = instance_create(x + 64, y, o33_WallUpRight);

with (w)
    owner = other.id;

w = instance_create(x, y + 32, o33_WallLeft);

with (w)
    owner = other.id;

w = instance_create(x + 64, y + 32, o33_WallRight);

with (w)
    owner = other.id;

w = instance_create(x, y + 64, o33_WallDownLeft);

with (w)
    owner = other.id;

w = instance_create(x + 32, y + 64, o33_WallDown);

with (w)
    owner = other.id;

w = instance_create(x + 64, y + 64, o33_WallDownRight);

with (w)
    owner = other.id;

depth = 2000;
