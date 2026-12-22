import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'text_field6_model.dart';
export 'text_field6_model.dart';

class TextField6Widget extends StatefulWidget {
  const TextField6Widget({
    super.key,
    bool? label,
    bool? helper,
    bool? leadingIcon,
    bool? leadingIconPresent,
    bool? trailingIcon,
    bool? trailingIconPresent,
    String? hint,
    String? value,
    String? onChange,
    String? onSubmit,
    String? radius,
    String? variant,
    bool? error,
  })  : this.label = label ?? false,
        this.helper = helper ?? false,
        this.leadingIcon = leadingIcon ?? false,
        this.leadingIconPresent = leadingIconPresent ?? false,
        this.trailingIcon = trailingIcon ?? false,
        this.trailingIconPresent = trailingIconPresent ?? false,
        this.hint = hint ?? 'Type here...',
        this.value = value ?? 'Alex Rivera',
        this.onChange = onChange ?? '',
        this.onSubmit = onSubmit ?? '',
        this.radius = radius ?? 'lg',
        this.variant = variant ?? 'outlined',
        this.error = error ?? false;

  final bool label;
  final bool helper;
  final bool leadingIcon;
  final bool leadingIconPresent;
  final bool trailingIcon;
  final bool trailingIconPresent;
  final String hint;
  final String value;
  final String onChange;
  final String onSubmit;
  final String radius;
  final String variant;
  final bool error;

  @override
  State<TextField6Widget> createState() => _TextField6WidgetState();
}

class _TextField6WidgetState extends State<TextField6Widget> {
  late TextField6Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TextField6Model());

    _model.inputTextController ??= TextEditingController(text: widget.value);
    _model.inputFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Expanded(
          flex: 1,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 16.0),
            child: TextFormField(
              controller: _model.inputTextController,
              focusNode: _model.inputFocusNode,
              autofocus: true,
              autofillHints: [AutofillHints.email],
              obscureText: false,
              decoration: InputDecoration(
                labelStyle: FlutterFlowTheme.of(context).labelMedium.override(
                      font: GoogleFonts.plusJakartaSans(
                        fontWeight: FontWeight.w500,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelMedium.fontStyle,
                      ),
                      color: Color(0xFF57636C),
                      fontSize: 14.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w500,
                      fontStyle:
                          FlutterFlowTheme.of(context).labelMedium.fontStyle,
                    ),
                hintText: widget.hint,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: FlutterFlowTheme.of(context).secondary,
                    width: 2.0,
                  ),
                  borderRadius: BorderRadius.circular(40.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: FlutterFlowTheme.of(context).tertiary,
                    width: 2.0,
                  ),
                  borderRadius: BorderRadius.circular(40.0),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0xFFFF5963),
                    width: 2.0,
                  ),
                  borderRadius: BorderRadius.circular(40.0),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0xFFFF5963),
                    width: 2.0,
                  ),
                  borderRadius: BorderRadius.circular(40.0),
                ),
                filled: true,
                fillColor: FlutterFlowTheme.of(context).primaryBackground,
                contentPadding: EdgeInsets.all(24.0),
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.plusJakartaSans(
                      fontWeight: FontWeight.w500,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    color: Color(0xFF101213),
                    fontSize: 14.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w500,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
              keyboardType: TextInputType.emailAddress,
              cursorColor: Color(0xFF4B39EF),
              validator:
                  _model.inputTextControllerValidator.asValidator(context),
            ),
          ),
        ),
      ],
    );
  }
}
