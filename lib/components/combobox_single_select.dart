import 'package:flutter/material.dart';
import 'package:moon_design/moon_design.dart';

typedef Option =
    ({
      String text,
      String value,
      Widget? leading,
      Widget? trailing,
      dynamic data,
    });

class ComboboxSingleSelect extends StatefulWidget {
  final List<Option> options;
  final String hintText;
  final void Function(int index, Option option)? onSelected;

  const ComboboxSingleSelect({
    super.key,
    this.options = const [],
    this.hintText = '',
    this.onSelected,
  });

  @override
  State<ComboboxSingleSelect> createState() => _ComboboxSingleSelectState();
}

class _ComboboxSingleSelectState extends State<ComboboxSingleSelect> {
  final FocusNode _focusNode = FocusNode();
  final TextEditingController _searchController = TextEditingController();

  List<Option> _filteredOptionsList = [];
  Option? _selectedOption;
  bool _showDropdown = false;

  bool get _optionIsSelected => _selectedOption?.text == _searchController.text;

  String get _inputValue => _searchController.text.trim().toLowerCase();

  void _performSearch() {
    setState(() {
      if (!_optionIsSelected && _selectedOption != null) _selectedOption = null;

      _filteredOptionsList =
          widget.options
              .where(
                (Option option) =>
                    option.text.toLowerCase().contains(_inputValue),
              )
              .toList();
      _showDropdown = true;
    });
  }

  void _handleSelect(Option option) {
    setState(() {
      _showDropdown = false;
      _searchController.text = option.text;
      _selectedOption = option;
      _focusNode.unfocus();
    });
    final selectedIndex = widget.options.indexWhere(
      (o) => o.value == option.value,
    );
    if (selectedIndex >= 0 && widget.onSelected != null) {
      widget.onSelected!(selectedIndex, widget.options[selectedIndex]);
    }
  }

  void _showAllOptionsList() {
    setState(() {
      _filteredOptionsList = widget.options;
      _showDropdown = !_showDropdown;
    });
  }

  void _handleDropdownTapOutside() {
    setState(() {
      _showDropdown = false;
      if (!_optionIsSelected) _searchController.clear();
      _focusNode.unfocus();
    });
  }

  void _handleInputTapOutside() {
    if (_focusNode.hasFocus && !_showDropdown) {
      if (!_optionIsSelected) _searchController.clear();
      _focusNode.unfocus();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: MoonDropdown(
        show: _showDropdown,
        constrainWidthToChild: true,
        onTapOutside: () => _handleDropdownTapOutside(),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 200),
          child:
              _filteredOptionsList.isEmpty
                  ? const MoonMenuItem(label: Text('无结果'))
                  : ListView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemCount: _filteredOptionsList.length,
                    itemBuilder: (BuildContext _context, int index) {
                      if (index >= _filteredOptionsList.length) {
                        return const SizedBox.shrink();
                      }
                      final Option option = _filteredOptionsList[index];
                      return MoonMenuItem(
                        onTap: () => _handleSelect(option),
                        label: Text(option.text),
                        leading: option.leading,
                        trailing: option.trailing,
                      );
                    },
                  ),
        ),
        child: MoonTextInput(
          activeBorderColor: ColorScheme.of(context).primary,
          focusNode: _focusNode,
          hintText: widget.hintText,
          controller: _searchController,
          // The onTap() and onChanged() properties are used instead of a listener to initiate search on every input tap.
          // Listener only triggers on input change.
          onTap: () => _performSearch(),
          onTapOutside: (PointerDownEvent _) => _handleInputTapOutside(),
          onChanged: (String _) => _performSearch(),
          leading:
              _selectedOption?.trailing != null
                  ? Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [_selectedOption!.trailing!],
                  )
                  : null,
          trailing: MoonButton.icon(
            buttonSize: MoonButtonSize.xs,
            hoverEffectColor: Colors.transparent,
            onTap: () => _showAllOptionsList(),
            icon: AnimatedRotation(
              duration: const Duration(milliseconds: 200),
              turns: _showDropdown ? -0.5 : 0,
              child: const Icon(MoonIcons.controls_chevron_down_16_light),
            ),
          ),
        ),
      ),
    );
  }
}
