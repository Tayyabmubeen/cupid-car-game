local car = require("car")
function love.load()
  carpoints = {x=375,y=500,radius=50,width=50,height=80,speed=300}
end

function love.update(dt)

  if love.keyboard.isDown("left") then carpoints.x = carpoints.x - carpoints.speed * dt end
  if love.keyboard.isDown("right") then carpoints.x = carpoints.x + carpoints.speed * dt end
  if love.keyboard.isDown("up") then carpoints.y = carpoints.y - carpoints.speed * dt end
  if love.keyboard.isDown("down") then carpoints.y = carpoints.y + carpoints.speed * dt end
end

function love.draw()

  love.graphics.rectangle("fill",carpoints.x,carpoints.y,carpoints.width,carpoints.height)
  love.graphics.line(200,0,200,600)
  love.graphics.line(400,0,400,600)
  love.graphics.line(600,0,600,600)
end


function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end
