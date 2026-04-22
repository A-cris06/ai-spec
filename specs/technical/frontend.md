# Spec Técnica — Frontend Angular

## Stack
| Elemento | Versión |
|----------|---------|
| Angular | 19.2.21 |
| Angular Material | 19.2.19 |
| TypeScript | 5.7.2 |
| RxJS | 7.8.0 |

## Estructura de módulos (lazy-loaded)
```
AppModule
├── AuthModule        → /auth/login
├── IncidenciasModule → /incidencias/*
└── UsuariosModule    → /usuarios/*
```

## Rutas
| Ruta | Componente | Descripción |
|------|-----------|-------------|
| `/` | — | Redirige a `/auth/login` |
| `/auth/login` | LoginComponent | Formulario de acceso |
| `/incidencias` | BienvenidaComponent | Dashboard de bienvenida |
| `/incidencias/lista` | ListaComponent | Listado con filtros |
| `/incidencias/detalle/:id` | DetalleComponent | Vista detalle + historial |
| `/incidencias/crear` | CrearComponent | Formulario de creación |
| `/incidencias/actividad` | ActividadComponent | Feed de actividad reciente |
| `/usuarios/lista` | ListaComponent | Listado de usuarios |
| `/usuarios/detalle/:id` | DetalleComponent | Detalle de usuario |
| `/usuarios/crear` | CrearComponent | Formulario de creación |

## Modelos (TypeScript)
```typescript
interface Usuario {
  id: number;
  nombre: string;
  email: string;
  rol: 'ADMIN' | 'SOPORTE' | 'USUARIO';
  fechaAlta: string;
}

interface Incidencia {
  id: number;
  titulo: string;
  descripcion: string;
  estado: 'ABIERTA' | 'EN_PROGRESO' | 'CERRADA';
  prioridad: 'BAJA' | 'MEDIA' | 'ALTA' | 'CRITICA';
  fechaCreacion: string;
  fechaActualizacion: string;
}

interface Notificacion {
  id: number;
  incidenciaId: number;
  evento: string;
  mensaje: string;
  fechaRecepcion: string;
}
```

## Servicios y endpoints que consumen
| Servicio | Endpoints |
|----------|-----------|
| `IncidenciaService` | `GET/POST /incidencias`, `PUT/DELETE /incidencias/{id}` |
| `UsuarioService` | `GET/POST /usuarios`, `GET /usuarios/{id}` |
| `NotificacionService` | `GET /notificaciones`, `GET /notificaciones/{incidenciaId}` |

## Proxy de desarrollo
Configurado en `proxy.conf.json`: `/api/**` → `http://localhost:8080`

## Sesión
Almacenada en `sessionStorage` del navegador (no JWT, no cookies). Sin autenticación real en esta versión.
