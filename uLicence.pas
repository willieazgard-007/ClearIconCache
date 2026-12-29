unit uLicence;

{ ClearIconCache: the licence window (About, Open source licence).
  To change the text: open the form, select redLicence and edit its Lines. A
  line that starts with # becomes a bold heading. The same text is in the file
  LICENSE, which the setup shows on its first page: change both together. }

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.ComCtrls;

type
  TfrmLicence = class(TForm)
    shpLicence: TShape;
    redLicence: TRichEdit;
    btnClose: TButton;
    procedure FormShow(Sender: TObject);
  end;

procedure ShowLicence(AOwner: TComponent);

{ makes a bold heading of every line that starts with # (the # itself goes) }
procedure FormatHeadings(ARichEdit: TRichEdit);

implementation

{$R *.dfm}

procedure ShowLicence(AOwner: TComponent);
var
  Frm: TfrmLicence;
begin
  Frm := TfrmLicence.Create(AOwner);
  try
    Frm.ShowModal;
  finally
    Frm.Free;
  end;
end;

procedure FormatHeadings(ARichEdit: TRichEdit);
var
  I: Integer;
begin
  for I := 0 to ARichEdit.Lines.Count - 1 do
    if Copy(ARichEdit.Lines[I],1,1) = '#' then
      begin
        ARichEdit.SelStart := ARichEdit.Perform(EM_LINEINDEX,I,0);
        ARichEdit.SelLength := Length(ARichEdit.Lines[I]);
        ARichEdit.SelAttributes.Style := [fsBold];
        ARichEdit.SelLength := 1;
        ARichEdit.SelText := '';
      end;
  ARichEdit.SelStart := 0;
  ARichEdit.SelLength := 0;
end;

procedure TfrmLicence.FormShow(Sender: TObject);
begin
  // here and not in FormCreate: the box forgets the bold when its window is made again
  FormatHeadings(redLicence);
  btnClose.SetFocus;
end;

end.
