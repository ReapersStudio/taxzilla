/*
 * Copyright (c) 2025.
 */

import 'dart:developer' hide Service;

import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/auth/auth_usecase.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/job_status.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_controller.dart';
import 'package:taxzilla_app/modules/document/domain/entities/document.dart';
import 'package:taxzilla_app/modules/document/domain/resources/document_type.dart';
import 'package:taxzilla_app/modules/document/domain/usecases/documents_usecase.dart';
import 'package:taxzilla_app/modules/document/presentation/controllers/view_document_controller.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/dialog/create_document_dialog.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/jobs/data/data_sources/jobs_service.dart';
import 'package:taxzilla_app/modules/jobs/data/model/compliant_job_textfield.dart';
import 'package:taxzilla_app/modules/jobs/data/model/request/compliant_job/upsert_compliant_job_service_request.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/compliant_job.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/compliant_job_info.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/modules/jobs/domain/repositories/compliant_jobs_repository.dart';
import 'package:taxzilla_app/modules/jobs/domain/usecases/add_compliant_job_service_use_case.dart';
import 'package:taxzilla_app/modules/jobs/domain/usecases/create_compliant_jobs_use_case.dart';
import 'package:taxzilla_app/modules/jobs/domain/usecases/get_compliant_jobs_use_case.dart';
import 'package:taxzilla_app/modules/jobs/domain/usecases/remove_compliant_job_use_case.dart';
import 'package:taxzilla_app/modules/jobs/domain/usecases/update_compliant_job_use_case.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing/widget/status/job_status_dialog.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing_detail/widgets/reject_document_confirmation_dialog_for_ongoing.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/modules/options/domain/resources/reason_type.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/reasons_dropdown_controller.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recurrence_info.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/modules/services/domain/repositories/service_repository.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/service/calculate_recurrence_use_case.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_document_status.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_payment_status.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/note.dart';
import 'package:taxzilla_app/shared/domain/resources/extensions/text_field_state_extension.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class OngoingTaskController extends GetxController {
  final AuthUsecase _authUsecase;
  final DocumentsUsecase _documentsUsecase;
  final DashboardController _dashboardController;
  final ConfigsController _configsController;
  final ViewDocumentController _viewDocumentController;
  final ReasonsDropdownController _reasonsDropdownController;
  final EventService _eventService;
  final CompliantJobsRepository _compliantJobsRepository;
  final ServiceRepository _serviceRepository;

  JobsService? _jobsService;

  RxBool isPermissionDenied = false.obs;

  Rx<Job>? selectedJob;

  Rx<TextFieldState> nameState = TextFieldState().obs;

  Rx<TextFieldState> serviceForState = TextFieldState().obs;
  Rx<TextFieldState> serviceRemarkState = TextFieldState().obs;
  Rx<TextFieldState> periodRemarkState = TextFieldState().obs;
  RxBool isEditOtherInfo = false.obs;

  RxList<Note> notes = <Note>[].obs;
  RxBool isFetchingJob = true.obs;
  RxBool isAddingNote = false.obs;
  Rx<TextFieldState> noteState = TextFieldState().obs;

  Rx<TextFieldState> jobStatusState = TextFieldState().obs;
  Rx<JobStatus>? selectedJobStatus;

  Rx<TextFieldState> documentStatusState = TextFieldState().obs;
  Rx<TaskDocumentStatus>? selectedDocumentStatus;

  Rx<TextFieldState> paymentStatusState = TextFieldState().obs;
  Rx<TaskPaymentStatus>? selectedPaymentStatus;

  Rx<TextFieldState> assignedToState = TextFieldState().obs;
  Rx<FilterUserData>? assignedEmployee;

  RxList<Document> documents = <Document>[].obs;
  Rx<Document>? selectedDocument;
  RxBool isFetchingDocuments = false.obs;

  Rx<DateTime>? selectedStartAt;
  Rx<DateTime>? selectedDueAt;
  Rx<TextFieldState> dueDateState = TextFieldState().obs;
  Rx<TextFieldState> startDateState = TextFieldState().obs;
  MultiSelectController<FilterUserData> dropdownController =
      MultiSelectController<FilterUserData>();
  RxBool isEditName = false.obs;
  RxBool isUpdatingTask = false.obs;

  Rx<DateTime>? selectedNextOccurrenceStartAt;
  Rx<DateTime>? selectedNextOccurrenceDueAt;
  Rx<TextFieldState> nextOccurrenceDueDateState = TextFieldState().obs;
  Rx<TextFieldState> nextOccurrenceDateState = TextFieldState().obs;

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

  RxBool isUploadingDocument = false.obs;

  GlobalKey<ScaffoldState> taskScaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<ScaffoldState> taskDetailScaffoldKey = GlobalKey<ScaffoldState>();

  List<JobStatus> get jobStatusList =>
      _configsController.configs?.value.tasksStatus
          ?.where((e) => e.isActive == true)
          .toList() ??
      [];

  RxBool canFetchJobs = false.obs;

  RxBool isApprovingOrRejecting = false.obs;

  RxString id = ''.obs;

  Rx<TextFieldState> croState = TextFieldState().obs;
  Rx<FilterUserData>? cro;
  RxBool isAssigning = false.obs;

  Rx<TextFieldState> reasonState = TextFieldState().obs;
  Rx<TextFieldState> reasonDropdownState = TextFieldState().obs;
  Rx<Reason>? selectedReason;

  RxList<Job> subTasks = <Job>[].obs;
  RxBool isFetchingSubTasks = false.obs;

  Rx<TextFieldState> subTaskNameState = TextFieldState().obs;
  RxBool showAddSubTask = false.obs;
  RxBool isCreatingSubTask = false.obs;

  RxInt selectedSubTaskForEdit = (-1).obs;
  RxInt hoveredIndex = (-1).obs;
  RxBool isSubTaskUpdate = false.obs;
  RxBool isUpdatingSubTaskName = false.obs;

  RxBool isInitializing = false.obs;

  OngoingTaskController(
    this._authUsecase,
    this._dashboardController,
    this._configsController,
    this._documentsUsecase,
    this._viewDocumentController,
    this._eventService,
    this._reasonsDropdownController,
    this._compliantJobsRepository,
    this._serviceRepository,
  );

  @override
  void onInit() {
    super.onInit();
    Uri currentRoute = Uri.parse(_dashboardController.currentRoute.toString());
    id.value = currentRoute.pathSegments.last;

    setSocket();
  }

  @override
  void onClose() {
    super.onClose();
    _jobsService?.disconnect();
  }

  bool isValidObjectId(String id) {
    if (id.length != 24) return false;
    return RegExp(r'^[0-9a-fA-F]+$').hasMatch(id);
  }

  void setSocket() async {
    DataResponse<String> response = await _authUsecase.getToken();
    if (response.data == null) return;

    String token = response.data!;

    _jobsService = JobsService(token);

    initSocket();
  }

  void initSocket() {
    try {
      _jobsService?.listenToEvent('connection', (data) {
        log('Tag: on connection $data');
        canFetchJobs.value = data as bool? ?? false;

        if (canFetchJobs.value) {
          if (isValidObjectId(id.value)) {
            getJobDetail(id.value);
          }
        }
      });

      _jobsService?.listenToEvent('exception', onHandleException);

      _jobsService?.listenToEvent('jobs', onHandleJobs);

      _jobsService?.listenToEvent('job', (data) {
        log('Tag: on listen Single Job $data');
        onHandleSingleJob(data);
      });

      _jobsService?.listenToEvent('job.created', (data) {
        log('Tag: Job Created $data');
        Get.context?.showSuccess(TrConstants.taskCreatedSuccessfully.tr);
        getSubTasks();
        clearSubTaskValues();
      });

      _jobsService?.listenToEvent('job.updated', (data) {
        log('Tag: Job Updated $data');

        isSubTaskUpdate.value ? getSubTasks() : onHandleSingleJob(data);
        _eventService.addEvent(AppEvents.taskUpdated);
        Get.context?.showSuccess(TrConstants.taskUpdatedSuccessfully.tr);
        clearSubTaskValues();
      });

      _jobsService?.listenToEvent('job.status.updated', (data) {
        log('Tag: Job Status Updated $data');

        isSubTaskUpdate.value ? getSubTasks() : onHandleSingleJob(data);
        _eventService.addEvent(AppEvents.taskUpdated);
        Get.context?.showSuccess(TrConstants.taskUpdatedSuccessfully.tr);
        clearSubTaskValues();
      });

      _jobsService?.listenToEvent('job.document.approved', (data) {
        log('Tag: Job Document Approved $data');
        Get.context?.showSuccess(TrConstants.documentApprovedSuccessfully.tr);
      });

      _jobsService?.listenToEvent('job.document.rejected', (data) {
        log('Tag: Job Document Rejected $data');
        Get.context?.showSuccess(TrConstants.documentRejectedSuccessfully.tr);
      });

      _jobsService?.listenToEvent('job.document.uploaded', (data) {
        log('Tag: Job Document Uploaded $data');
        Get.context?.showSuccess(TrConstants.documentUploadedSuccessfully.tr);
      });

      _jobsService?.listenToEvent('job.note.added', (data) {
        log('Tag: Job Note Added 1 $data');
        onHandleNewNote(data);
        Get.context?.showSuccess(TrConstants.noteAddedSuccessfully.tr);
      });
    } catch (e) {
      log('Tag: init socket error ${e.toString()}');
      Get.context?.showError(e.toString());
      if (selectedJob != null) setJob(selectedJob!.value);
    }
  }

  void handleError(e) {
    log('Tag: handle error ${e.toString()}');
    isFetchingJob.value = false;
    if (selectedJob != null) setJob(selectedJob!.value);
    Get.context?.showError(e.toString());
  }

  void onHandleException(e) {
    log('Tag: handle exception ${e.toString()}');
    isFetchingJob.value = false;
    clearSubTaskValues();
    if (selectedJob != null) setJob(selectedJob!.value);
    Get.context?.showError(e.toString());
  }

  void onHandleJobs(value) {
    final response = PaginatedResponse.fromJson(
        value, (e) => Job.fromJson(e as Map<String, dynamic>));
    final List<Job> list =
        response.items?.where((e) => e.isActive == true).toList() ?? [];

    subTasks.value = list;
    subTasks.sort(
        (a, b) => b.createdAt?.compareTo(a.createdAt ?? DateTime.now()) ?? 0);
    isFetchingSubTasks.value = false;
  }

  void onHandleSingleJob(value) {
    try {
      Job task = Job.fromJson(value);

      setJob(task);
      getDocumentsOfTheJob(task.docFolder);
      getSubTasks();
      isFetchingJob.value = false;
      isAddingNote.value = false;
    } catch (e) {
      log('Tag: on Handle Single Job Error: ${e.toString()}');
      isFetchingJob.value = false;
      isAddingNote.value = false;
      return;
    }
  }

  void onHandleNewNote(value) {
    try {
      Job task = Job.fromJson(value);
      if (selectedJob?.value.id == task.id) {
        setJob(task);
      }
      isAddingNote.value = false;
    } catch (e) {
      log('Tag: on Handle New Note Error: ${e.toString()}');
      isAddingNote.value = false;
      return;
    }
  }

  void openDetailPageDrawer() {
    if (taskDetailScaffoldKey.currentState?.isEndDrawerOpen != true) {
      taskDetailScaffoldKey.currentState?.openEndDrawer();
    }
  }

  void closeDetailPageDrawer() {
    if (taskDetailScaffoldKey.currentState?.isEndDrawerOpen == true) {
      taskDetailScaffoldKey.currentState?.closeEndDrawer();
    }
  }

  void setJob(Job task) {
    notes.value = task.notes ?? [];

    notes.sort((a, b) => b.on?.compareTo(a.on ?? DateTime.now()) ?? 0);
    onSelectJobStatus(getSelectedStatus(task.status), isInitial: true);
    onSelectJobDocumentStatus(task.documentStatus.toTaskDocumentStatus,
        isInitial: true);
    onSelectJobPaymentStatus(task.paymentStatus.toTaskPaymentStatus,
        isInitial: true);
    selectDueAt(task.dueAt, isInitial: true);
    selectStartAt(task.startAt);
    selectNextOccurrenceStartAt(task.nextOccurrence);
    selectNextOccurrenceDueAt(task.nextOccurrenceDueAt);
    onSelectCRO(task.cro?.toFilterUserData(), isInitial: true);
    if (task.assignedTo.isNotNullOrEmpty()) {
      onSelectAssignTo(task.assignedTo![0].toFilterUserData(), isInitial: true);
    }

    if (selectedJob == null) {
      selectedJob = task.obs;
      return;
    }

    selectedJob!.value = task;
  }

  void getJobDetail(String id) {
    if (selectedJob == null) isFetchingJob.value = true;

    _jobsService?.getSingleJob(id);
    getCompliantJobs(id);
  }

  void getSubTasks() {
    if (selectedJob == null) return;

    isFetchingSubTasks.value = true;

    _jobsService?.getJobs(parent: selectedJob!.value.id);
  }

  bool get isNoteValid {
    if (noteState.text.isEmpty) {
      noteState.error(TrConstants.noteCannotBeEmpty);
      return false;
    }
    noteState.clearError();

    return true;
  }

  void addNote() {
    if (isAddingNote.value || !isNoteValid) return;
    isAddingNote.value = true;

    _jobsService?.sendMessage('addNote', {
      'jobId': selectedJob!.value.id,
      'note': noteState.text.trim(),
    });

    noteState.clear();

    Get.context?.showSuccess(TrConstants.noteAddedSuccessfully.tr);
    getJobDetail(selectedJob!.value.id);
  }

  void getDocumentsOfTheJob(String? folderId) async {
    if (folderId == null || isFetchingDocuments.value) return;

    isFetchingDocuments.value = true;

    final response = await _documentsUsecase.getDocuments(parentId: folderId);

    if (response.status.isNotSuccess) {
      isFetchingDocuments.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    documents.value = response.data ?? [];
    isFetchingDocuments.value = false;
  }

  void onTapDocument(Document document) {
    setSelectedDocument(document);

    if (document.docType.toDocumentType() == DocumentType.file) {
      _viewDocumentController.selectDocumentToView(document);
      // if (Get.context?.isMobile ?? false) {
      // Get.toNamed(
      //   '${AppRoutes.accounts}/documents/${document.id}/file',
      //   id: _dashboardController.id,
      // );
      //   return;
      // }

      openDetailPageDrawer();
      return;
    }

    Get.toNamed(
      '${AppRoutes.accounts}/documents/${document.id}',
      id: _dashboardController.id,
    );
  }

  void setSelectedDocument(Document document) {
    if (selectedDocument == null) {
      selectedDocument = document.obs;
      return;
    }

    selectedDocument!.value = document;
  }

  void onSelectJobStatus(JobStatus? status, {bool isInitial = false}) {
    if (status == null) return;

    if (!isInitial && selectedJob != null) {
      if (status.name == 'HISTORY') {
        Get.dialog(JobStatusDialog(jobId: selectedJob!.value.id)).whenComplete(
            () => _eventService.addEvent(AppEvents.clearJobHistory));
        return;
      }

      _jobsService?.updateJobStatus(selectedJob!.value.id, status: status.name);
      Get.context?.showSuccess(TrConstants.jobStatusUpdatedSuccessfully.tr);
      getJobDetail(selectedJob!.value.id);
    }

    if (selectedJobStatus == null) {
      selectedJobStatus = status.obs;
      return;
    }

    selectedJobStatus!.value = status;
  }

  void onSelectSubTaskStatus(String? name, String taskId) {
    JobStatus? status = jobStatusList.firstWhereOrNull((e) => e.name == name);
    if (status == null) {
      return Get.context?.showError('Unable to find Job Status');
    }

    isSubTaskUpdate.value = true;
    _jobsService?.updateJobStatus(taskId, status: status.name);

    if (selectedJob != null) {
      Get.context?.showSuccess(TrConstants.jobStatusUpdatedSuccessfully.tr);
      getJobDetail(selectedJob!.value.id);
    }
  }

  void onSelectJobDocumentStatus(TaskDocumentStatus? status,
      {bool isInitial = false}) {
    if (status == null) return;

    if (!isInitial && selectedJob != null) {
      _jobsService?.updateJob(selectedJob!.value.id, documentStatus: status.id);
    }

    documentStatusState.value.controller.text = status.name;

    if (selectedDocumentStatus == null) {
      selectedDocumentStatus = status.obs;
      return;
    }

    selectedDocumentStatus!.value = status;
  }

  void onSelectJobPaymentStatus(TaskPaymentStatus? status,
      {bool isInitial = false}) {
    if (status == null) return;

    if (!isInitial && selectedJob != null) {
      _jobsService?.updateJob(selectedJob!.value.id, paymentStatus: status.id);
    }

    paymentStatusState.value.controller.text = status.name;

    if (selectedPaymentStatus == null) {
      selectedPaymentStatus = status.obs;
      return;
    }

    selectedPaymentStatus!.value = status;
  }

  JobStatus? getSelectedStatus(String? status) {
    return jobStatusList.firstWhereOrNull((e) => e.name == status);
  }

  void updateAssignedTo(String id) async {
    if (selectedJob == null) return;
    if (isAssigning.value) return;

    isAssigning.value = true;

    await _jobsService?.updateJob(selectedJob!.value.id, assignedTo: id);
    isAssigning.value = false;
  }

  void updateCRO(String id) async {
    if (isAssigning.value || selectedJob == null) return;

    isAssigning.value = true;

    _jobsService?.updateJob(selectedJob!.value.id, cro: id);
    isAssigning.value = false;
  }

  void onSelectCRO(FilterUserData? employee, {bool isInitial = false}) {
    if (employee == null) return;

    croState.value.controller.text = employee.name;

    if (!isInitial) {
      updateCRO(employee.id);
      return;
    }

    if (cro == null) {
      cro = employee.obs;
      return;
    }

    cro!.value = employee;
  }

  void clearCRO() async {
    cro = null;
    croState.clear();
  }

  void onSelectAssignTo(FilterUserData? employee, {bool isInitial = false}) {
    if (employee == null) return;

    assignedToState.value.controller.text = employee.name;

    if (!isInitial) return updateAssignedTo(employee.id);

    if (assignedEmployee == null) {
      assignedEmployee = employee.obs;
      return;
    }

    assignedEmployee!.value = employee;
  }

  void onEditName() async {
    if (selectedJob == null) return;

    if (isEditName.value) {
      nameState.clear();
      serviceRemarkState.clear();
      periodRemarkState.clear();
      isEditName.value = false;
      return;
    }

    nameState.value.controller.text = selectedJob?.value.name ?? '';
    serviceRemarkState.value.controller.text =
        selectedJob?.value.serviceRemark ?? '';
    periodRemarkState.value.controller.text =
        selectedJob?.value.periodRemark ?? '';
    isEditName.value = true;
  }

  void onEditOtherInfo() {
    if (selectedJob == null) return;

    if (isEditOtherInfo.value) {
      serviceForState.clear();
      serviceRemarkState.clear();
      periodRemarkState.clear();
      isEditOtherInfo.value = false;
      return;
    }

    serviceForState.value.controller.text = selectedJob?.value.serviceFor ?? '';
    serviceRemarkState.value.controller.text =
        selectedJob?.value.serviceRemark ?? '';
    periodRemarkState.value.controller.text =
        selectedJob?.value.periodRemark ?? '';
    isEditOtherInfo.value = true;
  }

  void selectDueAt(DateTime? date, {bool isInitial = false}) {
    if (date == null) return;

    dueDateState.value.controller.text = date.toDDMMMYYYYWithSpace;

    if (!isInitial) updateDueAt(date);

    if (selectedDueAt == null) {
      selectedDueAt = date.obs;
      return;
    }

    selectedDueAt!(date);
  }

  void updateDueAt(DateTime date) {
    if (selectedJob == null) return;

    _jobsService?.updateJob(selectedJob!.value.id, dueAt: date);
  }

  void selectStartAt(DateTime? date) {
    if (date == null) return;

    startDateState.value.controller.text = date.toDDMMYYYY;

    if (selectedStartAt == null) {
      selectedStartAt = date.obs;
      return;
    }

    selectedStartAt!(date);
  }

  void onSelectNextOccurrenceAt() async {
    if (Get.context == null) return;
    DateTime? pickedDate = await showDatePicker(
      context: Get.context!,
      lastDate: AppConstants.lastDate,
      firstDate: AppConstants.firstDate,
      initialDate: selectedDueAt?.value ?? DateTime.now(),
    );

    if (pickedDate != null) {
      _jobsService?.updateJob(
        selectedJob!.value.id,
        nextOccurrence: pickedDate,
      );
    }
    selectNextOccurrenceStartAt(pickedDate);
  }

  void updateCanRecur(bool val) {
    if (selectedJob == null) return;

    _jobsService?.updateJob(selectedJob!.value.id, canRecur: val);
  }

  void onSelectNextOccurrenceDueAt() async {
    if (Get.context == null) return;
    DateTime? pickedDate = await showDatePicker(
      context: Get.context!,
      lastDate: AppConstants.lastDate,
      firstDate: AppConstants.firstDate,
      initialDate: selectedDueAt?.value ?? DateTime.now(),
    );

    if (pickedDate != null) {
      _jobsService?.updateJob(
        selectedJob!.value.id,
        nextOccurrenceDueAt: pickedDate,
      );
    }
    selectNextOccurrenceDueAt(pickedDate);
  }

  void selectNextOccurrenceStartAt(DateTime? date) {
    if (date == null) return;

    nextOccurrenceDateState.value.controller.text = date.toDDMMYYYY;

    if (selectedNextOccurrenceStartAt == null) {
      selectedNextOccurrenceStartAt = date.obs;
      return;
    }

    selectedNextOccurrenceStartAt!(date);
  }

  void selectNextOccurrenceDueAt(DateTime? date) {
    if (date == null) return;

    nextOccurrenceDueDateState.value.controller.text = date.toDDMMYYYY;

    if (selectedNextOccurrenceDueAt == null) {
      selectedNextOccurrenceDueAt = date.obs;
      return;
    }

    selectedNextOccurrenceDueAt!(date);
  }

  void pickDate() async {
    if (Get.context == null) return;
    DateTime? pickedDate = await showDatePicker(
      context: Get.context!,
      lastDate: AppConstants.lastDate,
      firstDate: AppConstants.firstDate,
      initialDate: selectedDueAt?.value ?? DateTime.now(),
    );

    selectDueAt(pickedDate);
  }

  void updateName() {
    if (selectedJob == null) return;

    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.nameCannotBeEmpty.tr);
      return;
    }
    nameState.clearError();

    _jobsService?.updateJob(selectedJob!.value.id, name: nameState.text);

    isEditName.value = false;
  }

  void updateOtherInfo() {
    if (selectedJob == null) return;

    _jobsService?.updateJob(
      selectedJob!.value.id,
      serviceFor: serviceForState.text.isEmpty ? null : serviceForState.text,
      serviceRemark:
          serviceRemarkState.text.isEmpty ? null : serviceRemarkState.text,
      periodRemark:
          periodRemarkState.text.isEmpty ? null : periodRemarkState.text,
    );

    isEditOtherInfo.value = false;
  }

  void onUploadDocument() {
    if (selectedJob == null) return;

    Get.dialog(CreateDocumentDialog(
      parentId: selectedJob!.value.docFolder,
      onRefresh: () => getDocumentsOfTheJob(selectedJob!.value.docFolder),
    ));
  }

  void approveDocument(String id) async {
    if (isApprovingOrRejecting.value) return;

    isApprovingOrRejecting.value = true;

    final response = await _documentsUsecase.approveDocument(documentId: id);

    handleDocumentResponse(response);
  }

  bool get _isRejectReasonValid {
    if (selectedReason == null) {
      reasonDropdownState.error(TrConstants.reasonCannotBeEmpty.tr);
      return false;
    }
    reasonDropdownState.clearError();

    if (selectedReason?.value.reason == 'Other' && reasonState.text.isEmpty) {
      reasonState.error(TrConstants.reasonCannotBeEmpty.tr);
      return false;
    }

    reasonState.clearError();

    return true;
  }

  void rejectDocument(String id) async {
    if (isApprovingOrRejecting.value || !_isRejectReasonValid) return;

    isApprovingOrRejecting.value = true;

    final response = await _documentsUsecase.rejectDocument(
        documentId: id,
        reason: selectedReason?.value.reason == 'Other'
            ? reasonState.text
            : selectedReason?.value.reason ?? '');

    handleDocumentResponse(response);
  }

  void onRejectDocument(Document doc) async {
    await _reasonsDropdownController.getReasons(
        type: ReasonType.documentRejected);

    Get.dialog(RejectDocumentConfirmationDialogForOngoing(
      name: doc.name ?? '',
      onReject: () => rejectDocument(doc.id),
    )).whenComplete(() => closeReasonDialog());
  }

  void handleDocumentResponse(DataResponse<Document> response) {
    if (Get.isDialogOpen == true) {
      Get.back();
    }

    if (response.status.isNotSuccess) {
      isApprovingOrRejecting.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    isApprovingOrRejecting.value = false;
    getDocumentsOfTheJob(selectedJob?.value.docFolder);
  }

  void onSelectReason(Reason? reason) {
    if (reason == null) {
      Get.context?.showError('Unable to find the Reason');
      return;
    }

    isInitializing.value = true;
    reasonDropdownState.value.controller.text = reason.reason ?? '';
    if (selectedReason == null) {
      selectedReason = reason.obs;
      isInitializing.value = false;

      return;
    }

    selectedReason!.value = reason;
    isInitializing.value = false;
  }

  void closeReasonDialog() {
    reasonState.clear();
    reasonDropdownState.clear();

    selectedReason = null;

    isApprovingOrRejecting.value = false;
  }

  bool get _isCreateSubTaskValid {
    if (isCreatingSubTask.value) return false;

    if (selectedJob == null) return false;

    if (selectedJob!.value.jobId == null) {
      Get.context?.showError('Unable to find job!');
      return false;
    }

    if (subTaskNameState.text.isEmpty) {
      subTaskNameState.error(TrConstants.nameCannotBeEmpty.tr);
      return false;
    }
    subTaskNameState.clearError();

    return true;
  }

  void createSubTask() {
    if (!_isCreateSubTaskValid) return;

    isCreatingSubTask.value = true;

    _jobsService?.createJob(
      parent: selectedJob!.value.id,
      job: selectedJob!.value.jobId!,
      name: subTaskNameState.text,
    );
  }

  void onHover(bool isHover, index) {
    isFetchingSubTasks.value = true;
    hoveredIndex.value = isHover ? index : -1;
    isFetchingSubTasks.value = false;
  }

  void onEditSubTask(int index, String? name) {
    isFetchingSubTasks.value = true;

    if (selectedSubTaskForEdit.value == index) {
      selectedSubTaskForEdit.value = -1;
      subTaskNameState.clear();
      isFetchingSubTasks.value = false;
      return;
    }

    selectedSubTaskForEdit.value = index;
    subTaskNameState.value.controller.text = name ?? '';

    isFetchingSubTasks.value = false;
  }

  void updateSubTaskName(String id) {
    if (subTaskNameState.text.isEmpty) {
      subTaskNameState.error(TrConstants.nameCannotBeEmpty.tr);
      return;
    }
    subTaskNameState.clearError();

    isSubTaskUpdate.value = true;
    isUpdatingSubTaskName.value = true;

    _jobsService?.updateJob(id, name: subTaskNameState.text);

    isUpdatingSubTaskName.value = false;
  }

  void clearSubTaskValues() {
    hoveredIndex.value = -1;
    selectedSubTaskForEdit.value = -1;
    subTaskNameState.clear();
    isCreatingSubTask.value = false;
    isSubTaskUpdate.value = false;
    isUpdatingSubTaskName.value = false;
    showAddSubTask.value = false;
  }

  void addSubTask() {
    showAddSubTask.value = true;
  }

  void getCompliantJobs(String id) async {
    if (isFetchingCompliantJobs.value) return;

    isFetchingCompliantJobs.value = true;

    final response =
        await GetCompliantJobsUseCase(_compliantJobsRepository)(jobId: id);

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
          jobId: selectedJob!.value.id,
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

  void onCreateCompliantJob() async {
    if (isCreatingCompliantJob.value) return;

    isCreatingCompliantJob.value = true;

    final response = await CreateCompliantJobsUseCase(_compliantJobsRepository)(
        jobId: selectedJob!.value.id);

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
    onSelectAccount(selectedJob?.value.account?.toFilterUserData());
    onSelectAgent(selectedJob?.value.agent?.toFilterUserData());
    onSelectVertical(selectedJob?.value.service?.vertical);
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
      jobId: selectedJob!.value.id,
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
      jobId: selectedJob!.value.id,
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
      jobId: selectedJob!.value.id,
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
    getCompliantJobs(selectedJob!.value.id);
  }

  void clear() {
    isAddCompliantJob.value = false;
    isEditCompliantJob.value = false;
    isCreatingCompliantJob.value = false;
    isUpdatingCompliantJob.value = false;
    isDeletingCompliantJob.value = false;
    isFetchingCompliantJobs.value = false;

    selectedJobInfo = null;
    compliantJob = null;

    nextOccurrenceDateState.clear();
    nextOccurrenceDueDateState.clear();

    compliantErrorMessage.value = '';
    compliantJobTextField.value = CompliantJobTextField.initial();
  }

  void addErrorMessage(String message) {
    isFetchingCompliantJobs.value = true;
    compliantErrorMessage.value = message;
    isFetchingCompliantJobs.value = false;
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

  void onCancelAddOrUpdate() {
    isAddCompliantJob.value = false;
    isEditCompliantJob.value = false;
    compliantJobTextField.value = CompliantJobTextField.initial();
    selectedJobInfo = null;
    compliantErrorMessage.value = '';
  }
}
