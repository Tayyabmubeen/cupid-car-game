local es = {}
function es.draw()
  love.graphics.setFont(tfont)
  love.graphics.print("Your Score is "..score,70,250,0)
  love.graphics.setFont(font)
  love.graphics.print("Wanna Play More! Press 'Enter' ",100,400,0)
end

return es