// Subagent Researcher
// Individual research worker spawned by orchestrator

async function researchTopic(topic, angle) {
    // Use web_search to gather information
    console.log(`Researching: ${topic} - ${angle}`);
    
    // This would use OpenClaw's web_search tool
    // const results = await web_search({ query: `${topic} ${angle}` });
    
    return {
        angle,
        findings: [
            `Finding 1 about ${topic}`,
            `Finding 2 about ${angle}`
        ],
        sources: ['example.com', 'source.org']
    };
}

// Run if called with arguments
if (process.argv.length >= 4) {
    const topic = process.argv[2];
    const angle = process.argv[3];
    
    researchTopic(topic, angle)
        .then(result => console.log(JSON.stringify(result)))
        .catch(err => {
            console.error(err);
            process.exit(1);
        });
}