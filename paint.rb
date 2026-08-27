require 'gosu'

class GameWindow < Gosu::Window
    def initialize
        @mouse_down = false
        @size = [200, 200]
        super(@size[0], @size[1], fullscreen: false)
        @canvas = []
        (@size[0]*@size[1]).times do
            @canvas.append(0)
        end
    end

    def determine_colour(input)
        case input
        when 0
            return Gosu::Color::WHITE
        when 1
            return Gosu::Color::RED
        end
    end

    def button_down(id)
        if Gosu::MS_LEFT
            @mouse_down = true
            #calc_pixel(mouse_x, mouse_y)
        end
    end

    def button_up(id)
        if Gosu::MS_LEFT
            @mouse_down = false
        end
    end

    def calc_pixel(x, y)
        x += 1
        y += 1
        z = ((y-1)*@size[0]) + x - 1
        (-4..4).each do |n|
            @canvas[z+(@size[0]*n)] = 1
            @canvas[z-1+(@size[0]*n)] = 1
            @canvas[z-2+(@size[0]*n)] = 1
            @canvas[z-3+(@size[0]*n)] = 1
            @canvas[z-4+(@size[0]*n)] = 1
            @canvas[z+1+(@size[0]*n)] = 1
            @canvas[z+2+(@size[0]*n)] = 1
            @canvas[z+3+(@size[0]*n)] = 1
            @canvas[z+4+(@size[0]*n)] = 1
        end
    end

    def draw
        index = 0
        position = [0,0]
        (1..@size[0]).each do |i|
            (1..@size[1]).each do |j|
                Gosu.draw_rect(
                    position[0],
                    position[1],
                    1,
                    1,
                    determine_colour(@canvas[index]),
                    1
                )
                position[0] += 1
                index += 1
            end
            position[1] += 1
            position[0] = 0
        end
    end

    def update
        if @mouse_down
            calc_pixel(mouse_x, mouse_y)
        end
    end
end

window = GameWindow.new
window.show
