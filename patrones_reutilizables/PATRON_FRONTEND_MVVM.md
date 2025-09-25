# Patrón: Arquitectura MVVM Híbrida en Flutter

Este documento describe el patrón de arquitectura Model-View-ViewModel (MVVM) utilizado en el frontend de Flutter, con un enfoque híbrido específico para optimizar la gestión del estado y los re-dibujos de la UI.

## Componentes

1.  **Model:** Representa los datos y la lógica de negocio. Son las clases puras de Dart que mapean las respuestas de la API (ej. `Clasificador`, `Materia`, `PersonaEntidad`).

2.  **View (Vista):** La capa de la UI (Widgets de Flutter). Su única responsabilidad es mostrar el estado proporcionado por el ViewModel y notificarle las acciones del usuario (ej. clics en botones, entrada de texto). Las Vistas son "tontas" y no contienen lógica de negocio.

3.  **ViewModel (Modelo de Vista):** Actúa como intermediario entre el Modelo y la Vista. Expone el estado de la UI a la Vista y maneja las acciones del usuario invocando la lógica de negocio correspondiente (generalmente a través de servicios).

## Implementación Específica en `gestion_profesores`

Hemos adoptado un enfoque MVVM híbrido que combina `ChangeNotifier` con `ValueNotifier` para lograr una gestión de estado más granular y eficiente.

### 1. ViewModel Base (`ChangeNotifier`)

El ViewModel es una clase que extiende `ChangeNotifier`. Esto permite que los widgets que dependen de él de forma global (como un `Scaffold` que muestra un `SnackBar`) puedan ser notificados.

```dart
// Ejemplo: ClasificadorViewModel
class ClasificadorViewModel extends ChangeNotifier {
    final ClasificadorService _clasificadorService;
    
    // ... constructores y otros métodos ...

    // Notifica a los listeners globales si es necesario,
    // por ejemplo, después de una operación exitosa.
    void operacionCompletada() {
        notifyListeners();
    }
}
```

### 2. Estado Granular (`ValueNotifier`)

Dentro del ViewModel, el estado específico de la UI (como listas de datos, indicadores de carga, mensajes de error) se gestiona con `ValueNotifier`.

*   **Ventaja:** Permite que solo los widgets que escuchan un `ValueNotifier` específico se re-dibujen cuando su valor cambia, en lugar de re-dibujar toda la pantalla. Esto es mucho más performante.

```dart
// Dentro de ClasificadorViewModel
class ClasificadorViewModel extends ChangeNotifier {
    // ...

    // Estado expuesto como ValueNotifier
    final ValueNotifier<List<Clasificador>> clasificadores = ValueNotifier([]);
    final ValueNotifier<bool> isLoading = ValueNotifier(false);
    final ValueNotifier<String?> errorMessage = ValueNotifier(null);

    Future<void> fetchClasificadores() async {
        isLoading.value = true;
        errorMessage.value = null;
        try {
            final data = await _clasificadorService.getClasificadores();
            clasificadores.value = data;
        } catch (e) {
            errorMessage.value = e.toString();
        } finally {
            isLoading.value = false;
        }
    }
}
```

### 3. Vista Reactiva (`ValueListenableBuilder`)

La Vista (el Widget) utiliza `ValueListenableBuilder` para escuchar los cambios en los `ValueNotifier` expuestos por el ViewModel y re-dibujar solo las partes necesarias de la UI.

```dart
// En la pantalla de la lista de clasificadores (la Vista)
class ClasificadorListScreen extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
        final viewModel = Provider.of<ClasificadorViewModel>(context, listen: false);

        return Scaffold(
            // ...
            body: ValueListenableBuilder<bool>(
                valueListenable: viewModel.isLoading,
                builder: (context, loading, _) {
                    if (loading) {
                        return Center(child: CircularProgressIndicator());
                    }
                    
                    return ValueListenableBuilder<List<Clasificador>>(
                        valueListenable: viewModel.clasificadores,
                        builder: (context, clasificadores, _) {
                            return ListView.builder(
                                itemCount: clasificadores.length,
                                itemBuilder: (context, index) {
                                    // ... construir el item de la lista
                                },
                            );
                        },
                    );
                },
            ),
        );
    }
}
```

## Conclusión

Este patrón híbrido nos proporciona:
- **Organización:** Una clara separación de responsabilidades (MVVM).
- **Eficiencia:** Re-dibujos mínimos y localizados de la UI gracias a `ValueNotifier`.
- **Escalabilidad:** Un modelo predecible y fácil de mantener para añadir nuevas funcionalidades.

El módulo de **Clasificador** es la implementación de referencia de este patrón en el proyecto.
