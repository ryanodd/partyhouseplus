exit;
endingType = 3;
nextRoom = ROOM_STATS;
n = nextRoom;
row = floor(nextRoom / 6);
col = nextRoom % 6;
nextRoom = n;
set_view(384 * col, 224 * row);
currRoom = nextRoom;
state = STATE_ENDING_STATS;
miscCount = 120;

with (o39__Cursor)
    instance_destroy();
