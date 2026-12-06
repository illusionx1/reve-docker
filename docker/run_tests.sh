#!/bin/bash
# Runs every test suite inside the container. Screenshots land in ./screenshots on your PC.
cd /app || exit 1
fail=0
echo "===== test_engine.py ====="            && python test_engine.py || fail=1
echo "===== test_gui.py (headless) ====="    && SDL_VIDEODRIVER=dummy python test_gui.py || fail=1
echo "===== test_stress.py (about 30 s) ===" && python test_stress.py || fail=1
echo "===== test_realwindow.py (real window on a virtual display) ====="
SDL_VIDEODRIVER=x11 xvfb-run -a -s "-screen 0 1280x800x24" python test_realwindow.py || fail=1
if [ $fail -eq 0 ]; then echo; echo "ALL TEST SUITES PASSED"; else echo; echo "SOME TESTS FAILED"; fi
exit $fail
