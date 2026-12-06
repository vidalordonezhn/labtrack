import { NavGroup } from '../models/nav-item';

/**
 * Menú lateral del admin.
 * Cuando crees una pantalla nueva en features/, agrega aquí su entrada
 * y su ruta en app.routes.ts.
 */
export const NAVIGATION: NavGroup[] = [
  {
    items: [{ label: 'Dashboard', icon: 'dashboard', route: '/dashboard' }],
  },
  // Ejemplo:
  {
     title: 'Laboratorio',
     items: [
       { label: 'Muestras', icon: 'science', route: '/muestras' },
      // { label: 'Pacientes', icon: 'group', route: '/pacientes' },
     ],
  },
];
