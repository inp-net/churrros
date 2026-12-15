// this util can help you get lists of Avatar to be used as badges in many components.
// it can be good idea to have this centralise to have more control on it.

import type { Avatar, UserProfile } from '#lib/api/types.ts';

export function getUserAvatar(userProfile: UserProfile): (Avatar | null)[] {
    return [
        {
            name: userProfile.yearTier.toString() + 'A',
            uid: 'year',
            pictureURL: '',
        },
        userProfile.major,
    ];
}
