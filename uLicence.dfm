object frmLicence: TfrmLicence
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Open Source Licence'
  ClientHeight = 446
  ClientWidth = 600
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Verdana'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object shpLicence: TShape
    Left = 16
    Top = 14
    Width = 568
    Height = 376
    Pen.Color = 13924352
  end
  object redLicence: TRichEdit
    Left = 32
    Top = 24
    Width = 544
    Height = 356
    TabStop = False
    BorderStyle = bsNone
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Verdana'
    Font.Style = []
    Lines.Strings = (
      '#Clear Icon Cache: MIT License'
      'Copyright (c) 2026 Zero Point Technologies'
      ''
      
        'Permission is hereby granted, free of charge, to any person obta' +
        'ining a copy of this software and associated documentation files' +
        ' (the "Software"), to deal in the Software without restriction, ' +
        'including without limitation the rights to use, copy, modify, me' +
        'rge, publish, distribute, sublicense, and/or sell copies of the ' +
        'Software, and to permit persons to whom the Software is furnishe' +
        'd to do so, subject to the following conditions:'
      ''
      
        'The above copyright notice and this permission notice shall be i' +
        'ncluded in all copies or substantial portions of the Software.'
      ''
      
        'THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, ' +
        'EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES ' +
        'OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFR' +
        'INGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE ' +
        'LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ' +
        'ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR I' +
        'N CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN T' +
        'HE SOFTWARE.')
    ParentFont = False
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 0
  end
  object btnClose: TButton
    Left = 484
    Top = 402
    Width = 100
    Height = 30
    Cancel = True
    Caption = 'Close'
    Default = True
    ModalResult = 2
    TabOrder = 1
  end
end
