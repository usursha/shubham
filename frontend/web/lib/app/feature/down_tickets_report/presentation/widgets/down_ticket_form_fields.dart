import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/date_range_picker_wrapper/date_range_picker_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/web_dropdown_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:ops360/app/feature/down_tickets_report/presentation/bloc/bloc/down_tickets_report_bloc.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class _FormFieldData {
  final String? selectionValue;
  final List<DropdownMenuItem<String>> dropdown;

  _FormFieldData({required this.selectionValue, required this.dropdown});
}

class _SortFieldData {
  final String? selectionValue;
  final List<String> options;

  _SortFieldData({required this.selectionValue, required this.options});
}

class DateRangeFormField extends StatefulWidget {
  const DateRangeFormField({super.key});

  @override
  State<DateRangeFormField> createState() => _DateRangeFormFieldState();
}

class _DateRangeFormFieldState extends State<DateRangeFormField> {
  late final DateRangePickerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = DateRangePickerController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocSelector<DownTicketsReportBloc, DownTicketsReportState,
        _DateRangeSelection>(
      selector: (state) => _DateRangeSelection(
        startDate: state.downTicketFiltersSelection.startDate,
        endDate: state.downTicketFiltersSelection.endDate,
      ),
      builder: (context, selection) {
        if (selection.startDate != null && selection.endDate != null) {
          final start = DateFormat("dd MMM yyyy").parse(selection.startDate!);
          final end = DateFormat("dd MMM yyyy").parse(selection.endDate!);
          final newRange = PickerDateRange(start, end);

          // Update controller selection only if different
          if (_controller.selectedRange == null ||
              _controller.selectedRange!.startDate != newRange.startDate ||
              _controller.selectedRange!.endDate != newRange.endDate) {
            _controller.selectedRange = newRange;
          }
        } else {
          // Clear selection if no dates
          _controller.selectedRange = null;
        }

        return Column(
          children: [
            DateRangePickerWrapper(
              label: 'Date Range*',

              controller: _controller,
              onChange: (value) {
                final startDate =
                    DateFormat('dd MMM yyyy').format(value.startDate!);
                final endDate =
                    DateFormat('dd MMM yyyy').format(value.endDate!);

                final updatedSelection = context
                    .read<DownTicketsReportBloc>()
                    .state
                    .downTicketFiltersSelection
                    .copyWith(startDate: startDate, endDate: endDate);

                context.read<DownTicketsReportBloc>().add(
                      DownTicketsReportEvent.updateFilterSelection(
                          updatedSelection),
                    );
                context.read<DownTicketsReportBloc>().add(
                      const DownTicketsReportEvent.getFilters(),
                    );
              },
              initialSelectedRanges: null,
              // initialSelectedRanges:
              //     selection.startDate != null && selection.endDate != null
              //         ? PickerDateRange(
              //             DateFormat("dd MMM yyyy").parse(selection.startDate!),
              //             DateFormat("dd MMM yyyy").parse(selection.endDate!))
              //         : null,
            ),
          ],
        );
      },
    );
  }
}

class _DateRangeSelection {
  final String? startDate;
  final String? endDate;

  _DateRangeSelection({required this.startDate, required this.endDate});
}

class AtmIdFormField extends StatelessWidget {
  const AtmIdFormField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<DownTicketsReportBloc, DownTicketsReportState,
        _FormFieldData>(
      selector: (state) => _FormFieldData(
        selectionValue: state.downTicketFiltersSelection.atmId,
        dropdown: state.filters.atmIdDropdown,
      ),
      builder: (context, data) {
        return WebDropdown2Wrapper<String>(
          value: data.selectionValue,
          width: 23.w,
          label: "ATM ID",
          items: data.dropdown,
          onChanged: (value) {
            final updatedSelection = context
                .read<DownTicketsReportBloc>()
                .state
                .downTicketFiltersSelection
                .copyWith(atmId: value);
            context.read<DownTicketsReportBloc>().add(
                  DownTicketsReportEvent.updateFilterSelection(
                      updatedSelection),
                );
          },
        );
      },
    );
  }
}

class BankFormField extends StatelessWidget {
  const BankFormField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<DownTicketsReportBloc, DownTicketsReportState,
        _FormFieldData>(
      selector: (state) => _FormFieldData(
        selectionValue: state.downTicketFiltersSelection.bank,
        dropdown: state.filters.bankDropdown,
      ),
      builder: (context, data) {
        return WebDropdown2Wrapper<String>(
          width: 23.w,
          value: data.selectionValue,
          label: "Bank",
          items: data.dropdown,
          onChanged: (value) {
            final updatedSelection = context
                .read<DownTicketsReportBloc>()
                .state
                .downTicketFiltersSelection
                .copyWith(bank: value);
            context.read<DownTicketsReportBloc>().add(
                  DownTicketsReportEvent.updateFilterSelection(
                      updatedSelection),
                );
          },
        );
      },
    );
  }
}

