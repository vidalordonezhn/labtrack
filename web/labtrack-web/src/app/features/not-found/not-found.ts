import { Component } from '@angular/core';
import { MatButtonModule } from '@angular/material/button';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-not-found',
  imports: [RouterLink, MatButtonModule],
  template: `
    <h1>404</h1>
    <p>La página que buscas no existe.</p>
    <a mat-flat-button routerLink="/">Volver al inicio</a>
  `,
  styles: `
    :host {
      display: grid;
      place-items: center;
      gap: 12px;
      padding: 64px 16px;
      text-align: center;
    }
    h1 {
      margin: 0;
      font: var(--mat-sys-display-large);
      color: var(--mat-sys-primary);
    }
    p {
      margin: 0;
    }
  `,
})
export class NotFound {}
