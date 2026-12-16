<script lang="ts">
    import { type LucideIcon, Mail, MapPin } from '@lucide/svelte';
    import { Stack } from 'azucar-ui';

    import type { GroupInfos } from '#lib/api/index.ts';
    import CopyFrame from '#lib/components/CopyFrame.svelte';

    interface Props {
        groupInfo: GroupInfos;
    }
    let { groupInfo }: Props = $props();

    interface IconMap {
        data: string | null | undefined;
        icon: LucideIcon;
    }

    const showcaseInfos: IconMap[] = $derived(
        groupInfo
            ? [
                  { data: groupInfo.email?.toLowerCase(), icon: Mail },
                  { data: groupInfo.address, icon: MapPin },
              ]
            : [],
    );
</script>

<Stack gap="sm">
    {#each showcaseInfos as info}
        {#if info.data}
            <CopyFrame content={info.data} icon={info.icon} />
        {/if}
    {/each}
</Stack>
