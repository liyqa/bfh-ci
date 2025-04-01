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

-- allow to tag the build.lua file by only excluding it for other targets
excludefiles={"*~"}
if not options["target"] == "tag" then
	excludefiles={table.unpack(excludefiles),"build.lua","config-*.lua"}
end

packageversion = "2.2.3"
packagedate = "2025-04-01"

tagfiles = {"*.sty", "*.cls", "*.cfg", "*.md", "*.clo", "*.tex", "*.lco", "*.def", "*.bib", "*.lua", "*.ins","*.dtx","README.md"}

function update_tag(file,content,tagname,tagdate)
	local tagname = tagname or packageversion
	local versionpattern = "%d+%.%d+%.%d+%-?%w*"
	local datepattern = "%d%d%d%d%-%d%d%-%d%d"
	local replaced = content
  -- copyright year
  replaced = string.gsub(replaced, "(Copyright %(C%) .*20%d%d)%-*%d%d%d%d", "%1--" .. os.date("%Y"))
	if file == "build.lua" then
		replaced = string.gsub(replaced,
							"(packageversion%s*=%s*\")" .. versionpattern,
							"%1" .. tagname)
		replaced = string.gsub(replaced, "(packagedate%s*=%s*\")" .. datepattern,
							"%1" .. tagdate)
	else
	  replaced = string.gsub(replaced,
		  "version "..versionpattern.." %("..datepattern.."%)",
		  "version "..tagname.." ("..tagdate..")")
	  replaced = string.gsub(replaced,datepattern.." v?"..versionpattern,tagdate.." v"..tagname)
	  replaced = string.gsub(replaced,
		  "{%d%d%d%d-%d%d-%d%d%}{%d+.%d+.%d+}","{"..tagdate.."}{"..tagname.."}")
	  replaced = string.gsub(replaced, "(\\Provides%a+{[^\n]+}\n?%s-%[)" ..
							  datepattern .. "%s-v" .. versionpattern,
						  "%1" .. tagdate .. " v" .. tagname)
	  replaced = string.gsub(replaced,
						  "(\\ProvidesExpl%a-{[^\n]-}){[^\n]-}{[^\n]-}",
						  "%1{" .. tagdate .. "}{" .. tagname .. "}")
  end
	return replaced
end
