
function onCreate()

--las weas del escenario
makeLuaSprite('bg', 'bg/velvetground', 370 , 420);
    addLuaSprite('bg', false);
scaleObject('bg', 1.25 , 1.25);




makeLuaSprite('siren', 'bg/velvetsiren', 370 , 420);
    addLuaSprite('siren', false);
scaleObject('siren', 1.25 , 1.25);




makeLuaSprite('table', 'bg/velvettable', 370 , 420);
    addLuaSprite('table', false);
scaleObject('table', 1.25 , 1.25);






makeLuaSprite('dimblack', '', 0, 0);
	
	setProperty('dimblack.scale.x',1.25)
	setProperty('dimblack.scale.y', 1.25)
	setProperty('dimblack.alpha', 0)
	addLuaSprite('dimblack', false);
makeGraphic('dimblack', 3000, 200, '000000')



makeLuaSprite('overlay1', 'bg/velvetmultiply', 370 , 420);
    addLuaSprite('overlay1', true);
scaleObject('overlay1', 1.25 , 1.25);
setProperty('overlay1.alpha', 0.5)

makeLuaSprite('overlay2', 'bg/velvetscreen', 370 , 420);
    addLuaSprite('overlay2', true);
scaleObject('overlay2', 1.25 , 1.25);
setProperty('overlay2.alpha', 0.5)

makeLuaSprite('dap', 'dapmeup', 0 , 0);
    addLuaSprite('dap', true);
setProperty('dap.antialiasing', true)
setProperty('dap.alpha', 0.001)

setObjectCamera('dap', 'hud');



makeLuaSprite('black', '', 0, 0);
	setObjectCamera('black', 'hud');
	setProperty('black.scale.x',2)
	setProperty('black.scale.y',2)
	setProperty('black.alpha', 0)
	addLuaSprite('black', true);
makeGraphic('black', 1280, 720, '000000')



makeLuaSprite('white', '', 0, 0);
	setObjectCamera('white', 'hud');
	setProperty('white.scale.x',2)
	setProperty('white.scale.y',2)
	setProperty('white.alpha', 0)
	addLuaSprite('white', true);
makeGraphic('white', 1280, 720, 'ffffff')


makeLuaSprite('fog_back', 'bg/fog_behind', 370 , 420);
    addLuaSprite('fog_back', true);
scaleObject('fog_back', 1.25 , 1.25);
setProperty('fog_back.alpha', 0.001)



makeLuaSprite('fog_opp', 'bg/fog_opp', 370 , 420);
    addLuaSprite('fog_opp', true);
scaleObject('fog_opp', 1.25 , 1.25);
setProperty('fog_opp.alpha', 0.001)



makeLuaSprite('fog_joka', 'bg/fog_joka', 370 , 420);
    addLuaSprite('fog_joka', true);
scaleObject('fog_joka', 1.25 , 1.25);
setProperty('fog_joka.alpha', 0.001)


--SPRTE DE FULL MOON???


makeLuaSprite('makoto', 'bg/lock-in_makoto', 0 , 0);
    addLuaSprite('makoto', true);
setObjectCamera('makoto', 'camOTHER')
setProperty('makoto.alpha', 0.001)



makeLuaSprite('joker', 'bg/lock-in_joker', 0 , 0);
    addLuaSprite('joker', true);
setObjectCamera('joker', 'camOTHER')
setProperty('joker.alpha', 0.001)



addCharacterToList('pov_joker', 'bf')
addCharacterToList('pov_yu', 'dad')
end

function onEvent(name, value1, value2)
	if name == "shithimself" then
		doTweenAlpha('blackblackblackblack', 'black', value1, value2, 'circIn')	
	end
	
	if name == "Philly Glow" then
		doTweenAlpha('whitewhitewhite', 'white', 1, 0.2, 'circIn')

runTimer('trainCome', 0.2)
end


	
	if name == "foggies" then
		doTweenAlpha('fog_fog_oppback', 'fog_back', value1, value2, 'circIn')	
		
		doTweenAlpha('fog_oppfog_opp', 'fog_opp', value1, value2, 'circIn')	
		doTweenAlpha('lollllmmmmm', 'overlay1', 1, value2, 'circIn')
		
		doTweenAlpha('fog_jokafog_joka', 'fog_joka', value1, value2, 'circIn')	
	end
	if name == "throwhands" then
	
	triggerEvent('Change Character', 'dad', 'pov_yu');
	
	triggerEvent('Change Character', 'bf', 'pov_joker');
	end
	

	
	if name == "camswap" then
		xx = dxx2
		xx2 = dxx
		doTweenAlpha('lool', 'camHUD', 0, 0.5, 'circIn')
	end
	if name == "shloop" then
		doTweenAlpha('dimblackdimblack', 'dimblack', value1, value2, 'circIn')	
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
	
	
	
	if name == 'Play Sound' then
		playSound(v1, v2)
	end


	if name == "zoomers" then
		zoomamt = tonumber(value1)
		setProperty("defaultCamZoom", zoomamt)
	end
	
	
	if name == "Kill Henchmen" then
		
		doTweenAlpha('whitewhitewhite', 'white', 1, 0.2, 'circIn')
setProperty('dap.alpha', 1)
runTimer('trainCome', 0.2)
		
		
		
		
		
	end
	



if name == "lockin" then

if value1 == "makoto" then
	
	doTweenAlpha('makoto a', 'makoto', value2, 0.3, 'circIn')	
	else
	
	doTweenAlpha('joker a', 'joker', value2, 0.3, 'circIn')	
	
end	
end
end

function onTimerCompleted(t, l, ll)
  if t == 'trainCome' then
    doTweenAlpha('whitewhitewhite', 'white', 0, 0.2, 'circIn')
  end	
	end