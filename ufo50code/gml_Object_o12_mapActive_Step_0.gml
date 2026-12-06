if (!instance_exists(o12__Game))
    exit;

if (instance_exists(oTextBox))
    exit;

if (!activate)
    exit;

with (o12__Game)
    scrSfx(soundInteractVendor, 50);

activate = false;

if (o12__Game.area == 11 || o12__Game.area == 21 || o12__Game.area == 31 || o12__Game.area == 41 || o12__Game.area == 51 || o12__Game.area == 61 || o12__Game.area == 81 || o12__Game.area == 91)
{
    scrDrawTextBoxSplit(scrString("store_general"));
    o12__Game.state = 3;
    o12__Game.substate = 0;
    o12__Game.skipFrame = true;
}
else if (o12__Game.area == 26 || o12__Game.area == 36 || o12__Game.area == 86 || o12__Game.area == 94)
{
    scrDrawTextBoxSplit(scrString("store_gun"));
    o12__Game.state = 3;
    o12__Game.substate = 0;
    o12__Game.skipFrame = true;
}
else if (o12__Game.area == 27 || o12__Game.area == 87)
{
    scrDrawTextBoxSplit(scrString("store_bank"));
    o12__Game.state = 4;
    o12__Game.substate = 0;
    o12__Game.skipFrame = true;
}
else if (o12__Game.area == 29 || o12__Game.area == 37 || o12__Game.area == 46 || o12__Game.area == 89)
{
    scrDrawTextBoxSplit(scrString("store_train"));
    o12__Game.state = o12__Game.GAMESTATE_TRAIN;
    o12__Game.substate = 1;
    o12__Game.skipFrame = true;
}
else
{
    scrDrawTextBox(scrString("interact_default"), "", "");
}

with (oTextBox)
    height = 48;
