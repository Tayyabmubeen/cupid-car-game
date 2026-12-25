local es = {}
function es.draw()
  love.graphics.setColor(0.9,0.9,0.9)
  love.graphics.rectangle("fill",0,0,800,900)
  love.graphics.setColor(.2,.5,.9)
  love.graphics.setFont(tfont)
  love.graphics.print("Your Score is "..score,100,200,0)
  love.graphics.setColor(1,.1,.9)
  love.graphics.setFont(font)
  love.graphics.print("Wanna Play More! Press 'Enter' ",200,300,0)
  love.graphics.setColor(1,1,1)
end

return es
