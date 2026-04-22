<template>
  <div class="app-shell">
    <header class="app-header">
      <h1>Partner Interview App</h1>
      <nav>
        <RouterLink to="/projects">Projects</RouterLink>
      </nav>
    </header>
    <main class="app-main">
      <RouterView />
    </main>
  </div>
</template>

<style scoped>
.app-shell {
  min-height: 100vh;
}

.app-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 1.5rem 2rem;
  border-bottom: 1px solid rgba(16, 52, 59, 0.15);
}

h1 {
  margin: 0;
  font-size: 1.4rem;
}

nav :deep(a) {
  color: #0f3a40;
  text-decoration: none;
  font-weight: 600;
}

nav :deep(a.router-link-active) {
  text-decoration: underline;
}

.app-main {
  padding: 1.5rem 2rem 2.5rem;
}
</style>
