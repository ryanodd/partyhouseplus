var waldorf;

if (!verify(o21_Waldorf))
    exit;
else
    waldorf = o21_Waldorf.id;

if (waldorf.state == waldorf.LISTENING || waldorf.state == waldorf.READING || waldorf.state == waldorf.SHOPPING)
    exit;

if (speed == 0)
{
    degreePos += 1.5;
    
    if (degreePos > 359)
        degreePos = 0;
    
    y = startY + (5 * dsin(degreePos));
}
