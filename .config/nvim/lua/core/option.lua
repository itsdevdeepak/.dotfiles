local options = {
	expandtab = true,
	tabstop = 2,
	shiftwidth = 2,
	softtabstop = 2,
}

for option, value in pairs(options) do
	vim.opt[option] = value
end
