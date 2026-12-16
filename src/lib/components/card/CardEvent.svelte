<script lang="ts">
    import { ArrowRightIcon, CalendarIcon, MapPinIcon } from '@lucide/svelte';
    import { Avatar, Button, Flex, Frame, Stack } from 'azucar-ui';

    import type { Event } from '#lib/api/index.ts';
    import { formatISODateToLocale } from '#lib/utils/dates.ts';

    interface Props {
        // The event to display in the card event component
        event: Event;
    }

    let { event }: Props = $props();
</script>

<Frame class="event-card" shadow border interactive>
    <a href={`/events/${event.id}`}>
        {#if event.pictureURL && event.pictureURL.length > 0}
            <div class="event-image-wrapper" style="--image-url: url({event.pictureURL});"></div>
        {/if}
        <Stack padding="md">
            <Flex justify="space-between" wrap={'nowrap'}>
                <Flex gap="xs" wrap={'nowrap'}>
                    <Avatar src={event.organizer.pictureURL} alt={event.organizer.name} size="lg" />
                    <Stack gap="zero">
                        <small>{event.organizer.name}</small>
                        <h4 class="event-title">{event.title}</h4>
                    </Stack>
                </Flex>

                <Button variant="ghost" icon={ArrowRightIcon} />
            </Flex>
            <p class="event-description">{event.descriptionPreview}</p>
            <Flex justify="space-between">
                {#if event.startsAt || event.endsAt}
                    <Flex justify="center" align="center" gap="xs">
                        <CalendarIcon />
                        <p>
                            <span>
                                {formatISODateToLocale(event.startsAt)}
                            </span>
                            -
                            <span>
                                {formatISODateToLocale(event.endsAt)}
                            </span>
                        </p>
                    </Flex>
                {/if}
                {#if event.location.length > 0}
                    <Flex justify="center" align="center" gap="xs">
                        <MapPinIcon />
                        <p>{event.location}</p>
                    </Flex>
                {/if}
            </Flex>
        </Stack>
    </a>
</Frame>

<style>
    :global(.event-card) {
        padding: 0 !important;
        overflow: hidden;
        position: relative;
    }

    /* Add a border around the card */
    :global(.event-card)::after {
        border-radius: inherit;
        box-shadow: inherit;
        content: '';
        inset: 0;
        pointer-events: none;
        position: absolute;
    }

    .event-description {
        color: var(--color-fg-low);
    }

    .event-image-wrapper {
        width: 100%;
        aspect-ratio: 2/1;
        background-image: var(--image-url);
        background-size: cover;
        background-position: center;
    }
</style>
