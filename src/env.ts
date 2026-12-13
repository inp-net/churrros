import { defineEnvVars } from '@sveltejs/kit/env';

export const variables = defineEnvVars({
    PUBLIC_API_AUTH_URL: {
        public: true,
        description: 'The base URL for the API authentication endpoint',
        schema: (value) => {
            if (!value) throw new Error('PUBLIC_API_AUTH_URL is required');
            return value;
        },
    },
    PUBLIC_API_URL: {
        public: true,
        description: 'The base URL for the API',
        schema: (value) => {
            if (!value) throw new Error('PUBLIC_API_URL is required');
            return value;
        },
    },
    PUBLIC_APP_ID: {
        public: true,
        static: true,
        description: 'The app id used for redirection to the capacitor native app.',
    },
    PUBLIC_ANDROID_SHA256_CERTIFICATE: {
        public: true,
        static: true,
        description:
            'The SHA256 certificate fingerprint used for Android app verification. Can be generated using the following command: cd android && ./gradlew signingReport # FOR DEBUG ONLY',
    },
    PUBLIC_APPLE_TEAM_ID: {
        public: true,
        static: true,
        description: 'The Apple team id used for redirection to the capacitor native app.',
    },
});
