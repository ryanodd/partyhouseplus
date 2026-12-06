if (instance_exists(oTextBox))
    exit;

if (!activate)
    exit;

with (o12__Game)
    scrSfx(soundInteractVendor, 50);

activate = false;
scrDrawTextBoxSplit(scrString("treats_01"));

with (oTextBox)
    height = 48;

o12__Game.state = 3;
o12__Game.substate = 0;
o12__Game.skipFrame = true;
