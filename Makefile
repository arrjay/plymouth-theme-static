sequence := $(shell seq 1 30)
noises := $(foreach idx,$(sequence),dist/noise$(idx).png)

bgcolor = \#092e66
fgcolor = \#ffff00
barcolor = \#bbbb00
dotcolor = \#ff0000

.NOTPARALLEL:

build: dist/bars.png dist/lockscrn.png dist/typebar.png dist/octothorpe.png dist/noise.script dist/noise.plymouth

all: ${noises} dist/bars.png dist/lockscrn.png dist/typebar.png dist/octothorpe.png dist/noise.script dist/noise.plymouth

dist:
	mkdir -p dist

dist/noise%.png: src/noise.sh
	$(MAKE) dist
	cd $(dir $@) && $(realpath $<)

dist/bars.png: assets/SMPTE_Color_Bars.svg dist
	magick $< $@

dist/lockscrn.png: src/lockscrn.png Makefile dist
	magick $< -fuzz 0% -fill '$(bgcolor)' -opaque '#000000' -fill '$(fgcolor)' -opaque '#aaaaaa' $@

dist/typebar.png: src/typebar.png Makefile dist
	magick $< -fuzz 0% -fill '$(bgcolor)' -opaque '#000000' -fill '$(barcolor)' -opaque '#aaaaaa' $@

dist/octothorpe.png: src/octothorpe.png Makefile dist
	magick $< -fuzz 0% -fill '$(bgcolor)' -opaque '#000000' -fill '$(dotcolor)' -opaque '#aaaaaa' $@

dist/noise.script: src/noise.script dist
	cp $< $@

dist/noise.plymouth: src/noise.plymouth dist
	cp $< $@

distroinstall: build src/noise.sh
	install -D -m644 dist/bars.png $(DESTDIR)/usr/share/plymouth/themes/noise/bars.png
	install -D -m644 dist/lockscrn.png $(DESTDIR)/usr/share/plymouth/themes/noise/lockscrn.png
	install -D -m644 dist/typebar.png $(DESTDIR)/usr/share/plymouth/themes/noise/typebar.png
	install -D -m644 dist/octothorpe.png $(DESTDIR)/usr/share/plymouth/themes/noise/octothorpe.png
	install -D -m644 dist/noise.script $(DESTDIR)/usr/share/plymouth/themes/noise/noise.script
	install -D -m644 dist/noise.plymouth $(DESTDIR)/usr/share/plymouth/themes/noise/noise.plymouth
	install -D -m644 src/noise.sh $(DESTDIR)/usr/share/plymouth/themes/noise/noise.sh

clean:
	rm -rf dist
