"""Rows of hook_extra.inc: page path in menu-layout, then (label, kind, variable or button id, min, max, step)."""
T, B, N = 'on/off', 'button', 'number'
PAGES = [
 ('Self Menu/Health & body', [('Health (%)',N,'g_xHealth',1,100,1),('Set health',B,1),('Suicide',B,2),('Infinite breath',T,'g_xBreath')]),
 ('Self Menu/Movement', [('Super run (hold X)',T,'g_xRun'),('Super jump',T,'g_xJump'),('Air jump (Square in the air)',T,'g_xAirJump'),('Freeze position',T,'g_xFreeze'),('Sky drop',B,3)]),
 ('Self Menu/Abilities', [("Can't be pulled out of vehicles",T,'g_xNoPull'),('Drunk',T,'g_xDrunk'),('Explode myself (deadly)',B,4)]),
 ('Self Menu/Stealth & invisibility', [('See-through',T,'g_xSeeThrough'),('How solid (%)',N,'g_xAlpha',0,90,10)]),
 ('Vehicle Menu/Vehicle Controls', [('Door (0 = all)',N,'g_xDoor',0,6,1),('Open doors',B,5),('Shut doors',B,6),('Lock doors',T,'g_xLock'),('Break all windows',B,7),
   ('Left indicator',T,'g_xIndLeft'),('Right indicator',T,'g_xIndRight'),('High beams always',T,'g_xBeam'),('Keep engine on',T,'g_xEngine'),('Mute siren',T,'g_xMute'),
   ('Handbrake on',T,'g_xBrake'),('Burnout',T,'g_xBurnout'),('Landing gear up or down',B,8),('Detach trailer',B,9)]),
 ('Vehicle Menu/Driving', [('Boost strength (km/h)',N,'g_xBoostKmh',50,500,25),('Boost now',B,10),('R2 boost to (km/h, 0 = off)',N,'g_xR2Kmh',0,600,25),
   ('Speed limit (km/h, 0 = off)',N,'g_xLimitKmh',0,300,10),('Instant stop (L2+X)',T,'g_xStop'),('Vehicle jump (L3)',T,'g_xCarJump')]),
 ('Vehicle Menu/Protection', [('No visual damage',T,'g_xNoDents'),('Auto flip',T,'g_xFlip'),('No contact (pass through cars)',T,'g_xGhost')]),
 ('Vehicle Menu/Extras', [('Freeze vehicle',T,'g_xCarFreeze'),('Blow up my vehicle',B,11)]),
 ('Teleport Menu/Movement & height', [('Forward distance (m)',N,'g_xAhead',1,200,1),('Teleport forward',B,12),('Up distance (m)',N,'g_xUp',1,500,5),('Teleport up',B,13),('Teleport to space (4 km)',B,14),('Launch vehicle up',B,15)]),
 ('Weapon Menu/Bullets', [('Explosive bullets',T,'g_xBoom'),('Explosion size',N,'g_xBoomSize',1,8,1),('One shot kill',T,'g_xOneShot'),('Force bullets',T,'g_xForce'),('Teleport gun',T,'g_xTpGun'),('Lightning gun',T,'g_xZap')]),
 ('World Menu/Traffic and People', [('Traffic density (%)',N,'g_xCars',0,100,10),('People density (%)',N,'g_xPeople',0,100,10),('Freeze traffic',T,'g_xStill'),('Push cars away',T,'g_xPush'),
   ('Crazy traffic',T,'g_xCrazy'),('EMP mode',T,'g_xEmp'),("People around can't be hurt",T,'g_xSafe')]),
 ('World Menu/Chaos', [('Launch everything into the sky',B,16),('Blow up nearby cars',B,17),('Massacre',B,18),('Jump-around',T,'g_xHop'),('Lightning strike (aim)',B,19),('Lightning storm',T,'g_xStorm')]),
 ('World Menu/Sky & Physics', [('No gravity (nearby)',T,'g_xNoGrav')]),
]
DEFAULTS = {'g_xHealth':100,'g_xAlpha':40,'g_xDoor':0,'g_xBoostKmh':200,'g_xAhead':5,'g_xUp':50,'g_xBoomSize':2,'g_xCars':100,'g_xPeople':100}
