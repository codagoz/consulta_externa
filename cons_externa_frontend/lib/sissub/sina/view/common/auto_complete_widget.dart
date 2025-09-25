import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class AutocompleteWidget<DataType extends Object> extends StatefulWidget {
  final Future<List<DataType>> Function(String) searchFunction;
  final String Function(DataType) displayStringForOption;
  final String hintText; // Simplificado a String
  final void Function(DataType) selectedOption;
  final double? optionsMaxWidth; // Opcional maxWidth
  final EdgeInsetsGeometry? optionsPadding; // Opcional padding
  final Duration
      doubleEnterThreshold; // Nuevo parámetro para el umbral del doble ENTER
  final VoidCallback? onDoubleEnter; // Nuevo callback para el doble ENTER
  DateTime? _lastEnterPressTime; // Para detectar doble ENTER

  AutocompleteWidget({
    super.key,
    required this.searchFunction,
    required this.displayStringForOption,
    required this.selectedOption,
    required this.hintText, // Ahora String
    this.optionsMaxWidth, // Añadido al constructor
    this.optionsPadding, // Añadido al constructor
    this.doubleEnterThreshold =
        const Duration(milliseconds: 300), // Valor por defecto para el umbral
    this.onDoubleEnter, // Callback opcional para el doble ENTER
  });

  @override
  State<AutocompleteWidget<DataType>> createState() =>
      _AutocompleteWidgetState<DataType>();
}

class _AutocompleteWidgetState<DataType extends Object>
    extends State<AutocompleteWidget<DataType>> {
  final FocusNode _focusNode = FocusNode();
  final TextEditingController _textController = TextEditingController();

  @override
  void dispose() {
    _focusNode.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RawAutocomplete<DataType>(
      textEditingController: _textController,
      focusNode: _focusNode,
      optionsBuilder: (TextEditingValue textEditingValue) async {
        if (textEditingValue.text.isEmpty) {
          return await widget.searchFunction('');
        } else {
          return await widget.searchFunction(textEditingValue.text);
        }
      },
      onSelected: (DataType selectedOption) {
        _textController.text = widget.displayStringForOption(selectedOption);
        widget.selectedOption(selectedOption);
        _focusNode.unfocus();
      },
      displayStringForOption: widget.displayStringForOption,
      optionsViewBuilder: (BuildContext context,
          AutocompleteOnSelected<DataType> onSelected,
          Iterable<DataType> options) {
        return Material(
          child: Align(
            alignment: Alignment.topLeft,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.5,
                maxWidth: widget.optionsMaxWidth ??
                    MediaQuery.of(context).size.width *
                        0.3, // Usa el parámetro opcional
              ),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: options.length,
                itemBuilder: (BuildContext context, int index) {
                  final DataType option = options.elementAt(index);
                  return InkWell(
                    onTap: () {
                      onSelected(option);
                    },
                    child: Builder(
                      builder: (BuildContext context) {
                        final bool highlight =
                            AutocompleteHighlightedOption.of(context) == index;
                        if (highlight) {
                          SchedulerBinding.instance.addPostFrameCallback((_) {
                            Scrollable.ensureVisible(context, alignment: 0.5);
                          });
                        }
                        return Container(
                          color:
                              highlight ? Theme.of(context).focusColor : null,
                          padding: widget.optionsPadding ??
                              const EdgeInsets.all(
                                  16.0), // Usa el parámetro opcional
                          child: Text(widget.displayStringForOption(option)),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
      fieldViewBuilder: (
        BuildContext context,
        TextEditingController fieldController,
        FocusNode fieldFocusNode,
        VoidCallback onFieldSubmitted,
      ) {
        return TextFormField(
          controller: fieldController,
          focusNode: fieldFocusNode,
          onFieldSubmitted: (value) {
            onFieldSubmitted(); // Llama al comportamiento original de onFieldSubmitted
            print(
                "onFieldSubmitted detectado!"); // Mensaje por defecto al presionar ENTER
            DateTime now = DateTime.now();
            if (widget._lastEnterPressTime != null) {
              if (now.difference(widget._lastEnterPressTime!) <
                  widget.doubleEnterThreshold) {
                // Doble ENTER detectado
                if (widget.onDoubleEnter != null) {
                  widget.onDoubleEnter!(); // Llama al callback si está definido
                } else {
                  print(
                      'Doble ENTER detectado!'); // Mensaje por defecto si no hay callback
                }
                widget._lastEnterPressTime =
                    null; // Resetea para no detectar triples ENTER rápidos
                return; // Sale para no re-establecer _lastEnterPressTime abajo inmediatamente
              }
            }
            widget._lastEnterPressTime =
                now; // Guarda el tiempo del último ENTER
          },
          decoration: InputDecoration(
            hintText: widget.hintText, // Ahora usa String directamente
            isDense: true,
            filled: true,
            suffixIcon: IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {
                fieldController.clear();
                if (!_focusNode.hasFocus) {
                  _focusNode.requestFocus();
                }
              },
            ),
          ),
        );
      },
    );
  }
}
