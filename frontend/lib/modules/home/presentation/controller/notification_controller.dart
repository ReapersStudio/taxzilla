import 'dart:developer';

import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/auth/auth_usecase.dart';
import 'package:taxzilla_app/modules/home/data/data_sources/remote/notification_service.dart';
import 'package:taxzilla_app/modules/home/domain/entities/get_notifications.dart';
import 'package:taxzilla_app/modules/home/domain/entities/mark_as_read.dart';
import 'package:taxzilla_app/modules/home/domain/entities/notification.dart';
import 'package:taxzilla_app/modules/home/domain/entities/notification_connection.dart';
import 'package:taxzilla_app/modules/home/domain/entities/notification_response.dart';
import 'package:taxzilla_app/modules/home/domain/entities/unread_count.dart';
import 'package:taxzilla_app/modules/home/domain/resources/enum/notification_type.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class NotificationController extends GetxController {
  final AuthUsecase _authUsecase;
  final DashboardController _dashboardController;

  NotificationService? _notificationService;

  RxList<Notification> notifications = <Notification>[].obs;
  RxBool isFetchingNotifications = false.obs;

  RxInt unreadNotifications = 0.obs;
  Rx<UnreadCount>? unReadCount;

  String get getUnreadCount => unreadNotifications.value != 0
      ? '(${unreadNotifications.value.toString()})'
      : '';

  Rx<SortBy> selectedSortByType = SortBy.createdAt.obs;
  RxBool isAscending = false.obs;
  String get sortOrderType => isAscending.value ? 'asc' : 'desc';

  RxInt limit = 10.obs;
  RxInt page = 1.obs;
  RxInt total = 0.obs;
  RxInt totalPage = 1.obs;
  RxBool isPaginating = false.obs;

  bool get canGoToNextPage => page < totalPage.value;

  final PopoverController notificationPopoverController = PopoverController();
  RxBool isInitializing = false.obs;

  RxBool isUnread = false.obs;

  NotificationController(
    this._dashboardController,
    this._authUsecase,
  );

  @override
  void onInit() {
    super.onInit();

    setSocket();
  }

  void paginate() {
    if (isPaginating.value) return;

    page.value += 1;
    isPaginating.value = true;

    getNotifications(isRead: isUnread.value ? false : null);
  }

  @override
  void onClose() {
    super.onClose();
    _notificationService?.disconnect();
  }

  void setSocket() async {
    DataResponse<String> response = await _authUsecase.getToken();
    if (response.data == null) return;

    String token = response.data!;

    _notificationService = NotificationService(token);

    _notificationService?.connect();

    initSocket();
  }

  void getNotifications({bool? isRead}) {
    _notificationService?.getNotifications(
      limit: limit.value,
      page: page.value,
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
      isRead: isRead,
    );
  }

  void initSocket() {
    try {
      isFetchingNotifications.value = true;

      _notificationService?.connect();

      _notificationService?.listenToEvent('connection', (data) {
        handleConnection(data);
      });

      _notificationService?.listenToEvent('exception', onHandleException);

      _notificationService?.listenToEvent('notifications', (data) {
        _notificationService?.getUnredCount();
        onHandleNotifications(data);
      });

      _notificationService?.listenToEvent('notification', (data) {
        _notificationService?.getUnredCount();
        handleNotification(data);
      });

      _notificationService?.listenToEvent('notification.updated', (data) {
        _notificationService?.getUnredCount();
        handleNotification(data);
      });

      _notificationService?.listenToEvent('notification.unreadCount', (data) {
        log('Tag: Unread count: $data');
        handleUnReadCount(data);
      });

      _notificationService?.listenToEvent('notification.markedAsRead', (data) {
        _notificationService?.getUnredCount();
        handleMarkAsRead(data);
      });
    } catch (e) {
      isFetchingNotifications.value = false;
      isPaginating.value = false;
      log('Tag: init socket error ${e.toString()}');
      Get.context?.showError(e.toString());
    }
  }

  void handleConnection(data) {
    NotificationConnection connection = NotificationConnection.fromJson(data);

    isInitializing.value = true;
    unreadNotifications.value = connection.data?.unreadNotifications ?? 0;
    isInitializing.value = false;

    getNotifications();
  }

  void handleError(e) {
    isFetchingNotifications.value = false;
    Get.context?.showError(e.toString());
  }

  void onHandleException(e) {
    isFetchingNotifications.value = false;
    Get.context?.showError(e.toString());
  }

  void onHandleNotifications(value) {
    log('Tag: Notifications: $value');
    final response = GetNotifications.fromJson(value);

    final List<Notification> list = response.data?.items ?? [];

    totalPage.value = getPages(response.data?.total);
    total.value = response.data?.total ?? 0;

    addToNotifications(list);

    notifications.sort(
        (a, b) => b.createdAt?.compareTo(a.createdAt ?? DateTime.now()) ?? 0);

    isFetchingNotifications.value = false;
    isPaginating.value = false;
  }

  void addToNotifications(List<Notification> list) {
    for (Notification notification in list) {
      int index = notifications.indexWhere((e) => e.id == notification.id);
      index != -1
          ? notifications[index] = notification
          : notifications.add(notification);
    }
  }

  void handleNotification(dynamic value) {
    log('Tag: Notification: $value');
    if (value == null) return;

    final NotificationResponse response = NotificationResponse.fromJson(value);

    final notification = response.data;

    if (notification == null) return;

    addToNotifications([notification]);

    notifications.sort(
        (a, b) => b.createdAt?.compareTo(a.createdAt ?? DateTime.now()) ?? 0);

    isFetchingNotifications.value = false;
    isPaginating.value = false;
  }

  void handleUnReadCount(data) {
    UnreadCount count = UnreadCount.fromJson(data);

    unreadNotifications.value = count.data ?? 0;

    if (unReadCount == null) {
      unReadCount = count.obs;
      return;
    }

    unReadCount!.value = count;
  }

  void handleMarkAsRead(response) {
    MarkAsRead data = MarkAsRead.fromJson(response);

    if (data.isSuccess == true) {
      Get.context?.showSuccess(data.message ?? '');
      return isUnread.value ? onTapUnread() : onTapAll();
    }

    Get.context?.showError(data.message ?? '');
  }

  void markAllRead() {
    _notificationService?.markAllAsRead();
  }

  void onTapNotification(Notification notification) {
    if (notification.read?.isRead != true) {
      _notificationService?.updateNotification(notification.id, isRead: true);
    }

    String? id = notification.data is Map<String, dynamic>
        ? (notification.data as Map<String, dynamic>)['_id'] as String?
        : null;

    final String? location = notification.event.getNotificationRoute(id: id);

    if (location == null) return;

    Get.toNamed(location, id: _dashboardController.id);
    notificationPopoverController.close();
  }

  void onTapUnread() {
    if (isFetchingNotifications.value) return;

    page.value = 1;
    isUnread.value = true;
    isFetchingNotifications.value = true;
    notifications.value = [];

    getNotifications(isRead: false);
  }

  void onTapAll() {
    if (isFetchingNotifications.value) return;

    page.value = 1;
    isUnread.value = false;
    notifications.value = [];
    isFetchingNotifications.value = true;

    getNotifications();
  }

  int getPages(int? length) {
    return length == null ? 1 : (length / limit.value).ceilToDouble().toInt();
  }

  void openNotificationPage() {
    Get.toNamed(AppRoutes.notifications, id: _dashboardController.id);
    closePopover();
  }

  void closePopover() {
    notificationPopoverController.close();
  }

  void openNotifications() {
    if (Get.context?.isMobile == true) {
      Get.toNamed(AppRoutes.notifications, id: _dashboardController.id);
      return;
    }

    notificationPopoverController.show();
  }
}
