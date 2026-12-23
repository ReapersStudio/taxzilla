import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/configs.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/job_status.dart';
import 'package:taxzilla_app/modules/configs/domain/usecases/configs_usecase.dart';
import 'package:taxzilla_app/modules/configs/presentation/pages/task_status/delete_task_status_dialog.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';
import 'package:url_launcher/url_launcher.dart';

class ConfigsController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final ConfigsUsecase _configsUsecase;
  final EventService _eventService;

  Rx<Configs>? configs;
  RxBool isFetchingConfigs = false.obs;

  Rx<TextFieldState> enquiriesPrefixState = TextFieldState().obs;
  Rx<TextFieldState> jobsPrefixState = TextFieldState().obs;
  Rx<TextFieldState> tasksPrefixState = TextFieldState().obs;
  RxBool isUpdatingPrefixes = false.obs;

  Rx<TextFieldState> statusNameState = TextFieldState().obs;
  Rx<TextFieldState> statusColorState = TextFieldState().obs;
  RxBool isEditTaskStatus = false.obs;
  RxBool isUpdatingTaskStatus = false.obs;
  RxBool showCreateTaskStatus = false.obs;
  RxBool isCreatingTaskStatus = false.obs;
  RxBool isDeletingTaskStatus = false.obs;

  RxInt? selectedTaskStatus;

  late final TabController tabController;
  RxInt selectedTab = 0.obs;

  List<JobStatus> get taskStatuses {
    if (configs?.value.tasksStatus == null) return [];

    return configs!.value.tasksStatus!
        .where((e) => e.isActive == true)
        .toList();
  }

  ConfigsController(this._configsUsecase, this._eventService);

  @override
  void onInit() {
    super.onInit();

    _eventService.listenEvent(AppEvents.configsUpdated, () => getConfigs());

    getConfigs();
    tabController = TabController(length: 3, vsync: this);
    tabController.addListener(() {
      selectedTab.value = tabController.index;
    });
  }

  void onChangeTab(bool isSelected, int tab) {
    tabController.index = tab;
  }

  void getConfigs() async {
    if (isFetchingConfigs.value) return;

    isFetchingConfigs.value = true;

    DataResponse<Configs> response = await _configsUsecase.getConfigs();

    if (response.status.isNotSuccess) {
      isFetchingConfigs.value = false;
      return;
    }

    setConfigs(response.data);
    setPrefixes();
    isFetchingConfigs.value = false;
    _eventService.addEvent(AppEvents.configsFetched);
  }

  void setConfigs(Configs? data) {
    if (data == null) return;

    if (configs == null) {
      configs = data.obs;
      return;
    }

    configs!.value = data;
  }

  void setPrefixes() {
    enquiriesPrefixState.value.controller.text =
        configs?.value.enquiriesPrefix ?? '';
    jobsPrefixState.value.controller.text = configs?.value.jobsPrefix ?? '';
    tasksPrefixState.value.controller.text = configs?.value.tasksPrefix ?? '';
  }

  void onClickLink(String? link) async {
    if (link == null) return;
    Uri? uri = Uri.tryParse(link);
    if (uri == null) return;

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  bool get isPrefixesValid {
    if (enquiriesPrefixState.text.isEmpty) {
      enquiriesPrefixState.error('Enquiries Prefix cannot be empty');
      return false;
    }
    enquiriesPrefixState.clearError();

    if (jobsPrefixState.text.isEmpty) {
      jobsPrefixState.error('Jobs Prefix cannot be empty');
      return false;
    }
    jobsPrefixState.clearError();

    if (tasksPrefixState.text.isEmpty) {
      tasksPrefixState.error('Tasks Prefix cannot be empty');
      return false;
    }
    tasksPrefixState.clearError();

    return true;
  }

  void updatePrefixes() async {
    if (isUpdatingPrefixes.value || !isPrefixesValid) return;

    isUpdatingPrefixes.value = true;

    final DataResponse<Configs> response = await _configsUsecase.updatePrefixes(
      enquiriesPrefix: enquiriesPrefixState.text,
      jobsPrefix: jobsPrefixState.text,
      tasksPrefix: tasksPrefixState.text,
    );

    if (response.status.isNotSuccess) {
      isUpdatingPrefixes.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    isUpdatingPrefixes.value = false;
    setConfigs(response.data);
    setPrefixes();
    return Get.context?.showSuccess(response.message ?? '');
  }

  void clearTaskStatus() {
    statusColorState.clear();
    statusNameState.clear();
  }

  void onCreateTaskStatus() {
    if (!showCreateTaskStatus.value) {
      showCreateTaskStatus.value = true;
      isEditTaskStatus.value = false;
      clearTaskStatus();
      return;
    }

    showCreateTaskStatus.value = false;
  }

  void onCancelEditTaskStatus() {
    isEditTaskStatus.value = false;
    statusColorState.clear();
    statusNameState.clear();
  }

  bool get _isCreateTaskStatusValid {
    return _isStatusNameValid && _isStatusColorValid;
  }

  bool get _isStatusNameValid {
    if (statusNameState.text.isEmpty) {
      statusNameState.error(TrConstants.taskStatusNameCannotBeEmpty.tr);
      return false;
    }
    statusNameState.clearError();

    return true;
  }

  bool get _isStatusColorValid {
    if (statusColorState.text.isEmpty) {
      statusColorState.error(TrConstants.taskStatusColorCannotBeEmpty.tr);
      return false;
    }
    statusColorState.clearError();

    return true;
  }

  void updateTaskStatus(String id) async {
    if (isUpdatingTaskStatus.value || !_isStatusColorValid) return;

    isUpdatingTaskStatus.value = true;

    final response = await _configsUsecase.updateTaskStatus(
      id: id,
      color: statusColorState.text,
    );

    if (response.status.isNotSuccess) {
      isUpdatingTaskStatus.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    setConfigs(response.data);
    isUpdatingTaskStatus.value = false;
    return Get.context?.showSuccess(response.message ?? '');
  }

  void createTaskStatus() async {
    if (isCreatingTaskStatus.value || !_isCreateTaskStatusValid) return;

    isCreatingTaskStatus.value = true;

    final response = await _configsUsecase.createTaskStatus(
      name: statusNameState.text,
      color: statusColorState.text,
    );

    if (response.status.isNotSuccess) {
      isCreatingTaskStatus.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    setConfigs(response.data);
    isCreatingTaskStatus.value = false;
    clearTaskStatus();
    return Get.context?.showSuccess(response.message ?? '');
  }

  void onDeleteTaskStatus(JobStatus taskStatus) {
    Get.dialog(DeleteTaskStatusDialog(status: taskStatus));
  }

  void deleteTaskStatus(String id) async {
    if (isDeletingTaskStatus.value) return;

    isDeletingTaskStatus.value = true;

    final response = await _configsUsecase.deleteTaskStatus(id: id);

    isDeletingTaskStatus.value = false;
    if (response.status.isNotSuccess) {
      return Get.context?.showError(response.message ?? '');
    }

    setConfigs(response.data);
    closeDialog();
    return Get.context?.showSuccess(response.message ?? '');
  }

  void setTaskStatusForEdit(JobStatus status) {
    statusNameState.value.controller.text = status.name;
    statusColorState.value.controller.text = status.color ?? '';
  }

  void setTaskStatusIndex(int index) {
    if (selectedTaskStatus == null) {
      selectedTaskStatus = index.obs;
      return;
    }

    selectedTaskStatus!.value = index;
  }

  void editTaskStatus(JobStatus status, int index) {
    setTaskStatusIndex(index);
    setTaskStatusForEdit(status);
    isEditTaskStatus.value = true;
    showCreateTaskStatus.value = false;
  }

  void closeDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }
}
