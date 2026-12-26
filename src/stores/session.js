import { computed, ref } from 'vue'
import { supabase, isSupabaseConfigured } from '../services/supabase'

const user = ref(null)
const profile = ref(null)
const initialized = ref(false)
let initialization

async function loadProfile(currentUser) {
  if (!currentUser || !supabase) {
    profile.value = null
    return
  }
  const { data, error } = await supabase.from('profiles').select('display_name,role,active').eq('id', currentUser.id).maybeSingle()
  if (error) throw error
  profile.value = data
}

export async function initializeSession() {
  if (initialization) return initialization
  initialization = (async () => {
    if (isSupabaseConfigured) {
      const { data, error } = await supabase.auth.getSession()
      if (error) throw error
      user.value = data.session?.user ?? null
      await loadProfile(user.value).catch(() => { profile.value = null })
      supabase.auth.onAuthStateChange((_event, session) => {
        user.value = session?.user ?? null
        queueMicrotask(() => loadProfile(user.value).catch(() => { profile.value = null }))
      })
    }
    initialized.value = true
  })()
  return initialization
}

export const sessionUser = computed(() => user.value)
export const sessionProfile = computed(() => profile.value)
export const isAdmin = computed(() => profile.value?.active && profile.value?.role === 'admin')

export async function signOut() {
  if (!supabase) return
  const { error } = await supabase.auth.signOut()
  if (error) throw error
}
