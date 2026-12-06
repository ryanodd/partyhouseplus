if (state != STATE_JOYCONFIG && (inputListenerTimer++ % 30) == 0 && scrGetJoyCount() != padCount)
{
    scrFixJoyDisconnect();
    player = 2;
    joySlot = global.joySlot[0];
}

if (player <= 1)
    scrGetInput(player);
else
    scrGetInputMerged();

if (global.crashToTerminal)
    state = STATE_TERMINAL;

scrRunStateMachine();
