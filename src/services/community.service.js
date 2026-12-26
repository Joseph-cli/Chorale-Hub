import { supabase, isSupabaseConfigured } from './supabase'

function requireSupabase() {
  if (!isSupabaseConfigured) throw new Error('Supabase n’est pas configuré.')
  return supabase
}

export async function getPublishedEvents() {
  const { data, error } = await requireSupabase()
    .from('events').select('id,title,description,starts_at,venue')
    .eq('status', 'published').order('starts_at', { ascending: true })
  if (error) throw error
  return data
}

export async function getPublishedSongs() {
  const { data, error } = await requireSupabase()
    .from('songs').select('id,title,artist,category,lyrics')
    .eq('status', 'published').order('title', { ascending: true })
  if (error) throw error
  return data
}

export async function getAdminContent() {
  const client = requireSupabase()
  const [events, songs] = await Promise.all([
    client.from('events').select('*').order('starts_at', { ascending: true }),
    client.from('songs').select('*').order('title', { ascending: true }),
  ])
  if (events.error) throw events.error
  if (songs.error) throw songs.error
  return { events: events.data, songs: songs.data }
}

export async function saveEvent(event) {
  const client = requireSupabase()
  const query = event.id
    ? client.from('events').update(event).eq('id', event.id)
    : client.from('events').insert(event)
  const { error } = await query
  if (error) throw error
}

export async function deleteEvent(id) {
  const { error } = await requireSupabase().from('events').delete().eq('id', id)
  if (error) throw error
}

export async function saveSong(song) {
  const client = requireSupabase()
  const query = song.id
    ? client.from('songs').update(song).eq('id', song.id)
    : client.from('songs').insert(song)
  const { error } = await query
  if (error) throw error
}

export async function deleteSong(id) {
  const { error } = await requireSupabase().from('songs').delete().eq('id', id)
  if (error) throw error
}
