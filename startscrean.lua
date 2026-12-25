local ss = {}
-- The editor makes music/song.wav again from music/song.song whenever you save.
local song = love.audio.newSource("music/song.wav", "stream")
song:setLooping(true)
song:play()

function ss.draw()
  love.graphics.setFont(tfont)
  love.graphics.print("Save the Car From Hurdles",20,200,0,1.2)
  love.graphics.setFont(font)
  love.graphics.setColor(1,0.5,0)
  love.graphics.print("Press 'Enter' To Start The Game",100,290,0,1.7)
  love.graphics.print("If You Want to exit press 'Esc'",230,370)
  love.graphics.setColor(1,.9,.5)
end
return ss
