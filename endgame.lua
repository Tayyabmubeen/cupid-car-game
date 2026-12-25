local es = {}
-- sprites/sprite-3.png: 32×32
local sprite3 = love.graphics.newImage("sprites/sprite-3.png")
sprite3:setFilter("nearest", "nearest") -- keeps the pixels sharp when the image is scaled

-- in love.draw():
 -- x, y, rotation, scale x, scale y
local song = love.audio.newSource("music/song.wav", "stream")
song:setLooping(true)
song:stop()
function es.draw()
  love.graphics.setColor(1,5,1)
  love.graphics.rectangle("fill",0,0,800,900)
  love.graphics.setColor(.2,.5,.9)
  love.graphics.setFont(tfont)
  love.graphics.print("Your Score is "..score,300,200,0)
  love.graphics.setColor(1,.1,.9)
  love.graphics.draw(sprite3, 10, 10, 0, 10, 10)
  love.graphics.setFont(font)
  love.graphics.print("Wanna Play More! Press 'Enter' ",200,320,0,1.5)
  love.graphics.setColor(1,1,1)
end

return es
