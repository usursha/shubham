import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';

class SearchIconDropdownWrapper extends StatelessWidget {
  final List<DropdownModel> items;
  final DropdownModel? selectedItem;
  final void Function(DropdownModel?)? onChanged;
  final double width;
  final String hintText;
  final Color backGroundColor;
  TextEditingController controller;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final bool? isSearchEnable;
  SearchIconDropdownWrapper(
      {super.key,
      required this.width,
      required this.items,
      this.hintText = "Please select item",
      this.backGroundColor = ColorWrapper.inputBackgroundColor,
      this.selectedItem,
      this.onChanged,
      required this.controller,
      this.leadingIcon,
      this.trailingIcon,
      this.isSearchEnable = true});

  @override
  Widget build(BuildContext context) {
    //final initialSelectedItem = (selectedItem == null && items.isNotEmpty) ? items.first : selectedItem;
    return Container(
      height: 40,
      alignment: Alignment.topCenter,
      decoration: BoxDecoration(
          color: backGroundColor,
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          border: Border.all(color: ColorWrapper.brandControlBackgroundColor)),
      padding: const EdgeInsets.only(left: 12),
      child: DropdownMenu<DropdownModel>(
        controller: controller,
        width: width,
        menuHeight: 200,
        label: null,
        leadingIcon: leadingIcon,
        enableSearch: false ?? true,
        selectedTrailingIcon: const SizedBox.shrink(),
        trailingIcon: const SizedBox.shrink(),
        inputDecorationTheme: InputDecorationTheme(
          alignLabelWithHint: true,
          prefixIconConstraints: const BoxConstraints(maxHeight: 26.27, minWidth: 16.27),
          border: InputBorder.none,
          isDense: true,
          isCollapsed: true,
          contentPadding: const EdgeInsets.only(top: -10, right: -10),
          hintStyle: TextStyleWrapper.textStyle400(color: ColorWrapper.greyColor, fontSize: 15),
        ),
        hintText: hintText,
        menuStyle: MenuStyle(
            padding: WidgetStateProperty.all(EdgeInsets.zero),
            backgroundColor: WidgetStateProperty.all(backGroundColor)),
        requestFocusOnTap: true,
        enableFilter: true,
        initialSelection: selectedItem,
        onSelected: onChanged,
        searchCallback: (entries, query) {},
        filterCallback: (entries, filter) {
          final String trimmedFilter = filter.trim().toLowerCase();
          if (trimmedFilter.isEmpty) {
            return entries;
          }

          return entries
              .where(
                (DropdownMenuEntry<DropdownModel> entry) => entry.label.toLowerCase().contains(trimmedFilter),
              )
              .toList();
        },
        dropdownMenuEntries: items.map((DropdownModel menu) {
          return DropdownMenuEntry<DropdownModel>(value: menu, label: menu.value);
        }).toList(),
      ),
    );
  }
}

class SearchIconDropdownWrapper2 extends StatelessWidget {
  final List<DropdownMenuItem<String>> items;
  final String? selectedItem;
  final void Function(String?)? onChanged;
  final double width;
  final String hintText;
  final Color backGroundColor;
  final TextEditingController controller;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final bool? isSearchEnable;
  final TextEditingController? textEditingController;
  const SearchIconDropdownWrapper2(
      {super.key,
      required this.width,
      required this.items,
      this.hintText = "Please select item",
      this.backGroundColor = ColorWrapper.inputBackgroundColor,
      this.selectedItem,
      this.onChanged,
      required this.controller,
      this.leadingIcon,
      this.trailingIcon,
      this.textEditingController,
      this.isSearchEnable = true});

