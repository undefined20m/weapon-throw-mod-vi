# Changelog

## 0.41.5

This is a compatibility update. Throwing, controls and settings work the same as in 0.41.4.

- Loads without errors on VISE 0.9.7, and passes our automated slide-throw tests with Slide and Shootdodge 0.36.70.
- **PlayStation controllers:** if yours does nothing in the mod, update VISE to 0.9.7. VISE 0.9.0 can miss controllers that VODKA passes to the game itself, such as the DualSense. In our test, VISE 0.9.7 detected a controller that 0.9.0 missed. We have not tested with a real DualSense, so please report whether yours works.

## 0.41.4

- **Choose your throw button in the VISE menu.** Open **F4 or Insert → Extensions & Custom Menus → Weapon Throw** and pick a button. Xbox and PlayStation labels appear together, and the current choice is marked **[selected]**. Hold **LT / L2** and press your button to throw.
- **Off (keyboard only)** turns off controller throwing and keeps your keyboard key.
- The same page has a switch that turns the mod on or off.
- Your choice stays in sync with the floating **Weapon Throw** window, which still has all the other settings.
- The press that picks a button in the menu does not throw your weapon.
- Existing bindings and settings carry over.

## 0.41.3

- Thrown weapons arc down toward the aim point. A throw at someone in a vehicle still travels straight through the window.
- Heavier weapons leave the hand more slowly and arc higher. With default settings a rifle leaves at about 20 m/s and a pistol at 32 m/s. Hit strength at the same distance stays the same.
- With **Football pass** or **Hard football pass** and automatic release, the hand swings back past the ear with the elbow bent. The fingers keep their grip until release, then the arm follows through across the body.
- To throw during a slide, hold aim and press **T** or your configured throw button. Slide 0.36.3 or newer coordinates the hand swing and release, including in Focus. With Slide 0.36.0 the usual standing throw still plays.

### Known issues

- Some picked-up guns, including the Klose K17, can leave the hand without a visible arm swing during a slide. With detailed Slide logging enabled, look for “throw arm not guided” in `vise.log`.

## 0.39.1

- Dents stay. Before, many of them disappeared right after the hit.
- A weapon that dents a car no longer bounces off something unseen next to it.

## 0.39.0

- Two people on one motorcycle: a hit that only hurt them before now knocks them off. Hit the one in front, and the one behind falls too.
- The same on quads and jet skis, and for people in the open on boats and truck beds.
- A pistol to the body of someone on a motorcycle shows: they are thrown to the side, and stay on.
- A weapon that bounces off a car window stays down. Before, it could jump back up to the window.
- Dents in cars show right at the hit.

## 0.38.0

- A gun you pick up is filled from your own ammo. Before, those rounds could be free.
- The moment after a pick-up in which the magazine can't run empty ends with the first shot, and can't stay on any more.

## 0.37.0

- A throw only hits what it really meets. It no longer stops in the air beside someone, or above someone who lies on the ground: it flies on.
- The weapon is at the body when it hits, not up to a meter in front of it.

## 0.36.0

- After a hit the weapon drops at once. Before, it stood still in the air for a moment.
- A pistol to the body shows: people reel back, forward or to the side, depending on where it came from. They stay on their feet.

## 0.35.0

- A throw at a car window goes through it and hits the person inside. They flinch, get hurt or pass out in their seat, and an unconscious driver's car rolls to a stop.
- A weapon no longer stops in mid-air, or falls through the ground.
- People fall the moment they are hit, and are pushed back less.
- If another mod shows a different camera, throws still go to the middle of the picture.

## 0.34.0

- The throw key, the controller button and the pick-up key are chosen by pressing them, also while the game is paused.

## 0.33.0

First release.
