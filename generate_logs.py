import random
import datetime

# Configuration
TOTAL_LOGS = 1000
ATTACK_START_INDEX = 800
DEVICES = ['LIT101', 'MV101', 'P101', 'FIT101']
IPS = ['192.168.1.10', '192.168.1.11', '192.168.1.12'] 
HACKER_IP = '10.0.0.66' 

# Open a .sql file this time
with open('import_data.sql', 'w', encoding='utf-8') as f:
    f.write("DELETE FROM audit_logs;\n") # Clear old data
    f.write("INSERT INTO audit_logs (log_id, timestamp, device_id, function_code, register_value, ip_source) VALUES \n")

    current_time = datetime.datetime.now() - datetime.timedelta(hours=24)

    # Simulation Loop
    for i in range(1, TOTAL_LOGS + 1):
        current_time += datetime.timedelta(seconds=random.randint(5, 10))
        timestamp_str = current_time.strftime('%Y-%m-%d %H:%M:%S')

        device = random.choice(DEVICES)
        ip = random.choice(IPS)
        func_code = random.choice([1, 3, 5]) 
        
        if device in ['P101', 'MV101']:
            value = random.choice([0, 1])
        else:
            value = random.uniform(400, 800)

        # ATTACK SCENARIO
        if i >= ATTACK_START_INDEX and i < ATTACK_START_INDEX + 50:
            ip = HACKER_IP
            if i % 2 == 0:
                device = 'MV101'; func_code = 5; value = 0     
            else:
                device = 'P101'; func_code = 5; value = 1     

        # Format as SQL Values
        # Note: We use parentheses ( ) for SQL, not commas alone
        row = f"({i}, '{timestamp_str}', '{device}', {func_code}, {value:.2f}, '{ip}')"
        
        if i < TOTAL_LOGS:
            f.write(row + ",\n") # Comma for next row
        else:
            f.write(row + ";\n") # Semicolon for end of list

print("Done! Created 'import_data.sql'")