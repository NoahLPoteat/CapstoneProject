### Potential design pitfalls
If the main unit can permanently die, and the companions can be revived why wouldn't I just turtle the main unit in the back as a buff/heal bot and make the companions take every fight.
counteraction ideas to this:
Main unit could have a unique skill tree to them that grants effects that seek to make them interact with combat more such as marks or auras

### Character Slots
During the character select screen the user is prompted with 5 character slots.
Each of these may have a unique character tied to them, and each one may be hardcore, mediumcore, or softcore (names WIP but good placeholder)
Each character also has a unique skill tree for the main-unit only companions will not have access to.

Hardcore:
True permadeath
If your main unit dies you lose the run
if a non essential companion dies they are gone for good
if an essential companion dies in combat they will survive but gain a wound
After a second death this becomes a mortal wound (which grants a permanent debuff)
And finally after a third death they will still be alive in lore but are no longer capable of fighting in your part

Hardcore also has a 1.0X meta progression point multiplier by default

Mediumcore:
Kinda Permadeath
You are given 3 lives and if your main unit dies / you party wipe you will lose one of those lives. Upon reaching zero you lose the run.
If you die while having lives remaining you will respawn (along with any companions who were in the fight with you) at your last rest location.
Along with this there is no companion permadeath similar to softcore

Once you reach your final life your character gains a cosmetic buff / aura to signify their imminent death

Medium core has a 0.75X meta progression point multiplier by default


Softcore:
No Permadeath
If your main unit dies and you may respawn back at your last save point
If a non essential companion dies they are out of the fight until it is over or you lose but they stay in your party
If an essential companion dies they follow a similar pattern where they are downed for the fight

Softcore has a 0.0X meta progression point multiplier,

### Death
At base the game is meant to perma-death
I understand from a design perspective a LOT of people do not like permadeath, and while I want to make a piece of art I will love and hope others come to it I also want to allow people who may not to be able to enjoy the game as well.
To counteract this the game is permadeath by default, but upon character creation you may choose to opt out of the permadeath aspect of the game (see above)

### Meta Progression
Death should feel meaningful, you will lose the progress on your character but you shouldn't feel like you had wasted your time in doing so. The meta progression will follow more of a system of easing (or hardening) your time in the game while not making the user too powerful. This would include more starting weapons, allowing the user to skip the quests for classes they've already obtained, new starting locations.
Along with this users can opt in to make their runs harder to gain a modifier for extra meta progression points.

All character slot types have access to feature based meta progression

Hard and Medium core slots will also have access to slot specific horizontal upgrade. Which will unlock variance and new options at different levels of the main-unit specific skill tree (not direct upgrade just new options)
#### Earning
Meta progression points are earned when a character dies, the amount is determined through their exploits in their life. Exact numbers are undecided, but points can be earned through maxing out a classes level, reaching milestones 



### Stats

There are 9 total stats
with 6 pertaining to character growth and 3 pertaining to weapons

The character are split into two categories, Body and Mind
Body : Strength     | Stamina   | Dexterity
Mind : Intelligence | Composure | Charisma

Str and Int are the Power Stats
Stam and Comp are the resistance / resilience stats
Dex and Cha are finesse stats

Weapon stats are split into Light Medium and Heavy

Classes and their abilities will typically scale off the character stats (occasionally an ability can scale off weapon stats)

While weapons and their respective abilities will scale with your weapon stats


Stat points are granted upon character level up. Current plan is for max character level to be 20 with 10 points per level leading to about 200 total SP
this would allow for 3 maxed stats and some change, or 2 with lots of change.
These numbers are prone to change while looking at balancing and playtesting however.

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

Classes will have specified armor and weapon types

Each class will start at level 0, only granting you its innate skills. Classes that are much lower level than your current character level will also be granted bonus catch up xp (to help prevent grinding)

Each character has two class slots. 
An active class - Determines which weapon, and armor types they may have and the character gains all the innate skills, and their chosen skills from this class 

and a sub-class - The character may gain the innate skills and chosen skills from this class

At most these may only add up to being 4 tier points of classes (so you couldnt have a tier 3 and tier 2 class together as that would be 5)

The subclass tier also may not exceed your main classes tier

To promote build diversity and to make the early classes still useful later on, characters are able to multiclass (to a degree). Along with this units can change their chosen classes to any they have unlocked from save points.

The goal with this is to ultimately allow players to mix and match the various classes to create unique builds that cover different niches.

#### Class Ideas

Here is a list of ideas for a Tier 1 class for each stat

Str - Generic fighter / warrior archetype
Stam - Pugilist / Monk archetype
Dex - Street rat / rogue archetype
Int - Scholar
Comp - Herbalist
Cha - Jester 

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