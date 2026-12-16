<script lang="ts">
    import { Stack } from 'azucar-ui';

    import type { GroupBoardMembers } from '#lib/api/index.ts';

    import GroupMemberAvatar from '../avatar/GroupMemberAvatar.svelte';

    interface Props {
        groupBoardMembers: GroupBoardMembers;
    }
    let { groupBoardMembers }: Props = $props();
</script>

<Stack gap="sm">
    {#each groupBoardMembers.boardMembers as boardMember (boardMember.avatar.uid)}
        <GroupMemberAvatar groupMember={boardMember} showMember={true} />
    {/each}
</Stack>
