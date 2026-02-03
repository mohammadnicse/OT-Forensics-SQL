DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS device_registry;

CREATE TABLE device_registry (
    device_id VARCHAR(10) PRIMARY KEY, 
    device_type VARCHAR(20),           
    location_stage VARCHAR(50),        
    description TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    device_id VARCHAR(10) REFERENCES device_registry(device_id),
    function_code INT,                 
    register_value FLOAT,              
    ip_source VARCHAR(15),             
    is_anomaly BOOLEAN DEFAULT FALSE   
);

INSERT INTO device_registry (device_id, device_type, location_stage, description) VALUES
('LIT101', 'Sensor', 'Stage 1', 'Level Indicator Transmitter - Raw Water Tank'),
('MV101', 'Valve', 'Stage 1', 'Motorized Valve - Inlet Pipe'),
('P101',  'Pump',  'Stage 1', 'Primary Pump - Tank Outflow'),
('FIT101', 'Sensor', 'Stage 1', 'Flow Indicator Transmitter');