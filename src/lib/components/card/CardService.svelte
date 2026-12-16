<script lang="ts">
    import { PencilIcon } from '@lucide/svelte';
    import { Frame, Avatar, Stack, Button } from 'azucar-ui';

    import type { CardService } from '#lib/api/index.ts';

    interface Props {
        service: CardService;
    }

    let { service }: Props = $props();
</script>

<Frame class="service-card" shadow border interactive>
    {#if service.canEdit}
        <div class="edit">
            <Button variant="ghost" icon={PencilIcon} href={`/services/${service.id}/edit`} />
        </div>
    {/if}

    <a href={service.url}>
        <Stack gap="sm">
            <div class="header">
                <Avatar src={service.logo} alt={service.name} size="xxl" />
            </div>

            <Stack gap="zero" class="service-card-content">
                <h4>{service.name}</h4>
                <small class="small">{service.description}</small>
            </Stack>
        </Stack>
    </a>
</Frame>

<style>
    .small {
        color: var(--color-fg-low);
        display: -webkit-box;
        -webkit-box-orient: vertical;
        -webkit-line-clamp: 2;
        line-clamp: 2;
        overflow: hidden;
        min-height: 2lh;
    }

    .header {
        position: relative;
        display: flex;
        justify-content: center;
        align-items: center;
        flex: 1;
    }

    .edit {
        z-index: 10;
        position: absolute;
        top: var(--size-xs);
        right: var(--size-xs);
    }

    :global(.service-card) {
        display: flex;
        position: relative;
        flex-direction: column;
    }

    :global(.service-card-content) {
        margin-top: auto;
    }
</style>
