-- CreateTable
CREATE TABLE "User" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "username" TEXT,
    "passwordHash" TEXT,
    "githubId" TEXT,
    "avatar" TEXT,
    "emailVerified" BOOLEAN NOT NULL DEFAULT false,
    "emailVerificationToken" TEXT,
    "passwordResetToken" TEXT,
    "passwordResetExpires" TIMESTAMP(3),
    "role" TEXT NOT NULL DEFAULT 'user',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "lastLogin" TIMESTAMP(3),
    "lastPasswordChange" TIMESTAMP(3),
    "isActive" BOOLEAN NOT NULL DEFAULT true,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Conversation" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "userId" TEXT NOT NULL,
    "documentId" TEXT,

    CONSTRAINT "Conversation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Message" (
    "id" TEXT NOT NULL,
    "role" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "citations" JSONB,
    "conversationId" TEXT NOT NULL,

    CONSTRAINT "Message_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Memory" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "ownerId" TEXT NOT NULL,
    "scope" TEXT NOT NULL DEFAULT 'USER',
    "importance" DOUBLE PRECISION NOT NULL DEFAULT 0.5,
    "pinned" BOOLEAN NOT NULL DEFAULT false,
    "confidence" DOUBLE PRECISION NOT NULL DEFAULT 1.0,
    "frequency" INTEGER NOT NULL DEFAULT 0,
    "decay" DOUBLE PRECISION NOT NULL DEFAULT 0.0,
    "source" TEXT,
    "tags" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "relationships" JSONB NOT NULL DEFAULT '[]',
    "embedding" JSONB,
    "embeddingModel" TEXT,
    "embeddingDim" INTEGER,
    "contentHash" TEXT,
    "version" INTEGER NOT NULL DEFAULT 1,
    "score" DOUBLE PRECISION NOT NULL DEFAULT 0.5,
    "deletedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "lastAccessed" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "projectId" TEXT,
    "conversationId" TEXT,
    "agentType" TEXT,
    "workflowId" TEXT,
    "documentId" TEXT,
    "workspaceId" TEXT,
    "collectionId" TEXT,

    CONSTRAINT "Memory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MemoryVersion" (
    "id" TEXT NOT NULL,
    "memoryId" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "version" INTEGER NOT NULL,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "MemoryVersion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MemoryEdge" (
    "id" TEXT NOT NULL,
    "fromId" TEXT NOT NULL,
    "toId" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "weight" DOUBLE PRECISION NOT NULL DEFAULT 1.0,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "ownerId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "MemoryEdge_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MemoryCollection" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "color" TEXT,
    "isShared" BOOLEAN NOT NULL DEFAULT false,
    "ownerId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "MemoryCollection_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MemoryCollectionItem" (
    "id" TEXT NOT NULL,
    "collectionId" TEXT NOT NULL,
    "memoryId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "MemoryCollectionItem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MemoryAccessLog" (
    "id" TEXT NOT NULL,
    "memoryId" TEXT,
    "ownerId" TEXT NOT NULL,
    "action" TEXT NOT NULL,
    "query" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "MemoryAccessLog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Skill" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "prompt" TEXT NOT NULL,
    "enabled" BOOLEAN NOT NULL DEFAULT true,
    "category" TEXT NOT NULL DEFAULT 'Custom',
    "usageCount" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "userId" TEXT NOT NULL,

    CONSTRAINT "Skill_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Workflow" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT NOT NULL DEFAULT '',
    "prompt" TEXT NOT NULL DEFAULT '',
    "definition" JSONB NOT NULL DEFAULT '{"nodes":[],"edges":[],"groups":[],"viewport":{"x":0,"y":0,"zoom":1}}',
    "status" TEXT NOT NULL DEFAULT 'draft',
    "version" INTEGER NOT NULL DEFAULT 1,
    "publishedAt" TIMESTAMP(3),
    "enabled" BOOLEAN NOT NULL DEFAULT true,
    "projectId" TEXT,
    "tags" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "variables" JSONB NOT NULL DEFAULT '{}',
    "secrets" JSONB NOT NULL DEFAULT '{}',
    "settings" JSONB NOT NULL DEFAULT '{}',
    "permissions" JSONB NOT NULL DEFAULT '{}',
    "isTemplate" BOOLEAN NOT NULL DEFAULT false,
    "isShared" BOOLEAN NOT NULL DEFAULT false,
    "shareToken" TEXT,
    "clonedFromId" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "lastRunAt" TIMESTAMP(3),
    "runCount" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "userId" TEXT NOT NULL,

    CONSTRAINT "Workflow_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WorkflowVersion" (
    "id" TEXT NOT NULL,
    "workflowId" TEXT NOT NULL,
    "version" INTEGER NOT NULL,
    "definition" JSONB NOT NULL,
    "variables" JSONB NOT NULL DEFAULT '{}',
    "changelog" TEXT,
    "publishedBy" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "WorkflowVersion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WorkflowNode" (
    "id" TEXT NOT NULL,
    "workflowId" TEXT NOT NULL,
    "nodeKey" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "label" TEXT NOT NULL DEFAULT '',
    "config" JSONB NOT NULL DEFAULT '{}',
    "positionX" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "positionY" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "width" DOUBLE PRECISION,
    "height" DOUBLE PRECISION,
    "groupId" TEXT,
    "retryPolicy" JSONB NOT NULL DEFAULT '{}',
    "timeoutMs" INTEGER,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "WorkflowNode_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WorkflowEdge" (
    "id" TEXT NOT NULL,
    "workflowId" TEXT NOT NULL,
    "edgeKey" TEXT NOT NULL,
    "sourceKey" TEXT NOT NULL,
    "targetKey" TEXT NOT NULL,
    "sourceHandle" TEXT,
    "targetHandle" TEXT,
    "label" TEXT,
    "condition" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "WorkflowEdge_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WorkflowExecution" (
    "id" TEXT NOT NULL,
    "workflowId" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "status" TEXT NOT NULL DEFAULT 'QUEUED',
    "triggerType" TEXT NOT NULL DEFAULT 'manual',
    "triggerData" JSONB NOT NULL DEFAULT '{}',
    "definition" JSONB NOT NULL DEFAULT '{}',
    "inputs" JSONB NOT NULL DEFAULT '{}',
    "outputs" JSONB NOT NULL DEFAULT '{}',
    "variables" JSONB NOT NULL DEFAULT '{}',
    "context" JSONB NOT NULL DEFAULT '{}',
    "currentNodeKeys" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "error" TEXT,
    "errorNodeKey" TEXT,
    "cancelRequested" BOOLEAN NOT NULL DEFAULT false,
    "pauseRequested" BOOLEAN NOT NULL DEFAULT false,
    "approvalPending" JSONB,
    "checkpoint" JSONB,
    "metrics" JSONB NOT NULL DEFAULT '{}',
    "priority" INTEGER NOT NULL DEFAULT 0,
    "concurrencyKey" TEXT,
    "parentExecutionId" TEXT,
    "projectId" TEXT,
    "conversationId" TEXT,
    "startedAt" TIMESTAMP(3),
    "finishedAt" TIMESTAMP(3),
    "durationMs" INTEGER,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "WorkflowExecution_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WorkflowExecutionNode" (
    "id" TEXT NOT NULL,
    "executionId" TEXT NOT NULL,
    "nodeKey" TEXT NOT NULL,
    "nodeType" TEXT NOT NULL,
    "label" TEXT NOT NULL DEFAULT '',
    "status" TEXT NOT NULL DEFAULT 'PENDING',
    "attempt" INTEGER NOT NULL DEFAULT 0,
    "maxAttempts" INTEGER NOT NULL DEFAULT 1,
    "inputs" JSONB NOT NULL DEFAULT '{}',
    "outputs" JSONB NOT NULL DEFAULT '{}',
    "error" TEXT,
    "logs" JSONB NOT NULL DEFAULT '[]',
    "toolCalls" JSONB NOT NULL DEFAULT '[]',
    "agentActivity" JSONB NOT NULL DEFAULT '{}',
    "tokensUsed" INTEGER NOT NULL DEFAULT 0,
    "latencyMs" INTEGER,
    "memoryBytes" INTEGER,
    "startedAt" TIMESTAMP(3),
    "finishedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "WorkflowExecutionNode_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WorkflowArtifact" (
    "id" TEXT NOT NULL,
    "executionId" TEXT NOT NULL,
    "nodeKey" TEXT,
    "name" TEXT NOT NULL,
    "type" TEXT NOT NULL DEFAULT 'json',
    "mimeType" TEXT,
    "content" TEXT,
    "data" JSONB,
    "sizeBytes" INTEGER NOT NULL DEFAULT 0,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "WorkflowArtifact_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WorkflowCheckpoint" (
    "id" TEXT NOT NULL,
    "executionId" TEXT NOT NULL,
    "nodeKey" TEXT,
    "state" JSONB NOT NULL,
    "variables" JSONB NOT NULL DEFAULT '{}',
    "completedKeys" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "label" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "WorkflowCheckpoint_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WorkflowTrigger" (
    "id" TEXT NOT NULL,
    "workflowId" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "name" TEXT NOT NULL DEFAULT '',
    "enabled" BOOLEAN NOT NULL DEFAULT true,
    "config" JSONB NOT NULL DEFAULT '{}',
    "webhookSecret" TEXT,
    "lastFiredAt" TIMESTAMP(3),
    "fireCount" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "WorkflowTrigger_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WorkflowTemplate" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT NOT NULL DEFAULT '',
    "category" TEXT NOT NULL DEFAULT 'general',
    "definition" JSONB NOT NULL,
    "variables" JSONB NOT NULL DEFAULT '{}',
    "tags" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "isBuiltin" BOOLEAN NOT NULL DEFAULT false,
    "usageCount" INTEGER NOT NULL DEFAULT 0,
    "thumbnail" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "userId" TEXT,

    CONSTRAINT "WorkflowTemplate_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WorkflowSchedule" (
    "id" TEXT NOT NULL,
    "workflowId" TEXT NOT NULL,
    "cron" TEXT,
    "timezone" TEXT NOT NULL DEFAULT 'UTC',
    "enabled" BOOLEAN NOT NULL DEFAULT true,
    "oneShotAt" TIMESTAMP(3),
    "delayMs" INTEGER,
    "inputs" JSONB NOT NULL DEFAULT '{}',
    "nextRunAt" TIMESTAMP(3),
    "lastRunAt" TIMESTAMP(3),
    "lastStatus" TEXT,
    "missedRecovery" BOOLEAN NOT NULL DEFAULT true,
    "runCount" INTEGER NOT NULL DEFAULT 0,
    "maxRuns" INTEGER,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "WorkflowSchedule_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WorkflowMetric" (
    "id" TEXT NOT NULL,
    "workflowId" TEXT,
    "executionId" TEXT,
    "name" TEXT NOT NULL,
    "value" DOUBLE PRECISION NOT NULL,
    "unit" TEXT,
    "tags" JSONB NOT NULL DEFAULT '{}',
    "recordedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "WorkflowMetric_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Document" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "path" TEXT NOT NULL,
    "content" TEXT NOT NULL DEFAULT '',
    "mimeType" TEXT,
    "fileType" TEXT,
    "fileSize" INTEGER NOT NULL DEFAULT 0,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "indexProgress" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "indexError" TEXT,
    "pageCount" INTEGER,
    "tokenCount" INTEGER NOT NULL DEFAULT 0,
    "chunkCount" INTEGER NOT NULL DEFAULT 0,
    "contentHash" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "version" INTEGER NOT NULL DEFAULT 1,
    "deletedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "userId" TEXT NOT NULL,
    "projectId" TEXT,
    "workspaceId" TEXT,

    CONSTRAINT "Document_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "DocumentChunk" (
    "id" TEXT NOT NULL,
    "documentId" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "chunkIndex" INTEGER NOT NULL,
    "tokenCount" INTEGER NOT NULL DEFAULT 0,
    "contentHash" TEXT,
    "embedding" JSONB,
    "embeddingModel" TEXT,
    "embeddingDim" INTEGER,
    "pageStart" INTEGER,
    "pageEnd" INTEGER,
    "lineStart" INTEGER,
    "lineEnd" INTEGER,
    "heading" TEXT,
    "chunkType" TEXT NOT NULL DEFAULT 'semantic',
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "parentChunkId" TEXT,
    "version" INTEGER NOT NULL DEFAULT 1,
    "deletedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "DocumentChunk_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "IndexJob" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "documentId" TEXT,
    "type" TEXT NOT NULL DEFAULT 'index',
    "status" TEXT NOT NULL DEFAULT 'queued',
    "progress" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "stage" TEXT,
    "error" TEXT,
    "retries" INTEGER NOT NULL DEFAULT 0,
    "maxRetries" INTEGER NOT NULL DEFAULT 3,
    "payload" JSONB NOT NULL DEFAULT '{}',
    "result" JSONB,
    "startedAt" TIMESTAMP(3),
    "finishedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "IndexJob_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Setting" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "defaultProvider" TEXT NOT NULL DEFAULT 'openrouter',
    "defaultModel" TEXT NOT NULL DEFAULT 'meta-llama/llama-3.3-70b-instruct',
    "autoMemorySave" BOOLEAN NOT NULL DEFAULT true,
    "autoSkillRouting" BOOLEAN NOT NULL DEFAULT true,
    "webSearchDefault" BOOLEAN NOT NULL DEFAULT false,
    "streamingEnabled" BOOLEAN NOT NULL DEFAULT true,
    "temperature" DOUBLE PRECISION NOT NULL DEFAULT 0.7,
    "maxContext" INTEGER NOT NULL DEFAULT 20,
    "maxTokens" INTEGER NOT NULL DEFAULT 4096,
    "embeddingProvider" TEXT NOT NULL DEFAULT 'openrouter',
    "embeddingModel" TEXT NOT NULL DEFAULT 'openai/text-embedding-3-small',
    "appearance" JSONB NOT NULL DEFAULT '{"theme":"dark","accentColor":"#F15B42","layout":"comfortable","sidebarCollapsed":false,"fontSize":"medium"}',
    "notifications" JSONB NOT NULL DEFAULT '{"emailNotifications":true,"aiTaskNotifications":true,"workflowCompletion":true,"securityAlerts":true,"marketingEmails":false}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Setting_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Integration" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "provider" TEXT NOT NULL,
    "apiKeyEncrypted" TEXT NOT NULL,
    "keyHint" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'connected',
    "lastTestedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Integration_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RefreshToken" (
    "id" TEXT NOT NULL,
    "token" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "expiresAt" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "revoked" BOOLEAN NOT NULL DEFAULT false,

    CONSTRAINT "RefreshToken_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Session" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "userAgent" TEXT,
    "ipAddress" TEXT,
    "browser" TEXT,
    "os" TEXT,
    "device" TEXT DEFAULT 'desktop',
    "location" TEXT,
    "lastActive" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Session_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Project" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "framework" TEXT NOT NULL DEFAULT 'react',
    "status" TEXT NOT NULL DEFAULT 'idle',
    "isFavorite" BOOLEAN NOT NULL DEFAULT false,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "lastOpenedAt" TIMESTAMP(3),
    "layout" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "userId" TEXT NOT NULL,

    CONSTRAINT "Project_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TerminalSession" (
    "id" TEXT NOT NULL,
    "projectId" TEXT NOT NULL,
    "name" TEXT NOT NULL DEFAULT 'bash',
    "cwd" TEXT,
    "cols" INTEGER NOT NULL DEFAULT 80,
    "rows" INTEGER NOT NULL DEFAULT 24,
    "history" JSONB NOT NULL DEFAULT '[]',
    "active" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "TerminalSession_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CodeRun" (
    "id" TEXT NOT NULL,
    "projectId" TEXT NOT NULL,
    "command" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'running',
    "exitCode" INTEGER,
    "startedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "finishedAt" TIMESTAMP(3),
    "durationMs" INTEGER,
    "output" TEXT NOT NULL DEFAULT '',
    "projectType" TEXT,

    CONSTRAINT "CodeRun_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "EditorTab" (
    "id" TEXT NOT NULL,
    "projectId" TEXT NOT NULL,
    "fileId" TEXT NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT false,
    "viewGroup" TEXT NOT NULL DEFAULT 'main',
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "EditorTab_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ProjectFile" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "path" TEXT NOT NULL,
    "content" TEXT NOT NULL DEFAULT '',
    "isFolder" BOOLEAN NOT NULL DEFAULT false,
    "parentId" TEXT,
    "projectId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ProjectFile_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ProjectLog" (
    "id" TEXT NOT NULL,
    "projectId" TEXT NOT NULL,
    "level" TEXT NOT NULL DEFAULT 'info',
    "source" TEXT NOT NULL DEFAULT 'system',
    "message" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ProjectLog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AiExecution" (
    "id" TEXT NOT NULL,
    "projectId" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'running',
    "currentStage" TEXT,
    "stages" JSONB NOT NULL DEFAULT '[]',
    "summary" TEXT,
    "tokensUsed" INTEGER NOT NULL DEFAULT 0,
    "promptTokens" INTEGER NOT NULL DEFAULT 0,
    "completionTokens" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AiExecution_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AgentExecution" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "conversationId" TEXT,
    "projectId" TEXT,
    "messageId" TEXT,
    "status" TEXT NOT NULL DEFAULT 'QUEUED',
    "intent" TEXT,
    "plan" JSONB,
    "agentTree" JSONB NOT NULL DEFAULT '[]',
    "finalOutput" TEXT,
    "error" TEXT,
    "cancelRequested" BOOLEAN NOT NULL DEFAULT false,
    "maxRetries" INTEGER NOT NULL DEFAULT 2,
    "timeoutMs" INTEGER NOT NULL DEFAULT 300000,
    "promptTokens" INTEGER NOT NULL DEFAULT 0,
    "completionTokens" INTEGER NOT NULL DEFAULT 0,
    "totalTokens" INTEGER NOT NULL DEFAULT 0,
    "estimatedCost" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "contextSize" INTEGER NOT NULL DEFAULT 0,
    "startedAt" TIMESTAMP(3),
    "finishedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AgentExecution_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AgentStep" (
    "id" TEXT NOT NULL,
    "executionId" TEXT NOT NULL,
    "taskId" TEXT,
    "agentType" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "priority" INTEGER NOT NULL DEFAULT 0,
    "complexity" TEXT,
    "dependencies" JSONB NOT NULL DEFAULT '[]',
    "requiredTools" JSONB NOT NULL DEFAULT '[]',
    "expectedOutputs" JSONB NOT NULL DEFAULT '[]',
    "input" JSONB,
    "output" TEXT,
    "reasoning" TEXT,
    "prompt" TEXT,
    "error" TEXT,
    "retryCount" INTEGER NOT NULL DEFAULT 0,
    "maxRetries" INTEGER NOT NULL DEFAULT 2,
    "promptTokens" INTEGER NOT NULL DEFAULT 0,
    "completionTokens" INTEGER NOT NULL DEFAULT 0,
    "totalTokens" INTEGER NOT NULL DEFAULT 0,
    "estimatedCost" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "startedAt" TIMESTAMP(3),
    "finishedAt" TIMESTAMP(3),
    "durationMs" INTEGER,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AgentStep_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AgentToolCall" (
    "id" TEXT NOT NULL,
    "executionId" TEXT NOT NULL,
    "stepId" TEXT,
    "agentType" TEXT,
    "toolName" TEXT NOT NULL,
    "arguments" JSONB NOT NULL DEFAULT '{}',
    "result" JSONB,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "error" TEXT,
    "durationMs" INTEGER,
    "startedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "finishedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AgentToolCall_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AgentLog" (
    "id" TEXT NOT NULL,
    "executionId" TEXT NOT NULL,
    "stepId" TEXT,
    "level" TEXT NOT NULL DEFAULT 'info',
    "agentType" TEXT,
    "event" TEXT,
    "message" TEXT NOT NULL,
    "data" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AgentLog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AgentMetric" (
    "id" TEXT NOT NULL,
    "executionId" TEXT NOT NULL,
    "key" TEXT NOT NULL,
    "value" DOUBLE PRECISION NOT NULL,
    "unit" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AgentMetric_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AgentStateTransition" (
    "id" TEXT NOT NULL,
    "executionId" TEXT NOT NULL,
    "fromState" TEXT,
    "toState" TEXT NOT NULL,
    "reason" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AgentStateTransition_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "category" TEXT NOT NULL,
    "version" TEXT NOT NULL DEFAULT '1.0.0',
    "schema" JSONB NOT NULL DEFAULT '{}',
    "permissions" JSONB NOT NULL DEFAULT '[]',
    "timeout" INTEGER NOT NULL DEFAULT 30000,
    "retries" INTEGER NOT NULL DEFAULT 1,
    "source" TEXT NOT NULL DEFAULT 'builtin',
    "pluginId" TEXT,
    "mcpServerId" TEXT,
    "enabled" BOOLEAN NOT NULL DEFAULT true,
    "dangerous" BOOLEAN NOT NULL DEFAULT false,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ToolExecution" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "toolVersion" TEXT,
    "userId" TEXT,
    "agentExecutionId" TEXT,
    "agentStepId" TEXT,
    "agentType" TEXT,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "inputs" JSONB NOT NULL DEFAULT '{}',
    "validatedArgs" JSONB NOT NULL DEFAULT '{}',
    "output" JSONB,
    "error" TEXT,
    "errorCode" TEXT,
    "durationMs" INTEGER,
    "latencyMs" INTEGER,
    "retries" INTEGER NOT NULL DEFAULT 0,
    "cached" BOOLEAN NOT NULL DEFAULT false,
    "tokenUsage" INTEGER NOT NULL DEFAULT 0,
    "cost" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "startedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "finishedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ToolExecution_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ToolPermission" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "userId" TEXT,
    "agentType" TEXT,
    "executionId" TEXT,
    "required" JSONB NOT NULL DEFAULT '[]',
    "granted" JSONB NOT NULL DEFAULT '[]',
    "allowed" BOOLEAN NOT NULL DEFAULT false,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ToolPermission_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ToolMetric" (
    "id" TEXT NOT NULL,
    "toolId" TEXT,
    "key" TEXT NOT NULL,
    "value" DOUBLE PRECISION NOT NULL,
    "unit" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ToolMetric_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ToolLog" (
    "id" TEXT NOT NULL,
    "executionId" TEXT NOT NULL,
    "toolId" TEXT,
    "level" TEXT NOT NULL DEFAULT 'info',
    "message" TEXT NOT NULL,
    "data" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ToolLog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ToolUsage" (
    "id" TEXT NOT NULL,
    "toolId" TEXT,
    "userId" TEXT,
    "durationMs" INTEGER NOT NULL DEFAULT 0,
    "success" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ToolUsage_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ProjectDiff" (
    "id" TEXT NOT NULL,
    "projectId" TEXT NOT NULL,
    "fileId" TEXT,
    "filePath" TEXT NOT NULL,
    "before" TEXT NOT NULL DEFAULT '',
    "after" TEXT NOT NULL DEFAULT '',
    "status" TEXT NOT NULL DEFAULT 'pending',
    "reason" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ProjectDiff_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ContextSession" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "conversationId" TEXT,
    "projectId" TEXT,
    "agentExecutionId" TEXT,
    "agentType" TEXT,
    "query" TEXT NOT NULL,
    "modelLimit" INTEGER NOT NULL DEFAULT 128000,
    "tokenBudget" INTEGER NOT NULL DEFAULT 6000,
    "usedTokens" INTEGER NOT NULL DEFAULT 0,
    "compressionRatio" DOUBLE PRECISION NOT NULL DEFAULT 1.0,
    "allocation" JSONB NOT NULL DEFAULT '{}',
    "dropped" JSONB NOT NULL DEFAULT '[]',
    "reasoningPath" JSONB NOT NULL DEFAULT '[]',
    "graph" JSONB NOT NULL DEFAULT '{}',
    "status" TEXT NOT NULL DEFAULT 'built',
    "durationMs" INTEGER,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ContextSession_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RetrievedContext" (
    "id" TEXT NOT NULL,
    "sessionId" TEXT NOT NULL,
    "source" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "sourceId" TEXT,
    "content" TEXT NOT NULL,
    "score" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reason" TEXT,
    "tokenCount" INTEGER NOT NULL DEFAULT 0,
    "selected" BOOLEAN NOT NULL DEFAULT true,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "timestamp" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RetrievedContext_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ContextScore" (
    "id" TEXT NOT NULL,
    "sessionId" TEXT NOT NULL,
    "itemKey" TEXT NOT NULL,
    "similarity" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "recency" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "importance" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "frequency" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "confidence" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "agentRelevance" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "projectRelevance" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "pinned" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "collectionWeight" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "executionSuccess" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "finalScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "factors" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ContextScore_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ContextSummary" (
    "id" TEXT NOT NULL,
    "sessionId" TEXT,
    "userId" TEXT NOT NULL,
    "conversationId" TEXT,
    "projectId" TEXT,
    "kind" TEXT NOT NULL DEFAULT 'conversation',
    "originalTokens" INTEGER NOT NULL DEFAULT 0,
    "summaryTokens" INTEGER NOT NULL DEFAULT 0,
    "summary" TEXT NOT NULL,
    "sourceIds" JSONB NOT NULL DEFAULT '[]',
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ContextSummary_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CompressionHistory" (
    "id" TEXT NOT NULL,
    "sessionId" TEXT NOT NULL,
    "method" TEXT NOT NULL,
    "inputTokens" INTEGER NOT NULL DEFAULT 0,
    "outputTokens" INTEGER NOT NULL DEFAULT 0,
    "ratio" DOUBLE PRECISION NOT NULL DEFAULT 1.0,
    "details" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CompressionHistory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RankingMetrics" (
    "id" TEXT NOT NULL,
    "sessionId" TEXT NOT NULL,
    "key" TEXT NOT NULL,
    "value" DOUBLE PRECISION NOT NULL,
    "unit" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "RankingMetrics_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "KnowledgeNode" (
    "id" TEXT NOT NULL,
    "ownerId" TEXT NOT NULL,
    "sourceType" TEXT NOT NULL,
    "sourceId" TEXT,
    "content" TEXT NOT NULL,
    "contentHash" TEXT,
    "scope" TEXT NOT NULL DEFAULT 'USER',
    "importance" DOUBLE PRECISION NOT NULL DEFAULT 0.5,
    "pinned" BOOLEAN NOT NULL DEFAULT false,
    "confidence" DOUBLE PRECISION NOT NULL DEFAULT 1.0,
    "frequency" INTEGER NOT NULL DEFAULT 0,
    "decay" DOUBLE PRECISION NOT NULL DEFAULT 0.0,
    "archived" BOOLEAN NOT NULL DEFAULT false,
    "tags" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "tokenCount" INTEGER NOT NULL DEFAULT 0,
    "projectId" TEXT,
    "conversationId" TEXT,
    "documentId" TEXT,
    "agentType" TEXT,
    "workspaceId" TEXT,
    "collectionId" TEXT,
    "parentId" TEXT,
    "embeddingId" TEXT,
    "deletedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "lastAccessed" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "KnowledgeNode_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "KnowledgeEdge" (
    "id" TEXT NOT NULL,
    "fromId" TEXT NOT NULL,
    "toId" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "weight" DOUBLE PRECISION NOT NULL DEFAULT 1.0,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "ownerId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "KnowledgeEdge_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Embedding" (
    "id" TEXT NOT NULL,
    "contentHash" TEXT NOT NULL,
    "model" TEXT NOT NULL,
    "provider" TEXT NOT NULL,
    "dimension" INTEGER NOT NULL DEFAULT 1536,
    "version" INTEGER NOT NULL DEFAULT 1,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Embedding_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "EmbeddingVersion" (
    "id" TEXT NOT NULL,
    "embeddingId" TEXT NOT NULL,
    "version" INTEGER NOT NULL,
    "model" TEXT NOT NULL,
    "provider" TEXT NOT NULL,
    "dimension" INTEGER NOT NULL,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "EmbeddingVersion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Retrieval" (
    "id" TEXT NOT NULL,
    "ownerId" TEXT NOT NULL,
    "query" TEXT NOT NULL,
    "mode" TEXT NOT NULL DEFAULT 'hybrid',
    "topK" INTEGER NOT NULL DEFAULT 10,
    "threshold" DOUBLE PRECISION NOT NULL DEFAULT 0.12,
    "resultCount" INTEGER NOT NULL DEFAULT 0,
    "latencyMs" INTEGER,
    "indexUsed" TEXT,
    "embeddingModel" TEXT,
    "distanceMetric" TEXT NOT NULL DEFAULT 'cosine',
    "filters" JSONB NOT NULL DEFAULT '{}',
    "results" JSONB NOT NULL DEFAULT '[]',
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Retrieval_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SearchHistory" (
    "id" TEXT NOT NULL,
    "ownerId" TEXT NOT NULL,
    "query" TEXT NOT NULL,
    "mode" TEXT NOT NULL DEFAULT 'hybrid',
    "resultCount" INTEGER NOT NULL DEFAULT 0,
    "latencyMs" INTEGER,
    "filters" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "SearchHistory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Citation" (
    "id" TEXT NOT NULL,
    "retrievalId" TEXT,
    "nodeId" TEXT,
    "sourceType" TEXT NOT NULL,
    "sourceId" TEXT,
    "content" TEXT NOT NULL,
    "confidence" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "similarity" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "page" INTEGER,
    "chunkIndex" INTEGER,
    "documentName" TEXT,
    "filePath" TEXT,
    "repository" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Citation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "KnowledgeCollection" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "color" TEXT,
    "pinned" BOOLEAN NOT NULL DEFAULT false,
    "isShared" BOOLEAN NOT NULL DEFAULT false,
    "ownerId" TEXT NOT NULL,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "KnowledgeCollection_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "GraphMetrics" (
    "id" TEXT NOT NULL,
    "ownerId" TEXT NOT NULL,
    "nodeCount" INTEGER NOT NULL DEFAULT 0,
    "edgeCount" INTEGER NOT NULL DEFAULT 0,
    "avgDegree" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "density" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "clusters" INTEGER NOT NULL DEFAULT 0,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "computedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "GraphMetrics_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "KnowledgeJob" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'queued',
    "progress" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "stage" TEXT,
    "error" TEXT,
    "retries" INTEGER NOT NULL DEFAULT 0,
    "maxRetries" INTEGER NOT NULL DEFAULT 3,
    "payload" JSONB NOT NULL DEFAULT '{}',
    "result" JSONB,
    "deadLetter" BOOLEAN NOT NULL DEFAULT false,
    "startedAt" TIMESTAMP(3),
    "finishedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "KnowledgeJob_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Repository" (
    "id" TEXT NOT NULL,
    "projectId" TEXT NOT NULL,
    "ownerId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "rootPath" TEXT,
    "languageStats" JSONB NOT NULL DEFAULT '{}',
    "techInventory" JSONB NOT NULL DEFAULT '[]',
    "healthScore" DOUBLE PRECISION NOT NULL DEFAULT 100,
    "indexStatus" TEXT NOT NULL DEFAULT 'idle',
    "indexProgress" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "filesIndexed" INTEGER NOT NULL DEFAULT 0,
    "symbolsIndexed" INTEGER NOT NULL DEFAULT 0,
    "depsIndexed" INTEGER NOT NULL DEFAULT 0,
    "lastIndexedAt" TIMESTAMP(3),
    "indexError" TEXT,
    "summary" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Repository_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RepositoryFile" (
    "id" TEXT NOT NULL,
    "repositoryId" TEXT NOT NULL,
    "projectFileId" TEXT,
    "path" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "extension" TEXT,
    "language" TEXT,
    "isFolder" BOOLEAN NOT NULL DEFAULT false,
    "parentPath" TEXT,
    "contentHash" TEXT,
    "sizeBytes" INTEGER NOT NULL DEFAULT 0,
    "lineCount" INTEGER NOT NULL DEFAULT 0,
    "complexity" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "exports" JSONB NOT NULL DEFAULT '[]',
    "imports" JSONB NOT NULL DEFAULT '[]',
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "indexedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "RepositoryFile_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Symbol" (
    "id" TEXT NOT NULL,
    "repositoryId" TEXT NOT NULL,
    "fileId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "kind" TEXT NOT NULL,
    "signature" TEXT,
    "startLine" INTEGER NOT NULL DEFAULT 1,
    "endLine" INTEGER NOT NULL DEFAULT 1,
    "startCol" INTEGER NOT NULL DEFAULT 0,
    "endCol" INTEGER NOT NULL DEFAULT 0,
    "exported" BOOLEAN NOT NULL DEFAULT false,
    "visibility" TEXT NOT NULL DEFAULT 'public',
    "parentSymbol" TEXT,
    "documentation" TEXT,
    "typeInfo" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Symbol_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Reference" (
    "id" TEXT NOT NULL,
    "repositoryId" TEXT NOT NULL,
    "fromSymbolId" TEXT,
    "toSymbolId" TEXT,
    "fileId" TEXT,
    "kind" TEXT NOT NULL,
    "name" TEXT,
    "line" INTEGER NOT NULL DEFAULT 1,
    "column" INTEGER NOT NULL DEFAULT 0,
    "context" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Reference_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Dependency" (
    "id" TEXT NOT NULL,
    "repositoryId" TEXT NOT NULL,
    "fromPath" TEXT NOT NULL,
    "toPath" TEXT NOT NULL,
    "kind" TEXT NOT NULL DEFAULT 'import',
    "specifier" TEXT,
    "isExternal" BOOLEAN NOT NULL DEFAULT false,
    "isCircular" BOOLEAN NOT NULL DEFAULT false,
    "weight" DOUBLE PRECISION NOT NULL DEFAULT 1,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Dependency_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ArchitectureSnapshot" (
    "id" TEXT NOT NULL,
    "repositoryId" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "summary" TEXT,
    "layers" JSONB NOT NULL DEFAULT '[]',
    "patterns" JSONB NOT NULL DEFAULT '[]',
    "conventions" JSONB NOT NULL DEFAULT '{}',
    "techStack" JSONB NOT NULL DEFAULT '[]',
    "diagrams" JSONB NOT NULL DEFAULT '{}',
    "violations" JSONB NOT NULL DEFAULT '[]',
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ArchitectureSnapshot_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CodeMetric" (
    "id" TEXT NOT NULL,
    "repositoryId" TEXT NOT NULL,
    "path" TEXT,
    "symbolName" TEXT,
    "metricType" TEXT NOT NULL,
    "value" DOUBLE PRECISION NOT NULL,
    "severity" TEXT NOT NULL DEFAULT 'info',
    "message" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CodeMetric_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ComponentGraph" (
    "id" TEXT NOT NULL,
    "repositoryId" TEXT NOT NULL,
    "nodes" JSONB NOT NULL DEFAULT '[]',
    "edges" JSONB NOT NULL DEFAULT '[]',
    "roots" JSONB NOT NULL DEFAULT '[]',
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "computedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ComponentGraph_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ApiGraph" (
    "id" TEXT NOT NULL,
    "repositoryId" TEXT NOT NULL,
    "routes" JSONB NOT NULL DEFAULT '[]',
    "handlers" JSONB NOT NULL DEFAULT '[]',
    "edges" JSONB NOT NULL DEFAULT '[]',
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "computedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ApiGraph_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CallGraph" (
    "id" TEXT NOT NULL,
    "repositoryId" TEXT NOT NULL,
    "nodes" JSONB NOT NULL DEFAULT '[]',
    "edges" JSONB NOT NULL DEFAULT '[]',
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "computedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CallGraph_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ImportGraph" (
    "id" TEXT NOT NULL,
    "repositoryId" TEXT NOT NULL,
    "nodes" JSONB NOT NULL DEFAULT '[]',
    "edges" JSONB NOT NULL DEFAULT '[]',
    "cycles" JSONB NOT NULL DEFAULT '[]',
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "computedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ImportGraph_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WorkspaceMemory" (
    "id" TEXT NOT NULL,
    "repositoryId" TEXT NOT NULL,
    "kind" TEXT NOT NULL,
    "key" TEXT NOT NULL,
    "value" JSONB NOT NULL DEFAULT '{}',
    "importance" DOUBLE PRECISION NOT NULL DEFAULT 0.5,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "WorkspaceMemory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RepoIndexJob" (
    "id" TEXT NOT NULL,
    "repositoryId" TEXT NOT NULL,
    "type" TEXT NOT NULL DEFAULT 'full',
    "status" TEXT NOT NULL DEFAULT 'queued',
    "progress" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "stage" TEXT,
    "filesTotal" INTEGER NOT NULL DEFAULT 0,
    "filesDone" INTEGER NOT NULL DEFAULT 0,
    "error" TEXT,
    "payload" JSONB NOT NULL DEFAULT '{}',
    "result" JSONB,
    "startedAt" TIMESTAMP(3),
    "finishedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "RepoIndexJob_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ObsTrace" (
    "id" TEXT NOT NULL,
    "traceId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "kind" TEXT NOT NULL DEFAULT 'execution',
    "status" TEXT NOT NULL DEFAULT 'running',
    "userId" TEXT,
    "projectId" TEXT,
    "conversationId" TEXT,
    "workflowId" TEXT,
    "workflowExecutionId" TEXT,
    "agentExecutionId" TEXT,
    "rootSpanId" TEXT,
    "startTime" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "endTime" TIMESTAMP(3),
    "durationMs" INTEGER,
    "error" TEXT,
    "retries" INTEGER NOT NULL DEFAULT 0,
    "attributes" JSONB NOT NULL DEFAULT '{}',
    "timeline" JSONB NOT NULL DEFAULT '[]',
    "compressed" BOOLEAN NOT NULL DEFAULT false,
    "redacted" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ObsTrace_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ObsSpan" (
    "id" TEXT NOT NULL,
    "spanId" TEXT NOT NULL,
    "traceId" TEXT NOT NULL,
    "parentSpanId" TEXT,
    "name" TEXT NOT NULL,
    "kind" TEXT NOT NULL DEFAULT 'internal',
    "status" TEXT NOT NULL DEFAULT 'running',
    "startTime" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "endTime" TIMESTAMP(3),
    "durationMs" INTEGER,
    "error" TEXT,
    "retries" INTEGER NOT NULL DEFAULT 0,
    "attributes" JSONB NOT NULL DEFAULT '{}',
    "events" JSONB NOT NULL DEFAULT '[]',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ObsSpan_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ObsPromptTrace" (
    "id" TEXT NOT NULL,
    "traceId" TEXT NOT NULL,
    "spanId" TEXT,
    "originalPrompt" TEXT,
    "systemPrompt" TEXT,
    "contextInjected" TEXT,
    "repositoryContext" TEXT,
    "retrievedMemories" JSONB NOT NULL DEFAULT '[]',
    "retrievedDocuments" JSONB NOT NULL DEFAULT '[]',
    "retrievedCode" JSONB NOT NULL DEFAULT '[]',
    "response" TEXT,
    "model" TEXT,
    "provider" TEXT,
    "temperature" DOUBLE PRECISION,
    "promptTokens" INTEGER NOT NULL DEFAULT 0,
    "completionTokens" INTEGER NOT NULL DEFAULT 0,
    "totalTokens" INTEGER NOT NULL DEFAULT 0,
    "estimatedCost" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "latencyMs" INTEGER,
    "streamingLatencyMs" INTEGER,
    "status" TEXT NOT NULL DEFAULT 'ok',
    "error" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ObsPromptTrace_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ObsToolTrace" (
    "id" TEXT NOT NULL,
    "traceId" TEXT NOT NULL,
    "spanId" TEXT,
    "toolExecutionId" TEXT,
    "toolName" TEXT NOT NULL,
    "category" TEXT,
    "arguments" JSONB NOT NULL DEFAULT '{}',
    "output" JSONB,
    "status" TEXT NOT NULL DEFAULT 'running',
    "error" TEXT,
    "durationMs" INTEGER,
    "retries" INTEGER NOT NULL DEFAULT 0,
    "cached" BOOLEAN NOT NULL DEFAULT false,
    "agentType" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ObsToolTrace_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ObsAgentTrace" (
    "id" TEXT NOT NULL,
    "traceId" TEXT NOT NULL,
    "spanId" TEXT,
    "agentExecutionId" TEXT,
    "agentStepId" TEXT,
    "agentType" TEXT NOT NULL,
    "orderIndex" INTEGER NOT NULL DEFAULT 0,
    "reasoning" TEXT,
    "delegation" JSONB,
    "status" TEXT NOT NULL DEFAULT 'running',
    "error" TEXT,
    "retries" INTEGER NOT NULL DEFAULT 0,
    "durationMs" INTEGER,
    "promptTokens" INTEGER NOT NULL DEFAULT 0,
    "completionTokens" INTEGER NOT NULL DEFAULT 0,
    "inputSummary" TEXT,
    "outputSummary" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ObsAgentTrace_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ObsWorkflowTrace" (
    "id" TEXT NOT NULL,
    "traceId" TEXT NOT NULL,
    "spanId" TEXT,
    "workflowId" TEXT,
    "workflowExecutionId" TEXT,
    "dag" JSONB NOT NULL DEFAULT '{}',
    "currentNodeKeys" JSONB NOT NULL DEFAULT '[]',
    "completedNodes" JSONB NOT NULL DEFAULT '[]',
    "failedNodes" JSONB NOT NULL DEFAULT '[]',
    "queuedNodes" JSONB NOT NULL DEFAULT '[]',
    "executionTimeline" JSONB NOT NULL DEFAULT '[]',
    "checkpoints" JSONB NOT NULL DEFAULT '[]',
    "approvals" JSONB NOT NULL DEFAULT '[]',
    "retries" INTEGER NOT NULL DEFAULT 0,
    "status" TEXT NOT NULL DEFAULT 'running',
    "durationMs" INTEGER,
    "error" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ObsWorkflowTrace_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ObsKnowledgeTrace" (
    "id" TEXT NOT NULL,
    "traceId" TEXT NOT NULL,
    "spanId" TEXT,
    "retrievalId" TEXT,
    "query" TEXT,
    "chunks" JSONB NOT NULL DEFAULT '[]',
    "similarityScores" JSONB NOT NULL DEFAULT '[]',
    "graphPath" JSONB NOT NULL DEFAULT '[]',
    "citationRanking" JSONB NOT NULL DEFAULT '[]',
    "contextContribution" JSONB NOT NULL DEFAULT '{}',
    "embeddingModel" TEXT,
    "searchLatencyMs" INTEGER,
    "mode" TEXT,
    "topK" INTEGER,
    "resultCount" INTEGER NOT NULL DEFAULT 0,
    "status" TEXT NOT NULL DEFAULT 'ok',
    "error" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ObsKnowledgeTrace_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ObsContextTrace" (
    "id" TEXT NOT NULL,
    "traceId" TEXT NOT NULL,
    "spanId" TEXT,
    "contextSessionId" TEXT,
    "query" TEXT,
    "sources" JSONB NOT NULL DEFAULT '{}',
    "ranking" JSONB NOT NULL DEFAULT '[]',
    "selected" JSONB NOT NULL DEFAULT '[]',
    "dropped" JSONB NOT NULL DEFAULT '[]',
    "tokenBudget" INTEGER,
    "usedTokens" INTEGER,
    "compressionRatio" DOUBLE PRECISION,
    "durationMs" INTEGER,
    "reasoningPath" JSONB NOT NULL DEFAULT '[]',
    "status" TEXT NOT NULL DEFAULT 'ok',
    "error" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ObsContextTrace_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ObsRepositoryTrace" (
    "id" TEXT NOT NULL,
    "traceId" TEXT NOT NULL,
    "spanId" TEXT,
    "repositoryId" TEXT,
    "projectId" TEXT,
    "jobId" TEXT,
    "stage" TEXT,
    "filesProcessed" INTEGER NOT NULL DEFAULT 0,
    "filesTotal" INTEGER NOT NULL DEFAULT 0,
    "symbolsIndexed" INTEGER NOT NULL DEFAULT 0,
    "dependencyUpdates" INTEGER NOT NULL DEFAULT 0,
    "architectureChanges" JSONB NOT NULL DEFAULT '[]',
    "health" JSONB NOT NULL DEFAULT '{}',
    "durationMs" INTEGER,
    "status" TEXT NOT NULL DEFAULT 'running',
    "error" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ObsRepositoryTrace_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ObsMetric" (
    "id" TEXT NOT NULL,
    "traceId" TEXT,
    "userId" TEXT,
    "name" TEXT NOT NULL,
    "value" DOUBLE PRECISION NOT NULL,
    "unit" TEXT,
    "tags" JSONB NOT NULL DEFAULT '{}',
    "windowStart" TIMESTAMP(3),
    "windowEnd" TIMESTAMP(3),
    "aggregated" BOOLEAN NOT NULL DEFAULT false,
    "recordedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ObsMetric_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ObsAlert" (
    "id" TEXT NOT NULL,
    "traceId" TEXT,
    "userId" TEXT,
    "type" TEXT NOT NULL,
    "severity" TEXT NOT NULL DEFAULT 'warning',
    "title" TEXT NOT NULL,
    "message" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'open',
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "acknowledgedAt" TIMESTAMP(3),
    "resolvedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ObsAlert_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ObsReplay" (
    "id" TEXT NOT NULL,
    "traceId" TEXT NOT NULL,
    "userId" TEXT,
    "status" TEXT NOT NULL DEFAULT 'ready',
    "snapshot" JSONB NOT NULL DEFAULT '{}',
    "steps" JSONB NOT NULL DEFAULT '[]',
    "result" JSONB,
    "error" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ObsReplay_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ObsExecutionSnapshot" (
    "id" TEXT NOT NULL,
    "traceId" TEXT NOT NULL,
    "userId" TEXT,
    "kind" TEXT NOT NULL DEFAULT 'full',
    "prompt" JSONB,
    "context" JSONB,
    "knowledge" JSONB,
    "toolCalls" JSONB,
    "workflow" JSONB,
    "agents" JSONB,
    "repository" JSONB,
    "llm" JSONB,
    "timeline" JSONB,
    "compressed" BOOLEAN NOT NULL DEFAULT false,
    "sizeBytes" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ObsExecutionSnapshot_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ObsAuditLog" (
    "id" TEXT NOT NULL,
    "userId" TEXT,
    "action" TEXT NOT NULL,
    "resource" TEXT,
    "resourceId" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "ip" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ObsAuditLog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ProjectGoal" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "projectId" TEXT,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'active',
    "priority" INTEGER NOT NULL DEFAULT 50,
    "complexity" TEXT NOT NULL DEFAULT 'medium',
    "estimatedHours" DOUBLE PRECISION,
    "successCriteria" JSONB NOT NULL DEFAULT '[]',
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "startedAt" TIMESTAMP(3),
    "completedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ProjectGoal_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ExecutionPlan" (
    "id" TEXT NOT NULL,
    "goalId" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "status" TEXT NOT NULL DEFAULT 'draft',
    "intent" TEXT,
    "strategy" TEXT,
    "milestones" JSONB NOT NULL DEFAULT '[]',
    "executionGraph" JSONB NOT NULL DEFAULT '{}',
    "estimatedDurationMs" INTEGER,
    "priorityScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "replanReason" TEXT,
    "parentPlanId" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ExecutionPlan_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ExecutionTask" (
    "id" TEXT NOT NULL,
    "planId" TEXT NOT NULL,
    "milestoneId" TEXT,
    "externalId" TEXT,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "agentType" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "priority" INTEGER NOT NULL DEFAULT 50,
    "complexity" TEXT NOT NULL DEFAULT 'medium',
    "estimatedMs" INTEGER,
    "actualMs" INTEGER,
    "retryCount" INTEGER NOT NULL DEFAULT 0,
    "maxRetries" INTEGER NOT NULL DEFAULT 3,
    "input" JSONB NOT NULL DEFAULT '{}',
    "output" TEXT,
    "error" TEXT,
    "qualityScore" DOUBLE PRECISION,
    "checkpoint" JSONB,
    "startedAt" TIMESTAMP(3),
    "finishedAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ExecutionTask_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TaskDependency" (
    "id" TEXT NOT NULL,
    "taskId" TEXT NOT NULL,
    "dependsOnId" TEXT NOT NULL,
    "kind" TEXT NOT NULL DEFAULT 'hard',

    CONSTRAINT "TaskDependency_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AgentAssignment" (
    "id" TEXT NOT NULL,
    "taskId" TEXT NOT NULL,
    "agentType" TEXT NOT NULL,
    "role" TEXT NOT NULL DEFAULT 'owner',
    "status" TEXT NOT NULL DEFAULT 'assigned',
    "notes" TEXT,
    "artifactIds" JSONB NOT NULL DEFAULT '[]',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AgentAssignment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Decision" (
    "id" TEXT NOT NULL,
    "goalId" TEXT,
    "taskId" TEXT,
    "sessionId" TEXT,
    "userId" TEXT,
    "kind" TEXT NOT NULL,
    "summary" TEXT NOT NULL,
    "reasoning" TEXT NOT NULL,
    "alternatives" JSONB NOT NULL DEFAULT '[]',
    "confidence" DOUBLE PRECISION NOT NULL DEFAULT 0.5,
    "risks" JSONB NOT NULL DEFAULT '[]',
    "tradeoffs" JSONB NOT NULL DEFAULT '[]',
    "evidence" JSONB NOT NULL DEFAULT '[]',
    "choice" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Decision_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AutonomyArtifact" (
    "id" TEXT NOT NULL,
    "goalId" TEXT,
    "taskId" TEXT,
    "sessionId" TEXT,
    "kind" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "path" TEXT,
    "mimeType" TEXT,
    "content" TEXT,
    "contentJson" JSONB,
    "sizeBytes" INTEGER,
    "checksum" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AutonomyArtifact_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BuildResult" (
    "id" TEXT NOT NULL,
    "taskId" TEXT,
    "sessionId" TEXT,
    "status" TEXT NOT NULL,
    "command" TEXT,
    "exitCode" INTEGER,
    "stdout" TEXT,
    "stderr" TEXT,
    "durationMs" INTEGER,
    "errors" JSONB NOT NULL DEFAULT '[]',
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "BuildResult_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TestResult" (
    "id" TEXT NOT NULL,
    "taskId" TEXT,
    "sessionId" TEXT,
    "status" TEXT NOT NULL,
    "suite" TEXT,
    "passed" INTEGER NOT NULL DEFAULT 0,
    "failed" INTEGER NOT NULL DEFAULT 0,
    "skipped" INTEGER NOT NULL DEFAULT 0,
    "coverage" DOUBLE PRECISION,
    "report" TEXT,
    "failures" JSONB NOT NULL DEFAULT '[]',
    "durationMs" INTEGER,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "TestResult_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ReviewResult" (
    "id" TEXT NOT NULL,
    "taskId" TEXT,
    "sessionId" TEXT,
    "status" TEXT NOT NULL,
    "score" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "architecture" DOUBLE PRECISION,
    "performance" DOUBLE PRECISION,
    "security" DOUBLE PRECISION,
    "readability" DOUBLE PRECISION,
    "maintainability" DOUBLE PRECISION,
    "complexity" DOUBLE PRECISION,
    "comments" JSONB NOT NULL DEFAULT '[]',
    "fixes" JSONB NOT NULL DEFAULT '[]',
    "criticalIssues" INTEGER NOT NULL DEFAULT 0,
    "summary" TEXT,
    "metadata" JSONB NOT NULL DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ReviewResult_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AutonomousSession" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "goalId" TEXT,
    "planId" TEXT,
    "projectId" TEXT,
    "conversationId" TEXT,
    "agentExecutionId" TEXT,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "phase" TEXT NOT NULL DEFAULT 'planning',
    "progress" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "checkpoint" JSONB NOT NULL DEFAULT '{}',
    "memory" JSONB NOT NULL DEFAULT '{}',
    "sharedMemory" JSONB NOT NULL DEFAULT '{}',
    "currentTaskId" TEXT,
    "error" TEXT,
    "cancelRequested" BOOLEAN NOT NULL DEFAULT false,
    "qualityGate" JSONB NOT NULL DEFAULT '{}',
    "metrics" JSONB NOT NULL DEFAULT '{}',
    "startedAt" TIMESTAMP(3),
    "finishedAt" TIMESTAMP(3),
    "lastHeartbeatAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AutonomousSession_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ImprovementCycle" (
    "id" TEXT NOT NULL,
    "sessionId" TEXT NOT NULL,
    "planId" TEXT,
    "cycleNumber" INTEGER NOT NULL,
    "phase" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'running',
    "buildOk" BOOLEAN NOT NULL DEFAULT false,
    "testsOk" BOOLEAN NOT NULL DEFAULT false,
    "reviewOk" BOOLEAN NOT NULL DEFAULT false,
    "qualityScore" DOUBLE PRECISION,
    "analysis" TEXT,
    "fixes" JSONB NOT NULL DEFAULT '[]',
    "startedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "finishedAt" TIMESTAMP(3),
    "durationMs" INTEGER,
    "metadata" JSONB NOT NULL DEFAULT '{}',

    CONSTRAINT "ImprovementCycle_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AutonomyApproval" (
    "id" TEXT NOT NULL,
    "sessionId" TEXT,
    "userId" TEXT NOT NULL,
    "kind" TEXT NOT NULL,
    "action" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "payload" JSONB NOT NULL DEFAULT '{}',
    "risk" TEXT NOT NULL DEFAULT 'high',
    "status" TEXT NOT NULL DEFAULT 'pending',
    "decidedBy" TEXT,
    "decisionNote" TEXT,
    "decidedAt" TIMESTAMP(3),
    "expiresAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AutonomyApproval_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AutonomyLearning" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "projectId" TEXT,
    "kind" TEXT NOT NULL,
    "pattern" TEXT NOT NULL,
    "strategy" TEXT NOT NULL,
    "success" BOOLEAN NOT NULL DEFAULT true,
    "confidence" DOUBLE PRECISION NOT NULL DEFAULT 0.5,
    "context" JSONB NOT NULL DEFAULT '{}',
    "evidence" JSONB NOT NULL DEFAULT '[]',
    "reuseCount" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AutonomyLearning_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

-- CreateIndex
CREATE UNIQUE INDEX "User_username_key" ON "User"("username");

-- CreateIndex
CREATE UNIQUE INDEX "User_emailVerificationToken_key" ON "User"("emailVerificationToken");

-- CreateIndex
CREATE UNIQUE INDEX "User_passwordResetToken_key" ON "User"("passwordResetToken");

-- CreateIndex
CREATE INDEX "Memory_ownerId_scope_idx" ON "Memory"("ownerId", "scope");

-- CreateIndex
CREATE INDEX "Memory_ownerId_deletedAt_idx" ON "Memory"("ownerId", "deletedAt");

-- CreateIndex
CREATE INDEX "Memory_ownerId_pinned_idx" ON "Memory"("ownerId", "pinned");

-- CreateIndex
CREATE INDEX "Memory_ownerId_lastAccessed_idx" ON "Memory"("ownerId", "lastAccessed");

-- CreateIndex
CREATE INDEX "Memory_projectId_idx" ON "Memory"("projectId");

-- CreateIndex
CREATE INDEX "Memory_documentId_idx" ON "Memory"("documentId");

-- CreateIndex
CREATE INDEX "Memory_contentHash_idx" ON "Memory"("contentHash");

-- CreateIndex
CREATE INDEX "Memory_agentType_idx" ON "Memory"("agentType");

-- CreateIndex
CREATE INDEX "MemoryVersion_memoryId_idx" ON "MemoryVersion"("memoryId");

-- CreateIndex
CREATE UNIQUE INDEX "MemoryVersion_memoryId_version_key" ON "MemoryVersion"("memoryId", "version");

-- CreateIndex
CREATE INDEX "MemoryEdge_fromId_idx" ON "MemoryEdge"("fromId");

-- CreateIndex
CREATE INDEX "MemoryEdge_toId_idx" ON "MemoryEdge"("toId");

-- CreateIndex
CREATE INDEX "MemoryEdge_ownerId_idx" ON "MemoryEdge"("ownerId");

-- CreateIndex
CREATE UNIQUE INDEX "MemoryEdge_fromId_toId_type_key" ON "MemoryEdge"("fromId", "toId", "type");

-- CreateIndex
CREATE INDEX "MemoryCollection_ownerId_idx" ON "MemoryCollection"("ownerId");

-- CreateIndex
CREATE INDEX "MemoryCollectionItem_memoryId_idx" ON "MemoryCollectionItem"("memoryId");

-- CreateIndex
CREATE UNIQUE INDEX "MemoryCollectionItem_collectionId_memoryId_key" ON "MemoryCollectionItem"("collectionId", "memoryId");

-- CreateIndex
CREATE INDEX "MemoryAccessLog_ownerId_createdAt_idx" ON "MemoryAccessLog"("ownerId", "createdAt");

-- CreateIndex
CREATE INDEX "MemoryAccessLog_memoryId_idx" ON "MemoryAccessLog"("memoryId");

-- CreateIndex
CREATE UNIQUE INDEX "Workflow_shareToken_key" ON "Workflow"("shareToken");

-- CreateIndex
CREATE INDEX "Workflow_userId_status_idx" ON "Workflow"("userId", "status");

-- CreateIndex
CREATE INDEX "Workflow_userId_enabled_idx" ON "Workflow"("userId", "enabled");

-- CreateIndex
CREATE INDEX "Workflow_userId_createdAt_idx" ON "Workflow"("userId", "createdAt");

-- CreateIndex
CREATE INDEX "Workflow_projectId_idx" ON "Workflow"("projectId");

-- CreateIndex
CREATE INDEX "Workflow_isTemplate_idx" ON "Workflow"("isTemplate");

-- CreateIndex
CREATE INDEX "WorkflowVersion_workflowId_createdAt_idx" ON "WorkflowVersion"("workflowId", "createdAt");

-- CreateIndex
CREATE UNIQUE INDEX "WorkflowVersion_workflowId_version_key" ON "WorkflowVersion"("workflowId", "version");

-- CreateIndex
CREATE INDEX "WorkflowNode_workflowId_type_idx" ON "WorkflowNode"("workflowId", "type");

-- CreateIndex
CREATE UNIQUE INDEX "WorkflowNode_workflowId_nodeKey_key" ON "WorkflowNode"("workflowId", "nodeKey");

-- CreateIndex
CREATE INDEX "WorkflowEdge_workflowId_sourceKey_idx" ON "WorkflowEdge"("workflowId", "sourceKey");

-- CreateIndex
CREATE INDEX "WorkflowEdge_workflowId_targetKey_idx" ON "WorkflowEdge"("workflowId", "targetKey");

-- CreateIndex
CREATE UNIQUE INDEX "WorkflowEdge_workflowId_edgeKey_key" ON "WorkflowEdge"("workflowId", "edgeKey");

-- CreateIndex
CREATE INDEX "WorkflowExecution_workflowId_status_idx" ON "WorkflowExecution"("workflowId", "status");

-- CreateIndex
CREATE INDEX "WorkflowExecution_userId_createdAt_idx" ON "WorkflowExecution"("userId", "createdAt");

-- CreateIndex
CREATE INDEX "WorkflowExecution_status_createdAt_idx" ON "WorkflowExecution"("status", "createdAt");

-- CreateIndex
CREATE INDEX "WorkflowExecution_status_priority_idx" ON "WorkflowExecution"("status", "priority");

-- CreateIndex
CREATE INDEX "WorkflowExecution_parentExecutionId_idx" ON "WorkflowExecution"("parentExecutionId");

-- CreateIndex
CREATE INDEX "WorkflowExecutionNode_executionId_status_idx" ON "WorkflowExecutionNode"("executionId", "status");

-- CreateIndex
CREATE INDEX "WorkflowExecutionNode_executionId_nodeKey_idx" ON "WorkflowExecutionNode"("executionId", "nodeKey");

-- CreateIndex
CREATE UNIQUE INDEX "WorkflowExecutionNode_executionId_nodeKey_attempt_key" ON "WorkflowExecutionNode"("executionId", "nodeKey", "attempt");

-- CreateIndex
CREATE INDEX "WorkflowArtifact_executionId_createdAt_idx" ON "WorkflowArtifact"("executionId", "createdAt");

-- CreateIndex
CREATE INDEX "WorkflowArtifact_executionId_nodeKey_idx" ON "WorkflowArtifact"("executionId", "nodeKey");

-- CreateIndex
CREATE INDEX "WorkflowCheckpoint_executionId_createdAt_idx" ON "WorkflowCheckpoint"("executionId", "createdAt");

-- CreateIndex
CREATE INDEX "WorkflowTrigger_workflowId_type_idx" ON "WorkflowTrigger"("workflowId", "type");

-- CreateIndex
CREATE INDEX "WorkflowTrigger_type_enabled_idx" ON "WorkflowTrigger"("type", "enabled");

-- CreateIndex
CREATE INDEX "WorkflowTemplate_category_idx" ON "WorkflowTemplate"("category");

-- CreateIndex
CREATE INDEX "WorkflowTemplate_isBuiltin_idx" ON "WorkflowTemplate"("isBuiltin");

-- CreateIndex
CREATE INDEX "WorkflowTemplate_userId_idx" ON "WorkflowTemplate"("userId");

-- CreateIndex
CREATE INDEX "WorkflowSchedule_enabled_nextRunAt_idx" ON "WorkflowSchedule"("enabled", "nextRunAt");

-- CreateIndex
CREATE INDEX "WorkflowSchedule_workflowId_idx" ON "WorkflowSchedule"("workflowId");

-- CreateIndex
CREATE INDEX "WorkflowMetric_workflowId_name_recordedAt_idx" ON "WorkflowMetric"("workflowId", "name", "recordedAt");

-- CreateIndex
CREATE INDEX "WorkflowMetric_executionId_recordedAt_idx" ON "WorkflowMetric"("executionId", "recordedAt");

-- CreateIndex
CREATE INDEX "Document_userId_deletedAt_idx" ON "Document"("userId", "deletedAt");

-- CreateIndex
CREATE INDEX "Document_userId_status_idx" ON "Document"("userId", "status");

-- CreateIndex
CREATE INDEX "Document_contentHash_idx" ON "Document"("contentHash");

-- CreateIndex
CREATE INDEX "DocumentChunk_documentId_chunkIndex_idx" ON "DocumentChunk"("documentId", "chunkIndex");

-- CreateIndex
CREATE INDEX "DocumentChunk_documentId_deletedAt_idx" ON "DocumentChunk"("documentId", "deletedAt");

-- CreateIndex
CREATE INDEX "DocumentChunk_contentHash_idx" ON "DocumentChunk"("contentHash");

-- CreateIndex
CREATE UNIQUE INDEX "DocumentChunk_documentId_chunkIndex_version_key" ON "DocumentChunk"("documentId", "chunkIndex", "version");

-- CreateIndex
CREATE INDEX "IndexJob_userId_status_idx" ON "IndexJob"("userId", "status");

-- CreateIndex
CREATE INDEX "IndexJob_status_createdAt_idx" ON "IndexJob"("status", "createdAt");

-- CreateIndex
CREATE INDEX "IndexJob_documentId_idx" ON "IndexJob"("documentId");

-- CreateIndex
CREATE UNIQUE INDEX "Setting_userId_key" ON "Setting"("userId");

-- CreateIndex
CREATE INDEX "Integration_userId_idx" ON "Integration"("userId");

-- CreateIndex
CREATE UNIQUE INDEX "Integration_userId_provider_key" ON "Integration"("userId", "provider");

-- CreateIndex
CREATE UNIQUE INDEX "RefreshToken_token_key" ON "RefreshToken"("token");

-- CreateIndex
CREATE INDEX "TerminalSession_projectId_idx" ON "TerminalSession"("projectId");

-- CreateIndex
CREATE INDEX "CodeRun_projectId_idx" ON "CodeRun"("projectId");

-- CreateIndex
CREATE INDEX "EditorTab_projectId_idx" ON "EditorTab"("projectId");

-- CreateIndex
CREATE UNIQUE INDEX "EditorTab_projectId_fileId_viewGroup_key" ON "EditorTab"("projectId", "fileId", "viewGroup");

-- CreateIndex
CREATE INDEX "ProjectFile_projectId_idx" ON "ProjectFile"("projectId");

-- CreateIndex
CREATE INDEX "ProjectFile_parentId_idx" ON "ProjectFile"("parentId");

-- CreateIndex
CREATE INDEX "ProjectLog_projectId_idx" ON "ProjectLog"("projectId");

-- CreateIndex
CREATE INDEX "AiExecution_projectId_idx" ON "AiExecution"("projectId");

-- CreateIndex
CREATE INDEX "AgentExecution_userId_createdAt_idx" ON "AgentExecution"("userId", "createdAt");

-- CreateIndex
CREATE INDEX "AgentExecution_conversationId_idx" ON "AgentExecution"("conversationId");

-- CreateIndex
CREATE INDEX "AgentExecution_status_idx" ON "AgentExecution"("status");

-- CreateIndex
CREATE INDEX "AgentExecution_projectId_idx" ON "AgentExecution"("projectId");

-- CreateIndex
CREATE INDEX "AgentStep_executionId_status_idx" ON "AgentStep"("executionId", "status");

-- CreateIndex
CREATE INDEX "AgentStep_agentType_idx" ON "AgentStep"("agentType");

-- CreateIndex
CREATE INDEX "AgentToolCall_executionId_idx" ON "AgentToolCall"("executionId");

-- CreateIndex
CREATE INDEX "AgentToolCall_stepId_idx" ON "AgentToolCall"("stepId");

-- CreateIndex
CREATE INDEX "AgentToolCall_toolName_idx" ON "AgentToolCall"("toolName");

-- CreateIndex
CREATE INDEX "AgentLog_executionId_createdAt_idx" ON "AgentLog"("executionId", "createdAt");

-- CreateIndex
CREATE INDEX "AgentLog_stepId_idx" ON "AgentLog"("stepId");

-- CreateIndex
CREATE INDEX "AgentMetric_executionId_key_idx" ON "AgentMetric"("executionId", "key");

-- CreateIndex
CREATE INDEX "AgentStateTransition_executionId_createdAt_idx" ON "AgentStateTransition"("executionId", "createdAt");

-- CreateIndex
CREATE INDEX "Tool_category_idx" ON "Tool"("category");

-- CreateIndex
CREATE INDEX "Tool_source_idx" ON "Tool"("source");

-- CreateIndex
CREATE INDEX "Tool_enabled_idx" ON "Tool"("enabled");

-- CreateIndex
CREATE INDEX "ToolExecution_toolId_createdAt_idx" ON "ToolExecution"("toolId", "createdAt");

-- CreateIndex
CREATE INDEX "ToolExecution_userId_createdAt_idx" ON "ToolExecution"("userId", "createdAt");

-- CreateIndex
CREATE INDEX "ToolExecution_agentExecutionId_idx" ON "ToolExecution"("agentExecutionId");

-- CreateIndex
CREATE INDEX "ToolExecution_status_idx" ON "ToolExecution"("status");

-- CreateIndex
CREATE INDEX "ToolPermission_toolId_createdAt_idx" ON "ToolPermission"("toolId", "createdAt");

-- CreateIndex
CREATE INDEX "ToolPermission_userId_createdAt_idx" ON "ToolPermission"("userId", "createdAt");

-- CreateIndex
CREATE INDEX "ToolMetric_toolId_key_idx" ON "ToolMetric"("toolId", "key");

-- CreateIndex
CREATE INDEX "ToolMetric_createdAt_idx" ON "ToolMetric"("createdAt");

-- CreateIndex
CREATE INDEX "ToolLog_executionId_createdAt_idx" ON "ToolLog"("executionId", "createdAt");

-- CreateIndex
CREATE INDEX "ToolLog_toolId_idx" ON "ToolLog"("toolId");

-- CreateIndex
CREATE INDEX "ToolUsage_toolId_createdAt_idx" ON "ToolUsage"("toolId", "createdAt");

-- CreateIndex
CREATE INDEX "ToolUsage_userId_createdAt_idx" ON "ToolUsage"("userId", "createdAt");

-- CreateIndex
CREATE INDEX "ProjectDiff_projectId_idx" ON "ProjectDiff"("projectId");

-- CreateIndex
CREATE INDEX "ContextSession_userId_createdAt_idx" ON "ContextSession"("userId", "createdAt");

-- CreateIndex
CREATE INDEX "ContextSession_conversationId_idx" ON "ContextSession"("conversationId");

-- CreateIndex
CREATE INDEX "ContextSession_agentExecutionId_idx" ON "ContextSession"("agentExecutionId");

-- CreateIndex
CREATE INDEX "ContextSession_projectId_idx" ON "ContextSession"("projectId");

-- CreateIndex
CREATE INDEX "ContextSession_agentType_idx" ON "ContextSession"("agentType");

-- CreateIndex
CREATE INDEX "RetrievedContext_sessionId_selected_idx" ON "RetrievedContext"("sessionId", "selected");

-- CreateIndex
CREATE INDEX "RetrievedContext_source_type_idx" ON "RetrievedContext"("source", "type");

-- CreateIndex
CREATE INDEX "RetrievedContext_sourceId_idx" ON "RetrievedContext"("sourceId");

-- CreateIndex
CREATE INDEX "ContextScore_sessionId_idx" ON "ContextScore"("sessionId");

-- CreateIndex
CREATE INDEX "ContextScore_finalScore_idx" ON "ContextScore"("finalScore");

-- CreateIndex
CREATE INDEX "ContextSummary_userId_kind_idx" ON "ContextSummary"("userId", "kind");

-- CreateIndex
CREATE INDEX "ContextSummary_conversationId_idx" ON "ContextSummary"("conversationId");

-- CreateIndex
CREATE INDEX "ContextSummary_sessionId_idx" ON "ContextSummary"("sessionId");

-- CreateIndex
CREATE INDEX "CompressionHistory_sessionId_idx" ON "CompressionHistory"("sessionId");

-- CreateIndex
CREATE INDEX "CompressionHistory_method_idx" ON "CompressionHistory"("method");

-- CreateIndex
CREATE INDEX "RankingMetrics_sessionId_key_idx" ON "RankingMetrics"("sessionId", "key");

-- CreateIndex
CREATE INDEX "KnowledgeNode_ownerId_sourceType_idx" ON "KnowledgeNode"("ownerId", "sourceType");

-- CreateIndex
CREATE INDEX "KnowledgeNode_ownerId_scope_idx" ON "KnowledgeNode"("ownerId", "scope");

-- CreateIndex
CREATE INDEX "KnowledgeNode_ownerId_deletedAt_idx" ON "KnowledgeNode"("ownerId", "deletedAt");

-- CreateIndex
CREATE INDEX "KnowledgeNode_ownerId_pinned_idx" ON "KnowledgeNode"("ownerId", "pinned");

-- CreateIndex
CREATE INDEX "KnowledgeNode_ownerId_archived_idx" ON "KnowledgeNode"("ownerId", "archived");

-- CreateIndex
CREATE INDEX "KnowledgeNode_sourceType_sourceId_idx" ON "KnowledgeNode"("sourceType", "sourceId");

-- CreateIndex
CREATE INDEX "KnowledgeNode_projectId_idx" ON "KnowledgeNode"("projectId");

-- CreateIndex
CREATE INDEX "KnowledgeNode_documentId_idx" ON "KnowledgeNode"("documentId");

-- CreateIndex
CREATE INDEX "KnowledgeNode_contentHash_idx" ON "KnowledgeNode"("contentHash");

-- CreateIndex
CREATE INDEX "KnowledgeNode_collectionId_idx" ON "KnowledgeNode"("collectionId");

-- CreateIndex
CREATE INDEX "KnowledgeEdge_fromId_idx" ON "KnowledgeEdge"("fromId");

-- CreateIndex
CREATE INDEX "KnowledgeEdge_toId_idx" ON "KnowledgeEdge"("toId");

-- CreateIndex
CREATE INDEX "KnowledgeEdge_ownerId_idx" ON "KnowledgeEdge"("ownerId");

-- CreateIndex
CREATE INDEX "KnowledgeEdge_type_idx" ON "KnowledgeEdge"("type");

-- CreateIndex
CREATE UNIQUE INDEX "KnowledgeEdge_fromId_toId_type_key" ON "KnowledgeEdge"("fromId", "toId", "type");

-- CreateIndex
CREATE INDEX "Embedding_contentHash_model_idx" ON "Embedding"("contentHash", "model");

-- CreateIndex
CREATE INDEX "Embedding_model_version_idx" ON "Embedding"("model", "version");

-- CreateIndex
CREATE INDEX "EmbeddingVersion_embeddingId_idx" ON "EmbeddingVersion"("embeddingId");

-- CreateIndex
CREATE UNIQUE INDEX "EmbeddingVersion_embeddingId_version_key" ON "EmbeddingVersion"("embeddingId", "version");

-- CreateIndex
CREATE INDEX "Retrieval_ownerId_createdAt_idx" ON "Retrieval"("ownerId", "createdAt");

-- CreateIndex
CREATE INDEX "Retrieval_mode_idx" ON "Retrieval"("mode");

-- CreateIndex
CREATE INDEX "SearchHistory_ownerId_createdAt_idx" ON "SearchHistory"("ownerId", "createdAt");

-- CreateIndex
CREATE INDEX "Citation_retrievalId_idx" ON "Citation"("retrievalId");

-- CreateIndex
CREATE INDEX "Citation_nodeId_idx" ON "Citation"("nodeId");

-- CreateIndex
CREATE INDEX "Citation_sourceType_sourceId_idx" ON "Citation"("sourceType", "sourceId");

-- CreateIndex
CREATE INDEX "KnowledgeCollection_ownerId_idx" ON "KnowledgeCollection"("ownerId");

-- CreateIndex
CREATE INDEX "GraphMetrics_ownerId_computedAt_idx" ON "GraphMetrics"("ownerId", "computedAt");

-- CreateIndex
CREATE INDEX "KnowledgeJob_userId_status_idx" ON "KnowledgeJob"("userId", "status");

-- CreateIndex
CREATE INDEX "KnowledgeJob_status_createdAt_idx" ON "KnowledgeJob"("status", "createdAt");

-- CreateIndex
CREATE INDEX "KnowledgeJob_type_status_idx" ON "KnowledgeJob"("type", "status");

-- CreateIndex
CREATE UNIQUE INDEX "Repository_projectId_key" ON "Repository"("projectId");

-- CreateIndex
CREATE INDEX "Repository_ownerId_idx" ON "Repository"("ownerId");

-- CreateIndex
CREATE INDEX "Repository_indexStatus_idx" ON "Repository"("indexStatus");

-- CreateIndex
CREATE INDEX "RepositoryFile_repositoryId_language_idx" ON "RepositoryFile"("repositoryId", "language");

-- CreateIndex
CREATE INDEX "RepositoryFile_repositoryId_isFolder_idx" ON "RepositoryFile"("repositoryId", "isFolder");

-- CreateIndex
CREATE INDEX "RepositoryFile_contentHash_idx" ON "RepositoryFile"("contentHash");

-- CreateIndex
CREATE UNIQUE INDEX "RepositoryFile_repositoryId_path_key" ON "RepositoryFile"("repositoryId", "path");

-- CreateIndex
CREATE INDEX "Symbol_repositoryId_name_idx" ON "Symbol"("repositoryId", "name");

-- CreateIndex
CREATE INDEX "Symbol_repositoryId_kind_idx" ON "Symbol"("repositoryId", "kind");

-- CreateIndex
CREATE INDEX "Symbol_fileId_idx" ON "Symbol"("fileId");

-- CreateIndex
CREATE INDEX "Symbol_name_kind_idx" ON "Symbol"("name", "kind");

-- CreateIndex
CREATE INDEX "Reference_repositoryId_kind_idx" ON "Reference"("repositoryId", "kind");

-- CreateIndex
CREATE INDEX "Reference_fromSymbolId_idx" ON "Reference"("fromSymbolId");

-- CreateIndex
CREATE INDEX "Reference_toSymbolId_idx" ON "Reference"("toSymbolId");

-- CreateIndex
CREATE INDEX "Reference_fileId_idx" ON "Reference"("fileId");

-- CreateIndex
CREATE INDEX "Reference_name_idx" ON "Reference"("name");

-- CreateIndex
CREATE INDEX "Dependency_repositoryId_kind_idx" ON "Dependency"("repositoryId", "kind");

-- CreateIndex
CREATE INDEX "Dependency_repositoryId_isCircular_idx" ON "Dependency"("repositoryId", "isCircular");

-- CreateIndex
CREATE INDEX "Dependency_fromPath_idx" ON "Dependency"("fromPath");

-- CreateIndex
CREATE INDEX "Dependency_toPath_idx" ON "Dependency"("toPath");

-- CreateIndex
CREATE UNIQUE INDEX "Dependency_repositoryId_fromPath_toPath_kind_key" ON "Dependency"("repositoryId", "fromPath", "toPath", "kind");

-- CreateIndex
CREATE INDEX "ArchitectureSnapshot_repositoryId_createdAt_idx" ON "ArchitectureSnapshot"("repositoryId", "createdAt");

-- CreateIndex
CREATE INDEX "CodeMetric_repositoryId_metricType_idx" ON "CodeMetric"("repositoryId", "metricType");

-- CreateIndex
CREATE INDEX "CodeMetric_repositoryId_severity_idx" ON "CodeMetric"("repositoryId", "severity");

-- CreateIndex
CREATE INDEX "CodeMetric_path_idx" ON "CodeMetric"("path");

-- CreateIndex
CREATE INDEX "ComponentGraph_repositoryId_idx" ON "ComponentGraph"("repositoryId");

-- CreateIndex
CREATE INDEX "ApiGraph_repositoryId_idx" ON "ApiGraph"("repositoryId");

-- CreateIndex
CREATE INDEX "CallGraph_repositoryId_idx" ON "CallGraph"("repositoryId");

-- CreateIndex
CREATE INDEX "ImportGraph_repositoryId_idx" ON "ImportGraph"("repositoryId");

-- CreateIndex
CREATE INDEX "WorkspaceMemory_repositoryId_kind_idx" ON "WorkspaceMemory"("repositoryId", "kind");

-- CreateIndex
CREATE UNIQUE INDEX "WorkspaceMemory_repositoryId_kind_key_key" ON "WorkspaceMemory"("repositoryId", "kind", "key");

-- CreateIndex
CREATE INDEX "RepoIndexJob_repositoryId_status_idx" ON "RepoIndexJob"("repositoryId", "status");

-- CreateIndex
CREATE INDEX "RepoIndexJob_status_createdAt_idx" ON "RepoIndexJob"("status", "createdAt");

-- CreateIndex
CREATE UNIQUE INDEX "ObsTrace_traceId_key" ON "ObsTrace"("traceId");

-- CreateIndex
CREATE INDEX "ObsTrace_userId_startTime_idx" ON "ObsTrace"("userId", "startTime");

-- CreateIndex
CREATE INDEX "ObsTrace_projectId_startTime_idx" ON "ObsTrace"("projectId", "startTime");

-- CreateIndex
CREATE INDEX "ObsTrace_workflowId_startTime_idx" ON "ObsTrace"("workflowId", "startTime");

-- CreateIndex
CREATE INDEX "ObsTrace_agentExecutionId_idx" ON "ObsTrace"("agentExecutionId");

-- CreateIndex
CREATE INDEX "ObsTrace_status_startTime_idx" ON "ObsTrace"("status", "startTime");

-- CreateIndex
CREATE INDEX "ObsTrace_kind_startTime_idx" ON "ObsTrace"("kind", "startTime");

-- CreateIndex
CREATE INDEX "ObsTrace_durationMs_idx" ON "ObsTrace"("durationMs");

-- CreateIndex
CREATE INDEX "ObsSpan_traceId_startTime_idx" ON "ObsSpan"("traceId", "startTime");

-- CreateIndex
CREATE INDEX "ObsSpan_parentSpanId_idx" ON "ObsSpan"("parentSpanId");

-- CreateIndex
CREATE INDEX "ObsSpan_kind_status_idx" ON "ObsSpan"("kind", "status");

-- CreateIndex
CREATE INDEX "ObsSpan_name_idx" ON "ObsSpan"("name");

-- CreateIndex
CREATE UNIQUE INDEX "ObsSpan_traceId_spanId_key" ON "ObsSpan"("traceId", "spanId");

-- CreateIndex
CREATE INDEX "ObsPromptTrace_traceId_createdAt_idx" ON "ObsPromptTrace"("traceId", "createdAt");

-- CreateIndex
CREATE INDEX "ObsPromptTrace_model_createdAt_idx" ON "ObsPromptTrace"("model", "createdAt");

-- CreateIndex
CREATE INDEX "ObsPromptTrace_provider_createdAt_idx" ON "ObsPromptTrace"("provider", "createdAt");

-- CreateIndex
CREATE INDEX "ObsToolTrace_traceId_createdAt_idx" ON "ObsToolTrace"("traceId", "createdAt");

-- CreateIndex
CREATE INDEX "ObsToolTrace_toolName_createdAt_idx" ON "ObsToolTrace"("toolName", "createdAt");

-- CreateIndex
CREATE INDEX "ObsToolTrace_status_createdAt_idx" ON "ObsToolTrace"("status", "createdAt");

-- CreateIndex
CREATE INDEX "ObsToolTrace_toolExecutionId_idx" ON "ObsToolTrace"("toolExecutionId");

-- CreateIndex
CREATE INDEX "ObsAgentTrace_traceId_orderIndex_idx" ON "ObsAgentTrace"("traceId", "orderIndex");

-- CreateIndex
CREATE INDEX "ObsAgentTrace_agentType_createdAt_idx" ON "ObsAgentTrace"("agentType", "createdAt");

-- CreateIndex
CREATE INDEX "ObsAgentTrace_agentExecutionId_idx" ON "ObsAgentTrace"("agentExecutionId");

-- CreateIndex
CREATE INDEX "ObsWorkflowTrace_traceId_idx" ON "ObsWorkflowTrace"("traceId");

-- CreateIndex
CREATE INDEX "ObsWorkflowTrace_workflowId_createdAt_idx" ON "ObsWorkflowTrace"("workflowId", "createdAt");

-- CreateIndex
CREATE INDEX "ObsWorkflowTrace_workflowExecutionId_idx" ON "ObsWorkflowTrace"("workflowExecutionId");

-- CreateIndex
CREATE INDEX "ObsKnowledgeTrace_traceId_createdAt_idx" ON "ObsKnowledgeTrace"("traceId", "createdAt");

-- CreateIndex
CREATE INDEX "ObsKnowledgeTrace_retrievalId_idx" ON "ObsKnowledgeTrace"("retrievalId");

-- CreateIndex
CREATE INDEX "ObsContextTrace_traceId_createdAt_idx" ON "ObsContextTrace"("traceId", "createdAt");

-- CreateIndex
CREATE INDEX "ObsContextTrace_contextSessionId_idx" ON "ObsContextTrace"("contextSessionId");

-- CreateIndex
CREATE INDEX "ObsRepositoryTrace_traceId_createdAt_idx" ON "ObsRepositoryTrace"("traceId", "createdAt");

-- CreateIndex
CREATE INDEX "ObsRepositoryTrace_repositoryId_createdAt_idx" ON "ObsRepositoryTrace"("repositoryId", "createdAt");

-- CreateIndex
CREATE INDEX "ObsRepositoryTrace_projectId_createdAt_idx" ON "ObsRepositoryTrace"("projectId", "createdAt");

-- CreateIndex
CREATE INDEX "ObsRepositoryTrace_jobId_idx" ON "ObsRepositoryTrace"("jobId");

-- CreateIndex
CREATE INDEX "ObsMetric_name_recordedAt_idx" ON "ObsMetric"("name", "recordedAt");

-- CreateIndex
CREATE INDEX "ObsMetric_userId_name_recordedAt_idx" ON "ObsMetric"("userId", "name", "recordedAt");

-- CreateIndex
CREATE INDEX "ObsMetric_traceId_idx" ON "ObsMetric"("traceId");

-- CreateIndex
CREATE INDEX "ObsMetric_aggregated_recordedAt_idx" ON "ObsMetric"("aggregated", "recordedAt");

-- CreateIndex
CREATE INDEX "ObsAlert_userId_status_createdAt_idx" ON "ObsAlert"("userId", "status", "createdAt");

-- CreateIndex
CREATE INDEX "ObsAlert_type_createdAt_idx" ON "ObsAlert"("type", "createdAt");

-- CreateIndex
CREATE INDEX "ObsAlert_severity_status_idx" ON "ObsAlert"("severity", "status");

-- CreateIndex
CREATE INDEX "ObsAlert_traceId_idx" ON "ObsAlert"("traceId");

-- CreateIndex
CREATE INDEX "ObsReplay_traceId_idx" ON "ObsReplay"("traceId");

-- CreateIndex
CREATE INDEX "ObsReplay_userId_createdAt_idx" ON "ObsReplay"("userId", "createdAt");

-- CreateIndex
CREATE INDEX "ObsExecutionSnapshot_traceId_createdAt_idx" ON "ObsExecutionSnapshot"("traceId", "createdAt");

-- CreateIndex
CREATE INDEX "ObsExecutionSnapshot_userId_createdAt_idx" ON "ObsExecutionSnapshot"("userId", "createdAt");

-- CreateIndex
CREATE INDEX "ObsAuditLog_userId_createdAt_idx" ON "ObsAuditLog"("userId", "createdAt");

-- CreateIndex
CREATE INDEX "ObsAuditLog_action_createdAt_idx" ON "ObsAuditLog"("action", "createdAt");

-- CreateIndex
CREATE INDEX "ProjectGoal_userId_status_idx" ON "ProjectGoal"("userId", "status");

-- CreateIndex
CREATE INDEX "ProjectGoal_projectId_idx" ON "ProjectGoal"("projectId");

-- CreateIndex
CREATE INDEX "ProjectGoal_createdAt_idx" ON "ProjectGoal"("createdAt");

-- CreateIndex
CREATE INDEX "ExecutionPlan_goalId_version_idx" ON "ExecutionPlan"("goalId", "version");

-- CreateIndex
CREATE INDEX "ExecutionPlan_status_idx" ON "ExecutionPlan"("status");

-- CreateIndex
CREATE INDEX "ExecutionTask_planId_status_idx" ON "ExecutionTask"("planId", "status");

-- CreateIndex
CREATE INDEX "ExecutionTask_agentType_idx" ON "ExecutionTask"("agentType");

-- CreateIndex
CREATE INDEX "ExecutionTask_externalId_idx" ON "ExecutionTask"("externalId");

-- CreateIndex
CREATE INDEX "TaskDependency_dependsOnId_idx" ON "TaskDependency"("dependsOnId");

-- CreateIndex
CREATE UNIQUE INDEX "TaskDependency_taskId_dependsOnId_key" ON "TaskDependency"("taskId", "dependsOnId");

-- CreateIndex
CREATE INDEX "AgentAssignment_taskId_idx" ON "AgentAssignment"("taskId");

-- CreateIndex
CREATE INDEX "AgentAssignment_agentType_status_idx" ON "AgentAssignment"("agentType", "status");

-- CreateIndex
CREATE INDEX "Decision_goalId_createdAt_idx" ON "Decision"("goalId", "createdAt");

-- CreateIndex
CREATE INDEX "Decision_taskId_idx" ON "Decision"("taskId");

-- CreateIndex
CREATE INDEX "Decision_sessionId_idx" ON "Decision"("sessionId");

-- CreateIndex
CREATE INDEX "Decision_kind_idx" ON "Decision"("kind");

-- CreateIndex
CREATE INDEX "AutonomyArtifact_goalId_kind_idx" ON "AutonomyArtifact"("goalId", "kind");

-- CreateIndex
CREATE INDEX "AutonomyArtifact_taskId_idx" ON "AutonomyArtifact"("taskId");

-- CreateIndex
CREATE INDEX "AutonomyArtifact_sessionId_idx" ON "AutonomyArtifact"("sessionId");

-- CreateIndex
CREATE INDEX "AutonomyArtifact_createdAt_idx" ON "AutonomyArtifact"("createdAt");

-- CreateIndex
CREATE INDEX "BuildResult_taskId_idx" ON "BuildResult"("taskId");

-- CreateIndex
CREATE INDEX "BuildResult_sessionId_idx" ON "BuildResult"("sessionId");

-- CreateIndex
CREATE INDEX "BuildResult_status_idx" ON "BuildResult"("status");

-- CreateIndex
CREATE INDEX "TestResult_taskId_idx" ON "TestResult"("taskId");

-- CreateIndex
CREATE INDEX "TestResult_sessionId_idx" ON "TestResult"("sessionId");

-- CreateIndex
CREATE INDEX "TestResult_status_idx" ON "TestResult"("status");

-- CreateIndex
CREATE INDEX "ReviewResult_taskId_idx" ON "ReviewResult"("taskId");

-- CreateIndex
CREATE INDEX "ReviewResult_sessionId_idx" ON "ReviewResult"("sessionId");

-- CreateIndex
CREATE INDEX "ReviewResult_score_idx" ON "ReviewResult"("score");

-- CreateIndex
CREATE INDEX "AutonomousSession_userId_status_idx" ON "AutonomousSession"("userId", "status");

-- CreateIndex
CREATE INDEX "AutonomousSession_goalId_idx" ON "AutonomousSession"("goalId");

-- CreateIndex
CREATE INDEX "AutonomousSession_projectId_idx" ON "AutonomousSession"("projectId");

-- CreateIndex
CREATE INDEX "AutonomousSession_status_updatedAt_idx" ON "AutonomousSession"("status", "updatedAt");

-- CreateIndex
CREATE INDEX "ImprovementCycle_sessionId_cycleNumber_idx" ON "ImprovementCycle"("sessionId", "cycleNumber");

-- CreateIndex
CREATE INDEX "ImprovementCycle_status_idx" ON "ImprovementCycle"("status");

-- CreateIndex
CREATE INDEX "AutonomyApproval_userId_status_idx" ON "AutonomyApproval"("userId", "status");

-- CreateIndex
CREATE INDEX "AutonomyApproval_sessionId_idx" ON "AutonomyApproval"("sessionId");

-- CreateIndex
CREATE INDEX "AutonomyApproval_kind_status_idx" ON "AutonomyApproval"("kind", "status");

-- CreateIndex
CREATE INDEX "AutonomyLearning_userId_kind_idx" ON "AutonomyLearning"("userId", "kind");

-- CreateIndex
CREATE INDEX "AutonomyLearning_projectId_idx" ON "AutonomyLearning"("projectId");

-- CreateIndex
CREATE INDEX "AutonomyLearning_success_confidence_idx" ON "AutonomyLearning"("success", "confidence");

-- AddForeignKey
ALTER TABLE "Conversation" ADD CONSTRAINT "Conversation_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Conversation" ADD CONSTRAINT "Conversation_documentId_fkey" FOREIGN KEY ("documentId") REFERENCES "Document"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Message" ADD CONSTRAINT "Message_conversationId_fkey" FOREIGN KEY ("conversationId") REFERENCES "Conversation"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Memory" ADD CONSTRAINT "Memory_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Memory" ADD CONSTRAINT "Memory_conversationId_fkey" FOREIGN KEY ("conversationId") REFERENCES "Conversation"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Memory" ADD CONSTRAINT "Memory_documentId_fkey" FOREIGN KEY ("documentId") REFERENCES "Document"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Memory" ADD CONSTRAINT "Memory_collectionId_fkey" FOREIGN KEY ("collectionId") REFERENCES "MemoryCollection"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MemoryVersion" ADD CONSTRAINT "MemoryVersion_memoryId_fkey" FOREIGN KEY ("memoryId") REFERENCES "Memory"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MemoryEdge" ADD CONSTRAINT "MemoryEdge_fromId_fkey" FOREIGN KEY ("fromId") REFERENCES "Memory"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MemoryEdge" ADD CONSTRAINT "MemoryEdge_toId_fkey" FOREIGN KEY ("toId") REFERENCES "Memory"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MemoryCollection" ADD CONSTRAINT "MemoryCollection_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MemoryCollectionItem" ADD CONSTRAINT "MemoryCollectionItem_collectionId_fkey" FOREIGN KEY ("collectionId") REFERENCES "MemoryCollection"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MemoryAccessLog" ADD CONSTRAINT "MemoryAccessLog_memoryId_fkey" FOREIGN KEY ("memoryId") REFERENCES "Memory"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MemoryAccessLog" ADD CONSTRAINT "MemoryAccessLog_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Skill" ADD CONSTRAINT "Skill_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Workflow" ADD CONSTRAINT "Workflow_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WorkflowVersion" ADD CONSTRAINT "WorkflowVersion_workflowId_fkey" FOREIGN KEY ("workflowId") REFERENCES "Workflow"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WorkflowNode" ADD CONSTRAINT "WorkflowNode_workflowId_fkey" FOREIGN KEY ("workflowId") REFERENCES "Workflow"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WorkflowEdge" ADD CONSTRAINT "WorkflowEdge_workflowId_fkey" FOREIGN KEY ("workflowId") REFERENCES "Workflow"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WorkflowExecution" ADD CONSTRAINT "WorkflowExecution_workflowId_fkey" FOREIGN KEY ("workflowId") REFERENCES "Workflow"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WorkflowExecution" ADD CONSTRAINT "WorkflowExecution_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WorkflowExecutionNode" ADD CONSTRAINT "WorkflowExecutionNode_executionId_fkey" FOREIGN KEY ("executionId") REFERENCES "WorkflowExecution"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WorkflowArtifact" ADD CONSTRAINT "WorkflowArtifact_executionId_fkey" FOREIGN KEY ("executionId") REFERENCES "WorkflowExecution"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WorkflowCheckpoint" ADD CONSTRAINT "WorkflowCheckpoint_executionId_fkey" FOREIGN KEY ("executionId") REFERENCES "WorkflowExecution"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WorkflowTrigger" ADD CONSTRAINT "WorkflowTrigger_workflowId_fkey" FOREIGN KEY ("workflowId") REFERENCES "Workflow"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WorkflowTemplate" ADD CONSTRAINT "WorkflowTemplate_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WorkflowSchedule" ADD CONSTRAINT "WorkflowSchedule_workflowId_fkey" FOREIGN KEY ("workflowId") REFERENCES "Workflow"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WorkflowMetric" ADD CONSTRAINT "WorkflowMetric_workflowId_fkey" FOREIGN KEY ("workflowId") REFERENCES "Workflow"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WorkflowMetric" ADD CONSTRAINT "WorkflowMetric_executionId_fkey" FOREIGN KEY ("executionId") REFERENCES "WorkflowExecution"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Document" ADD CONSTRAINT "Document_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DocumentChunk" ADD CONSTRAINT "DocumentChunk_documentId_fkey" FOREIGN KEY ("documentId") REFERENCES "Document"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "IndexJob" ADD CONSTRAINT "IndexJob_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "IndexJob" ADD CONSTRAINT "IndexJob_documentId_fkey" FOREIGN KEY ("documentId") REFERENCES "Document"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Setting" ADD CONSTRAINT "Setting_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Integration" ADD CONSTRAINT "Integration_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RefreshToken" ADD CONSTRAINT "RefreshToken_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Session" ADD CONSTRAINT "Session_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Project" ADD CONSTRAINT "Project_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TerminalSession" ADD CONSTRAINT "TerminalSession_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "Project"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CodeRun" ADD CONSTRAINT "CodeRun_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "Project"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EditorTab" ADD CONSTRAINT "EditorTab_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "Project"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ProjectFile" ADD CONSTRAINT "ProjectFile_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "ProjectFile"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ProjectFile" ADD CONSTRAINT "ProjectFile_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "Project"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ProjectLog" ADD CONSTRAINT "ProjectLog_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "Project"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AiExecution" ADD CONSTRAINT "AiExecution_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "Project"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AgentExecution" ADD CONSTRAINT "AgentExecution_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AgentExecution" ADD CONSTRAINT "AgentExecution_conversationId_fkey" FOREIGN KEY ("conversationId") REFERENCES "Conversation"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AgentStep" ADD CONSTRAINT "AgentStep_executionId_fkey" FOREIGN KEY ("executionId") REFERENCES "AgentExecution"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AgentToolCall" ADD CONSTRAINT "AgentToolCall_executionId_fkey" FOREIGN KEY ("executionId") REFERENCES "AgentExecution"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AgentToolCall" ADD CONSTRAINT "AgentToolCall_stepId_fkey" FOREIGN KEY ("stepId") REFERENCES "AgentStep"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AgentLog" ADD CONSTRAINT "AgentLog_executionId_fkey" FOREIGN KEY ("executionId") REFERENCES "AgentExecution"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AgentLog" ADD CONSTRAINT "AgentLog_stepId_fkey" FOREIGN KEY ("stepId") REFERENCES "AgentStep"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AgentMetric" ADD CONSTRAINT "AgentMetric_executionId_fkey" FOREIGN KEY ("executionId") REFERENCES "AgentExecution"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AgentStateTransition" ADD CONSTRAINT "AgentStateTransition_executionId_fkey" FOREIGN KEY ("executionId") REFERENCES "AgentExecution"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ToolPermission" ADD CONSTRAINT "ToolPermission_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ToolMetric" ADD CONSTRAINT "ToolMetric_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ToolLog" ADD CONSTRAINT "ToolLog_executionId_fkey" FOREIGN KEY ("executionId") REFERENCES "ToolExecution"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ToolUsage" ADD CONSTRAINT "ToolUsage_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ToolUsage" ADD CONSTRAINT "ToolUsage_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ProjectDiff" ADD CONSTRAINT "ProjectDiff_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "Project"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContextSession" ADD CONSTRAINT "ContextSession_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RetrievedContext" ADD CONSTRAINT "RetrievedContext_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES "ContextSession"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContextScore" ADD CONSTRAINT "ContextScore_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES "ContextSession"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContextSummary" ADD CONSTRAINT "ContextSummary_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES "ContextSession"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CompressionHistory" ADD CONSTRAINT "CompressionHistory_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES "ContextSession"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RankingMetrics" ADD CONSTRAINT "RankingMetrics_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES "ContextSession"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "KnowledgeNode" ADD CONSTRAINT "KnowledgeNode_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "KnowledgeNode" ADD CONSTRAINT "KnowledgeNode_collectionId_fkey" FOREIGN KEY ("collectionId") REFERENCES "KnowledgeCollection"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "KnowledgeNode" ADD CONSTRAINT "KnowledgeNode_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "KnowledgeNode"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "KnowledgeNode" ADD CONSTRAINT "KnowledgeNode_embeddingId_fkey" FOREIGN KEY ("embeddingId") REFERENCES "Embedding"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "KnowledgeEdge" ADD CONSTRAINT "KnowledgeEdge_fromId_fkey" FOREIGN KEY ("fromId") REFERENCES "KnowledgeNode"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "KnowledgeEdge" ADD CONSTRAINT "KnowledgeEdge_toId_fkey" FOREIGN KEY ("toId") REFERENCES "KnowledgeNode"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "EmbeddingVersion" ADD CONSTRAINT "EmbeddingVersion_embeddingId_fkey" FOREIGN KEY ("embeddingId") REFERENCES "Embedding"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SearchHistory" ADD CONSTRAINT "SearchHistory_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Citation" ADD CONSTRAINT "Citation_retrievalId_fkey" FOREIGN KEY ("retrievalId") REFERENCES "Retrieval"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Citation" ADD CONSTRAINT "Citation_nodeId_fkey" FOREIGN KEY ("nodeId") REFERENCES "KnowledgeNode"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "KnowledgeCollection" ADD CONSTRAINT "KnowledgeCollection_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "KnowledgeJob" ADD CONSTRAINT "KnowledgeJob_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Repository" ADD CONSTRAINT "Repository_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "Project"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Repository" ADD CONSTRAINT "Repository_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RepositoryFile" ADD CONSTRAINT "RepositoryFile_repositoryId_fkey" FOREIGN KEY ("repositoryId") REFERENCES "Repository"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Symbol" ADD CONSTRAINT "Symbol_repositoryId_fkey" FOREIGN KEY ("repositoryId") REFERENCES "Repository"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Symbol" ADD CONSTRAINT "Symbol_fileId_fkey" FOREIGN KEY ("fileId") REFERENCES "RepositoryFile"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Reference" ADD CONSTRAINT "Reference_repositoryId_fkey" FOREIGN KEY ("repositoryId") REFERENCES "Repository"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Reference" ADD CONSTRAINT "Reference_fromSymbolId_fkey" FOREIGN KEY ("fromSymbolId") REFERENCES "Symbol"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Reference" ADD CONSTRAINT "Reference_toSymbolId_fkey" FOREIGN KEY ("toSymbolId") REFERENCES "Symbol"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Reference" ADD CONSTRAINT "Reference_fileId_fkey" FOREIGN KEY ("fileId") REFERENCES "RepositoryFile"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Dependency" ADD CONSTRAINT "Dependency_repositoryId_fkey" FOREIGN KEY ("repositoryId") REFERENCES "Repository"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ArchitectureSnapshot" ADD CONSTRAINT "ArchitectureSnapshot_repositoryId_fkey" FOREIGN KEY ("repositoryId") REFERENCES "Repository"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CodeMetric" ADD CONSTRAINT "CodeMetric_repositoryId_fkey" FOREIGN KEY ("repositoryId") REFERENCES "Repository"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ComponentGraph" ADD CONSTRAINT "ComponentGraph_repositoryId_fkey" FOREIGN KEY ("repositoryId") REFERENCES "Repository"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ApiGraph" ADD CONSTRAINT "ApiGraph_repositoryId_fkey" FOREIGN KEY ("repositoryId") REFERENCES "Repository"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CallGraph" ADD CONSTRAINT "CallGraph_repositoryId_fkey" FOREIGN KEY ("repositoryId") REFERENCES "Repository"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ImportGraph" ADD CONSTRAINT "ImportGraph_repositoryId_fkey" FOREIGN KEY ("repositoryId") REFERENCES "Repository"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WorkspaceMemory" ADD CONSTRAINT "WorkspaceMemory_repositoryId_fkey" FOREIGN KEY ("repositoryId") REFERENCES "Repository"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RepoIndexJob" ADD CONSTRAINT "RepoIndexJob_repositoryId_fkey" FOREIGN KEY ("repositoryId") REFERENCES "Repository"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObsTrace" ADD CONSTRAINT "ObsTrace_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObsSpan" ADD CONSTRAINT "ObsSpan_traceId_fkey" FOREIGN KEY ("traceId") REFERENCES "ObsTrace"("traceId") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObsPromptTrace" ADD CONSTRAINT "ObsPromptTrace_traceId_fkey" FOREIGN KEY ("traceId") REFERENCES "ObsTrace"("traceId") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObsToolTrace" ADD CONSTRAINT "ObsToolTrace_traceId_fkey" FOREIGN KEY ("traceId") REFERENCES "ObsTrace"("traceId") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObsAgentTrace" ADD CONSTRAINT "ObsAgentTrace_traceId_fkey" FOREIGN KEY ("traceId") REFERENCES "ObsTrace"("traceId") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObsWorkflowTrace" ADD CONSTRAINT "ObsWorkflowTrace_traceId_fkey" FOREIGN KEY ("traceId") REFERENCES "ObsTrace"("traceId") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObsKnowledgeTrace" ADD CONSTRAINT "ObsKnowledgeTrace_traceId_fkey" FOREIGN KEY ("traceId") REFERENCES "ObsTrace"("traceId") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObsContextTrace" ADD CONSTRAINT "ObsContextTrace_traceId_fkey" FOREIGN KEY ("traceId") REFERENCES "ObsTrace"("traceId") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObsRepositoryTrace" ADD CONSTRAINT "ObsRepositoryTrace_traceId_fkey" FOREIGN KEY ("traceId") REFERENCES "ObsTrace"("traceId") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObsMetric" ADD CONSTRAINT "ObsMetric_traceId_fkey" FOREIGN KEY ("traceId") REFERENCES "ObsTrace"("traceId") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObsMetric" ADD CONSTRAINT "ObsMetric_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObsAlert" ADD CONSTRAINT "ObsAlert_traceId_fkey" FOREIGN KEY ("traceId") REFERENCES "ObsTrace"("traceId") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObsAlert" ADD CONSTRAINT "ObsAlert_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObsReplay" ADD CONSTRAINT "ObsReplay_traceId_fkey" FOREIGN KEY ("traceId") REFERENCES "ObsTrace"("traceId") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObsReplay" ADD CONSTRAINT "ObsReplay_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObsExecutionSnapshot" ADD CONSTRAINT "ObsExecutionSnapshot_traceId_fkey" FOREIGN KEY ("traceId") REFERENCES "ObsTrace"("traceId") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ObsExecutionSnapshot" ADD CONSTRAINT "ObsExecutionSnapshot_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ProjectGoal" ADD CONSTRAINT "ProjectGoal_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ExecutionPlan" ADD CONSTRAINT "ExecutionPlan_goalId_fkey" FOREIGN KEY ("goalId") REFERENCES "ProjectGoal"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ExecutionTask" ADD CONSTRAINT "ExecutionTask_planId_fkey" FOREIGN KEY ("planId") REFERENCES "ExecutionPlan"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TaskDependency" ADD CONSTRAINT "TaskDependency_taskId_fkey" FOREIGN KEY ("taskId") REFERENCES "ExecutionTask"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TaskDependency" ADD CONSTRAINT "TaskDependency_dependsOnId_fkey" FOREIGN KEY ("dependsOnId") REFERENCES "ExecutionTask"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AgentAssignment" ADD CONSTRAINT "AgentAssignment_taskId_fkey" FOREIGN KEY ("taskId") REFERENCES "ExecutionTask"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Decision" ADD CONSTRAINT "Decision_goalId_fkey" FOREIGN KEY ("goalId") REFERENCES "ProjectGoal"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Decision" ADD CONSTRAINT "Decision_taskId_fkey" FOREIGN KEY ("taskId") REFERENCES "ExecutionTask"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Decision" ADD CONSTRAINT "Decision_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES "AutonomousSession"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AutonomyArtifact" ADD CONSTRAINT "AutonomyArtifact_goalId_fkey" FOREIGN KEY ("goalId") REFERENCES "ProjectGoal"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AutonomyArtifact" ADD CONSTRAINT "AutonomyArtifact_taskId_fkey" FOREIGN KEY ("taskId") REFERENCES "ExecutionTask"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AutonomyArtifact" ADD CONSTRAINT "AutonomyArtifact_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES "AutonomousSession"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BuildResult" ADD CONSTRAINT "BuildResult_taskId_fkey" FOREIGN KEY ("taskId") REFERENCES "ExecutionTask"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "BuildResult" ADD CONSTRAINT "BuildResult_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES "AutonomousSession"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TestResult" ADD CONSTRAINT "TestResult_taskId_fkey" FOREIGN KEY ("taskId") REFERENCES "ExecutionTask"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TestResult" ADD CONSTRAINT "TestResult_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES "AutonomousSession"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ReviewResult" ADD CONSTRAINT "ReviewResult_taskId_fkey" FOREIGN KEY ("taskId") REFERENCES "ExecutionTask"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ReviewResult" ADD CONSTRAINT "ReviewResult_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES "AutonomousSession"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AutonomousSession" ADD CONSTRAINT "AutonomousSession_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AutonomousSession" ADD CONSTRAINT "AutonomousSession_goalId_fkey" FOREIGN KEY ("goalId") REFERENCES "ProjectGoal"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AutonomousSession" ADD CONSTRAINT "AutonomousSession_planId_fkey" FOREIGN KEY ("planId") REFERENCES "ExecutionPlan"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ImprovementCycle" ADD CONSTRAINT "ImprovementCycle_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES "AutonomousSession"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ImprovementCycle" ADD CONSTRAINT "ImprovementCycle_planId_fkey" FOREIGN KEY ("planId") REFERENCES "ExecutionPlan"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AutonomyApproval" ADD CONSTRAINT "AutonomyApproval_sessionId_fkey" FOREIGN KEY ("sessionId") REFERENCES "AutonomousSession"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AutonomyApproval" ADD CONSTRAINT "AutonomyApproval_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AutonomyLearning" ADD CONSTRAINT "AutonomyLearning_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
