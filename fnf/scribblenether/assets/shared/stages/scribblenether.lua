
--How makeLuaSprite works:
--makeLuaSprite(<SPRITE VARIABLE>, <SPRITE IMAGE FILE NAME>, <X>, <Y>);
--"Sprite Variable" is how you refer to the sprite you just spawned in other methods like "setScrollFactor" and "scaleObject" for example

--so for example, i made the sprites "stagelight_left" and "stagelight_right", i can use "scaleObject('stagelight_left', 1.1, 1.1)"
--to adjust the scale of specifically the one stage light on left instead of both of them

function onCreate()
	-- background shit
	makeLuaSprite('firebg', 'firebg', -500, -500);
	setScrollFactor('firebg', 0.3, 0.3);
	
	makeLuaSprite('grass', 'grass', -500, -250);
	setScrollFactor('grass', 0.9, 0.9);
	scaleObject('grass', 0.9, 0.9);
	
	makeLuaSprite('barn', 'barn', -500, -150);
	setScrollFactor('barn', 0.7, 0.7);
	scaleObject('barn', 0.8, 0.8);
	
	makeLuaSprite('hills', 'hills', -500, -150);
	setScrollFactor('hills', 0.45, 0.45);
	scaleObject('hills', 0.9, 0.9);

	addLuaSprite('firebg', false);
	addLuaSprite('hills', false);
    addLuaSprite('barn', false);
	addLuaSprite('grass', false);
end