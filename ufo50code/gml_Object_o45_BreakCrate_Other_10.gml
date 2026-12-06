with (o45__Game)
    scrSfx(soundCrateCrush, 60, false, false);

var obj = instance_create(x + 20, y + 8, o45_BreakCratePiece);
obj.hspeed = -4;

if (brick)
    obj.sprite_index = s45_BreakWallPiece;

obj = instance_create(x + 20, y + 8, o45_BreakCratePiece);
obj.hspeed = -2;

if (brick)
    obj.sprite_index = s45_BreakWallPiece;

obj = instance_create(x + 20, y + 8, o45_BreakCratePiece);
obj.hspeed = 2;

if (brick)
    obj.sprite_index = s45_BreakWallPiece;

obj = instance_create(x + 20, y + 8, o45_BreakCratePiece);
obj.hspeed = 4;

if (brick)
    obj.sprite_index = s45_BreakWallPiece;

if (item)
    instance_create(x + 20, y + 16, o45_HealthOct);

instance_create(x + 20, y + 16, oFX_Pow);

with (instance_place(x, y - 16, o45_BreakCrate))
    alarm[0] = 5;

instance_destroy();
