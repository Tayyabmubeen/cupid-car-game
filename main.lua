local ss = require("startscrean")
local es = require("endgame")
local sprite = love.graphics.newImage("sprites/sprite.png")
sprite:setFilter("nearest", "nearest")
local sprite2 = love.graphics.newImage("sprites/sprite-2.png")
sprite2:setFilter("nearest", "nearest")


function love.load()
  tfont = love.graphics.newFont(50)
  font = love.graphics.newFont(25)
  resetGame()
  start = "start"
end

function resetGame()
  lives = 3
  score = 0
  timer = 0
  flag = false
  carpoints = {x=330,y=470,radius=50,width=50,height=80,speed=500}
  hurdles = {x=love.math.random(30,35),y=0,width = love.math.random(75,150),height1 = love.math.random(80,170),speed=love.math.random(200,350)}
end


function love.keypressed(key)
  print("you pressed: "..key)
  if (key=="return" or key == "kpenter") and start ~='play' then
    resetGame()
    love.graphics.setColor(1,1,1)
    start = 'play'
  end
end

function love.update(dt)
  if start~="play" then
    return
  end
  hurdles.y = hurdles.y+hurdles.speed*dt
  local w = sprite:getWidth()*4
  local h = sprite:getHeight()*4
  local c = (hurdles.x<carpoints.x+w and hurdles.x>carpoints.x) and (hurdles.y<carpoints.y+h and hurdles.y+28>= carpoints.y)
  if c then
    lives = lives-1
    timer = 1
  end
  if c or hurdles.y>600 then
    hurdles.x = love.math.random(30,770)
    hurdles.width = love.math.random(70,180)
    hurdles.height1 = love.math.random(80,170)
    hurdles.speed = love.math.random(200,400)
  end
  if hurdles.y>600 then
      hurdles.y =0
      score = score+1
  end
  if timer>0 then
    timer = timer-dt

  end
  if love.keyboard.isDown("left") then carpoints.x = carpoints.x - carpoints.speed * dt end
  if love.keyboard.isDown("right") then carpoints.x = carpoints.x + carpoints.speed * dt end
  if love.keyboard.isDown("up") then carpoints.y = carpoints.y - carpoints.speed * dt end
  if love.keyboard.isDown("down") then carpoints.y = carpoints.y + carpoints.speed * dt end
  if carpoints.x>=690 then carpoints.x = 690 end
  if carpoints.y>=480 then carpoints.y = 480 end
  if carpoints.x<-10 then carpoints.x = -10 end
  if carpoints.y<-10 then carpoints.y = -10  end
  if lives==0 then
    start = "over"
    carpoints.x=375
    carpoints.y=510
  end

end

function love.draw()
  if start == "start" then
    ss.draw()
    return
  end
  if start== "over" then
    es.draw()
  end
  if timer<1 and timer >0 then
    love.graphics.draw(sprite2,carpoints.x,carpoints.y-50,0,5,5)
  end

  love.graphics.setColor(.3,.5,.9)
  love.graphics.print("Score: "..score,200,10)
  love.graphics.setColor(1,1,1)
  love.graphics.rectangle("fill",hurdles.x,hurdles.y,hurdles.width,hurdles.height1)
  love.graphics.print("Lives: "..lives,10,6,0,1.1)
  love.graphics.draw(sprite, carpoints.x, carpoints.y,0, 4, 4)
  love.graphics.line(200,0,200,600)
  love.graphics.line(400,0,400,600)
  love.graphics.line(600,0,600,600)
end
