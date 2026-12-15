PROJECT := Colorbee.xcodeproj
SCHEME  := Colorbee
DERIVED := build
APP     := $(DERIVED)/Build/Products/Debug/Colorbee Paint.app
BENCH   := "$(DERIVED)/Build/Products/Release/Colorbee Paint.app/Contents/MacOS/Colorbee" -ColorbeeBenchmark YES -ApplePersistenceIgnoreState YES
# The Debug build has the same name and version as Leah's everyday Release build, so macOS may open images in it (Open
# With lists only one "Colorbee (0.9.0)"). Forget it after each Debug build, keeping the exit status (Leah, 2026-10-23).
LSREGISTER := /System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister
FORGET_DEBUG := status=$$?; $(LSREGISTER) -u "$(CURDIR)/$(APP)" 2>/dev/null; exit $$status

.PHONY: known-good monkey monkey-release sandbox-check gen build test core app-test coverage perf run bench beta help help-index help-shots open clean

gen:
	xcodegen generate --quiet

build: gen
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -configuration Debug \
		-destination 'platform=macOS,arch=arm64' -derivedDataPath $(DERIVED) -quiet build; \
	$(FORGET_DEBUG)

core:
	cd Packages/ColorbeeCore && swift test

test: core app-test

# The app tests (Tests/ColorbeeTests) build the app too. They run inside Colorbee, which starts hidden: no Dock icon,
# windows or focus. One process: parallel testing would start several copies of the app.
app-test: gen
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -configuration Debug \
		-destination 'platform=macOS,arch=arm64' -derivedDataPath $(DERIVED) -parallel-testing-enabled NO -quiet test; \
	$(FORGET_DEBUG)

# The overnight monkey test (stage 32): random edits to small pictures, checking the rules after each, for 8 hours or
# MINUTES. The report goes to build/Monkey. Debug, so Swift's own safety checks stay on. caffeinate keeps the Mac from
# sleeping until it's done. SEED=n EPISODES=1 replays one episode from a report or a crash.
MINUTES ?= 480
monkey: gen
	@mkdir -p $(DERIVED)/Monkey
	TEST_RUNNER_COLORBEE_MONKEY_MINUTES=$(MINUTES) TEST_RUNNER_COLORBEE_MONKEY_REPORT="$(CURDIR)/$(DERIVED)/Monkey" \
	$(if $(SEED),TEST_RUNNER_COLORBEE_MONKEY_SEED=$(SEED)) $(if $(EPISODES),TEST_RUNNER_COLORBEE_MONKEY_EPISODES=$(EPISODES)) \
	caffeinate -i xcodebuild -project $(PROJECT) -scheme $(SCHEME) -configuration Debug \
		-destination 'platform=macOS,arch=arm64' -derivedDataPath $(DERIVED) -parallel-testing-enabled NO -quiet test \
		'-only-testing:ColorbeeTests/MonkeyTests/overnight()'; \
	status=$$?; $(LSREGISTER) -u "$(CURDIR)/$(APP)" 2>/dev/null; \
	echo "Report: $$(ls -t $(DERIVED)/Monkey/Monkey\ Report*.md 2>/dev/null | head -1)"; \
	if [ -f "$(DERIVED)/Monkey/Monkey In Progress.txt" ]; then echo "It stopped early:"; cat "$(DERIVED)/Monkey/Monkey In Progress.txt"; fi; \
	exit $$status

# The monkey on a Release build, as the App Store copy is built (monkey hardening). Swift's own safety checks are off, so it
# catches what only the optimizer brings out; Debug stays the nightly run. Its own build folder, so the everyday Release
# build isn't touched. The limits check uses an 8000 x 8000 picture here (about 1 GB); MINUTES as for make monkey.
monkey-release: gen
	@mkdir -p $(DERIVED)/Monkey
	TEST_RUNNER_COLORBEE_MONKEY_MINUTES=$(MINUTES) TEST_RUNNER_COLORBEE_MONKEY_REPORT="$(CURDIR)/$(DERIVED)/Monkey" TEST_RUNNER_COLORBEE_MONKEY_BIG=8000 \
	$(if $(SEED),TEST_RUNNER_COLORBEE_MONKEY_SEED=$(SEED)) $(if $(EPISODES),TEST_RUNNER_COLORBEE_MONKEY_EPISODES=$(EPISODES)) \
	caffeinate -i xcodebuild -project $(PROJECT) -scheme $(SCHEME) -configuration Release ENABLE_TESTABILITY=YES \
		-destination 'platform=macOS,arch=arm64' -derivedDataPath $(DERIVED)/MonkeyRelease -parallel-testing-enabled NO -quiet test \
		'-only-testing:ColorbeeTests/MonkeyTests/overnight()'; \
	status=$$?; $(LSREGISTER) -u "$(CURDIR)/$(DERIVED)/MonkeyRelease/Build/Products/Release/Colorbee Paint.app" 2>/dev/null; \
	echo "Report: $$(ls -t $(DERIVED)/Monkey/Monkey\ Report*.md 2>/dev/null | head -1)"; \
	if [ -f "$(DERIVED)/Monkey/Monkey In Progress.txt" ]; then echo "It stopped early:"; cat "$(DERIVED)/Monkey/Monkey In Progress.txt"; fi; \
	exit $$status

