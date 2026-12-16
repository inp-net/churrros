<script lang="ts">
    import { page } from '$app/state';
    import { createQuery } from '@tanstack/svelte-query';
    import { Stack, Tabs } from 'azucar-ui';

    import { groupRepository } from '#lib/api/index.ts';
    import GroupBoardMembers from '#lib/components/tabs/GroupBoardMembers.svelte';
    import GroupInfo from '#lib/components/tabs/GroupInfo.svelte';
    import GroupProfile from '#lib/components/tabs/GroupProfile.svelte';
    import GroupSeeAlso from '#lib/components/tabs/GroupSeeAlso.svelte';
    import { m } from '#lib/paraglide/messages.js';

    const TABS = ['info', 'members', 'seealso'] as const;
    type Tab = (typeof TABS)[number];

    let selected = $state(0);
    const activeTab = $derived<Tab>(TABS[selected] ?? 'info');

    const tab = $derived<Tab>((page.url.searchParams.get('tab') as Tab) || 'info'),
        queryProfile = createQuery(() => ({
            queryFn: () => groupRepository.getGroupProfile(page.params.id),
            queryKey: ['group', page.params.id],
        })),
        queryInfo = createQuery(() => ({
            enabled: tab === 'info',
            queryFn: () => groupRepository.getGroupInfos(page.params.id),
            queryKey: ['group', page.params.id, 'info'],
        })),
        queryBoardMembers = createQuery(() => ({
            enabled: tab === 'members',
            queryFn: () => groupRepository.getGroupBoardMembers(page.params.id),
            queryKey: ['group', page.params.id, 'members'],
        })),
        querySeeAlso = createQuery(() => ({
            enabled: tab === 'seealso',
            queryFn: () => groupRepository.getGroupSeeAlso(page.params.id),
            queryKey: ['group', page.params.id, 'see-also'],
        }));
</script>

<Stack gap="xl">
    <div>
        {#if queryProfile.isPending}
            <p>{m['loading']()}</p>
        {:else if queryProfile.isError}
            <p>ERROR</p>
        {:else if queryProfile.data}
            <GroupProfile groupProfile={queryProfile.data} />
        {/if}
    </div>

    <Stack gap="md">
        <Tabs tabs={TABS.map((t) => m[t]())} bind:selected>
            {#snippet content()}
                {#if activeTab === 'info'}
                    {#if queryInfo.isPending}
                        <p>{m['loading']()}</p>
                    {:else if queryInfo.isError}
                        <p>ERROR</p>
                    {:else if queryInfo.data}
                        <GroupInfo groupInfo={queryInfo.data} />
                    {/if}
                {:else if activeTab === 'members'}
                    {#if queryBoardMembers.isPending}
                        <p>{m['loading']()}</p>
                    {:else if queryBoardMembers.isError}
                        <p>ERROR</p>
                    {:else if queryBoardMembers.data}
                        <GroupBoardMembers groupBoardMembers={queryBoardMembers.data} />
                    {/if}
                {:else if activeTab === 'seealso'}
                    {#if querySeeAlso.isPending}
                        <p>{m['loading']()}</p>
                    {:else if querySeeAlso.isError}
                        <p>ERROR</p>
                    {:else if querySeeAlso.data}
                        <GroupSeeAlso groupSeeAlso={querySeeAlso.data} />
                    {/if}
                {/if}
            {/snippet}
        </Tabs>
    </Stack>
</Stack>
