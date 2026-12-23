import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/auth/auth_usecase.dart';
import 'package:taxzilla_app/modules/document/data/model/request/create_file.dart';
import 'package:taxzilla_app/modules/document/domain/entities/document.dart';
import 'package:taxzilla_app/modules/document/domain/resources/document_type.dart';
import 'package:taxzilla_app/modules/document/domain/usecases/documents_usecase.dart';
import 'package:taxzilla_app/modules/document/presentation/controllers/view_document_controller.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/dialog/create_document_dialog.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/task.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/modules/options/domain/resources/reason_type.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/reasons_dropdown_controller.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/tasks/data/data_source/tasks_service.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_status.dart';
import 'package:taxzilla_app/modules/tasks/presentation/pages/task_detail/widget/reject_document_confirmation_dialog.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/note.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class TaskController extends GetxController {
  final AuthUsecase _authUsecase;
  final DocumentsUsecase _documentsUsecase;
  final DashboardController _dashboardController;
  final ViewDocumentController _viewDocumentController;
  final ReasonsDropdownController _reasonsDropdownController;
  final EventService _eventService;

  TasksService? _tasksService;

  RxBool isPermissionDenied = false.obs;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  RxBool isCreating = false.obs;

  Rx<Task>? selectedTask;
  RxList<Note> notes = <Note>[].obs;
  RxBool isFetchingTask = true.obs;
  RxBool isAddingNote = false.obs;
  Rx<TextFieldState> noteState = TextFieldState().obs;
  Rx<TextFieldState> taskStatusState = TextFieldState().obs;

  Rx<TaskStatus>? selectedTaskStatus;

  Rx<FilterUserData>? assignedEmployee;
  Rx<FilterUserData>? reportingTo;

  Rx<TextFieldState> assignedToState = TextFieldState().obs;
  Rx<TextFieldState> reportingToState = TextFieldState().obs;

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

  RxList<CreateFile> files = <CreateFile>[].obs;
  RxBool isUploadingDocument = false.obs;

  GlobalKey<ScaffoldState> taskScaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<ScaffoldState> taskDetailScaffoldKey = GlobalKey<ScaffoldState>();

  RxBool canFetchTasks = false.obs;

  RxBool isApprovingOrRejecting = false.obs;

  RxString id = ''.obs;

  RxBool isAssigning = false.obs;

  Rx<TextFieldState> reasonState = TextFieldState().obs;
  Rx<TextFieldState> reasonDropdownState = TextFieldState().obs;
  Rx<Reason>? selectedReason;

  RxList<Task> subTasks = <Task>[].obs;
  RxBool isFetchingSubTasks = false.obs;

  Rx<TextFieldState> subTaskNameState = TextFieldState().obs;
  RxBool showAddSubTask = false.obs;
  RxBool isCreatingSubTask = false.obs;

  RxInt selectedSubTaskForEdit = (-1).obs;
  RxInt hoveredIndex = (-1).obs;
  RxBool isSubTaskUpdate = false.obs;
  RxBool isUpdatingSubTaskName = false.obs;

  RxBool isInitializing = false.obs;

  TaskController(
    this._authUsecase,
    this._dashboardController,
    this._documentsUsecase,
    this._viewDocumentController,
    this._eventService,
    this._reasonsDropdownController,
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
    _tasksService?.disconnect();
  }

  bool isValidObjectId(String id) {
    if (id.length != 24) return false;
    return RegExp(r'^[0-9a-fA-F]+$').hasMatch(id);
  }

  void setSocket() async {
    DataResponse<String> response = await _authUsecase.getToken();
    if (response.data == null) return;

    String token = response.data!;

    _tasksService = TasksService(token);

    initSocket();
  }

  void initSocket() {
    try {
      _tasksService?.listenToEvent('connection', (data) {
        log('Tag: on connection $data');
        canFetchTasks.value = data as bool? ?? false;

        if (canFetchTasks.value) {
          if (isValidObjectId(id.value)) {
            getTaskDetail(id.value);
          }
        }
      });

      _tasksService?.listenToEvent('exception', onHandleException);

      _tasksService?.listenToEvent('tasks', onHandleTasks);

      _tasksService?.listenToEvent('task', (data) {
        log('Tag: on listen Single task $data');
        onHandleSingleTask(data);
      });

      _tasksService?.listenToEvent('task.created', (data) {
        log('Tag: Task Created $data');
        Get.context?.showSuccess(TrConstants.taskCreatedSuccessfully.tr);
        getSubTasks();
        clearSubTaskValues();
      });

      _tasksService?.listenToEvent('task.updated', (data) {
        log('Tag: Task Updated $data');
        isSubTaskUpdate.value ? getSubTasks() : onHandleSingleTask(data);
        _eventService.addEvent(AppEvents.taskUpdated);
        Get.context?.showSuccess(TrConstants.taskUpdatedSuccessfully.tr);
        clearSubTaskValues();
      });

      _tasksService?.listenToEvent('task.status.updated', (data) {
        log('Tag: Task Status Updated $data');
        isSubTaskUpdate.value ? getSubTasks() : onHandleSingleTask(data);
        _eventService.addEvent(AppEvents.taskUpdated);
        Get.context?.showSuccess(TrConstants.taskUpdatedSuccessfully.tr);
        clearSubTaskValues();
      });

      _tasksService?.listenToEvent('task.document.approved', (data) {
        log('Tag: Task Document Approved $data');
        Get.context?.showSuccess(TrConstants.documentApprovedSuccessfully.tr);
      });

      _tasksService?.listenToEvent('task.document.rejected', (data) {
        log('Tag: Task Document Rejected $data');
        Get.context?.showSuccess(TrConstants.documentRejectedSuccessfully.tr);
      });

      _tasksService?.listenToEvent('task.document.uploaded', (data) {
        log('Tag: Task Document Uploaded $data');
        Get.context?.showSuccess(TrConstants.documentUploadedSuccessfully.tr);
      });

      _tasksService?.listenToEvent('task.note.added', (data) {
        log('Tag: Task Note Added: $data');
        onHandleNewNote(data);
        Get.context?.showSuccess(TrConstants.noteAddedSuccessfully.tr);
      });
    } catch (e) {
      log('Tag: init socket error ${e.toString()}');
      Get.context?.showError(e.toString());
      if (selectedTask != null) setTask(selectedTask!.value);
    }
  }

  void handleError(e) {
    log('Tag: handle error ${e.toString()}');
    isFetchingTask.value = false;
    Get.context?.showError(e.toString());
    if (selectedTask != null) setTask(selectedTask!.value);
  }

  void onHandleException(e) {
    log('Tag: handle exception ${e.toString()}');
    Get.context?.showError(e.toString());
    isFetchingTask.value = false;
    clearSubTaskValues();
    if (selectedTask != null) setTask(selectedTask!.value);
  }

  void onHandleSingleTask(value) {
    try {
      Task task = Task.fromJson(value);

      setTask(task);
      getDocumentsOfTheTask(task.docFolder);
      getSubTasks();
      isFetchingTask.value = false;
      isAddingNote.value = false;
    } catch (e) {
      log('Tag: on Handle Single Task Error: ${e.toString()}');
      isFetchingTask.value = false;
      isAddingNote.value = false;
      return;
    }
  }

  void onHandleTasks(value) {
    final response = PaginatedResponse.fromJson(
        value, (e) => Task.fromJson(e as Map<String, dynamic>));
    final List<Task> list =
        response.items?.where((e) => e.isActive == true).toList() ?? [];

    subTasks.value = list;
    subTasks.sort(
        (a, b) => b.createdAt?.compareTo(a.createdAt ?? DateTime.now()) ?? 0);
    isFetchingSubTasks.value = false;
  }

  void onHandleNewNote(value) {
    try {
      Task task = Task.fromJson(value);
      if (selectedTask?.value.id == task.id) {
        setTask(task);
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

  void clear(bool isOpened) {
    if (!isOpened) nameState.clear();
  }

  void setTask(Task task) {
    notes.value = task.notes ?? [];

    notes.sort((a, b) => b.on?.compareTo(a.on ?? DateTime.now()) ?? 0);
    onSelectTaskStatus(task.status, isInitial: true);
    selectDueAt(task.dueAt, isInitial: true);
    selectStartAt(task.startAt);
    if (task.assignedTo.isNotNullOrEmpty()) {
      onSelectAssignedTo(
          FilterUserData(
            id: task.assignedTo!.first.id,
            name: task.assignedTo!.first.name?.fullName ?? '',
            profilePicture: task.assignedTo!.first.profilePicture,
            userType: UserType.employee,
          ),
          isInitial: true);
    }
    if (task.reportingTo != null) {
      onSelectReportTo(
          FilterUserData(
            id: task.reportingTo!.id,
            name: task.reportingTo!.name?.fullName ?? '',
            profilePicture: task.reportingTo!.profilePicture,
            userType: UserType.employee,
          ),
          isInitial: true);
    }

    if (selectedTask == null) {
      selectedTask = task.obs;
      return;
    }

    selectedTask!.value = task;
  }

  void getTaskDetail(String id) {
    if (selectedTask == null) isFetchingTask.value = true;

    _tasksService?.getSingleTask(id);
  }

  void getSubTasks() {
    if (selectedTask == null) return;

    isFetchingSubTasks.value = true;

    _tasksService?.getTasks(parent: selectedTask!.value.id);
  }

  bool get isNoteValid {
    if (noteState.text.isEmpty) {
      noteState.error(TrConstants.noteCannotBeEmpty.tr);
      return false;
    }
    noteState.clearError();

    return true;
  }

  void addNote() {
    if (isAddingNote.value || !isNoteValid) return;
    isAddingNote.value = true;

    _tasksService?.sendMessage('addNote', {
      'taskId': selectedTask!.value.id,
      'note': noteState.text.trim(),
    });
    noteState.clear();
    Get.context?.showSuccess(TrConstants.noteAddedSuccessfully.tr);
    getTaskDetail(selectedTask!.value.id);
  }

  void getDocumentsOfTheTask(String? folderId) async {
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

  void onSelectTaskStatus(String? name, {bool isInitial = false}) {
    TaskStatus? status = name.toTaskStatus();
    if (status == null) return;

    if (!isInitial && selectedTask != null) {
      _tasksService?.updateTaskStatus(selectedTask!.value.id,
          status: status.name);
    }

    if (selectedTaskStatus == null) {
      selectedTaskStatus = status.obs;
      return;
    }

    selectedTaskStatus!.value = status;
  }

  void onSelectSubTaskStatus(String? name, String taskId) {
    TaskStatus? status = name.toTaskStatus();

    if (status == null) {
      return Get.context?.showError('Unable to find Task Status');
    }

    isSubTaskUpdate.value = true;
    _tasksService?.updateTask(taskId, status: status.name);
  }

  void updateAssignedTo() async {
    if (selectedTask == null) return;
    if (isAssigning.value || assignedEmployee == null) return;

    isAssigning.value = true;

    _tasksService?.updateTask(
      selectedTask!.value.id,
      assignedTo: [assignedEmployee!.value.id],
    );
    isAssigning.value = false;
  }

  void onSelectAssignedTo(FilterUserData? data, {bool isInitial = false}) {
    if (data == null) return;

    assignedToState.value.controller.text = data.name;

    if (assignedEmployee == null) {
      assignedEmployee = data.obs;
      return;
    }

    assignedEmployee!.value = data;

    if (!isInitial) updateAssignedTo();
  }

  void updateReportTo() async {
    if (selectedTask == null) return;

    if (isAssigning.value || reportingTo == null) return;

    isAssigning.value = true;

    _tasksService?.updateTask(
      selectedTask!.value.id,
      reportingTo: reportingTo!.value.id,
    );
    isAssigning.value = false;
  }

  void onSelectReportTo(FilterUserData? data, {bool isInitial = false}) {
    if (data == null) return;

    reportingToState.value.controller.text = data.name;

    if (reportingTo == null) {
      reportingTo = data.obs;
      return;
    }

    reportingTo!.value = data;

    if (!isInitial) updateReportTo();
  }

  void onEditName() async {
    if (selectedTask == null) return;

    if (isEditName.value) {
      nameState.clear();
      isEditName.value = false;
      return;
    }

    nameState.value.controller.text = selectedTask?.value.name ?? '';
    isEditName.value = true;
  }

  void updateDueAt(DateTime date) {
    if (selectedTask == null) return;

    _tasksService?.updateTask(selectedTask!.value.id, dueAt: date);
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

  void selectStartAt(DateTime? date) {
    if (date == null) return;

    startDateState.value.controller.text = date.toDDMMYYYY;

    if (selectedStartAt == null) {
      selectedStartAt = date.obs;
      return;
    }

    selectedStartAt!(date);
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
    if (selectedTask == null) return;

    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.nameCannotBeEmpty.tr);
      return;
    }
    nameState.clearError();

    _tasksService?.updateTask(selectedTask!.value.id, name: nameState.text);
  }

  void onUploadDocument() {
    if (selectedTask == null) return;

    Get.dialog(CreateDocumentDialog(
      parentId: selectedTask!.value.docFolder,
      onRefresh: () => getDocumentsOfTheTask(selectedTask!.value.docFolder),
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

    Get.dialog(RejectDocumentConfirmationDialog(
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
    getDocumentsOfTheTask(selectedTask?.value.docFolder);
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

    if (selectedTask == null) return false;

    if (selectedTask!.value.taskId == null) {
      Get.context?.showError('Unable to find job of the Task!');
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

    _tasksService?.createTask(
      parent: selectedTask!.value.id,
      job: selectedTask!.value.taskId!,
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

    _tasksService?.updateTask(id, name: subTaskNameState.text);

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
}
