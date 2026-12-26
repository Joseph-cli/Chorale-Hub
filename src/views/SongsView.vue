<script setup>
import { onMounted, ref } from 'vue'
import PageIntro from '../components/common/PageIntro.vue'
import ContentPlaceholder from '../components/common/ContentPlaceholder.vue'
import { getPublishedSongs } from '../services/community.service'

const songs = ref([])
const loading = ref(true)
const errorMessage = ref('')
onMounted(async () => {
  try { songs.value = await getPublishedSongs() }
  catch (error) { errorMessage.value = error.message }
  finally { loading.value = false }
})
</script>

<template>
  <PageIntro eyebrow="Répertoire" title="Nos chants" description="Les œuvres qui accompagnent nos temps de louange." />
  <section class="container content-section">
    <p v-if="loading" class="status-note">Chargement du répertoire…</p>
    <p v-else-if="errorMessage" class="form-error" role="alert">{{ errorMessage }}</p>
    <ContentPlaceholder v-else-if="!songs.length" title="Bibliothèque musicale" description="Les chants validés et publiés apparaîtront ici." />
    <div v-else class="content-grid">
      <article v-for="song in songs" :key="song.id" class="content-card">
        <p v-if="song.category" class="eyebrow eyebrow-dark">{{ song.category }}</p>
        <h2>{{ song.title }}</h2><p v-if="song.artist" class="content-meta">{{ song.artist }}</p>
        <details v-if="song.lyrics"><summary>Afficher les paroles</summary><p class="lyrics">{{ song.lyrics }}</p></details>
      </article>
    </div>
  </section>
</template>
