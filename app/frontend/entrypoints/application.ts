import { createApp } from 'vue'
import { router } from '../router'
import App from '../components/App.vue'
import '../styles/application.css'

createApp(App).use(router).mount('#app')
