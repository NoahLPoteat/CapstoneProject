Toy with a potential central tick or simulation system so in combat the world can be simulated around you at the rate of combat. Allowing enemies to move about while youre in a battle but theyre not
This would slow the rate so after every cycle of combat the world around you simulates for one turn worth of time

### Potential design pitfalls
If the main unit can permanently die, and the companions can be revived why wouldn't I just turtle the main unit in the back as a buff/heal and make the companions take every fight.
Current counteraction to this is two things:
ONE - You main unit will have a unique skill tree tied to them 


### Death
At base the game is meant to perma-death
I understand from a design perspective a LOT of people do not like permadeath, and while I want to make a piece of art I will love and hope others come to it I also want to allow people who may not to be able to enjoy the game as well.
To counteract this the game is permadeath by default, although in character creation you may choose to permanently scar your character gaining a 'brand' which is a present power system in the game. This will allow you to circumvent the process of death (although you may choose to wipe the character on death if desired) with some cons to gameplay. One is that you lose out on one of your brand slots, base characters are only allowed up to 2 which would mean you only gain one.
Currently others are undecided, as things such as damage or loot drop penalties really need to be tested before being set.

This said the permadeath is tied solely to the main unit (your character). And all companions can be brought back. This comes with some obvious design flaws that will be discussed above

### Meta Progression
Death should feel meaningful, you will lose the progress on your character but you shouldn't feel like you had wasted your time in doing so. The meta progression will follow more of a system of easing (or hardening) your time in the game while not making the user too powerful. This would include more starting weapons, upgrades that allow equipment to be passed down, increased XP gain in future runs, allowing the user to skip the quests for classes they've already obtained, new starting locations.
Along with this users can opt in to make their runs harder to gain a modifier for extra meta progression points.


### Classes
Class structure follows a similar beat to FFT with a twist similar to Crystal Project
You gain access to classes through doing specific quests or actions around the world when you meet their requirements.
Classes start out at level 0, usually coming with some built in passives or actives.
As you level the classes you gain points that can be used to fill out a small skill tree specific to the class. Max level for each class is currently undecided but I imagine a number around 10 would be good.
These are designed with the user not being able to unlock all the nodes in mind
Each class has a tier, 1 2 or 3
Tier 1 - Easiest to obtain, usually requiring a short simple quest with each major city having the start point for 2 or 3 of the tier 1 classes.
Tier 2 - A bit more elaborate, requiring a quest chain or active exploration to obtain. In reward however these come with extra innate active abilities and passives
Tier 3 - The most elaborate to obtain, requiring either long quest chains or esoteric multi-step puzzle/riddles to figure out. In return these classes usually have many innate abilities while also having stronger subtrees

To promote build diversity and to make the early classes still useful later on, characters are limited to 4 Tier Points in their build and can change around their active classes by interacting with certain NPCs
4 Tier points would allow for combinations such as
A tier 3 class with a tier 1 secondary
two tier 2 classes
one tier 2 with two tier 1 classes
or even four tier 1 classes

This number is prone to change if play testing proves this is too unruly. 

#### Class Ideas

 
### Free Roam -> Battle Grid Solver
Define a combat radius at progenation point
Rune a downward facing raycast loop in a sphere of that radius
Clamp all those rays to fit a grid, where each tile has a height and an A* 3d generated for it (tiles need to be on the ground)
Also check if the tile has anything its colliding with (such as a tree or something of the sort) and although not important at first if there is something in the way, ensure that thing blocking cant be a tile itself

^^ UPDATE

Instead of a sphere, we use a circle or another shape planar to the x y axis and send it upward

When the ray goes down, we document all terrain, form the grid with clamp and run it all into an A* 3D
We then go from progenation point and clean up the A* 3D and get rid of all the points that cant be reached in the battle

This should allow us to use a non tile based terrain with a tile based combat system.
Now I just have to see if it looks good