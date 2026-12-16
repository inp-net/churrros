<script lang="ts">
    import type { UserProfile, Avatar } from '#lib/api/index.ts';
    import HeaderName from '#lib/components/HeaderName.svelte';

    interface Props {
        userProfile: UserProfile;
    }

    let { userProfile }: Props = $props();

    const yearBadge: Avatar = $derived({
        name: userProfile.yearTier.toString() + 'A',
        uid: 'year',
        pictureURL: '',
    });
</script>

<HeaderName
    name={userProfile.fullName}
    nickname={userProfile.nickname}
    pictureURL={userProfile.pictureURL}
    description={userProfile.description}
    badges={[yearBadge, userProfile.major]}
    links={userProfile.links}
/>
