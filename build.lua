#!/usr/bin/env texlua
-- l3build setup for BFH-CI main repo
module = "bfh-ci"

sourcefiledir = "tex"
sourcefiles  = { "*.sty",  "*.cls", "*.clo", "*.cfg","*.trsl"}
installfiles = sourcefiles

docfiledir="examples"
typesetexe = "lualatex"

textfiles = {"*.md", "DEPENDS.txt"}

typesetdemofiles = {"DEMO*.tex"}
docfiles={"examples/*.pdf"}
demofiles={"examples/DEMO*.tex"}

typesetsuppfiles = {"examples/*.lco"}


typesetopts = ""
supportdir="."

flatten=false

tagfiles = {"tex/*.cls", "tex/*.sty","*.cls", "*.sty", "tex/*.clo", "tex/*.cfg", "README.md"}

function update_tag(file,content,tagname,tagdate)
	print(file)
	local replaced = string.gsub(content,
		"version %d+.%d+.%d+ %(%d%d%d%d/%d%d/%d%d%)",
		"version "..tagname.." ("..tagdate..")")
	replaced = string.gsub(replaced,"%d%d%d%d-%d%d-%d%d% v%d+.%d+.%d+",tagdate.." v"..tagname)
	replaced = string.gsub(replaced,
		"{%d%d%d%d-%d%d-%d%d%}{%d+.%d+.%d+}","{"..tagdate.."}{"..tagname.."}")
	return replaced
end