
import 'package:flutter/material.dart';

const double globalFontSize = 16;
const double globalBigFontSize = 20;
const double? globalIconSize = null;

const globalFont = TextStyle(
        fontSize: globalFontSize,
        fontWeight: FontWeight.normal,
      );

const globalBoldFont = TextStyle(
        fontSize: globalFontSize,
        fontWeight: FontWeight.bold,
      );

const globalBigFont = TextStyle(
        fontSize: globalBigFontSize,
        fontWeight: FontWeight.normal,
      );

const globalBoldBigFont = TextStyle(
        fontSize: globalBigFontSize,
        fontWeight: FontWeight.bold,
      );
var globalTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlue),
    useMaterial3: true,
    textTheme: const TextTheme(
      displayLarge: globalFont,
    ));


const double globalOpacity = 0.8;
const double globalBackGroundOpacity = 1;

const String globalErrorHeadBG = 'assets/images/bg_error_head.jpg';
const String globalLoginBG = 'assets/images/bg_login.jpg';
const String globalMainBG = 'assets/images/bg_main.jpg';
const String globalErrorBG = 'assets/images/bg_error.jpg';

const double horizontalFieldPaddingNum = 8;
const double verticalFieldPaddingNum = 8;
const double verticalFieldPaddingSuruNum = 4;
const double mainCardMargin = 5;

const inputFieldPadding = EdgeInsets.symmetric(horizontal: horizontalFieldPaddingNum, vertical: verticalFieldPaddingNum);
const inputFieldPaddingSuru = EdgeInsets.symmetric(horizontal: verticalFieldPaddingNum, vertical: verticalFieldPaddingSuruNum);
const horizontalFieldPadding = EdgeInsets.symmetric(horizontal: horizontalFieldPaddingNum, vertical: 0);
const verticalFieldPadding = EdgeInsets.symmetric(horizontal: 0, vertical: verticalFieldPaddingNum);

enum InputType { text, number, date, memo, search, dropdown, grid, button, data, row, definition, gallery }
enum ActionType { userDefined, input, sql }
enum ValidateType { sql, empty, userDefined, compare, setfield }


const double inputDefaultHeight = 70;
const int inputDefaultGridHeightInRow = 5;
const int inputDefaultMemoHeightInRow = 5;
const double cGridDefaultHeight = 270;
const double cGridColumnMinWidth = 150;
const double cGridRowHeight = 30;
const double cGridButtonWidth = 30;


Color? gridHeadColor = Colors.grey[350];
Color? gridRowColor0 = Colors.lightBlue[100];
Color? gridRowColor1 = Colors.lightBlue[50];

typedef RefreshDataFunc = void Function(String? fieldName, dynamic newData);

const double minWidthOfLargeScreen = 640;

const double  defaultRadius = 5;

var defaultBorderRadius = BorderRadius.circular(defaultRadius);

InputDecorationTheme inputDecorationThemeNone =
    const InputDecorationTheme(
      isDense: true,
      border: InputBorder.none
      );