class StatusFormField extends StatelessWidget {
  const StatusFormField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<DownTicketsReportBloc, DownTicketsReportState,
        _FormFieldData>(
      selector: (state) => _FormFieldData(
        selectionValue: state.downTicketFiltersSelection.status,
        dropdown: state.filters.statusDropdown,
      ),
      builder: (context, data) {
        return WebDropdown2Wrapper<String>(
          width: 23.w,
          value: data.selectionValue,
          label: "Ticket Status",
          items: data.dropdown,
          onChanged: (value) {
            final updatedSelection = context
                .read<DownTicketsReportBloc>()
                .state
                .downTicketFiltersSelection
                .copyWith(status: value);
            context.read<DownTicketsReportBloc>().add(
                  DownTicketsReportEvent.updateFilterSelection(
                      updatedSelection),
                );
          },
        );
      },
    );
  }
}

class TicketNumberFormField extends StatelessWidget {
  const TicketNumberFormField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<DownTicketsReportBloc, DownTicketsReportState,
        _FormFieldData>(
      selector: (state) => _FormFieldData(
        selectionValue: state.downTicketFiltersSelection.ticketNumber,
        dropdown: state.filters.ticketNumberDropdown,
      ),
      builder: (context, data) {
        return WebDropdown2Wrapper<String>(
          width: 23.w,
          value: data.selectionValue,
          label: "Ticket Number",
          items: data.dropdown,
          onChanged: (value) {
            final updatedSelection = context
                .read<DownTicketsReportBloc>()
                .state
                .downTicketFiltersSelection
                .copyWith(ticketNumber: value);
            context.read<DownTicketsReportBloc>().add(
                  DownTicketsReportEvent.updateFilterSelection(
                      updatedSelection),
                );
          },
        );
      },
    );
  }
}

class OwnerFormField extends StatelessWidget {
  const OwnerFormField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<DownTicketsReportBloc, DownTicketsReportState,
        _FormFieldData>(
      selector: (state) => _FormFieldData(
        selectionValue: state.downTicketFiltersSelection.owner,
        dropdown: state.filters.ownerDropdown,
      ),
      builder: (context, data) {
        return WebDropdown2Wrapper<String>(
          width: 23.w,
          value: data.selectionValue,
          label: "Owner",
          items: data.dropdown,
          onChanged: (value) {
            final updatedSelection = context
                .read<DownTicketsReportBloc>()
                .state
                .downTicketFiltersSelection
                .copyWith(owner: value);
            context.read<DownTicketsReportBloc>().add(
                  DownTicketsReportEvent.updateFilterSelection(
                      updatedSelection),
                );
          },
        );
      },
    );
  }
}

class SubCallTypeFormField extends StatelessWidget {
  const SubCallTypeFormField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<DownTicketsReportBloc, DownTicketsReportState,
        _FormFieldData>(
      selector: (state) => _FormFieldData(
        selectionValue: state.downTicketFiltersSelection.subCallType,
        dropdown: state.filters.subCallTypeDropdown,
      ),
      builder: (context, data) {
        return WebDropdown2Wrapper<String>(
          width: 23.w,
          value: data.selectionValue,
          label: "Sub Call",
          items: data.dropdown,
          onChanged: (value) {
            final updatedSelection = context
                .read<DownTicketsReportBloc>()
                .state
                .downTicketFiltersSelection
                .copyWith(subCallType: value);
            context.read<DownTicketsReportBloc>().add(
                  DownTicketsReportEvent.updateFilterSelection(
                      updatedSelection),
                );
          },
        );
      },
    );
  }
}

class ChannelExecutiveFormField extends StatelessWidget {
  const ChannelExecutiveFormField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<DownTicketsReportBloc, DownTicketsReportState,
        _FormFieldData>(
      selector: (state) => _FormFieldData(
        selectionValue: state.downTicketFiltersSelection.ceFullName,
        dropdown: state.filters.ceFullNameDropdown,
      ),
      builder: (context, data) {
        return WebDropdown2Wrapper<String>(
          width: 23.w,
          value: data.selectionValue,
          label: "Channel Executive",
          items: data.dropdown,
          onChanged: (value) {
            final updatedSelection = context
                .read<DownTicketsReportBloc>()
                .state
                .downTicketFiltersSelection
                .copyWith(ceFullName: value);
            context.read<DownTicketsReportBloc>().add(
                  DownTicketsReportEvent.updateFilterSelection(
                      updatedSelection),
                );
          },
        );
      },
    );
  }
}

