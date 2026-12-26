<script setup>
import { ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import PageIntro from '../components/common/PageIntro.vue'
import { supabase, isSupabaseConfigured } from '../services/supabase'

const route = useRoute()
const router = useRouter()
const email = ref('')
const password = ref('')
const loading = ref(false)
const errorMessage = ref('')

async function submitLogin() {
  errorMessage.value = ''
  if (!isSupabaseConfigured) {
    errorMessage.value = 'La connexion n’est pas encore configurée. Ajoutez les variables Supabase dans Vercel ou .env.local.'
    return
  }
  loading.value = true
  const { error } = await supabase.auth.signInWithPassword({ email: email.value, password: password.value })
  loading.value = false
  if (error) {
    errorMessage.value = 'Connexion impossible. Vérifiez vos identifiants ou contactez un responsable.'
    return
  }
  await router.replace(typeof route.query.redirect === 'string' ? route.query.redirect : '/')
}
</script>

<template>
  <PageIntro eyebrow="Espace choristes" title="Connexion" description="Accès réservé aux membres autorisés." />
  <section class="container auth-section">
    <form class="auth-card" @submit.prevent="submitLogin">
      <label for="email">Adresse électronique</label>
      <input id="email" v-model.trim="email" type="email" autocomplete="email" placeholder="nom@exemple.com" required />
      <label for="password">Mot de passe</label>
      <input id="password" v-model="password" type="password" autocomplete="current-password" minlength="8" required />
      <button class="button button-primary" type="submit" :disabled="loading">{{ loading ? 'Connexion…' : 'Se connecter' }}</button>
      <p v-if="errorMessage" class="form-error" role="alert">{{ errorMessage }}</p>
      <p class="status-note">Les comptes sont créés par un responsable de la chorale.</p>
    </form>
  </section>
</template>
