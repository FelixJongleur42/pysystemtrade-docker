# Introduction
This is a dockerization effort for [pysystemtrade](https://github.com/robcarver17/pysystemtrade).

# How to Build
1. copy `env-example.txt` to `.env`
2. adjust `.env` to you needs
3. run `docker compose build`

# How to run
1. run `docker compose up -d`
2. run `docker exec -it pysystemtrade bash` - in case of Git Bash under Windows, run `winpty docker exec -it pysystemtrade bash`

# How to stop
1. run `docker compose down`

# Issues
This is currently work-in-progress.