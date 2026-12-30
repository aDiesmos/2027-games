local t = 0
local s = 0
--Default Values
local dxx = 1500
local dyy = 1300
local dxx2 = 2200
local dyy2 = 1300
--Current Cam Values, you can change these
local xx = 1500
local yy = 1300
local xx2 = 2100
local yy2 = 1300
local ofs = 30
local followchars = true
local cantdie = false
local vido = true
function onCreate()

	addCharacterToList('shadowbf', 'dad')
	addCharacterToList('joker-playable', 'boyfriend')

	makeLuaSprite('back', 'bg/jokerbgback', -140, 50)
	addLuaSprite('back', false)
	setScrollFactor('back', 1, 1)
	scaleObject('back', 2.5, 2.5)

	makeLuaSprite('train', 'bg/trainjoker', 4000, 800)
	addLuaSprite('train', false)
	setScrollFactor('train', 1, 1)
	scaleObject('train', 2.5, 2.5)

	makeLuaSprite('floor', 'bg/jokerbgground', -140, 50)
	addLuaSprite('floor', false)
	setScrollFactor('floor', 1, 1)
	scaleObject('floor', 2.5, 2.5)

	makeLuaSprite('overlay', 'bg/jokerbgover', -140, 50)
	setProperty('overlay.alpha', 0.3)
	addLuaSprite('overlay', true)
	setScrollFactor('overlay', 1, 1)
	scaleObject('overlay', 2.5, 2.5)
	
	makeAnimatedLuaSprite('swipe', 'bg/gY', 2700, 1250)
    addAnimationByPrefix('swipe', 'idle', 'gay0', 1, true)
	addAnimationByPrefix('swipe', 'yoink', 'gay', 24, true)
    objectPlayAnimation('swipe', 'idle', false)
	scaleObject('swipe', 2.0, 2.0)
	addLuaSprite('swipe', true)
	setProperty('swipe.alpha', 0)
	
	makeAnimatedLuaSprite('bfhurt', 'bg/hurtbf', 1750, 1300)
    addAnimationByPrefix('bfhurt', 'idle', 'huurt', 24, true)
    objectPlayAnimation('bfhurt', 'idle', false)
	scaleObject('bfhurt', 0.8, 0.8)
	addLuaSprite('bfhurt', false)
	setProperty('bfhurt.alpha', 0)
	
	doTweenAlpha('breathein', 'overlay', 1, 2, 'linear')
	
	makeLuaSprite('white', nil, 0, 0)
	makeGraphic('white', screenWidth, screenHeight, 'FFFFFF')
	setObjectCamera('white', 'other')
	setProperty('white.alpha', 0)
	addLuaSprite('white', true)
	
	makeLuaSprite('black', nil, 0, 0)
	makeGraphic('black', screenWidth, screenHeight, '000000')
	setObjectCamera('black', 'other')
	setProperty('black.alpha', 0)
	addLuaSprite('black', true)
	
	makeLuaSprite('pass', 'bg/batonpass', -400, 200)
	setObjectCamera('pass', 'other')
	setProperty('pass.alpha', 1)
	addLuaSprite('pass', true)
end

function onEvent(name, value1, value2)
	if name == "shithimself" then
		triggerEvent('Play Animation','miss','dad')
		triggerEvent('Alt Idle Animation','dad','-alt')
	end
	if name == "camswap" then
		xx = dxx2
		xx2 = dxx
		doTweenAlpha('lool', 'camHUD', 0, 0.5, 'circIn')
	end
	if name == "shloop" then
		setProperty('swipe.alpha', 1)
		objectPlayAnimation('swipe', 'yoink', false)
		doTweenX('shwoop', 'swipe', 2200, 0.1, 'linear')
	end
	
	if name == "swap" then
		doTweenAlpha('lool', 'camHUD', 1, 0.3, 'circIn')	
		setProperty("bfIcon.alpha", 0)
		setProperty("SHADbfIcon.alpha", 1)
		doTweenX('batonpass', 'pass', 0, 1, 'elasticOut')
		playSound('ambushsfx')
		runTimer('yeahgoaway', 2.5)
		if not middlescroll then
			noteTweenX('bfTween1', 4, 90, 0.5, 'linear')
			noteTweenX('bfTween2', 5, 205, 0.5, 'linear')
			noteTweenX('bfTween3', 6, 315, 0.5, 'linear')
			noteTweenX('bfTween4', 7, 425, 0.5, 'linear')
			noteTweenX('dadTween1', 0, 730, 0.5, 'linear')
			noteTweenX('dadTween2', 1, 845, 0.5, 'linear')
			noteTweenX('dadTween3', 2, 955, 0.5, 'linear')
			noteTweenX('dadTween4', 3, 1065, 0.5, 'linear')
		end
	end
	
	if name == "vidja" then --idk if this would work (it does)
		local videoPath = callMethodFromClass('backend.Paths', 'video', {value1})
