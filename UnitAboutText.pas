unit UnitAboutText;

{ The texts of Clear Icon Cache for the shared About and licence windows
  (FlexiComponents\FlexiAbout). A line that starts with # becomes a bold
  heading; the box wraps long lines and scrolls by itself. The licence is also in
  the file LICENSE, which the setup shows on its first page: change both together. }

interface

implementation

uses
  FlexiAboutTools;

const
  C_NAME = 'Clear Icon Cache';

  C_INFO =
    '#What it does' + sLineBreak +
    'Makes Windows show changed program icons (desktop shortcuts, taskbar, ' +
    'Start menu) without restarting the computer.' + sLineBreak +
    sLineBreak +
    '#Quick refresh' + sLineBreak +
    'Asks Windows to refresh its icons. Nothing is closed.' + sLineBreak +
    sLineBreak +
    '#Full rebuild' + sLineBreak +
    'Closes Windows Explorer for a few seconds, deletes the icon cache files ' +
    'and starts Explorer again.' + sLineBreak +
    sLineBreak +
    '#Safe to use' + sLineBreak +
    'No administrator rights are needed. Only your own cache files are touched.';

  C_OTHER_PARTS = 'Clear Icon Cache uses no libraries of others.';

initialization
  SetFlexiAboutText(C_NAME,C_INFO,C_OTHER_PARTS);

end.
