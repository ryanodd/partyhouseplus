var prevSeg = instance_create(x, y, o10_eWormBody);
prevSeg.target = id;
tail = prevSeg;

for (var i = 0; i < 3; i++)
{
    var obj = instance_create(x, y, o10_eWormBody);
    obj.target = prevSeg;
    prevSeg.tail = obj;
    obj.depth = 202 + i;
    prevSeg = obj;
}
