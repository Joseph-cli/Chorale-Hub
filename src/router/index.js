import { createRouter, createWebHistory } from 'vue-router'
import { initializeSession, sessionUser, isAdmin } from '../stores/session'

const routes = [
  { path: '/', name: 'home', component: () => import('../views/HomeView.vue') },
  { path: '/a-propos', name: 'about', component: () => import('../views/AboutView.vue') },
  { path: '/chants', name: 'songs', component: () => import('../views/SongsView.vue') },
  { path: '/galerie', name: 'gallery', component: () => import('../views/GalleryView.vue') },
  { path: '/responsables', name: 'leaders', component: () => import('../views/LeadersView.vue') },
  { path: '/evenements', name: 'events', component: () => import('../views/EventsView.vue') },
  { path: '/direct', name: 'live', component: () => import('../views/LiveView.vue') },
  { path: '/contact', name: 'contact', component: () => import('../views/ContactView.vue') },
  { path: '/connexion', name: 'login', component: () => import('../views/LoginView.vue'), meta: { guestOnly: true } },
  { path: '/administration', name: 'admin', component: () => import('../views/AdminView.vue'), meta: { requiresAdmin: true } },
]

const router = createRouter({
  history: createWebHistory(),
  routes,
  scrollBehavior: () => ({ top: 0 }),
})

router.beforeEach(async (to) => {
  await initializeSession()
  if (to.meta.requiresAdmin) {
    if (!sessionUser.value) return { name: 'login', query: { redirect: to.fullPath } }
    if (!isAdmin.value) return { name: 'home' }
  }
  if (to.meta.guestOnly && sessionUser.value) return isAdmin.value ? { name: 'admin' } : { name: 'home' }
})

export default router
