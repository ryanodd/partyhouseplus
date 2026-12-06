event_inherited();
PLATFORM_GRACE_PIXELS = 1;
ADDITIONAL_HEIGHT = 12;
gravityOn = false;
mode = STOP;
shiftX = 0;
shiftY = 6;
struggle = 8;
carryHeight = scr41_ObjectGetCarryHeight(id);
addHeight = ADDITIONAL_HEIGHT;
wallGrabber = true;
struggle = 0;
commandLevel = 2;
hp = 2;
damage = 2;
isMicro = true;
shootTimer = 0;

if (collision_rectangle(bbox_left - 1, bbox_top + 4, bbox_left, (bbox_bottom + ADDITIONAL_HEIGHT) - 4, oJPlat___Wall, false, true))
{
    gripWall = true;
    faceDirection = RIGHT;
    gravityOn = false;
}
else if (collision_rectangle(bbox_right, bbox_top + 4, bbox_right + 1, (bbox_bottom + ADDITIONAL_HEIGHT) - 4, oJPlat___Wall, false, true))
{
    gripWall = true;
    faceDirection = LEFT;
    gravityOn = false;
}
else
{
    gripWall = false;
    faceDirection = scrChoose(RIGHT, LEFT);
}
