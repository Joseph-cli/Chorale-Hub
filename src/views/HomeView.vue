<script setup>
const features = [
  {
    number: '01',
    title: 'Une communauté vivante',
    text: 'Une chorale engagée dans la louange, le partage et le service.',
  },
  {
    number: '02',
    title: 'Des chants qui inspirent',
    text: 'Découvrez progressivement les œuvres et paroles de notre répertoire.',
  },
  {
    number: '03',
    title: 'Des moments à partager',
    text: 'Retrouvez nos prochaines activités, cultes et concerts.',
  },
]
</script>

<template>
  <div class="home-page">
    <section class="hero">
      <div class="hero-pattern" aria-hidden="true"></div>
      <div class="container hero-grid">
        <div class="hero-copy">
          <p class="eyebrow">Chorale chrétienne · EEPT Wonyomé</p>
          <h1>Une voix unie, une foi vivante.</h1>
          <p class="hero-lead">
            Bienvenue sur la plateforme officielle à venir de la Chorale Kékéli.
            Ensemble, nous célébrons, grandissons et servons.
          </p>
          <div class="hero-actions">
            <RouterLink class="button button-primary" to="/a-propos">Découvrir la chorale</RouterLink>
            <RouterLink class="button button-secondary" to="/evenements">Voir les événements</RouterLink>
          </div>
        </div>
        <div class="hero-emblem" aria-label="Emblème provisoire de la plateforme">
          <span>CHORALE</span>
          <strong>KÉKÉLI</strong>
          <small>LOUANGE · COMMUNION · SERVICE</small>
        </div>
      </div>
    </section>

    <section class="welcome-section">
      <div class="container">
        <p class="eyebrow eyebrow-dark">Notre vocation</p>
        <h2>Une communauté au cœur de la louange</h2>
        <div class="feature-grid">
          <article v-for="feature in features" :key="feature.number" class="feature-card">
            <span>{{ feature.number }}</span>
            <h3>{{ feature.title }}</h3>
            <p>{{ feature.text }}</p>
          </article>
        </div>
      </div>
    </section>

    <section class="invite-section">
      <div class="container invite-card">
        <div>
          <p class="eyebrow">Restez informés</p>
          <h2>Suivez la vie de la chorale</h2>
        </div>
        <RouterLink class="button button-gold" to="/galerie">Découvrir la galerie</RouterLink>
      </div>
    </section>
  </div>
</template>
