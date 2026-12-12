---
date: 2023-12-22
modified: 2026-12-12
description: Excel formulas, file formats, VBA settings and trendline coefficients.
tags:
- Tech
- Tools
---

# Excel

| What      | Where                                                                                                          |
| --------- | -------------------------------------------------------------------------------------------------------------- |
| Online    | <https://www.office.com/launch/excel>                                                                          |
| Docs      | <https://support.microsoft.com/de-de/excel>                                                                    |
| Functions | <https://support.microsoft.com/en-us/office/excel-functions-alphabetical-b3944572-255d-4efb-bb96-c6d90033e188> |

[Translate Excel formulas](https://en.excel-translator.de/translator/) from one language to another. Function names, argument separators and array-constant separators depend on the Excel locale. Do not submit confidential formulas to a third-party translator.

![clippy](_clippy.svg)

## File Formats

| Extension | Short Name                          | Description                                                                                                     |
|-----------|-------------------------------------|-----------------------------------------------------------------------------------------------------------------|
| .xlsx     | Default Excel workbook format       | Stores formatting, formulas and charts, but not VBA macros.                                                     |
| .xlsm     | Excel with Macro                    | Supports macros in addition to features of XLSX. Allows creating and running VBA macros within the workbook.    |
| .xlsb     | Excel Binary format                 | Binary workbook; can contain VBA macros. Size/performance benefits depend on the workbook.                       |
| .xls      | Excel 97-2003 workbook              | Legacy binary format; can contain macros and has older row/column limits.                                        |
| .csv      | Comma-Separated Values              | Text export of the active sheet's values, not workbook formatting or formulas. Delimiter/encoding vary; quoted fields can contain line breaks. |
| .xml      | Extensible Markup Language          | XML Spreadsheet 2003 or mapped XML data; arbitrary XML is not automatically an Excel workbook.                   |
| .ods      | OpenDocument Spreadsheet            | Used by applications such as LibreOffice; some Excel features may change or be lost on conversion.               |
| .xltx     | Excel Template                      | Used as templates for new workbooks with predefined formatting, styles, and layouts.                            |
| .xltm     | Template format with macros support | Can contain macros along with predefined workbook settings.                                                     |
| .xlw      | Legacy workspace / Excel 4.0 format | Older workspace files referenced separate workbooks and their layout, not copies of their data. Support is version-specific; also used by Excel 4.0 workbooks. |
| .xlk      | Excel Backup File format            | Backup of a previously saved workbook when "Always create backup" is enabled; not an AutoRecover crash file.     |
| .xlam     | Excel Add-In format                 | Contains macros and custom functions to extend Excel's capabilities.                                            |
| .xla      | Excel Add-In format                 | Used in older versions of Excel for custom functions and automation.                                            |

See Microsoft's [supported file formats](https://support.microsoft.com/en-us/office/file-formats-that-are-supported-in-excel-0943ff2c-6014-4e8d-aaea-b83d51d46247). For CSV imports, choose the delimiter/encoding explicitly and import identifiers as text to preserve leading zeros. Keep an original workbook before exporting to a less capable format.

## Random

Mark **all occurrences** of duplicate values, not just occurrences after the first. Adjust the range to your data; these comparisons are case-insensitive, and blank cells remain blank:

``` xlsx
=WENN(A1="";"";WENN(ZÄHLENWENN($A$1:$A$1000;A1)>1;"Mehrere Einträge";"Einfacher Eintrag"))
=IF(A1="","",IF(COUNTIF($A$1:$A$1000,A1)>1,"Multiple entries","Single entry"))
```

`COUNTIF` treats `*` and `?` in criteria as wildcards; escape them if your values contain literal wildcard characters.

Create a Sierpinski triangle

Put `1` in `V1` and leave the rest of row 1 empty. Enter this formula in **V2**, copy across **B2:AR2**, then down through row 20. It implements Rule 90: the next cell is the sum of its upper-left and upper-right neighbors modulo 2, excluding the upper-middle cell.

``` xlsx
=WENN(REST(SUMME(U1;W1);2)=1;1;"")
=IF(MOD(SUM(U1,W1),2)=1,1,"")
```

For more rows, widen the grid and move the seed away from the boundaries.

The following email examples assume a local part shaped like **first.last**, for example `ada.lovelace@example.com`. They do not establish someone's real name. Missing separators produce an error rather than silently treating a dot in the domain as the name separator.

Extract first name from email:

``` xlsx
=LINKS(A1;FINDEN(".";LINKS(A1;FINDEN("@";A1)-1))-1)
=LEFT(A1,FIND(".",LEFT(A1,FIND("@",A1)-1))-1)
```

Extract last name from email:

``` xlsx
=TEIL(A1;FINDEN(".";A1)+1;FINDEN("@";A1)-FINDEN(".";A1)-1)
=MID(A1,FIND(".",A1)+1,FIND("@",A1)-FIND(".",A1)-1)
```

Extract full name from email:

``` xlsx
=WECHSELN((LINKS(A1;FINDEN("@";A1)-1));".";" ")
=SUBSTITUTE((LEFT(A1,FIND("@",A1)-1)),"."," ")
```

## Settings

These are **VBA**, not worksheet formulas. Qualify the workbook, sheet and range instead of relying on whichever workbook or selection is active.

Define number format:

``` vb
ThisWorkbook.Worksheets("Customer").Range("A2:X100").NumberFormat = "#,##0_ ;-#,##0 "
```

Turn off alerts only for an operation that requires it. Excel can choose destructive default responses, including overwriting a file. This template restores the previous setting and re-raises errors; normally leave alerts enabled.

``` vb
Sub RunWithoutAlerts()
    Dim previousAlerts As Boolean
    Dim errorNumber As Long, errorSource As String, errorDescription As String
    previousAlerts = Application.DisplayAlerts
    On Error GoTo Failed
    Application.DisplayAlerts = False
    ' Place the intended operation here after reviewing its dialog defaults.
    Application.DisplayAlerts = previousAlerts
    Exit Sub
Failed:
    errorNumber = Err.Number
    errorSource = Err.Source
    errorDescription = Err.Description
    Application.DisplayAlerts = previousAlerts
    Err.Raise errorNumber, errorSource, errorDescription
End Sub
```

AutoFit

``` vb
ThisWorkbook.Worksheets("Customer").Columns("A:X").AutoFit
```

## Chart Trendline Formulas

These formulas calculate coefficients using named **single-column** ranges `x` and `y` of equal length, containing numeric data without headers. Use an XY (scatter) chart for actual numeric x-values; a line chart can fit against category positions instead. Displayed chart equations can be rounded, so use formula coefficients for calculations.

The examples below use English function names and comma separators. Array calculations may require **Ctrl+Shift+Enter** in older Excel; current dynamic-array Excel can use Enter. [LINEST](https://support.microsoft.com/en-us/office/linest-function-84d7d0d9-6e50-4101-977a-fa7abf772b6d) returns coefficients in reverse predictor-column order, followed by the intercept.

Logarithmic models require `x > 0`; power models require `x > 0` and `y > 0`; exponential models require `y > 0`. Polynomial fits need enough distinct x-values for the chosen degree. Power/exponential formulas fit `LN(y)`, not least squares in the original y scale.

Linear Trendline

``` xlsx
Equation: y = m * x + b
m: =SLOPE(y,x)
b: =INTERCEPT(y,x)
```

Logarithmic Trendline

``` xlsx
Equation: y = (c * LN(x)) + b
c: =INDEX(LINEST(y,LN(x)),1,1)
b: =INDEX(LINEST(y,LN(x)),1,2)
```

Power Trendline

``` xlsx
Equation: y=c*x^b
c: =EXP(INDEX(LINEST(LN(y),LN(x)),1,2))
b: =INDEX(LINEST(LN(y),LN(x)),1,1)
```

Exponential Trendline

``` xlsx
Equation: y = c *e ^(b * x)
c: =EXP(INDEX(LINEST(LN(y),x),1,2))
b: =INDEX(LINEST(LN(y),x),1,1)
```

2nd Order Polynomial Trendline

``` xlsx
Equation: y = (c2 * x^2) + (c1 * x ^1) + b
c2: =INDEX(LINEST(y,x^{1,2}),1,1)
c1: =INDEX(LINEST(y,x^{1,2}),1,2)
b: =INDEX(LINEST(y,x^{1,2}),1,3)
```

3rd Order Polynomial Trendline

``` xlsx
Equation: y = (c3 * x^3) + (c2 * x^2) + (c1 * x^1) + b
c3: =INDEX(LINEST(y,x^{1,2,3}),1,1)
c2: =INDEX(LINEST(y,x^{1,2,3}),1,2)
c1: =INDEX(LINEST(y,x^{1,2,3}),1,3)
b: =INDEX(LINEST(y,x^{1,2,3}),1,4)
```
