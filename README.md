lib/
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_strings.dart
│   │   └── constants.dart
│   ├── services/
│   │   ├── location_service.dart
│   │   ├── notification_service.dart
│   │   └── firebase_service.dart
│   └── utils/
│       └── helpers.dart
│
├── features/
│   ├── auth/
│   │   ├── view/
│   │   │   └── .dart
│   │   └── logic/
│   │       └── auth_cubit.dart
│
│   ├── home/
│   │   ├── view/
│   │   │   └── driver_home_view.dart
│   │   └── widgets/
│   │       ├── online_switch.dart
│   │       └── driver_status_card.dart
│
│   ├── orders/
│   │   ├── model/
│   │   │   └── tow_order_model.dart
│   │   ├── logic/
│   │   │   ├── driver_orders_cubit.dart
│   │   │   └── driver_orders_state.dart
│   │   ├── view/
│   │   │   ├── incoming_order_view.dart
│   │   │   ├── active_order_view.dart
│   │   │   └── order_history_view.dart
│   │   └── widgets/
│   │       ├── incoming_order_card.dart
│   │       ├── accept_reject_buttons.dart
│   │       └── order_info_tile.dart
│
│   ├── tracking/
│   │   ├── view/
│   │   │   └── driver_live_map_view.dart
│   │   └── widgets/
│   │       └── navigation_panel.dart
│
│   └── profile/
│       ├── view/
│       │   └── driver_profile_view.dart
│       └── widgets/
│           └── driver_info_card.dart
│
├── root/
│   ├── driver_root_view.dart
│   └── driver_root_cubit.dart
│
├── main.dart
└── firebase_options.dart
