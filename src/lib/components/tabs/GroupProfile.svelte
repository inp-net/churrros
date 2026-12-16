<script lang="ts">
    import type { GroupProfile, Avatar } from '#lib/api/index.ts';
    import HeaderName from '#lib/components/HeaderName.svelte';
    import { m } from '#lib/paraglide/messages.js';

    interface Props {
        groupProfile: GroupProfile;
    }

    let { groupProfile }: Props = $props();

    const memberBadge: Avatar = $derived({
        name: groupProfile.membersCount + ' ' + m['members']().toLowerCase(),
        uid: 'membre',
        pictureURL: '',
    });
</script>

<HeaderName
    name={groupProfile.group.name}
    pictureURL={groupProfile.group.pictureURL}
    description={groupProfile.description}
    badges={[memberBadge]}
    links={groupProfile.links}
/>