createInstance('intro', 'backend.VideoSpriteManager', {x, y})
addInstance('intro', false)
callMethod('intro.startVideo', {videoPath})
setObjectCamera('intro','camOther')


		cantdie = true
		vido = true
		runTimer('dodavid',6)
        
	end
	
	if name == "zoomers" then
		zoomamt = tonumber(value1)
		setProperty("defaultCamZoom", zoomamt)
	end
	
	
end

function onBeatHit()
	--train shit
		if (curBeat >= 20) then
			if ((curBeat + 50 - 20 ) % 50 == 0) then
			   playSound('train_passes', 1)
			   runTimer('doTweenX1', 4);
		    end
		end
end
function onEndSong()

if vido then
return Function_Stop;
else
return Function_Continue;
end

end
function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'doTweenX1' then
		doTweenX('trainpass1', 'train', -10000, 12, 'elasticOut')
		--characterPlayAnim('gf', 'hairBlow', true)
		triggerEvent('Screen Shake','0.3, 0.01','0.01, 0.00')
		runTimer('doTweenX2', 1);
		playSound('train_passes',0.8)
		--runTimer('gfblow1', 0.01)
	end

	if tag == 'doTweenX2' then
		cancelTween('trainpass1')
		--cancelTimer('gfblow1')
		--characterPlayAnim('gf', 'hairFall', true)
		doTweenX('trainpass2', 'train', 10000, 0.001)
	end

	if tag == 'gfblow1' then
		characterPlayAnim('gf', 'hairBlow', false)
		triggerEvent('Screen Shake','0.3, 0.01','0.01, 0.00')
		runTimer('gfblow1', 0.01)
	end
	
	if tag == 'yeahgoaway' then
		doTweenX('noaway', 'pass', -400, 1, 'elasticOut')
	end
	if tag == 'dodavid' then
		vido = false
		endSong()
	end
end

function onTweenCompleted(tag) --the overlay thing breathes woahh
    if tag == 'breathein' then
		doTweenAlpha('breatheout', 'overlay', 0.3, 2, 'linear')
	end
	
	if tag == 'shwoop' then
		doTweenAlpha('flashy', 'white', 1, 0.1, 'linear')
		removeLuaSprite('swipe', true)
		triggerEvent('Change Character', 'dad', 'shadowbf')
		triggerEvent('Change Character', 'bf', 'joker-playable')
		setProperty('bfhurt.alpha', 1)
		setProperty('boyfriend.x', 1000)
		setProperty('dad.x', 2070)
	end
	
	if tag == 'flashy' then
		doTweenAlpha('flashend', 'white', 0, 0.3, 'linear')
	end
	
	if tag == 'breatheout' then
		doTweenAlpha('breathein', 'overlay', 1, 2, 'linear')
	end
end

function onUpdate(elapsed)
	if cantdie then
		setProperty('health', 1) --IDK WHY
	end
	--Follow Cam Stuff LMAO
     if followchars == true then
        if mustHitSection == false then
            if getProperty('dad.animation.curAnim.name') == 'singLEFT' then
                triggerEvent('Camera Follow Pos',xx-ofs,yy)
            end
            if getProperty('dad.animation.curAnim.name') == 'singRIGHT' then
                triggerEvent('Camera Follow Pos',xx+ofs,yy)
            end
            if getProperty('dad.animation.curAnim.name') == 'singUP' then
                triggerEvent('Camera Follow Pos',xx,yy-ofs)
            end
            if getProperty('dad.animation.curAnim.name') == 'singDOWN' then
                triggerEvent('Camera Follow Pos',xx,yy+ofs)
            end
            if getProperty('dad.animation.curAnim.name') == 'idle' then
                triggerEvent('Camera Follow Pos',xx,yy)
            end
        else
            if getProperty('boyfriend.animation.curAnim.name') == 'singLEFT' then
                triggerEvent('Camera Follow Pos',xx2-ofs,yy2)
            end
            if getProperty('boyfriend.animation.curAnim.name') == 'singRIGHT' then
                triggerEvent('Camera Follow Pos',xx2+ofs,yy2)
            end
            if getProperty('boyfriend.animation.curAnim.name') == 'singUP' then
                triggerEvent('Camera Follow Pos',xx2,yy2-ofs)
            end
            if getProperty('boyfriend.animation.curAnim.name') == 'singDOWN' then
                triggerEvent('Camera Follow Pos',xx2,yy2+ofs)
            end
            if getProperty('boyfriend.animation.curAnim.name') == 'idle' then
                triggerEvent('Camera Follow Pos',xx2,yy2)
            end
        end
	else
        triggerEvent('Camera Follow Pos','','')
	end
end