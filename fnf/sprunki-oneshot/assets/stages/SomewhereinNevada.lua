
function onCreate()


	makeLuaSprite('LePito','sielorrojo', -580, -360)
	addLuaSprite('LePito',false)
	scaleObject('LePito', 1.05, 1.05)


	makeLuaSprite('Desky','ebun', -580, -200)
	addLuaSprite('Desky',false)
	scaleObject('Desky', 1.05, 1.05)
	setLuaSpriteScrollFactor('LePito', -8.0, -8.0)

	makeLuaSprite('inhonor','montania',-580,-360)
	addLuaSprite('inhonor',false)
	scaleObject('inhonor', 1.05, 1.05)
	setLuaSpriteScrollFactor('LePito', 1.0, 1.0)

	makeLuaSprite('we','gil',-580,-360)
	addLuaSprite('we',false)
	scaleObject('we', 1.05, 1.05)
	

	makeLuaSprite('gei','gri', 690, 460)
	addLuaSprite('gei',false)
	scaleObject('gei', 0.22, 0.23)

end
