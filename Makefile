# make         build the ROM            make extract   cut assets from your own ROM
# make check   build and compare hash   make test      check + all other tests
CA65   ?= ca65
LD65   ?= ld65
PYTHON ?= python3
SHA256 := b4197f6d0bb517d5144bfe799e1c03c9ff07048b72884a4487821f1711a59d25

ROM     := build/recca.nes
UNITS   := header $(foreach n,00 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15,bank$(n)) chr
OBJECTS := $(UNITS:%=build/%.o)
INPUTS  := $(wildcard include/*.inc src/*/*.asm)
ASSETS  := $(wildcard assets/* assets/*/*)

.PHONY: all extract check test clean export import sprites
all: $(ROM)

extract:
	$(PYTHON) tools/extract.py

# PNG and Tiled files in edit/, see tools/convert.py
export: assets/chr.bin
	$(PYTHON) tools/convert.py export

import:
	$(PYTHON) tools/convert.py import

# pictures of all sprites with their names in edit/sprites/index.html
sprites: $(ROM)
	$(PYTHON) tools/sprite_sheet.py

assets/chr.bin:
	$(PYTHON) tools/extract.py

build/%.o: src/%.asm $(INPUTS) $(ASSETS) assets/chr.bin
	@mkdir -p build
	$(CA65) -g -I include -I src --bin-include-dir assets -o $@ $<

$(ROM): $(OBJECTS) recca.cfg
	$(LD65) -C recca.cfg -m build/recca.map -Ln build/recca.lbl --dbgfile build/recca.dbg -o $@ $(OBJECTS)

check: $(ROM)
	@echo "$(SHA256)  $(ROM)" | sha256sum -c -

test: check
	$(PYTHON) tools/check_source.py
	$(PYTHON) tools/shift_test.py
	$(PYTHON) tools/smoke_test.py
	$(PYTHON) tools/convert.py test
	$(PYTHON) tools/sound_test.py

clean:
	rm -rf build
