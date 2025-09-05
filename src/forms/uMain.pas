unit uMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, uDataVault,
  System.ImageList, Vcl.ImgList;

type
  TMain = class(TForm)
    pnlToolbar: TPanel;
    btnClear: TBitBtn;
    pnlDetail: TPanel;
    btnDelete: TBitBtn;
    btnUpdate: TBitBtn;
    btnAdd: TBitBtn;
    btnExit: TBitBtn;
    edtKey: TEdit;
    btnSearch: TBitBtn;
    mmoValue: TMemo;
    lstKey: TListBox;
    lblValue: TLabel;
    lblKey: TLabel;
    ilImage: TImageList;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure btnUpdateClick(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure btnExitClick(Sender: TObject);
    procedure btnSearchClick(Sender: TObject);
    procedure lstKeyClick(Sender: TObject);
  private
    { Private declarations }
    FManager: TDataVaultManager;
    procedure ManagerChanged(Sender: TObject);
    procedure RefreshKeys;
    procedure LoadValueOfSelectedKey;
  public
    { Public declarations }
  end;

var
  Main: TMain;

implementation


{$R *.dfm}

procedure TMain.btnAddClick(Sender: TObject);
begin
  try
    FManager.Add(Trim(edtKey.Text), mmoValue.Lines.Text);
    edtKey.Clear;
    mmoValue.Clear;
    edtKey.SetFocus;
  except
    on E: Exception do
      MessageDlg(E.Message, mtError, [mbOK], 0);
  end;
end;

procedure TMain.btnClearClick(Sender: TObject);
begin
  if MessageDlg('Limpar todos os itens?', mtConfirmation, mbYesNo, 0) = mrYes then
  begin
    FManager.Clear;
    edtKey.Clear;
    mmoValue.Clear;
  end;
end;

procedure TMain.btnDeleteClick(Sender: TObject);
var
  Key: string;
begin
  Key := Trim(edtKey.Text);
  if Key = '' then
  begin
    MessageDlg('Informe a chave para excluir.', mtWarning, [mbOK], 0);
    Exit;
  end;

  if not FManager.Delete(Key) then
    MessageDlg('Chave não encontrada.', mtInformation, [mbOK], 0)
  else
  begin
    edtKey.Clear;
    mmoValue.Clear;
  end;
end;

procedure TMain.btnExitClick(Sender: TObject);
begin
  Close;
end;

procedure TMain.btnSearchClick(Sender: TObject);
var
  Key, Value: string;
begin
  Key := Trim(edtKey.Text);
  if Key = '' then
  begin
    MessageDlg('Informe a chave para buscar.', mtWarning, [mbOK], 0);
    Exit;
  end;

  if FManager.GetValue(Key, Value) then
    mmoValue.Lines.Text := Value
  else
    MessageDlg('Chave não encontrada.', mtInformation, [mbOK], 0);
end;

procedure TMain.btnUpdateClick(Sender: TObject);
var
  Key: string;
begin
  Key := Trim(edtKey.Text);
  if Key = '' then
  begin
    MessageDlg('Informe a chave para atualizar.', mtWarning, [mbOK], 0);
    Exit;
  end;

  if not FManager.Update(Key, mmoValue.Lines.Text) then
    MessageDlg('Chave não encontrada para atualizar.', mtInformation, [mbOK], 0);
end;

procedure TMain.FormCreate(Sender: TObject);
begin
  FManager := TDataVaultManager.Create;
  FManager.OnChanged := ManagerChanged;

  // Exemplo inicial (opcional)
  FManager.Add('Alice', 'alice@email.com');
  FManager.Add('Bob', '55 11 99999-0000');
end;

procedure TMain.FormDestroy(Sender: TObject);
begin
  FManager.Free;
end;

procedure TMain.LoadValueOfSelectedKey;
var
  Key, Value: string;
begin
  if lstKey.ItemIndex < 0 then Exit;
  Key := lstKey.Items[lstKey.ItemIndex];
  edtKey.Text := Key;
  if FManager.GetValue(Key, Value) then
    mmoValue.Lines.Text := Value
  else
    mmoValue.Clear;
end;

procedure TMain.lstKeyClick(Sender: TObject);
begin
  LoadValueOfSelectedKey
end;

procedure TMain.ManagerChanged(Sender: TObject);
begin
  RefreshKeys;
end;

procedure TMain.RefreshKeys;
begin
  FManager.GetKeys(lstKey.Items);
end;

end.
