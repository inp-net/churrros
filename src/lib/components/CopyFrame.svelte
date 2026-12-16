<script lang="ts">
    import { type LucideIcon, Copy } from '@lucide/svelte';
    import { Frame, Flex, Toast } from 'azucar-ui';
    import { Toaster, toast } from 'svelte-sonner';

    import { m } from '#lib/paraglide/messages.js';

    interface Props {
        content: string;
        copy?: string;
        icon?: LucideIcon;
    }

    function showToast() {
        toast.custom(Toast, {
            componentProps: {
                children: toastContent,
                variant: 'danger',
                closeable: true,
                customIcon: Copy,
            },
        });
    }

    function copyAction() {
        showToast();
        navigator.clipboard.writeText(copy);
    }

    let { content, copy = content, icon: Icon }: Props = $props();
</script>

<Toaster />

{#snippet toastContent()}
    <p style="width: 200px">{m['copied']()}</p>
{/snippet}

<button type="button" onclick={copyAction}>
    <Frame interactive>
        <Flex wrap="nowrap" gap="md" align="center">
            {#if Icon}
                <Icon size="1rem" />
            {/if}
            <span>{content}</span>
        </Flex>
    </Frame>
</button>
