<script setup>
import { onMounted, reactive, ref } from 'vue'
import PageIntro from '../components/common/PageIntro.vue'
import { deleteEvent, deleteSong, getAdminContent, saveEvent, saveSong } from '../services/community.service'

const events = ref([])
const songs = ref([])
const loading = ref(true)
const saving = ref(false)
const errorMessage = ref('')
const successMessage = ref('')
const eventForm = reactive({ id: null, title: '', description: '', starts_at: '', venue: '', status: 'draft' })
const songForm = reactive({ id: null, title: '', artist: '', category: '', lyrics: '', status: 'draft' })

async function refresh() {
  const content = await getAdminContent()
  events.value = content.events
  songs.value = content.songs
}

onMounted(async () => {
  try { await refresh() }
  catch { errorMessage.value = 'Impossible de charger les données. Vérifiez le schéma Supabase et vos droits administrateur.' }
  finally { loading.value = false }
})

function editEvent(event) {
  Object.assign(eventForm, event, { starts_at: new Date(event.starts_at).toISOString().slice(0, 16) })
  successMessage.value = ''
}
function editSong(song) { Object.assign(songForm, song); successMessage.value = '' }
function resetEvent() { Object.assign(eventForm, { id: null, title: '', description: '', starts_at: '', venue: '', status: 'draft' }) }
function resetSong() { Object.assign(songForm, { id: null, title: '', artist: '', category: '', lyrics: '', status: 'draft' }) }

async function submitEvent() {
  saving.value = true; errorMessage.value = ''
  try {
    await saveEvent({ ...eventForm, starts_at: new Date(eventForm.starts_at).toISOString() })
    resetEvent(); await refresh(); successMessage.value = 'Événement enregistré.'
  } catch (error) { errorMessage.value = error.message || 'Enregistrement impossible.' }
  finally { saving.value = false }
}
async function submitSong() {
  saving.value = true; errorMessage.value = ''
  try {
    await saveSong({ ...songForm })
    resetSong(); await refresh(); successMessage.value = 'Chant enregistré.'
  } catch (error) { errorMessage.value = error.message || 'Enregistrement impossible.' }
  finally { saving.value = false }
}
async function removeEvent(id) {
  if (!window.confirm('Supprimer cet événement ?')) return
  try { await deleteEvent(id); await refresh() } catch (error) { errorMessage.value = error.message || 'Suppression impossible.' }
}
async function removeSong(id) {
  if (!window.confirm('Supprimer ce chant ?')) return
  try { await deleteSong(id); await refresh() } catch (error) { errorMessage.value = error.message || 'Suppression impossible.' }
}
</script>

<template>
  <PageIntro eyebrow="Administration" title="Tableau de bord" description="Gérez les événements et les chants publiés par la chorale." />
  <section class="container admin-section">
    <p v-if="loading" class="status-note">Chargement…</p>
    <template v-else>
      <p v-if="errorMessage" class="form-error" role="alert">{{ errorMessage }}</p>
      <p v-if="successMessage" class="form-success" role="status">{{ successMessage }}</p>
      <div class="admin-grid">
        <form class="admin-card" @submit.prevent="submitEvent">
          <div class="admin-heading"><h2>{{ eventForm.id ? 'Modifier un événement' : 'Ajouter un événement' }}</h2><button v-if="eventForm.id" type="button" class="text-link" @click="resetEvent">Annuler</button></div>
          <label for="event-title">Titre</label><input id="event-title" v-model.trim="eventForm.title" required maxlength="160" />
          <label for="event-description">Description</label><textarea id="event-description" v-model.trim="eventForm.description" rows="3" />
          <label for="event-date">Date et heure</label><input id="event-date" v-model="eventForm.starts_at" type="datetime-local" required />
          <label for="event-venue">Lieu</label><input id="event-venue" v-model.trim="eventForm.venue" maxlength="180" />
          <label for="event-status">Publication</label><select id="event-status" v-model="eventForm.status"><option value="draft">Brouillon</option><option value="published">Publié</option></select>
          <button class="button button-primary" type="submit" :disabled="saving">{{ saving ? 'Enregistrement…' : 'Enregistrer l’événement' }}</button>
        </form>
        <form class="admin-card" @submit.prevent="submitSong">
          <div class="admin-heading"><h2>{{ songForm.id ? 'Modifier un chant' : 'Ajouter un chant' }}</h2><button v-if="songForm.id" type="button" class="text-link" @click="resetSong">Annuler</button></div>
          <label for="song-title">Titre</label><input id="song-title" v-model.trim="songForm.title" required maxlength="180" />
          <label for="song-artist">Auteur ou interprète</label><input id="song-artist" v-model.trim="songForm.artist" maxlength="180" />
          <label for="song-category">Catégorie</label><input id="song-category" v-model.trim="songForm.category" maxlength="100" />
          <label for="song-lyrics">Paroles</label><textarea id="song-lyrics" v-model="songForm.lyrics" rows="5" />
          <label for="song-status">Publication</label><select id="song-status" v-model="songForm.status"><option value="draft">Brouillon</option><option value="published">Publié</option></select>
          <button class="button button-primary" type="submit" :disabled="saving">{{ saving ? 'Enregistrement…' : 'Enregistrer le chant' }}</button>
        </form>
      </div>
      <div class="admin-grid admin-lists">
        <section class="admin-card"><h2>Événements</h2><p v-if="!events.length" class="status-note">Aucun événement.</p>
          <article v-for="event in events" :key="event.id" class="admin-row"><div><strong>{{ event.title }}</strong><small>{{ new Date(event.starts_at).toLocaleString('fr-FR') }} · {{ event.status === 'published' ? 'Publié' : 'Brouillon' }}</small></div><div class="row-actions"><button type="button" @click="editEvent(event)">Modifier</button><button type="button" @click="removeEvent(event.id)">Supprimer</button></div></article>
        </section>
        <section class="admin-card"><h2>Chants</h2><p v-if="!songs.length" class="status-note">Aucun chant.</p>
          <article v-for="song in songs" :key="song.id" class="admin-row"><div><strong>{{ song.title }}</strong><small>{{ song.status === 'published' ? 'Publié' : 'Brouillon' }}</small></div><div class="row-actions"><button type="button" @click="editSong(song)">Modifier</button><button type="button" @click="removeSong(song.id)">Supprimer</button></div></article>
        </section>
      </div>
    </template>
  </section>
</template>
