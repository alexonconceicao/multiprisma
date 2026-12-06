#!/bin/sh
export PYTHONPATH=/app/lib/multiprisma${PYTHONPATH:+:$PYTHONPATH}
exec python3 -m multiprisma "$@"
