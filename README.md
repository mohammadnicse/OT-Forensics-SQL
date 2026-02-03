# OT Security Project (SWaT Simulation)

This is a project I made to practice detecting cyber attacks in Industrial Control Systems (ICS). 

I wanted to see if I could write SQL queries to catch a "Logic Bomb"—basically, a hacker tricking a pump into turning ON while a valve is OFF to break the pipes.

**Note:** This is a simulation using Python to generate logs. I didn't have access to a real PLCs, so I used the SWaT dataset documentation to make the data look realistic.

## What it does
* **Generates Data:** A Python script creates 1,000 fake logs. Most are normal, but I hid 50 "attack" logs inside.
* **Finds the Hack:** I wrote a few SQL queries to scan the logs and find the exact moment the pump and valve states didn't match.

## How to run it
1. Run `python generate_logs.py` to get the SQL file.
2. Open pgAdmin (PostgreSQL) and run the `db_schema.sql` code to make the tables.
3. Run the import script to load the data.
4. Check `forensic_analysis.sql` to see the queries I used to find the bad IP address.

## What I learned
* How Modbus function codes work (like reading vs writing to a coil).
* That firewalls can't always stop these attacks because the commands look valid on the network.
* How to use SQL Window Functions to check two devices at the same timestamp.