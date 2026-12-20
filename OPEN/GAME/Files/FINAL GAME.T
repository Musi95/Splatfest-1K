% PROJECT NAME: Splatoon: Maze Race
% WRITTEN BY: Mustafa Ali
% DATE: 11/26/2021
% FILE NAME: FINAL GAME.t
/* DESCRIPTION: This game shows the main character escaping the 10 layers of
 a Splatoon map */

/* GUI imported for buttons, chars represents the character pressed by the user,
x and y are co-ordinates, the size is the size of the circle that increases
with each level, colorchange is the variable responsible for the smooth rainbow
trail it determines what the color changes by, level is the game level, confetti
determines the y co-ordinates that the confetti decreases in the winning screen
success and failure are the images for both screens, the logo is a custom made
bmp, reset determines whether the game should be running or not, font1 is the
font, lvlcolors determines the color of the game's walls, playonce is to make
sure that the winning music only plays once */
import GUI
var chars : array char of boolean
var x : int := 30
var y : int := 25
var size : int := 1
var colorchange : int := 0
var level : int := 10
var confetti : int := 0
var success : int := Pic.FileNew ("%oot/Files/success.bmp")
var failure : int := Pic.FileNew ("%oot/Files/failure.bmp")
var logo : int := Pic.FileNew ("%oot/Files/game-logo.bmp")
var reset : int := 0
var font1 : int
var lvlcolors : int := 16
var playonce : int := 0

% The game music
process playmusic
   Music.PlayFileLoop ("%oot/Files/game-music.wav")
end playmusic
fork playmusic

% Displays "Level: " and the level
procedure leveldisplay
    locatexy (80, 390)
    put level
    font1 := Font.New ("Palatino:19:bold")
    assert font1 > 0
    Font.Draw ("Level: ", 0, 380, font1, (colorchange + 5))
    Font.Free (font1)
end leveldisplay

% Does nothing, made as a filler for the button in the restart procedure
procedure nothing
end nothing

% Resets each variable, clears the screen, and adds a new button to mimic the original
procedure restart
    x := 30
    y := 25
    size := 1
    colorchange := 0
    level := 1
    confetti := 0
    reset := 0
    lvlcolors := 16
    playonce := 0
    cls
    Music.PlayFileLoop ("%oot/Files/game-music.wav")
    var button : int := GUI.CreateButton (250, 220, 0, "Read The Instructions", nothing)
    Text.Locate (15, 10)
    put "Welcome to Splatfest's 1000 Member Celebration Turing Game! \n         You Are An Inkling, Escape The Map!"
end restart

% Stops the music, stops the game from running and creates a Restart button
procedure won
    Music.PlayFileStop
    reset := reset + 1
    var buttonrestartlose : int := GUI.CreateButton (300, 60, 0, "Restart", restart)
end won

% Stops the music, draws the fsilure screen and plays the failure music, stops the game from running and creates a Restart button
procedure failed
    Music.PlayFileStop
    Pic.Draw (failure, 0, 0, picCopy)
    reset := reset + 1
    Music.PlayFile ("%oot/Files/game-over.wav")
    var buttonrestartlose : int := GUI.CreateButton (260, 50, 0, "Restart", restart)
end failed

