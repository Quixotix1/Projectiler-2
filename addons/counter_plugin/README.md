# A Counter Plugin for Godot
Essentially a test plugin designed for learning purposes. The "Counter" class is a simple ticking class built for decoupling objects that need to be counted. It stores an integer, that integer can be set when it equals zero, overridden otherwise, and ticked when it does not equal zero. Ticking returns whether the counter can still be ticked (i.e. if the counter ticked and is not equal to zero after the tick is completed). This is used in the game Projectiler 2 for wave spawning logic.

The template for this plugin is taken from https://github.com/nikoladevelops/godot-plus-plus to skip the setup and engage with the actual plugin creation for practice purposes.
