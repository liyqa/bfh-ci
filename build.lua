#!/usr/bin/env texlua
-- l3build setup for BFH-CI main repo
module = "bfh-ci"

sourcefiledir = "tex"
sourcefiles  = { "*.sty",  "*.cls", "*.clo", "*.cfg","*.trsl"}
installfiles = sourcefiles

docfiledir="."
typesetexe = "lualatex"

textfiles = {"*.md", "DEPENDS.txt"}

typesetdemofiles = {"DEMO*.tex"}
docfiles={"examples/*.pdf"}
demofiles={"examples/DEMO*.tex"}

typesetsuppfiles = {"**/*.lco"}


typesetopts = ""
supportdir="."

flatten=false

-- allow to tag the build.lua file by only excluding it for other targets
excludefiles={"*~","LICENSE.md"}
if not options["target"] == "tag" then
	excludefiles={table.unpack(excludefiles),"build.lua","config-*.lua"}
end

packageversion = "2.2.6"
packagedate = "2026-01-12"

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

--[[
  # CTAN/Upload configuration
]]
gitlab_base_url = "https://gitlab.ti.bfh.ch/bfh-latex/bfh-ci"
ctanpkg = module
ctanzip=ctanpkg.."-ctan_v"..packageversion
uploadconfig = {
	author = "Marei Peischl, Andreas Habegger",
	uploader = "Marei Peischl",
	description = "This bundle provides possibilities to use the Corporate Design of Bern University of Applied Sciences (BFH) with LaTeX. It contains document classes as well as some auxiliary packages for the layout settings as well as some demo files.",
	pkg = ctanpkg,
	version = packageversion .. " " .. packagedate,
	license = "lppl1.3c",
	summary = "Corporate Design for Bern University of Applied Sciences",
	ctanPath = "/macros/latex/contrib/" .. ctanpkg,
	home = "https://www.ulb.tu-darmstadt.de/finden_nutzen/medien_nutzen/dokumente_erstellen/latex/index.en.jsp",
	support = "https://www.ulb.tu-darmstadt.de/lernen_arbeiten/lehr_und_lernformate/textverarbeitung/textverarbeitung.en.jsp",
	repository = {gitlab_base_url .. ".git"},
	bugtracker = {gitlab_base_url .. "/-/issues"},
	announcement_file = "ctan.ann",
	update = true,
	-- copied from CTAN entry https://ctan.org/json/2.0/pkg/bfh-ci on 2025-04-01
	topic = {
		"doc-templ", "std-conform", "presentation", "dissertation", "class", "letter", "poster"
	},
	note_file = "ctan.note"
}


--[[
	# CTAN packaging
	customized version of l3build's copyctan function
   split directories to match TeX Lives default setup
]]

if options["target"] == "ctan" then
	ctandocfiledir ="doc"
	ctandemofiledir =ctandocfiledir.."/example"
	docfiledir ="."
	demofiledir ="examples"
	ctansourcefiledir ="source"
	ctantexfiledir ="tex"
	typesetdemofiles = {}
	typesetfiles = {"**/DEMO-*.tex"}
end

function copyctan()
	local pkgdir = ctandir .. "/" .. ctanpkg
	mkdir(pkgdir)
	local function copyfiles(files,source,target)
		target = target or source
		for _,filetype in pairs(files) do
			io.write("\n\n"..filetype .. " " .. source .. ":\n")
			for _,p in ipairs(tree(source,filetype)) do
				io.write(p.src)
				local path = dirname(p.src)
				local ctantarget = pkgdir .. "/" .. target
				mkdir(ctantarget)
				cp(p.src,source,ctantarget)
			end
		end
	end
	for _,tab in pairs({bibfiles,docfiles,pdffiles,scriptmanfiles}) do
		copyfiles(tab,docfiledir,ctandocfiledir)
	end
	for _,tab in pairs({bibfiles,demofiles,typesetlist}) do
		copyfiles(tab,demofiledir,ctandemofiledir)
	end
	copyfiles(sourcefiles,sourcefiledir,ctansourcefiledir)
	-- move sourcefiles which are not unpacked to ctantexfiledir to avoid duplicates
	for _,filetype in pairs(installfiles) do
		local ctansource = pkgdir .. "/".. ctansourcefiledir
		local ctantarget = pkgdir .. "/".. ctantexfiledir
		for _,p in ipairs(tree(ctansource,filetype)) do
			io.write(p.src)
			mkdir(ctantarget)
			cp(p.src,ctansource,ctantarget)
			rm(ctansource,p.src)
		end
	end
end
