import * as Sentry from "@sentry/nestjs"
import { nodeProfilingIntegration } from "@sentry/profiling-node";

Sentry.init({
    environment: process.env.NODE_ENV,
    dsn: "https://9749ca77d4c4d645a2aa2e7cff24e1a8@o4508006457475072.ingest.us.sentry.io/4508006478774272",
    integrations: [
        nodeProfilingIntegration(),
    ],
    tracesSampleRate: 1.0,
    profilesSampleRate: 1.0,
});