  @override
  Widget build(BuildContext context) {
    return TypeAheadField<DropdownMenuItem>(
      suggestionsCallback: (search) async {
        if (search.trim() == '') {
          return items;
        }
        return items.where((DropdownMenuItem option) {
          return option.value.toLowerCase().contains(search.trim().toLowerCase());
        }).toList();
      },
      builder: (context, controller, focusNode) {
        return TextField(
            controller: controller,
            focusNode: focusNode,
            autofocus: true,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Search',
            ));
      },
      itemBuilder: (context, city) {
        return ListTile(
          title: Text(city.value),
          // subtitle: Text(city.country),
        );
      },
      onSelected: (city) {
        onChanged?.call(city.value);
        // Navigator.of(context).push<void>(
        //   MaterialPageRoute(
        //     builder: (context) => CityPage(city: city),
        //   ),
        // );
      },
    );
    return DropdownButtonHideUnderline(
      child: DropdownButton2<String>(
        isExpanded: true,
        hint: Text(
          'Select Item',
          style: TextStyle(
            fontSize: 14,
            color: Theme.of(context).hintColor,
          ),
        ),
        items: items,
        value: selectedItem,
        onChanged: onChanged,
        buttonStyleData: const ButtonStyleData(
          padding: EdgeInsets.symmetric(horizontal: 16),
          height: 40,
          width: 200,
        ),
        dropdownStyleData: const DropdownStyleData(
          maxHeight: 200,
        ),
        menuItemStyleData: const MenuItemStyleData(
          height: 40,
        ),
        dropdownSearchData: DropdownSearchData(
          searchController: textEditingController,
          searchInnerWidgetHeight: 50,
          searchInnerWidget: Container(
            height: 50,
            padding: const EdgeInsets.only(
              top: 8,
              bottom: 4,
              right: 8,
              left: 8,
            ),
            child: TextFormField(
              expands: true,
              maxLines: null,
              controller: textEditingController,
              decoration: InputDecoration(
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                hintText: 'Search for an item...',
                hintStyle: const TextStyle(fontSize: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          searchMatchFn: (item, searchValue) {
            return item.value.toString().contains(searchValue);
          },
        ),
        //This to clear the search value when you close the menu
        onMenuStateChange: (isOpen) {
          if (!isOpen) {
            textEditingController?.clear();
          }
        },
      ),
    );
    // return SizedBox(
    //   height: 40,
    //   width: 300,
    //   child: Autocomplete<DropdownModel>(
    //     displayStringForOption: (option) {
    //       return option.title;
    //     },
    //     optionsBuilder: (TextEditingValue textEditingValue) {
    //       if (textEditingValue.text == '') {
    //         return items;
    //       }
    //       // return items.map((e) => )
    //       return items.where((DropdownModel option) {
    //         return option.title.toLowerCase().contains(textEditingValue.text.toLowerCase());
    //       });
    //     },
    //     onSelected: (option) {
    //       onChanged?.call(option.title);
    //     },
    //     optionsViewOpenDirection: OptionsViewOpenDirection.down,
    //   ),
    // );
    // return Container(
    //   height: 40,
    //   alignment: Alignment.topCenter,
    //   decoration: BoxDecoration(
    //       color: backGroundColor,
    //       borderRadius: const BorderRadius.all(Radius.circular(8)),
    //       border: Border.all(color: ColorWrapper.brandControlBackgroundColor)),
    //   padding: const EdgeInsets.only(left: 12),
    //   child: DropdownMenu<DropdownModel>(
    //     controller: controller,
    //     width: width,
    //     menuHeight: 200,
    //     label: null,
    //     leadingIcon: leadingIcon,
    //     enableSearch: false ?? true,
    //     selectedTrailingIcon: const SizedBox.shrink(),
    //     trailingIcon: const SizedBox.shrink(),
    //     inputDecorationTheme: InputDecorationTheme(
    //       alignLabelWithHint: true,
    //       prefixIconConstraints: const BoxConstraints(maxHeight: 26.27, minWidth: 16.27),
    //       border: InputBorder.none,
    //       isDense: true,
    //       isCollapsed: true,
    //       contentPadding: const EdgeInsets.only(top: -10, right: -10),
    //       hintStyle: TextStyleWrapper.textStyle400(color: ColorWrapper.greyColor, fontSize: 15),
    //     ),
    //     hintText: hintText,
    //     menuStyle: MenuStyle(
    //         padding: WidgetStateProperty.all(EdgeInsets.zero),
    //         backgroundColor: WidgetStateProperty.all(backGroundColor)),
    //     requestFocusOnTap: true,
    //     enableFilter: true,
    //     initialSelection: selectedItem,
    //     onSelected: onChanged,
    //     dropdownMenuEntries: items.map((DropdownModel menu) {
    //       return DropdownMenuEntry<DropdownModel>(value: menu, label: menu.value);
    //     }).toList(),
    //   ),
    // );
  }
}
