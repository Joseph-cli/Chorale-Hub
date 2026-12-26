<script setup>
import { ref, watch } from 'vue'
import { useRoute } from 'vue-router'
import { sessionUser, signOut } from '../../stores/session'
import { useRouter } from 'vue-router'

const route = useRoute()
const router = useRouter()
const menuOpen = ref(false)

const links = [
  { label: 'Accueil', to: '/' },
  { label: 'À propos', to: '/a-propos' },
  { label: 'Nos chants', to: '/chants' },
  { label: 'Galerie', to: '/galerie' },
  { label: 'Événements', to: '/evenements' },
  { label: 'Direct', to: '/direct' },
  { label: 'Contact', to: '/contact' },
]

watch(() => route.fullPath, () => {
  menuOpen.value = false
})

async function logout() {
  await signOut()
  await router.push('/')
}
</script>

<template>
  <header class="site-header">
    <div class="container header-inner">
      <RouterLink class="brand" to="/" aria-label="Accueil Kékéli">
        <span class="brand-mark" aria-hidden="true">K</span>
        <span class="brand-copy">
          <strong>CHORALE KÉKÉLI</strong>
          <small>EEPT Wonyomé</small>
        </span>
      </RouterLink>

      <button
        class="menu-toggle"
        type="button"
        :aria-expanded="menuOpen"
        aria-controls="main-navigation"
        @click="menuOpen = !menuOpen"
      >
        <span></span><span></span><span></span>
        <span class="sr-only">Ouvrir le menu</span>
      </button>

      <nav id="main-navigation" class="main-nav" :class="{ 'is-open': menuOpen }" aria-label="Navigation principale">
        <RouterLink
          v-for="link in links"
          :key="link.to"
          :to="link.to"
          class="nav-link"
        >
          {{ link.label }}
        </RouterLink>
        <RouterLink v-if="!sessionUser" class="nav-login" to="/connexion">Connexion</RouterLink>
        <button v-else class="nav-login nav-logout" type="button" @click="logout">Déconnexion</button>
      </nav>
    </div>
  </header>
</template>