class BusinessModelFormField extends StatelessWidget {
  const BusinessModelFormField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<DownTicketsReportBloc, DownTicketsReportState,
        _FormFieldData>(
      selector: (state) => _FormFieldData(
        selectionValue: state.downTicketFiltersSelection.businessModel,
        dropdown: state.filters.businessModelDropdown,
      ),
      builder: (context, data) {
        return WebDropdown2Wrapper<String>(
          width: 23.w,
          value: data.selectionValue,
          label: "Business Model",
          items: data.dropdown,
          onChanged: (value) {
            final updatedSelection = context
                .read<DownTicketsReportBloc>()
                .state
                .downTicketFiltersSelection
                .copyWith(businessModel: value);
            context.read<DownTicketsReportBloc>().add(
                  DownTicketsReportEvent.updateFilterSelection(
                      updatedSelection),
                );
          },
        );
      },
    );
  }
}

class SiteTypeFormField extends StatelessWidget {
  const SiteTypeFormField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<DownTicketsReportBloc, DownTicketsReportState,
        _FormFieldData>(
      selector: (state) => _FormFieldData(
        selectionValue: state.downTicketFiltersSelection.siteType,
        dropdown: state.filters.siteTypeDropdown,
      ),
      builder: (context, data) {
        return WebDropdown2Wrapper<String>(
          width: 23.w,
          value: data.selectionValue,
          label: "Site Type",
          items: data.dropdown,
          onChanged: (value) {
            final updatedSelection = context
                .read<DownTicketsReportBloc>()
                .state
                .downTicketFiltersSelection
                .copyWith(siteType: value);
            context.read<DownTicketsReportBloc>().add(
                  DownTicketsReportEvent.updateFilterSelection(
                      updatedSelection),
                );
          },
        );
      },
    );
  }
}

class DowntimeFormField extends StatelessWidget {
  const DowntimeFormField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<DownTicketsReportBloc, DownTicketsReportState,
        _FormFieldData>(
      selector: (state) => _FormFieldData(
        selectionValue: state.downTicketFiltersSelection.etaDateTime,
        dropdown: state.filters.etaDateTimeDropdown,
      ),
      builder: (context, data) {
        return WebDropdown2Wrapper<String>(
          width: 23.w,
          value: data.selectionValue,
          label: "Downtime",
          items: data.dropdown,
          onChanged: (value) {
            final updatedSelection = context
                .read<DownTicketsReportBloc>()
                .state
                .downTicketFiltersSelection
                .copyWith(etaDateTime: value);
            context.read<DownTicketsReportBloc>().add(
                  DownTicketsReportEvent.updateFilterSelection(
                      updatedSelection),
                );
          },
        );
      },
    );
  }
}

class SortDateFormField extends StatelessWidget {
  const SortDateFormField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<DownTicketsReportBloc, DownTicketsReportState,
        _SortFieldData>(
      selector: (state) => _SortFieldData(
        selectionValue: state.downTicketFiltersSelection.sortBy,
        options: state.filters.sortbyfield,
      ),
      builder: (context, data) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Date',
              style: TextStyleWrapper.textStyle600(
                fontSize: 14.px,
                height: 18 / 14,
                letterSpacing: -0.08,
              ),
            ),
            Gap(8.px),
            Row(
              children: data.options.map((item) {
                return Row(
                  children: [
                    Radio<String>(
                      value: item,
                      groupValue: data.selectionValue,
                      onChanged: (value) {
                        final updatedSelection = context
                            .read<DownTicketsReportBloc>()
                            .state
                            .downTicketFiltersSelection
                            .copyWith(sortBy: value);
                        context.read<DownTicketsReportBloc>().add(
                              DownTicketsReportEvent.updateFilterSelection(
                                  updatedSelection),
                            );
                      },
                      activeColor: ColorWrapper.activeBackgroundColor,
                    ),
                    Text(
                      item,
                      style: const TextStyle(
                        fontFamily: 'Lato',
                        fontWeight: FontWeight.w400,
                        fontSize: 15,
                        height: 20 / 15,
                        letterSpacing: -0.23,
                        color: Color(0xFF737373),
                      ),
                    ),
                    // spacing between options
                  ],
                );
              }).toList(),
            ),
          ],
        );
      },
    );
  }
}
