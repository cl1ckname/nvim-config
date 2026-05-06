local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local parse = ls.parser.parse_snippet

return {
	s({ trig = "lln", name = "console.log", dscr = "Insert log with newline" }, {
		t("console.log("),
		i(1, "content"),
		t(")"),
	}),
}
