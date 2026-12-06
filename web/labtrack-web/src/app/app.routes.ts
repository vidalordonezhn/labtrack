import { Routes } from '@angular/router';
export const routes: Routes = [
  {
    path: '',
    loadComponent: () => import('./layout/admin-layout/admin-layout').then((m) => m.AdminLayout),
    // Todas las pantallas que van dentro del admin (con menú y toolbar) van aquí.
    children: [
      { path: '', pathMatch: 'full', redirectTo: 'dashboard' },
      {
        path: 'dashboard',
        title: 'Dashboard | LabTrack',
        loadComponent: () => import('./features/dashboard/dashboard').then((m) => m.Dashboard),
      },
      // Ejemplo de una feature nueva:
      {
         path: 'muestras',
         title: 'Muestras | LabTrack',
         loadComponent: () => import('./features/muestras/muestras').then((m) => m.Muestras),
      },
      {
        path: '**',
        title: 'No encontrado | LabTrack',
        loadComponent: () => import('./features/not-found/not-found').then((m) => m.NotFound),
      },
    ],
  },
  // Pantallas sin layout (ej. login) irían aquí, fuera del AdminLayout:
  // { path: 'login', loadComponent: () => import('./features/auth/login/login').then((m) => m.Login) },
];
