/** Elemento del menú lateral. */
export interface NavItem {
  label: string;
  /** Nombre del ícono de Material Symbols (https://fonts.google.com/icons). */
  icon: string;
  route: string;
}

/** Grupo de elementos del menú, con un título opcional. */
export interface NavGroup {
  title?: string;
  items: NavItem[];
}
