---
date: 2023-12-22
modified: 2023-12-22
description: A Creative Coder reaction-game prototype using gestures, LEDs and a random timer.
tags:
- Tech
- Hardware
---

# Creative Coder

## Fitness app

The idea is a reaction game while holding a plank: respond when the light starts flashing, then wait for another randomly timed signal. The inspiration comes from <https://blazepod.eu/collections>.

The prototype below responds to the Creative Coder's **SHAKE, POW and WHEEL gestures**, not to a button press. A detected gesture restarts a random timer between 10 and 45 seconds. While the timer is running, it shows LED patterns; when the timer is not running, it blinks red. This is a prototype of the idea, not a complete button-based reaction-time measurement.

GUI

![creative-coder](_creative-coder.webp)

Generated code excerpt

The code uses the environment-provided `mover` API and gesture constants. It belongs inside that environment's generated program; it is neither a shell script nor a standalone C++ file. Its five-second `wait` and explicit timer adjustment mean you should verify actual timing and gesture responsiveness on the device, rather than treating the random timer bounds as a measured reaction interval.

``` cpp
gesture activeGestures[3] = { SHAKE, POW, WHEEL };
mover.setActiveGestures(3, activeGestures);


while (mover.hasNotDetectedNewGesture()) {

    mover.turnLedsOff();
    
    if (mover.timerIsRunning() == true) {
    
        unsigned char lights884753[8][3] = {
            { 64, 0, 0 }, { 64, 32, 0 }, { 64, 64, 0 }, 
            { 0, 64, 0 }, { 0, 64, 64 }, { 0, 0, 64 }, 
            { 32, 0, 64 }, { 64, 0, 64 } 
        };
        mover.show(lights884753);
        mover.spin(67, 8, FORWARD);
        
        unsigned char lights973637[8][3] = {
            { 0, 64, 0 }, { 0, 64, 0 }, { 0, 64, 0 }, 
            { 0, 64, 0 }, { 0, 64, 0 }, { 0, 64, 0 }, 
            { 0, 64, 0 }, { 0, 64, 0 } 
        };
        mover.show(lights973637);
        mover.wait(5000);
        mover.turnLedsOff();
        
        mover.decreaseTimer(1000);
    
    }
    
    if (mover.timerIsNotRunning() == true) {
    
        unsigned char blinkColor711496[3] = { 64, 0, 0 };
        mover.blink(blinkColor711496, 200);
    
    }

}

if (mover.hasDetectedGesture(SHAKE)) {

    mover.stopTimer();
    
    unsigned char lights951429[8][3] = {
        { 64, 64, 0 }, { 0, 64, 64 }, { 64, 0, 0 }, 
        { 0, 32, 64 }, { 64, 0, 64 }, { 0, 64, 0 }, 
        { 64, 32, 0 }, { 32, 0, 64 } 
    };
    mover.show(lights951429);
    mover.randomise(40);
    
    unsigned char lights281839[8][3] = {
        { 64, 64, 0 }, { 0, 64, 64 }, { 64, 0, 0 }, 
        { 0, 32, 64 }, { 64, 0, 64 }, { 0, 64, 0 }, 
        { 64, 32, 0 }, { 32, 0, 64 } 
    };
    mover.show(lights281839);
    mover.randomise(50);
    
    unsigned char lights189253[8][3] = {
        { 64, 64, 0 }, { 0, 64, 64 }, { 64, 0, 0 }, 
        { 0, 32, 64 }, { 64, 0, 64 }, { 0, 64, 0 }, 
        { 64, 32, 0 }, { 32, 0, 64 } 
    };
    mover.show(lights189253);
    mover.randomise(66.66666666666667);
    
    mover.startRandomTimer(10000, 45000);

}

if (mover.hasDetectedGesture(POW)) {

    mover.stopTimer();
    
    unsigned char lights299513[8][3] = {
        { 64, 64, 0 }, { 0, 64, 64 }, { 64, 0, 0 }, 
        { 0, 32, 64 }, { 64, 0, 64 }, { 0, 64, 0 }, 
        { 64, 32, 0 }, { 32, 0, 64 } 
    };
    mover.show(lights299513);
    mover.randomise(40);
    
    unsigned char lights212562[8][3] = {
        { 64, 64, 0 }, { 0, 64, 64 }, { 64, 0, 0 }, 
        { 0, 32, 64 }, { 64, 0, 64 }, { 0, 64, 0 }, 
        { 64, 32, 0 }, { 32, 0, 64 } 
    };
    mover.show(lights212562);
    mover.randomise(50);
    
    unsigned char lights607559[8][3] = {
        { 64, 64, 0 }, { 0, 64, 64 }, { 64, 0, 0 }, 
        { 0, 32, 64 }, { 64, 0, 64 }, { 0, 64, 0 }, 
        { 64, 32, 0 }, { 32, 0, 64 } 
    };
    mover.show(lights607559);
    mover.randomise(66.66666666666667);
    
    mover.startRandomTimer(10000, 45000);

}

if (mover.hasDetectedGesture(WHEEL)) {

    unsigned char lights298261[8][3] = {
        { 64, 64, 0 }, { 0, 64, 64 }, { 64, 0, 0 }, 
        { 0, 32, 64 }, { 64, 0, 64 }, { 0, 64, 0 }, 
        { 64, 32, 0 }, { 32, 0, 64 } 
    };
    mover.show(lights298261);
    mover.randomise(40);
    
    unsigned char lights890006[8][3] = {
        { 64, 64, 0 }, { 0, 64, 64 }, { 64, 0, 0 }, 
        { 0, 32, 64 }, { 64, 0, 64 }, { 0, 64, 0 }, 
        { 64, 32, 0 }, { 32, 0, 64 } 
    };
    mover.show(lights890006);
    mover.randomise(50);
    
    unsigned char lights388256[8][3] = {
        { 64, 64, 0 }, { 0, 64, 64 }, { 64, 0, 0 }, 
        { 0, 32, 64 }, { 64, 0, 64 }, { 0, 64, 0 }, 
        { 64, 32, 0 }, { 32, 0, 64 } 
    };
    mover.show(lights388256);
    mover.randomise(66.66666666666667);
    
    mover.stopTimer();
    
    mover.startRandomTimer(10000, 45000);
}
```