# Line coverage of the core and the app (the app tests run with coverage on). Separate from `make test`: slower.
COVERAGE := $(DERIVED)/Coverage.xcresult
coverage: gen
	cd Packages/ColorbeeCore && swift test --enable-code-coverage -q
	@echo "== Core =="
	@cd Packages/ColorbeeCore && xcrun llvm-cov report .build/debug/ColorbeeCorePackageTests.xctest/Contents/MacOS/ColorbeeCorePackageTests \
		-instr-profile .build/debug/codecov/default.profdata -ignore-filename-regex='(\.build|Tests)/' | tail -1
	rm -rf $(COVERAGE)
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -configuration Debug \
		-destination 'platform=macOS,arch=arm64' -derivedDataPath $(DERIVED) -parallel-testing-enabled NO -quiet \
		-enableCodeCoverage YES -resultBundlePath $(COVERAGE) test; \
	$(FORGET_DEBUG)
	@echo "== App =="
	@xcrun xccov view --report --only-targets $(COVERAGE) | grep -E 'Colorbee Paint.app'
	@xcrun xccov view --report --files-for-target 'Colorbee Paint.app' $(COVERAGE) | grep -E 'Editor(\+[A-Za-z]+)?\.swift'

# Release-only time limits and the 8000x8000 soak test (AC-27, NFR-7). Takes a few minutes.
# Adjust Photo's known-good pictures (TestImages/Known Good), made again after changing what a control does on purpose,
# with a page to look them over: build/Known Good Review/index.html.
known-good:
	cd Packages/ColorbeeCore && COLORBEE_WRITE_KNOWN_GOOD=1 swift test --filter PhotoKnownGoodTests
	python3 -I Scripts/known-good-review.py

perf:
	cd Packages/ColorbeeCore && swift test -c release --no-parallel --filter "SoakTests|PerformanceTests"

# The help book's Menus and Keyboard Shortcuts pages, generated from Colorbee's own menus (no window opens), then the
# search index. Run after adding, renaming or re-keying a menu command.
help: build
	"build/Build/Products/Debug/Colorbee Paint.app/Contents/MacOS/Colorbee" -ApplePersistenceIgnoreState YES -ColorbeeDumpMenus build/menus.json
	python3 -I Scripts/help-pages.py build/menus.json $(HELP)
	$(MAKE) help-index

# The help book's search index (FR-14.6). Run after changing a help page; the index is committed.
HELP := Help/Colorbee.help/Contents/Resources/en.lproj
help-index:
	hiutil -I corespotlight -Caf $(HELP)/Colorbee.cshelpindex -s en $(HELP)
	hiutil -I corespotlight -Fvf $(HELP)/Colorbee.cshelpindex
	@# A new version each time, so macOS's help cache (helpd) shows the changed pages, also for people who update.
	@v=$$(date +%Y%m%d%H%M); \
	/usr/libexec/PlistBuddy -c "Set :CFBundleVersion $$v" -c "Set :CFBundleShortVersionString $$v" Help/Colorbee.help/Contents/Info.plist; \
	echo "Help book version $$v"

# Guided screenshots for the help book: Colorbee sets up each scene, Leah takes the picture. Brings windows to the front.
help-shots: gen
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -configuration Release \
		-destination 'platform=macOS,arch=arm64' -derivedDataPath $(DERIVED) -quiet build
	SCENES="$(SCENES)" Scripts/help-shots.sh

# Signed, notarized beta zip for testers in build/Beta. Uses the keychain; may ask for its password.
beta:
	Scripts/make-beta.sh

# Release, so it runs at real speed (Debug pixel loops are ~50x slower).
run: gen
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -configuration Release \
		-destination 'platform=macOS,arch=arm64' -derivedDataPath $(DERIVED) -quiet build
	open "$(DERIVED)/Build/Products/Release/Colorbee Paint.app"

# Colorbee built sandboxed, as Leah's copies are, checks itself inside the sandbox (stage 37a): settings, scratch files,
# history on disk, help, text recognition, and a picture going back to its file. A window opens in the background.
sandbox-check:
	Scripts/sandbox-check.sh

bench: gen
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -configuration Release \
		-destination 'platform=macOS,arch=arm64' -derivedDataPath $(DERIVED) -quiet build
	@echo "== Default 1920x1080 canvas, 5 px brush =="
	@$(BENCH)
	@echo "== Worst case: 8000x8000 canvas, 50 px brush =="
	@$(BENCH) -BenchmarkCanvas 8000 -BenchmarkBrush 50

open: gen
	open $(PROJECT)

clean:
	rm -rf $(DERIVED) Packages/ColorbeeCore/.build $(PROJECT)
