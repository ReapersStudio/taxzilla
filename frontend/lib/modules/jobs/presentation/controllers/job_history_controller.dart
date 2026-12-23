import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/jobs/data/model/compliant_job_textfield.dart';
import 'package:taxzilla_app/modules/jobs/data/model/request/compliant_job/upsert_compliant_job_service_request.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/compliant_job.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/compliant_job_info.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/modules/jobs/domain/repositories/compliant_jobs_repository.dart';
import 'package:taxzilla_app/modules/jobs/domain/repositories/jobs_repository.dart';
import 'package:taxzilla_app/modules/jobs/domain/usecases/add_compliant_job_service_use_case.dart';
import 'package:taxzilla_app/modules/jobs/domain/usecases/create_compliant_jobs_use_case.dart';
import 'package:taxzilla_app/modules/jobs/domain/usecases/get_compliant_jobs_use_case.dart';
import 'package:taxzilla_app/modules/jobs/domain/usecases/get_job_details_use_case.dart';
import 'package:taxzilla_app/modules/jobs/domain/usecases/remove_compliant_job_use_case.dart';
import 'package:taxzilla_app/modules/jobs/domain/usecases/update_compliant_job_use_case.dart';
import 'package:taxzilla_app/modules/jobs/domain/usecases/update_job_use_case.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_controller.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recurrence_info.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/modules/services/domain/repositories/service_repository.dart';
import 'package:taxzilla_app/modules/services/domain/resources/repeat_type.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/service/calculate_recurrence_use_case.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/close_job_step.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/resources/extensions/text_field_state_extension.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class JobHistoryController extends GetxController {
  final EventService _eventService;
  final CompliantJobsRepository _compliantJobsRepository;
  final JobsRepository _jobsRepository;
  final ServiceRepository _serviceRepository;
  final OngoingController _ongoingController;

  RxBool isUpdatingJob = false.obs;

  Rx<Job>? jobDetail;
  RxBool isFetchingJobDetail = false.obs;

  Rx<CompliantJob>? compliantJob;
  RxList<CompliantJobInfo> compliantJobs = <CompliantJobInfo>[].obs;
  RxBool isFetchingCompliantJobs = false.obs;
  RxString compliantErrorMessage = ''.obs;

  RxBool isCreatingCompliantJob = false.obs;
  RxBool isAddingCompliantJob = false.obs;
  RxBool isUpdatingCompliantJob = false.obs;
  RxString deleteCompliantJobId = ''.obs;
  RxBool isDeletingCompliantJob = false.obs;

  /// Add or Edit Compliant Job
  Rx<CompliantJobTextField> compliantJobTextField =
      CompliantJobTextField.initial().obs;
  Rx<CompliantJobInfo>? selectedJobInfo;
  RxBool isAddCompliantJob = false.obs;
  RxBool isEditCompliantJob = false.obs;

  RxBool isUpdatingJobStatus = false.obs;

  Rx<TextFieldState> nextOccurrenceDateState = TextFieldState().obs;
  Rx<DateTime>? nextOccurrenceDate;
  Rx<TextFieldState> nextOccurrenceDueDateState = TextFieldState().obs;
  Rx<DateTime>? nextOccurrenceDueDate;
  RxBool isUpdatingOccurrence = false.obs;

  /// Cancel Job
  Rx<TextFieldState> cancelJobReasonState = TextFieldState().obs;
  Rx<TextFieldState> cancelJobReasonDropdownState = TextFieldState().obs;
  Rx<Reason>? selectedCancelJobReason;
  RxBool isCancelled = false.obs;
  RxBool isCancelingJob = false.obs;

  Rx<CloseJobStep> closeJobStep = CloseJobStep.isCancelled.obs;

  RxBool isInitializing = false.obs;

  JobHistoryController(
    this._eventService,
    this._compliantJobsRepository,
    this._jobsRepository,
    this._serviceRepository,
    this._ongoingController,
  );

  DateTime getDateToLastMoment(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
  }

  void onSelectAgent(FilterUserData? agent) async {
    if (agent == null) return;

    setAgent(agent);
    _eventService
        .addEventWithData(AppEvents.getAccountsOfAgent, {'agentId': agent.id});
  }

  void setAgent(FilterUserData agent) {
    isFetchingCompliantJobs.value = true;
    compliantJobTextField.value.agent = agent;
    compliantJobTextField.value.agentState.controller.text = agent.name;
    isFetchingCompliantJobs.value = false;
  }

  void clearAgent() async {
    isFetchingCompliantJobs.value = true;
    compliantJobTextField.value.agent = null;
    compliantJobTextField.value.agentState.clear();
    isFetchingCompliantJobs.value = false;
  }

  void clearAccount() async {
    isFetchingCompliantJobs.value = true;
    compliantJobTextField.value.account = null;
    compliantJobTextField.value.accountState.clear();
    isFetchingCompliantJobs.value = false;
  }

  void getJobDetails(String jobId) async {
    isFetchingJobDetail.value = true;
    final response = await GetJobDetailsUseCase(_jobsRepository)(jobId);

    isFetchingJobDetail.value = false;

    if (response.status.isNotSuccess) {
      jobDetail = null;
      return;
    }

    setJobDetails(response.data);
  }

  void setJobDetails(Job? job, {CloseJobStep? step}) {
    if (job == null) return;

    setNextOccurrenceDate(job.nextOccurrence);
    setNextOccurrenceDueDate(job.nextOccurrenceDueAt);
    closeJobStep.value = step ?? CloseJobStep.isCancelled;

    if (jobDetail == null) {
      jobDetail = job.obs;
      isFetchingJobDetail.value = false;
      return;
    }

    jobDetail!.value = job;
    isFetchingJobDetail.value = false;
  }

  void closeJobStatusDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }

  void onSelectNextOccurrenceDate() async {
    final date = await getDateTime(
      initialDate: jobDetail?.value.nextOccurrence,
    );

    setNextOccurrenceDate(date);
  }

  void setNextOccurrenceDate(DateTime? date) {
    if (date == null) return;

    isFetchingJobDetail.value = true;
    nextOccurrenceDateState.value.controller.text = date.toDDMMMYYYY;

    if (nextOccurrenceDate == null) {
      nextOccurrenceDate = date.obs;
      isFetchingJobDetail.value = false;
      return;
    }

    nextOccurrenceDate!.value = date;
    isFetchingJobDetail.value = false;
  }

  void onChangeCanRecur(bool val) async {
    if (jobDetail == null) return;

    final response = await UpdateJobUseCase(_jobsRepository)(
        jobId: jobDetail!.value.id, canRecur: val);

    if (response.status.isNotSuccess) return;

    setJobDetails(response.data, step: CloseJobStep.occurrence);
  }

  void onSelectNextOccurrenceDueDate() async {
    final date = await getDateTime(
      initialDate: jobDetail?.value.nextOccurrenceDueAt,
    );

    setNextOccurrenceDueDate(date);
  }

  void setNextOccurrenceDueDate(DateTime? date) {
    if (date == null) return;

    isFetchingJobDetail.value = true;
    nextOccurrenceDueDateState.value.controller.text = date.toDDMMMYYYY;

    if (nextOccurrenceDueDate == null) {
      nextOccurrenceDueDate = date.obs;
      isFetchingJobDetail.value = false;
      return;
    }

    nextOccurrenceDueDate!.value = date;
    isFetchingJobDetail.value = false;
  }

  Future<DateTime?> getDateTime(
      {DateTime? lastDate, DateTime? firstDate, DateTime? initialDate}) async {
    if (Get.context == null) return null;
    final DateTime? date = await showDatePicker(
      context: Get.context!,
      lastDate: lastDate ?? AppConstants.lastDate,
      firstDate: firstDate ?? DateTime.now(),
      initialDate: initialDate ?? DateTime.now(),
    );

    return date;
  }

  void getCompliantJobs() async {
    if (isFetchingCompliantJobs.value) return;

    isFetchingCompliantJobs.value = true;

    final response = await GetCompliantJobsUseCase(_compliantJobsRepository)(
        jobId: jobDetail!.value.id);

    isFetchingCompliantJobs.value = false;

    await setCompliantJobsList(response.data);
    setCompliantJob(response.data);
  }

  Future<void> setCompliantJobsList(CompliantJob? job) async {
    if (job == null) return;
    if (job.jobs.isNullOrEmpty()) return;

    isFetchingCompliantJobs.value = true;
    for (var info in job.jobs!) {
      CompliantJobInfo jobInfo = info;
      if (info.service != null && info.startAt == null && info.dueAt == null) {
        final recurrenceInfo = await calculateRecurrenceDate(info.service!.id);
        jobInfo.startAt = recurrenceInfo?.nextRecurrence;
        jobInfo.dueAt = recurrenceInfo?.nextRecurrenceDueDate;
        await updateCompliantJob(
          jobId: jobDetail!.value.id,
          compliantJobId: job.id,
          accountId: jobInfo.account?.id,
          serviceId: jobInfo.service?.id,
          startAt: recurrenceInfo?.nextRecurrence,
          dueAt: recurrenceInfo?.nextRecurrenceDueDate,
          serviceFor: jobInfo.serviceFor,
          serviceRemark: jobInfo.serviceRemark,
        );
      }

      final index = compliantJobs.indexWhere((e) => e.id == info.id);

      if (index > -1) compliantJobs.removeAt(index);

      compliantJobs.add(jobInfo);
    }
    isFetchingCompliantJobs.value = false;
  }

  void setCompliantJob(CompliantJob? job) {
    if (job == null) return;

    isFetchingCompliantJobs.value = true;

    if (compliantJob == null) {
      compliantJob = job.obs;
      isFetchingCompliantJobs.value = false;
      return;
    }

    compliantJob!.value = job;
    isFetchingCompliantJobs.value = false;
  }

  void updateOccurrence() async {
    if (nextOccurrenceDate == null) {
      nextOccurrenceDateState.error('Date Required');
      return;
    }
    nextOccurrenceDateState.clearError();

    if (nextOccurrenceDueDate == null) {
      nextOccurrenceDueDateState.error('Due Date Required');
      return;
    }
    nextOccurrenceDueDateState.clearError();

    isUpdatingOccurrence.value = true;

    await UpdateJobUseCase(_jobsRepository)(
        jobId: jobDetail!.value.id,
        nextOccurrence: nextOccurrenceDate?.value,
        nextOccurrenceDueAt: nextOccurrenceDueDate?.value);

    getCompliantJobs();
    isUpdatingOccurrence.value = false;
    closeJobStep.value = CloseJobStep.compliant;
  }

  void onChangeIsCancelled(bool val) {
    isCancelled.value = val;
  }

  void onSelectCancelJobReason(Reason? reason) {
    if (reason == null) {
      Get.context?.showError('Unable to find the Reason');
      return;
    }

    isFetchingJobDetail.value = true;
    cancelJobReasonDropdownState.value.controller.text = reason.reason ?? '';

    if (selectedCancelJobReason == null) {
      selectedCancelJobReason = reason.obs;
      isFetchingJobDetail.value = false;
      return;
    }

    selectedCancelJobReason!.value = reason;
    isFetchingJobDetail.value = false;
  }

  bool get isCancelledStepValid {
    if (!isCancelled.value) return true;

    if (selectedCancelJobReason == null) {
      cancelJobReasonDropdownState.error(TrConstants.reasonCannotBeEmpty.tr);
      return false;
    }
    cancelJobReasonDropdownState.clearError();

    if (selectedCancelJobReason?.value.reason == 'Other' &&
        cancelJobReasonState.text.isEmpty) {
      cancelJobReasonState.error(TrConstants.reasonCannotBeEmpty.tr);
      return false;
    }

    cancelJobReasonState.clearError();

    return true;
  }

  void onNext(RepeatType repeatType) async {
    if (closeJobStep.value == CloseJobStep.isCancelled) {
      if (!isCancelledStepValid) return;

      closeJobStep.value = CloseJobStep.occurrence;
      return;
    }

    if (closeJobStep.value == CloseJobStep.occurrence) {
      if (repeatType == RepeatType.once) {
        getCompliantJobs();
        closeJobStep.value = CloseJobStep.compliant;
        return;
      }
      return updateOccurrence();
    }

    if (closeJobStep.value == CloseJobStep.compliant) {
      if (compliantJob != null && compliantJob?.value.jobs?.isValid != true) {
        return addErrorMessage('Please fill all the fields');
      }
      compliantErrorMessage.value = '';

      closeJobStep.value = CloseJobStep.followUp;
      return;
    }

    if (closeJobStep.value == CloseJobStep.followUp) {
      await updateJobStatusToHistory();

      closeJobStatusDialog();
    }
  }

  Future<void> updateJobStatusToHistory() async {
    if (isUpdatingJobStatus.value) return;

    isUpdatingJobStatus.value = true;
    await _ongoingController.onUpdateJobStatusAndCancelJob(jobDetail!.value.id,
        status: 'HISTORY',
        isCancel: isCancelled.value,
        reason: selectedCancelJobReason?.value.reason == 'Other'
            ? cancelJobReasonState.text
            : selectedCancelJobReason?.value.reason ?? '');

    isUpdatingJobStatus.value = false;
  }

  void onBack() {
    if (closeJobStep.value == CloseJobStep.followUp) {
      closeJobStep.value = CloseJobStep.compliant;
      return;
    }
    if (closeJobStep.value == CloseJobStep.compliant) {
      closeJobStep.value = CloseJobStep.occurrence;
      return;
    }

    if (closeJobStep.value == CloseJobStep.occurrence) {
      closeJobStep.value = CloseJobStep.isCancelled;
      return;
    }

    if (Get.isDialogOpen == true) Get.back();
  }

  void onCreateCompliantJob() async {
    if (isCreatingCompliantJob.value) return;

    isCreatingCompliantJob.value = true;

    final response = await CreateCompliantJobsUseCase(_compliantJobsRepository)(
        jobId: jobDetail!.value.id);

    isCreatingCompliantJob.value = false;

    if (response.status.isNotSuccess) {
      compliantErrorMessage.value = response.message ?? 'Try again';
      return;
    }
    compliantErrorMessage.value = '';

    await setCompliantJobsList(response.data);
    setCompliantJob(response.data);
  }

  void onAddCompliantJob() {
    onCancelAddOrUpdate();
    isAddCompliantJob.value = true;
    onSelectAccount(jobDetail?.value.account?.toFilterUserData());
    onSelectAgent(jobDetail?.value.agent?.toFilterUserData());
    onSelectVertical(jobDetail?.value.service?.vertical);
  }

  void addCompliantJob() async {
    if (isAddingCompliantJob.value) return;

    if (!compliantJobTextField.value.isValid) {
      return addErrorMessage('Please fill all the fields');
    }
    compliantErrorMessage.value = '';

    isAddingCompliantJob.value = true;

    final response =
        await AddCompliantJobServiceUseCase(_compliantJobsRepository)(
      jobId: jobDetail!.value.id,
      request: UpsertCompliantJobServiceRequest(
        account: compliantJobTextField.value.account!.id,
        service: compliantJobTextField.value.service!.id,
        startAt: compliantJobTextField.value.startAt,
        dueAt: compliantJobTextField.value.dueAt,
        serviceFor: compliantJobTextField.value.serviceForState.text.isEmpty
            ? null
            : compliantJobTextField.value.serviceForState.text,
        serviceRemark:
            compliantJobTextField.value.serviceRemarkState.text.isEmpty
                ? null
                : compliantJobTextField.value.serviceRemarkState.text,
      ),
    );

    isAddingCompliantJob.value = false;

    if (response.status.isNotSuccess) {
      compliantErrorMessage.value = response.message ?? 'Try again';
      return;
    }
    compliantErrorMessage.value = '';

    await setCompliantJobsList(response.data);
    setCompliantJob(response.data);
    onCancelAddOrUpdate();
    Get.context?.showSuccess(response.message ?? 'Success');
  }

  void onEditCompliantJob(CompliantJobInfo info) {
    isEditCompliantJob.value = true;
    isAddCompliantJob.value = false;

    compliantJobTextField.value = info.toCompliantJobTextField;

    if (selectedJobInfo != null) {
      selectedJobInfo!.value = info;
      update();
      return;
    }

    selectedJobInfo = info.obs;
    update();
  }

  void onSelectCompliantJobStartDate() async {
    final date = await getDateTime(
      initialDate: compliantJobTextField.value.startAt,
    );

    setCompliantJobStartDate(date);
  }

  void setCompliantJobStartDate(DateTime? date) {
    if (date == null) return;

    isFetchingCompliantJobs.value = true;

    compliantJobTextField.value.startAt = date;
    compliantJobTextField.value.startAtState.controller.text = date.toDDMMMYYYY;

    isFetchingCompliantJobs.value = false;
  }

  void onSelectCompliantJobDueDate() async {
    final date = await getDateTime(
      initialDate: compliantJobTextField.value.dueAt,
    );

    setCompliantJobDueDate(date);
  }

  void setCompliantJobDueDate(DateTime? date) {
    if (date == null) return;

    isFetchingCompliantJobs.value = true;

    compliantJobTextField.value.dueAt = date;
    compliantJobTextField.value.dueAtState.controller.text = date.toDDMMMYYYY;

    isFetchingCompliantJobs.value = false;
  }

  void onSelectAccount(FilterUserData? account) {
    if (account == null) return;

    isFetchingCompliantJobs.value = true;

    compliantJobTextField.value.account = account;
    compliantJobTextField.value.accountState.controller.text = account.name;

    isFetchingCompliantJobs.value = false;
  }

  void onClearCompliantAccount() {
    isFetchingCompliantJobs.value = true;
    compliantJobTextField.value.account = null;
    compliantJobTextField.value.accountState.clear();
    isFetchingCompliantJobs.value = false;
  }

  void onSelectVertical(Vertical? vertical) {
    if (vertical == null) return;

    setVertical(vertical);
    _eventService.addEventWithData(
        AppEvents.getServicesOfVertical, {'vertical': vertical.id});

    clearService();
  }

  void setVertical(Vertical vertical) {
    isFetchingCompliantJobs.value = true;
    compliantJobTextField.value.vertical = vertical;
    compliantJobTextField.value.verticalState.controller.text =
        vertical.name ?? '';
    isFetchingCompliantJobs.value = false;
  }

  void clearVertical() async {
    compliantJobTextField.value.vertical = null;
    compliantJobTextField.value.verticalState.clear();
  }

  void clearService() async {
    isFetchingCompliantJobs.value = true;

    compliantJobTextField.value.service = null;
    compliantJobTextField.value.serviceState.clear();

    isFetchingCompliantJobs.value = false;
  }

  void onSelectCompliantService(Service? service) async {
    if (service == null) return;

    isFetchingCompliantJobs.value = true;

    compliantJobTextField.value.service = service;
    compliantJobTextField.value.serviceState.controller.text =
        service.name ?? '';
    isFetchingCompliantJobs.value = false;

    final recurrenceInfo = await calculateRecurrenceDate(service.id);

    setCompliantJobStartDate(recurrenceInfo?.nextRecurrence);
    setCompliantJobDueDate(recurrenceInfo?.nextRecurrenceDueDate);
  }

  Future<RecurrenceInfo?> calculateRecurrenceDate(String serviceId) async {
    final response = await CalculateRecurrenceUseCase(_serviceRepository,
        serviceId: serviceId, startDate: DateTime.now())();

    return response.data;
  }

  void onAddOrUpdateCompliantJob() {
    if (isAddCompliantJob.value) {
      return addCompliantJob();
    }

    return onUpdateCompliantJob();
  }

  void onUpdateCompliantJob() async {
    if (isUpdatingCompliantJob.value) return;
    if (selectedJobInfo == null) {
      Get.context?.showError('Select Compliant Job to update');
      return;
    }

    if (!compliantJobTextField.value.isValid) {
      return addErrorMessage('Please fill all the fields');
    }
    compliantErrorMessage.value = '';

    isUpdatingCompliantJob.value = true;

    final response = await updateCompliantJob(
      compliantJobId: selectedJobInfo!.value.id,
      jobId: jobDetail!.value.id,
      accountId: compliantJobTextField.value.account!.id,
      serviceId: compliantJobTextField.value.service!.id,
      startAt: compliantJobTextField.value.startAt,
      dueAt: compliantJobTextField.value.dueAt,
      serviceFor: compliantJobTextField.value.serviceForState.text.isEmpty
          ? null
          : compliantJobTextField.value.serviceForState.text,
      serviceRemark: compliantJobTextField.value.serviceRemarkState.text.isEmpty
          ? null
          : compliantJobTextField.value.serviceRemarkState.text,
    );

    isUpdatingCompliantJob.value = false;
    if (response.status.isNotSuccess) {
      compliantErrorMessage.value = response.message ?? 'Try again';
      return;
    }
    compliantErrorMessage.value = '';

    await setCompliantJobsList(response.data);
    setCompliantJob(response.data);
    Get.context?.showSuccess(response.message ?? 'Success');
    onCancelAddOrUpdate();
  }

  Future<DataResponse<CompliantJob>> updateCompliantJob({
    required String jobId,
    required String compliantJobId,
    String? accountId,
    String? serviceId,
    DateTime? startAt,
    DateTime? dueAt,
    String? serviceFor,
    String? serviceRemark,
  }) async {
    return await UpdateCompliantJobUseCase(_compliantJobsRepository)(
      compliantJobId: compliantJobId,
      jobId: jobId,
      request: UpsertCompliantJobServiceRequest(
        account: accountId,
        service: serviceId,
        startAt: startAt,
        dueAt: dueAt,
        serviceFor: serviceFor,
        serviceRemark: serviceRemark,
      ),
    );
  }

  void onDeleteCompliantJob(CompliantJobInfo info) async {
    deleteCompliantJobId.value = info.id;
    isDeletingCompliantJob.value = true;

    final response = await RemoveCompliantJobUseCase(_compliantJobsRepository)(
      compliantJobId: info.id,
      jobId: jobDetail!.value.id,
    );

    isDeletingCompliantJob.value = false;
    if (response.status.isNotSuccess) {
      compliantErrorMessage.value = response.message ?? 'Try again';
      return;
    }
    compliantErrorMessage.value = '';

    deleteCompliantJobId.value = '';
    compliantJob = null;
    compliantJobs.value = [];
    getCompliantJobs();
  }

  void clear() {
    isAddCompliantJob.value = false;
    isEditCompliantJob.value = false;
    isUpdatingJob.value = false;
    isInitializing.value = false;
    isFetchingJobDetail.value = false;
    isCreatingCompliantJob.value = false;
    isUpdatingCompliantJob.value = false;
    isDeletingCompliantJob.value = false;
    isFetchingCompliantJobs.value = false;

    jobDetail = null;
    selectedJobInfo = null;
    compliantJob = null;
    nextOccurrenceDate = null;
    nextOccurrenceDueDate = null;

    nextOccurrenceDateState.clear();
    nextOccurrenceDueDateState.clear();

    compliantErrorMessage.value = '';
    compliantJobTextField.value = CompliantJobTextField.initial();
    closeJobStep.value = CloseJobStep.isCancelled;
  }

  void addErrorMessage(String message) {
    isFetchingCompliantJobs.value = true;
    compliantErrorMessage.value = message;
    isFetchingCompliantJobs.value = false;
  }

  void onCancelAddOrUpdate() {
    isAddCompliantJob.value = false;
    isEditCompliantJob.value = false;
    compliantJobTextField.value = CompliantJobTextField.initial();
    selectedJobInfo = null;
    compliantErrorMessage.value = '';
  }
}
