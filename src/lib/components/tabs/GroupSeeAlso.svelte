<script lang="ts">
    import { Stack } from 'azucar-ui';

    import type { GroupSeeAlso } from '#lib/api/index.ts';
    import Avatar from '#lib/components/avatar/Avatar.svelte';

    interface Props {
        groupSeeAlso: GroupSeeAlso;
    }

    let { groupSeeAlso }: Props = $props();
</script>

<Stack>
    {#each groupSeeAlso.familyChildren as familyChildren (familyChildren.uid)}
        <Avatar avatar={familyChildren} />
        <p>{familyChildren.description}</p>
    {/each}
    {#each groupSeeAlso.related as related (related.uid)}
        <Avatar avatar={related} />
        <p>{related.description}</p>
    {/each}
</Stack>
