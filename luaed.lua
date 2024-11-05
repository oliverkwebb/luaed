#!/bin/lua
fname = nil
ffile = nil

fbuffer = {}

function loadb()
	local i = 1
	while true do
		local line = ffile:read('L')
		if line then fbuffer[i] = line end
		i = i + 1
	end
end

function initialize(file)
	fname = file
	if file then
		local a,b,c = io.open(fname)
		if c ~= 2 then
			ffile = a
			loadb()
		end
	end
end

function edprint()
	print(fbuffer[1])
end

function edchange()
	fbuffer[1] = io.read()
end

function ederror()
	print("?")
end

commands = {
	p = edprint,
	c = edchange,
}

initialize(arg[1])
while true do
	local cmd = io.read()
	if not cmd then
		break
	elseif not commands[cmd] then
		ederror()
	else
		commands[cmd]();
	end
end
