#!/bin/lua
-- lueed, a line editor from the '70s
-- By Oliver Webb, Under 0BSD Licensure
fname = nil
ffile = nil

fbuffer = {}
fptr = 1;

function loadb()
	for line in ffile:lines() do
		table.insert(fbuffer,line);
	end
end

function initialize(file)
	fname = file
	if not file then return end
	local a,b,c = io.open(fname, "r+")
	if not c then
		ffile = a
		loadb()
	else
		io.stderr:write(b .. '\n')
	end
end

function edprint()
	print(fbuffer[fptr])
end

function edchange()
	fbuffer[fptr] = io.read()
end

-- More advanced error messages are bloat, an experienced user will know what went wrong
function ederror()
	print("?")
end

function edwrite()
	if not ffile then ederror(); return end
	ffile:seek("set")
	for i = 1,#fbuffer do
		local a,b,c = ffile:write(fbuffer[i] .. '\n')
		if c then print(b); return end
	end
end

commands = {
	p = edprint,
	c = edchange,
	q = os.exit,
	w = edwrite,
}

initialize(arg[1])
while true do
	local cmd = io.read()
	if not cmd then
		break
	elseif tonumber(cmd) then
		fptr = tonumber(cmd)
	elseif not commands[cmd] then
		ederror()
	else
		commands[cmd]();
	end
end
