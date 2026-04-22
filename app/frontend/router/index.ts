import { createRouter, createWebHistory, type RouteRecordRaw } from 'vue-router'
import ProjectsIndexPage from '../pages/ProjectsIndexPage.vue'
import ProjectDetailPage from '../pages/ProjectDetailPage.vue'

const routes: RouteRecordRaw[] = [
  { path: '/', redirect: '/projects' },
  { path: '/projects', name: 'projects-index', component: ProjectsIndexPage },
  { path: '/projects/:id', name: 'project-detail', component: ProjectDetailPage },
]

export const router = createRouter({
  history: createWebHistory(),
  routes,
})
