if (disableMovement)
    exit;

event_inherited();
deltaY = -0.5;
drawUnderPlayer = false;
var rider = scr41_ObjectGetRider(id);

if (verify(rider) && verify(o41_Mini))
{
    if (rider == o41_Mini.id)
        drawUnderPlayer = true;
}

if (y < -32)
    instance_destroy();
