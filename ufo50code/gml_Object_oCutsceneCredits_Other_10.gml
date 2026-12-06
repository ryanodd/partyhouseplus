with (instance_create_depth(0, 0, -1000, oDCut))
{
    depth = -1000;
    style = other.style;
    fontType = other.fontType;
    fontHeight = other.fontHeight;
    scrollLines = other.scrollLines;
    yShift = other.yShift;
    xShift = other.xShift;
    strScroll = array_create(scrollLines);
    array_copy(strScroll, 0, other.strScroll, 0, scrollLines);
}

with (oCutsceneControl)
    skipfull = other.skipfull;

instance_destroy();
