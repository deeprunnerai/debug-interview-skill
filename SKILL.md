# Debug Interview Generator

Generate intentionally buggy technical interview projects with realistic bugs, logs, and documentation.

## What This Skill Does

Creates complete, broken codebases for technical interviews including:

- Intentionally buggy code with varying difficulty levels
- Realistic error logs and stack traces
- Partial test coverage with failing tests
- Candidate setup instructions
- Private solution guide for interviewers

## Usage

Invoke this skill when you need to create a debugging exercise for technical interviews:

```
/debug-interview
```

Then answer the interactive prompts about:
- Role level (Junior, Mid, Senior, Principal)
- Interview duration (30/45/60 minutes)
- Technology stack
- Bug complexity and types

## Project Types

**Backend Services**
- REST API with database
- Payment processing service
- Authentication microservice
- Message queue worker

**Frontend Applications**
- React dashboard with API integration
- Form validation and submission
- Real-time updates

**Full-Stack**
- E-commerce checkout flow
- User management system
- Analytics dashboard

**AI/ML Projects**
- LangChain chat assistant
- RAG implementation
- Model inference service
- Agent orchestration

## Bug Categories

**Obvious Bugs** (Quick to find)
- Missing imports or typos
- Incorrect environment variables
- Syntax errors that prevent startup

**Hidden Bugs** (Require investigation)
- Race conditions
- Memory leaks
- Connection pool exhaustion
- Incorrect async/await patterns

**Design Issues** (Senior+ roles)
- Missing error handling
- Security vulnerabilities
- Performance bottlenecks
- Architecture anti-patterns

## Output

The skill generates:

1. **Complete Project Structure**
   - Source code with injected bugs
   - Configuration files
   - Dependency manifests
   - Test files

2. **Candidate README**
   - Setup instructions
   - Task description
   - Evaluation criteria

3. **Solution Guide** (Interviewer only)
   - Bug locations and fixes
   - Time estimates per bug
   - Hints to provide if stuck
   - Evaluation rubric

4. **Error Logs**
   - Realistic stack traces
   - Application logs with clues

## Interview Flow

**Setup (5-10 mins)**
- Candidate clones repo
- Installs dependencies
- Attempts to run application
- Encounters first bug

**Debugging (30-50 mins)**
- Fixes startup issues
- Uses logs to find problems
- Tests their fixes
- Identifies design flaws

**Discussion (10 mins)**
- Explains approach
- Discusses improvements
- Architecture recommendations

## Examples

Generate a broken Node.js API:
```
Create a broken interview project for Senior SDE, 45 minutes, Node.js/Express payment service with database and security bugs
```

Generate an AI project:
```
Create a broken LangChain RAG assistant for AI Engineer role, 60 minutes, with vector database and prompt engineering issues
```

Generate frontend project:
```
Create a broken React dashboard for Mid-level SDE, 30 minutes, with state management and API integration bugs
```

## Customization

You can request specific:
- Bug types (performance, security, logic)
- Technology versions
- Domain context (fintech, healthcare, e-commerce)
- Specific frameworks or libraries
- Number and difficulty of bugs

## Best Practices

**For Interviewers:**
- Review the solution guide before the interview
- Prepare hints for each bug level
- Have a backup project if candidate solves too quickly
- Take notes on debugging approach, not just solutions

**For Fair Evaluation:**
- Ensure bugs are realistic, not obscure
- Mix obvious and hidden issues
- Include bugs that reflect real production scenarios
- Avoid gotchas that require specific domain knowledge
