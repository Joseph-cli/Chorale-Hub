<template>
  <footer class="site-footer">
    <div class="container footer-grid">
      <div>
        <div class="footer-brand">Chorale Kékéli</div>
        <p>Chanter, servir et grandir ensemble au sein de l'EEPT Wonyomé.</p>
      </div>
      <div>
        <h2>Navigation</h2>
        <RouterLink to="/a-propos">À propos</RouterLink>
        <RouterLink to="/chants">Nos chants</RouterLink>
        <RouterLink to="/evenements">Événements</RouterLink>
        <RouterLink to="/direct">Direct</RouterLink>
      </div>
      <div>
        <h2>Contact</h2>
        <p>EEPT Wonyomé</p>
        <p>Informations de contact à confirmer</p>
        <RouterLink to="/contact">Nous écrire</RouterLink>
      </div>
    </div>
    <div class="container footer-bottom">
      <span>&copy; {{ new Date().getFullYear() }} Chorale Kékéli.</span>
      <span>Site institutionnel en cours de réalisation.</span>
    </div>
  </footer>
</template>