% This procedure holds the entire game
procedure game
    % If the reset variable allows the game to run
    if reset = 0 then
	% Clear the screen and display the level
	cls
	leveldisplay
	loop
	    % If the level is below 11
	    if level < 11 then
		% If the reset variable allows the game to run, draw the start and end squares
		if reset < 1 then
		    drawfillbox (595, 350, 640, 400, green)
		    drawfillbox (0, 0, 80, 50, red)
		end if
		% This is the character, if colorchange variable gets out of range, reset it
		drawfilloval (x, y, size + 1, size + 1, colorchange + 1)
		if colorchange > 150 then
		    colorchange := 0
		end if
		% If the user presses W, A, S, or D, move in that direction and change the color by one
		Input.KeyDown (chars)
		if chars ('a') then
		    delay (10)
		    colorchange := colorchange + 1
		    x := x - 1
		end if
		if chars ('d') then
		    delay (10)
		    colorchange := colorchange + 1
		    x := x + 1
		end if
		if chars ('w') then
		    delay (10)
		    colorchange := colorchange + 1
		    y := y + 1
		end if
		if chars ('s') then
		    delay (10)
		    colorchange := colorchange + 1
		    y := y - 1
		end if
		% If the user presses one of the Up, Down, Left, or Right arrows, move in that direction and change the color by one
		if chars (KEY_LEFT_ARROW) then
		    delay (10)
		    colorchange := colorchange + 1
		    x := x - 5
		end if
		if chars (KEY_RIGHT_ARROW) then
		    delay (10)
		    colorchange := colorchange + 1
		    x := x + 5
		end if
		if chars (KEY_UP_ARROW) then
		    delay (10)
		    colorchange := colorchange + 1
		    y := y + 5
		end if
		if chars (KEY_DOWN_ARROW) then
		    delay (10)
		    colorchange := colorchange + 1
		    y := y - 5
		end if
		% If the user presses SPACE, reset the screen and place the level display
		if chars (' ') then
		    cls
		    delay (50)
		    leveldisplay
		end if
		% If the circle goes off screen, open the failure procedure
		if x < (0 + size) or y < (0 + size) or x > (640 - size) or y > (400 - size) then
		    failed
		end if
		% If the reset variable allows the game to run, draw the game barriers
		if reset = 0 then
		    drawfillbox (80, 0, 160, 305, (lvlcolors + level))
		    drawfillbox (220, 60, 320, 405, (lvlcolors + level))
		    drawfillbox (370, 0, 480, 355, (lvlcolors + level))
		    drawfillbox (530, 55, 595, 405, (lvlcolors + level))
		end if
		% If the circle contacts any of the barriers open the failure procedure
		if x > (80 - size) and y > (0 - size) and x < (160 + size) and y < (305 + size) then
		    failed
		end if
		if x > (220 - size) and y > (60 - size) and x < (320 + size) and y < (405 + size) then
		    failed
		end if
		if x > (370 - size) and y > (0 - size) and x < (480 + size) and y < (355 + size) then
		    failed
		end if
		if x > (530 - size) and y > (55 - size) and x < (595 + size) and y < (405 + size) then
		    failed
		end if
		% If the circle touches the green square, clear the screen, restation the circle and add to the variables
		if x > (595 - size) and y > (350 - size) then
		    % If the level is below 10, give a longer delay
		    if level < 10 then
			delay (1000)
		    end if
		    cls
		    x := 20
		    y := 20
		    size := size + 2
		    level := level + 1
		    % If the level is below 11, display the level, if not, don't
		    if level < 11 then
		       leveldisplay
		    elsif level = 11 then
		       
		    end if
		end if
	    % If the level is 11 or greater than 11, stop the music, draw the success image, add confetti
	    elsif level >= 11 then
		Pic.Draw (success, 0, 0, picCopy)
		Music.PlayFileStop
		drawfillbox (0, 609 + confetti, 20, 629 + confetti, 8)
		drawfillbox (50, 615 + confetti, 70, 635 + confetti, 10)
		drawfillbox (100, 605 + confetti, 120, 625 + confetti, 1)
		drawfillbox (150, 590 + confetti, 170, 610 + confetti, 19)
		drawfillbox (200, 585 + confetti, 220, 605 + confetti, 3)
		drawfillbox (250, 625 + confetti, 270, 645 + confetti, 4)
		drawfillbox (300, 640 + confetti, 320, 660 + confetti, 5)
		drawfillbox (350, 605 + confetti, 370, 625 + confetti, 6)
		drawfillbox (400, 595 + confetti, 420, 615 + confetti, 11)
		drawfillbox (450, 590 + confetti, 470, 610 + confetti, 34)
		drawfillbox (500, 580 + confetti, 520, 600 + confetti, 66)
		drawfillbox (550, 590 + confetti, 570, 610 + confetti, 69)
		drawfillbox (600, 585 + confetti, 620, 605 + confetti, 113)
		drawfillbox (650, 625 + confetti, 670, 645 + confetti, 173)
		drawfillbox (0, 579 + confetti, 20, 599 + confetti, 113)
		drawfillbox (50, 585 + confetti, 70, 605 + confetti, 66)
		drawfillbox (100, 575 + confetti, 120, 595 + confetti, 6)
		drawfillbox (150, 560 + confetti, 170, 580 + confetti, 4)
		drawfillbox (200, 555 + confetti, 220, 575 + confetti, 5)
		drawfillbox (250, 595 + confetti, 270, 615 + confetti, 69)
		drawfillbox (300, 610 + confetti, 320, 630 + confetti, 173)
		drawfillbox (350, 575 + confetti, 370, 595 + confetti, 34)
		drawfillbox (400, 565 + confetti, 420, 585 + confetti, 10)
		drawfillbox (450, 560 + confetti, 470, 580 + confetti, 3)
		drawfillbox (500, 550 + confetti, 520, 570 + confetti, 8)
		drawfillbox (550, 560 + confetti, 570, 580 + confetti, 1)
		drawfillbox (600, 555 + confetti, 620, 575 + confetti, 11)
		drawfillbox (650, 595 + confetti, 670, 615 + confetti, 19)
		drawfillbox (0, 549 + confetti, 20, 569 + confetti, 173)
		drawfillbox (50, 555 + confetti, 70, 575 + confetti, 1)
		drawfillbox (100, 545 + confetti, 120, 565 + confetti, 5)
		drawfillbox (150, 530 + confetti, 170, 550 + confetti, 3)
		drawfillbox (200, 525 + confetti, 220, 545 + confetti, 8)
		drawfillbox (250, 565 + confetti, 270, 585 + confetti, 19)
		drawfillbox (300, 580 + confetti, 320, 600 + confetti, 11)
		drawfillbox (350, 545 + confetti, 370, 565 + confetti, 4)
		drawfillbox (400, 535 + confetti, 420, 555 + confetti, 34)
		drawfillbox (450, 530 + confetti, 470, 550 + confetti, 69)
		drawfillbox (500, 520 + confetti, 520, 540 + confetti, 66)
		drawfillbox (550, 530 + confetti, 570, 550 + confetti, 10)
		drawfillbox (600, 525 + confetti, 620, 545 + confetti, 6)
		drawfillbox (650, 565 + confetti, 670, 585 + confetti, 113)
		% In order to make sure the song does not repeat, it only plays if the variable is equal to 0
		if playonce = 0 then
		    Music.PlayFile ("%oot/Files/game-win.wav")
		    playonce := 1
		end if
		delay (50)
		% Decrease the y co-oridnate of the confetti
		confetti := confetti - 25
		delay (1000)
		% Open the won procedure
		won
	    end if
	    % If the reset variable is greater than 0, exit the loop
	    exit when reset > 0
	end loop
    end if
end game

% Clears the screen and displays the instructions along with a button to the game
procedure instructions
    cls
    drawfillbox (0, 0, 640, 400, red)
    drawfillbox (0, 140, 235, 175, white)
    drawfillbox (0, 175, 1000, 1000, 18)
    Text.Locate (15, 10)
    Pic.Draw (logo, 175, 235, picCopy)
    put "WASD: Move  |  Arrow Keys: TURBO Move  |  ' ': Clear The Screen\n                       Everytime You Win, The Game Gets Harder! \n                                     Good Luck!\n"
    var buttontogame : int := GUI.CreateButton (300, 80, 0, "Start", game)
end instructions

% Creates the button for reading the instructions
var button : int := GUI.CreateButton (250, 220, 0, "Read The Instructions", instructions)
loop
    exit when GUI.ProcessEvent
end loop

% A quick backstory for the game
Text.Locate (15, 10)
put "Welcome to Splatfest's 1000 Member Celebration Turing Game! /n You Are An Inkling, Escape The Map!"
