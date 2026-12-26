<script setup>
import { onMounted, ref } from 'vue'
import PageIntro from '../components/common/PageIntro.vue'
import ContentPlaceholder from '../components/common/ContentPlaceholder.vue'
import { getPublishedEvents } from '../services/community.service'

const events = ref([])
const loading = ref(true)
const errorMessage = ref('')
onMounted(async () => {
  try { events.value = await getPublishedEvents() }
  catch (error) { errorMessage.value = error.message }
  finally { loading.value = false }
})
</script>

<template>
  <PageIntro eyebrow="Agenda" title="Événements" description="Cultes, concerts et activités communautaires." />
  <section class="container content-section">
    <p v-if="loading" class="status-note">Chargement des événements…</p>
    <p v-else-if="errorMessage" class="form-error" role="alert">{{ errorMessage }}</p>
    <ContentPlaceholder v-else-if="!events.length" title="Calendrier à venir" description="Les prochains événements publiés apparaîtront ici." />
    <div v-else class="content-grid">
      <article v-for="event in events" :key="event.id" class="content-card">
        <p class="eyebrow eyebrow-dark">{{ new Date(event.starts_at).toLocaleString('fr-FR', { dateStyle: 'long', timeStyle: 'short' }) }}</p>
        <h2>{{ event.title }}</h2><p>{{ event.description }}</p><p v-if="event.venue" class="content-meta">{{ event.venue }}</p>
      </article>
    </div>
  </section>
</template>
