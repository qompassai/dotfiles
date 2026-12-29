import { tool } from '@opencode-ai/plugin'

export default tool({
    description: 'Return basic information about the current OpenCode session',

    args: {
        includeGit: tool.schema
            .boolean()
            .default(true)
            .describe('Include the current Git branch'),
    },

    async execute(args, context) {
        const branch = args.includeGit
            ? (await Bun.$`git -C ${context.worktree} branch --show-current`
                  .quiet()
                  .text())
                  .trim()
            : null

        return JSON.stringify(
            {
                agent: context.agent,
                branch,
                directory: context.directory,
                messageID: context.messageID,
                sessionID: context.sessionID,
                worktree: context.worktree,
            },
            null,
            2,
        )
    },
})
