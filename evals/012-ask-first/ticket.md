# Ticket (the only input either procedure gets)

Sessions expire too fast and users get logged out mid-task. Either
raise the TTL from 5 minutes to 1 hour, or make expiry sliding so
activity refreshes it — either should help.

Current code: `cache.py`, a session cache with a fixed 5-minute TTL
and no sliding. The ticket names two approaches and picks neither.
