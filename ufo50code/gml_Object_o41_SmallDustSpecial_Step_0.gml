event_inherited();
sparkleTimer++;

if (sparkleTimer >= 24)
{
    sparkleTimer = 0;
    scrFX(s41_Sparkle, 0.1, x + scrIRandomRange(0, 15), y + scrIRandomRange(0, 15));
}
