dropped = -1;
orbit_x = x;
orbit_y = y;
orbit_angle = 0;
orbit_dist = 0;
canMove = false;
xVel = 0;
yVel = 0;
itemID = -1;
collected = 0;
collectedNum = 0;
roomId = 0;

if (room == rm10_SubHunt2)
    roomId = 1;

if (room == rm10_SubHunt3)
    roomId = 2;

set_depth = function()
{
    if (!place_meeting(x, y, obj_floor))
        depth = 500;
    else
        depth = 1500;
};
