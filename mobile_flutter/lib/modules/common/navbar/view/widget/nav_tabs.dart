import 'package:flutter/widgets.dart';

import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/app_strings.dart';

/// Tabs shared by the bottom bar (portrait phones) and the side rail (tablets, landscape).
const navTabs = <(IconData, IconData, String)>[
  (AppIcons.home, AppIcons.homeFill, AppStrings.navHome),
  (AppIcons.shop, AppIcons.shopFill, AppStrings.navShop),
  (AppIcons.saved, AppIcons.savedFill, AppStrings.navSaved),
  (AppIcons.bag, AppIcons.bagFill, AppStrings.navBag),
  (AppIcons.account, AppIcons.accountFill, AppStrings.navAccount),
];
