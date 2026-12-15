<script lang="ts">
    import type { UserProfile } from '#lib/api/index.ts';
    import HeaderName from '#lib/components/HeaderName.svelte';
    import { getUserAvatar } from '#lib/utils/avatar.ts';

    interface Props {
        userProfile: UserProfile;
    }

    let { userProfile }: Props = $props();
</script>

<HeaderName
    name={userProfile.fullName}
    nickname={userProfile.nickname}
    pictureURL={userProfile.pictureURL}
    description={userProfile.description}
    badges={getUserAvatar(userProfile)}
    links={userProfile.links}
/>
