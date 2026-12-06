function scrTimeBreakdown(arg0)
{
    var milsTemp = round(arg0);
    var secsTemp = floor(milsTemp / 1000);
    var minsTemp = floor(secsTemp / 60);
    var hoursTemp = floor(minsTemp / 60);
    milsTemp -= (secsTemp * 1000);
    secsTemp -= (minsTemp * 60);
    minsTemp -= (hoursTemp * 60);
    time[0] = hoursTemp;
    time[1] = minsTemp;
    time[2] = secsTemp;
    time[3] = milsTemp;
    return time;
}
