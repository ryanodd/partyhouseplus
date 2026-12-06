event_inherited();
startHeight = y;
bottomHeight = y;

while (instance_position(x + ((bboxRight() - bbox_left) / 2), bottomHeight + 12, o29_ElevatorRail))
    bottomHeight += 16;

targetHeight = startHeight;
maxWeight = (bottomHeight - startHeight) / 16;
weight = 0;
passengerNum = 0;
passengerList = ds_list_create();
depth = 180;
