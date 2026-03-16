// Research Orchestrator
// Coordinates multiple subagents for comprehensive research

const { spawn } = require('child_process');

const SUBAGENT_SCRIPT = './subagent-researcher.js';

// Spawn a subagent for a specific research angle
function spawnResearcher(topic, angle) {
    return new Promise((resolve, reject) => {
        console.log(`Spawning researcher for: ${angle}`);
        
        // In OpenClaw, this would use sessions_spawn
        const child = spawn('node', [SUBAGENT_SCRIPT, topic, angle], {
            stdio: ['ignore', 'pipe', 'pipe']
        });
        
        let output = '';
        child.stdout.on('data', data => output += data);
        child.on('close', code => {
            if (code === 0) resolve(JSON.parse(output));
            else reject(new Error(`Subagent failed with code ${code}`));
        });
    });
}

// Main orchestration
async function main() {
    const topic = process.argv[2];
    if (!topic) {
        console.log('Usage: node research-orchestrator.js "topic"');
        process.exit(1);
    }
    
    const angles = [
        'Historical context',
        'Current state and recent developments',
        'Key players and stakeholders',
        'Future predictions and trends'
    ];
    
    console.log(`Researching: ${topic}`);
    console.log(`Spawning ${angles.length} subagents...\n`);
    
    // Parallel execution
    const results = await Promise.all(
        angles.map(angle => spawnResearcher(topic, angle))
    );
    
    // Synthesize results
    const report = {
        topic,
        timestamp: new Date().toISOString(),
        sections: results
    };
    
    console.log('\n=== RESEARCH REPORT ===');
    console.log(JSON.stringify(report, null, 2));
    
    // Save to file
    const fs = require('fs');
    fs.writeFileSync(
        `research-${Date.now()}.json`,
        JSON.stringify(report, null, 2)
    );
}

if (require.main === module) {
    main().catch(console.error);
}