// Parallel Processing Pattern
// Distribute tasks across multiple subagents

const { sessions_spawn } = require('openclaw-tools');

async function parallelProcess(items, processFn, concurrency = 5) {
    const results = [];
    const executing = [];
    
    for (const item of items) {
        const promise = processFn(item).then(result => {
            results.push({ item, result, status: 'success' });
            return result;
        }).catch(error => {
            results.push({ item, error: error.message, status: 'error' });
        });
        
        executing.push(promise);
        
        if (executing.length >= concurrency) {
            await Promise.race(executing);
            executing.splice(executing.findIndex(p => p === promise), 1);
        }
    }
    
    await Promise.all(executing);
    return results;
}

// Example: Process multiple URLs in parallel
async function processUrls(urls) {
    return parallelProcess(urls, async (url) => {
        // Spawn a subagent for each URL
        const result = await sessions_spawn({
            task: `Fetch and analyze: ${url}`,
            timeout: 60000
        });
        return result;
    });
}

// Example usage
if (require.main === module) {
    const urls = process.argv.slice(2);
    processUrls(urls).then(results => {
        console.log(JSON.stringify(results, null, 2));
    });
}

module.exports = { parallelProcess, processUrls };