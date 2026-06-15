import 'package:flutter/material.dart';
import 'package:mobile_app/domain/exceptions/status_page_value.dart';
import 'package:mobile_app/presentation/theme/theme.dart';
import 'package:mobile_app/ui/widgets/empty_view.dart';

class StatusWidget extends StatelessWidget {
  const StatusWidget({
    super.key,
    required this.status,
    this.child,
    this.iconError,
    this.childEmpty,
    this.childLoading,
    this.onRefresh,
  });

  final StatusPage status;
  final IconData? iconError;

  final Widget? child;
  final Widget? childEmpty;
  final Widget? childLoading;

  final VoidCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    switch (status) {
      case StatusPage.loading:
        return childLoading ?? const Center(child: CircularProgressIndicator());

      case StatusPage.empty:
        return childEmpty ?? Container();

      case StatusPage.success:
        return child ?? Container();

      case StatusPage.initial:
        return Container();

      default:
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: EmptyView(
            icon: iconError ?? Icons.error_outline,
            title: _getErrorTitle(),
            subtitle: _getErrorSubtitle(),
            action: onRefresh != null
                ? FilledButton.icon(
                    onPressed: onRefresh,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Intentar de nuevo'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.white,
                    ),
                  )
                : null,
          ),
        );
    }
  }

  String _getErrorTitle() {
    switch (status) {
      case StatusPage.noConnection:
        return 'Sin conexion a internet';

      case StatusPage.backendError:
        return 'Error en la solicitud';

      case StatusPage.serverError:
        return 'Error del servidor';

      case StatusPage.unauthorized:
        return 'Sesion expirada';

      default:
        return 'Ocurrio un problema';
    }
  }

  String _getErrorSubtitle() {
    switch (status) {
      case StatusPage.noConnection:
        return 'Verifica tu conexion e intenta nuevamente.';

      case StatusPage.backendError:
        return 'No se pudo procesar la informacion enviada.';

      case StatusPage.serverError:
        return 'Intenta otra vez en unos momentos.';

      case StatusPage.unauthorized:
        return 'Vuelve a iniciar sesion para continuar.';

      default:
        return 'Intenta nuevamente en un momento.';
    }
  }
}
