function love.load()
window = {}
window.width = 800
window.height = 600

player = {}
player.x = window.width/2-30
player.y = window.height/2-30
player.width = 60
player.height = 60
player.speed = 300

coin = {}
coin.x = 200
coin.y = 200
coin.width = 30
coin.height = 30

score = 0
timer = 20
end

function love.update(dt)

  if love.keyboard.isDown("w") or love.keyboard.isDown("up")  then
    player.y = math.max(player.height/2-player.width/2,player.y - player.speed *dt)
  end
  if love.keyboard.isDown("s") or love.keyboard.isDown("down") then
    player.y = math.min(window.height-player.height/2- player.width/2,player.y + player.speed *dt)
  end
  if love.keyboard.isDown("a") or love.keyboard.isDown("left") then
    player.x = math.max(player.width/2 - player.height/2,player.x - player.speed *dt)
  end
  if love.keyboard.isDown("d") or love.keyboard.isDown("right") then
    player.x = math.min(window.width-player.width,player.x + player.speed *dt)
  end

  if collision(player.x, player.y, player.width, player.height,coin.x, coin.y, coin.width, coin.height) then
    coin.x = math.random(0,800 - coin.width)
    coin.y = math.random(0,600 - coin.height)
    score = score + 1
  end
end

function love.draw()
  love.graphics.setColor(0,1,1)
  love.graphics.rectangle("fill", coin.x, coin.y, coin.width, coin.height)

  love.graphics.setColor(253/255,126/255,0)
  love.graphics.rectangle("fill", player.x, player.y, player.width, player.height)

  love.graphics.setFont(love.graphics.newFont(30))
  love.graphics.setColor(253/255,126/255,0)
  love.graphics.print("Score = ",window.width/2 - 100,10)
  love.graphics.print(score,window.width/2 + 30,10)
end

function collision(x1,y1,w1,h1,x2,y2,w2,h2)
  return x1<x2+w2 and
         x1+w1>x2 and
         y1<y2+h2 and
         y1+h1>y2
 end
