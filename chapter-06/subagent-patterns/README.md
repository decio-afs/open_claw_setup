# Subagent Patterns

Parallel processing patterns using OpenClaw subagents.

## Parallel Processing

Distribute work across multiple agents for faster execution.

## Example: Batch Processing

```javascript
const tasks = items.map(item => 
    sessions_spawn({
        task: `Process: ${item}`,
        timeout: 120000
    })
);

const results = await Promise.all(tasks);
```

## See Also

- `parallel-processing.js` - Complete example