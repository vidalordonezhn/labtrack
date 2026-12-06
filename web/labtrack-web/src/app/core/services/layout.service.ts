import { BreakpointObserver, Breakpoints } from '@angular/cdk/layout';
import { Injectable, computed, inject, signal } from '@angular/core';
import { toSignal } from '@angular/core/rxjs-interop';
import { map } from 'rxjs';

/** Estado global del layout (menú abierto/cerrado, móvil o escritorio). */
@Injectable({ providedIn: 'root' })
export class LayoutService {
  private readonly breakpoints = inject(BreakpointObserver);

  readonly isMobile = toSignal(
    this.breakpoints
      .observe([Breakpoints.XSmall, Breakpoints.Small])
      .pipe(map((result) => result.matches)),
    { initialValue: false },
  );

  private readonly desktopOpen = signal(true);
  private readonly mobileOpen = signal(false);

  readonly sidenavOpen = computed(() =>
    this.isMobile() ? this.mobileOpen() : this.desktopOpen(),
  );

  toggleSidenav(): void {
    const target = this.isMobile() ? this.mobileOpen : this.desktopOpen;
    target.update((open) => !open);
  }

  closeOnMobile(): void {
    if (this.isMobile()) this.mobileOpen.set(false);
  }
}
