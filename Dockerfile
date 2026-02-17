FROM alpine:latest

RUN apk add libgcc libstdc++ ripgrep git curl bash

RUN curl -fsSL https://claude.ai/install.sh | bash

ENV PATH="$PATH:/root/.local/bin"
ENV IS_SANDBOX=1

RUN echo '{"hasCompletedOnboarding": true}' > /root/.claude.json

RUN echo '{"skipDangerousModePermissionPrompt": true}' > /root/.claude/settings.json

ENTRYPOINT ["claude", "--dangerously-skip-permissions"]
