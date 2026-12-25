local car = require("car")
function love.load()
  carpoints = {x=375,y=500,radius=50,width=50,height=80,speed=300}
  lives = 3
end

function resetGame()
  lives = 3
end

function love.update(dt)

  if love.keyboard.isDown("left") then carpoints.x = carpoints.x - carpoints.speed * dt end
  if love.keyboard.isDown("right") then carpoints.x = carpoints.x + carpoints.speed * dt end
  if love.keyboard.isDown("up") then carpoints.y = carpoints.y - carpoints.speed * dt end
  if love.keyboard.isDown("down") then carpoints.y = carpoints.y + carpoints.speed * dt end
  if carpoints.x>=745 then carpoints.x = 745 end
  if carpoints.y>=515 then carpoints.y = 515 end
  if carpoints.x<10 then carpoints.x = 10 end
  if carpoints.y<10 then carpoints.y = 10 end
end

function love.draw()

  love.graphics.rectangle("fill",carpoints.x,carpoints.y,carpoints.width,carpoints.height)
  love.graphics.print("Lives: "..lives,10,6,0,1.5)
  love.graphics.line(200,0,200,600)
  love.graphics.line(400,0,400,600)
  love.graphics.line(600,0,600,600)
end


function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end
