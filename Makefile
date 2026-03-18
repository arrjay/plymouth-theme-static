sequence := $(shell seq 1 30)
noises := $(foreach idx,$(sequence),dist/noise$(idx).png)

bgcolor = \#092e66
fgcolor = \#ffff00
barcolor = \#bbbb00
dotcolor = \#ff0000

all: ${noises} dist/bars.png dist/lockscrn.png dist/typebar.png dist/octothorpe.png dist/noise.script dist/noise.plymouth

dist:
	mkdir dist

dist/noise%.png: src/noise.sh
	$(MAKE) dist
	cd $(dir $@) && $(realpath $<)

dist/bars.png: assets/SMPTE_Color_Bars.svg
	magick $< $@

dist/lockscrn.png: src/lockscrn.png Makefile
	magick $< -fuzz 0% -fill '$(bgcolor)' -opaque '#000000' -fill '$(fgcolor)' -opaque '#aaaaaa' $@

dist/typebar.png: src/typebar.png Makefile
	magick $< -fuzz 0% -fill '$(bgcolor)' -opaque '#000000' -fill '$(barcolor)' -opaque '#aaaaaa' $@

dist/octothorpe.png: src/octothorpe.png Makefile
	magick $< -fuzz 0% -fill '$(bgcolor)' -opaque '#000000' -fill '$(dotcolor)' -opaque '#aaaaaa' $@

dist/noise.script: src/noise.script
	cp $< $@

dist/noise.plymouth: src/noise.plymouth
	cp $< $@

clean:
	rm -rf dist
