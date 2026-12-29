unit uAbout;

{ ClearIconCache: the About window: the version, what the program does, the
  logo of Zero Point Technologies and the button to the licence.
  To change the information: open the form, select redInfo and edit its Lines.
  A line that starts with # becomes a bold heading. }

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
  Vcl.ComCtrls,
  Vcl.Imaging.pngimage;

type
  TfrmAbout = class(TForm)
    shpProgram: TShape;
    shpInfo: TShape;
    shpCompany: TShape;
    imgIcon: TImage;
    lblName: TLabel;
    lblVersion: TLabel;
    imgLogo: TImage;
    redInfo: TRichEdit;
    btnLicence: TButton;
    btnClose: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnLicenceClick(Sender: TObject);
  end;

procedure ShowAbout(AOwner: TComponent; const AVersion: string);

implementation

{$R *.dfm}

uses
  uLicence;

procedure ShowAbout(AOwner: TComponent; const AVersion: string);
var
  Frm: TfrmAbout;
begin
  Frm := TfrmAbout.Create(AOwner);
  try
    Frm.lblVersion.Caption := Trim('Version ' + AVersion);
    Frm.ShowModal;
  finally
    Frm.Free;
  end;
end;

procedure TfrmAbout.FormCreate(Sender: TObject);
var
  Ico: TIcon;
begin
  // the icon of the running program, in the size of the picture box
  Ico := TIcon.Create;
  try
    Ico.Handle := LoadImage(HInstance,'MAINICON',IMAGE_ICON,imgIcon.Width,imgIcon.Height,LR_DEFAULTCOLOR);
    if Ico.Handle <> 0 then
      imgIcon.Picture.Assign(Ico);
  finally
    Ico.Free;
  end;
end;

procedure TfrmAbout.FormShow(Sender: TObject);
begin
  // here and not in FormCreate: the box forgets the bold when its window is made again
  FormatHeadings(redInfo);
  btnClose.SetFocus;
end;

procedure TfrmAbout.btnLicenceClick(Sender: TObject);
begin
  ShowLicence(Self);
end;

end.
