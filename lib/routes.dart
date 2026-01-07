import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/product_manage_screen.dart';
import 'screens/product_form_screen.dart';
import 'screens/transaction_add_screen.dart';
import 'screens/product_picker_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/transaction_success_screen.dart';
import 'screens/transaction_history_screen.dart';
import 'screens/expense_list_screen.dart';
import 'screens/expense_form_screen.dart';
import 'screens/choose_cashier_screen.dart';
import 'screens/pin_entry_screen.dart';
import 'screens/setting_store_screen.dart';
import 'screens/payment_method_manage_screen.dart';
import 'screens/reports_menu_screen.dart';
import 'screens/change_password_screen.dart';
import 'screens/pin_cashier_screen.dart';


class Routes {
  static const splash = '/';
  static const pilihKasir = '/choose-cashier';
  static const dashboard = '/dashboard';
  static const profile = '/profile';
  static const productManage = '/product-manage';
  static const productForm = '/product-form';
  static const transactionAdd = '/transaction-add';
  static const productPicker = '/product-picker';
  static const checkout = '/checkout';
  static const shareReceipt = '/share-receipt';
  static const history = '/history';
  static const expenseList = '/expense-list';
  static const expenseForm = '/expense-form';
  static const chooseCashier = '/choose-cashier';
  static const pinEntry = '/pin-entry';
  static const settingsStore = '/settings-store';
  static const managePayMethods = '/manage-pay-methods';
  static const reportsMenu = '/reports-menu';
  static const changePassword = '/change-password';
  static const success = '/success';
  static const pinCashier = "/pin_cashier";

  static Map<String, WidgetBuilder> get map => {
        splash: (_) => const SplashScreen(),
        Routes.pilihKasir: (_) => const ChooseCashierScreen(),
        dashboard: (_) => const DashboardScreen(),
        profile: (_) => const ProfileScreen(),
        productManage: (_) => const ProductManageScreen(),
        productForm: (_) => const ProductFormScreen(),
        transactionAdd: (_) => const TransactionAddScreen(),
        productPicker: (_) => const ProductPickerScreen(),
        checkout: (_) => const CheckoutScreen(),
        shareReceipt: (_) => const ReceiptShareScreen(),
        history: (_) => const TransactionHistoryScreen(),
        expenseList: (_) => const ExpenseListScreen(),
        expenseForm: (_) => const ExpenseFormScreen(),
        chooseCashier: (_) => const ChooseCashierScreen(),
        pinEntry: (_) => const PinEntryScreen(),
        settingsStore: (_) => const SettingsStoreScreen(),
        managePayMethods: (_) => const PaymentMethodManageScreen(),
        reportsMenu: (_) => const ReportsMenuScreen(),
        changePassword: (_) => const ChangePasswordScreen(),
        Routes.pinCashier: (_) => const PinCashierScreen(),
      };
}
