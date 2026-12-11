import { PUBLIC_APPLE_TEAM_ID, PUBLIC_APP_ID } from '$app/env/public';

export const prerender = true;

export const GET = () =>
    Response.json({
        applinks: {
            details: [
                {
                    appIDs: [`${PUBLIC_APPLE_TEAM_ID}.${PUBLIC_APP_ID}`],
                    components: [{ '/': '/*' }],
                },
            ],
        },
    });
