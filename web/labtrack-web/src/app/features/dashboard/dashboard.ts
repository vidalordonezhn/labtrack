import { Component } from '@angular/core';
import { MatButtonModule } from '@angular/material/button';
import { MatCardModule } from '@angular/material/card';
import { MatIconModule } from '@angular/material/icon';
import { PageHeader } from '../../shared/components/page-header/page-header';

interface Stat {
  label: string;
  value: string;
  icon: string;
}

@Component({
  selector: 'app-dashboard',
  imports: [PageHeader, MatCardModule, MatIconModule, MatButtonModule],
  templateUrl: './dashboard.html',
  styleUrl: './dashboard.scss',
})
export class Dashboard {
  // Datos de ejemplo: reemplázalos por los de tu API.
  protected readonly stats: Stat[] = [
    { label: 'Muestras hoy', value: '0', icon: 'science' },
    { label: 'En proceso', value: '0', icon: 'hourglass_top' },
    { label: 'Completadas', value: '0', icon: 'task_alt' },
    { label: 'Pendientes', value: '0', icon: 'pending_actions' },
  ];
}
