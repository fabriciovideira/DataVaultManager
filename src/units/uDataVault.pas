unit uDataVault;

interface

uses
  Classes, SysUtils, Generics.Collections;

type
  TDataManagerBase = class abstract(TObject)
  public type
    TDataChangedEvent = procedure(Sender: TObject) of object;
  private
    FOnChanged: TDataChangedEvent;
  protected
    procedure DoChanged; virtual;
  public
    property OnChanged: TDataChangedEvent read FOnChanged write FOnChanged;

    procedure Clear; virtual; abstract;
    procedure Add(const AKey, AValue: string); virtual; abstract;
    function GetValue(const AKey: string; out AValue: string): Boolean; virtual; abstract;
    function Delete(const AKey: string): Boolean; virtual; abstract;
    function Update(const AKey, ANewValue: string): Boolean; virtual; abstract;

    // Para a UI atualizar lista de chaves sem acoplar a componentes
    procedure GetKeys(AStrings: TStrings); virtual; abstract;
  end;

type
  EDataVault = class(Exception);

  TDataVaultManager = class(TDataManagerBase)
  private
    FData: TDictionary<string,string>;
  public
    constructor Create; virtual;
    destructor Destroy; override;

    procedure Clear; override;
    procedure Add(const AKey, AValue: string); override;
    function GetValue(const AKey: string; out AValue: string): Boolean; override;
    function Delete(const AKey: string): Boolean; override;
    function Update(const AKey, ANewValue: string): Boolean; override;
    procedure GetKeys(AStrings: TStrings); override;
  end;

implementation

{ TDataManagerBase }

procedure TDataManagerBase.DoChanged;
begin
  if Assigned(FOnChanged) then
    FOnChanged(Self);
end;

{ TDataVaultManager }

procedure TDataVaultManager.Add(const AKey, AValue: string);
begin
  if AKey = EmptyStr then
  begin
    raise EDataVault.Create('Chave não pode ser vazia');
  end;

  if FData.ContainsKey(AKey) then
  begin
    raise EDataVault.Create(Format('Chave "%s" já existe', [AKey]));
  end;

  FData.Add(AKey, AValue);
  DoChanged;
end;

procedure TDataVaultManager.Clear;
begin
  FData.Clear;
  DoChanged;
end;

constructor TDataVaultManager.Create;
begin
  inherited Create;
  FData := TDictionary<string, string>.Create;
end;

function TDataVaultManager.Delete(const AKey: string): Boolean;
begin
  Result := FData.ContainsKey(AKey);
  if Result then
  begin
    FData.Remove(AKey);
    DoChanged;
  end;
end;

destructor TDataVaultManager.Destroy;
begin
  FData.Free;
  inherited;
end;

procedure TDataVaultManager.GetKeys(AStrings: TStrings);
var
  Key: string;
begin
  if not Assigned(AStrings) then Exit;

  AStrings.BeginUpdate;
  try
    AStrings.Clear;
    for Key in FData.Keys do
      AStrings.Add(Key);
  finally
    AStrings.EndUpdate;
  end;
end;

function TDataVaultManager.GetValue(const AKey: string;
  out AValue: string): Boolean;
begin
  Result := FData.TryGetValue(AKey, AValue);
end;

function TDataVaultManager.Update(const AKey, ANewValue: string): Boolean;
begin
  Result := FData.ContainsKey(AKey);
  if Result then
  begin
    FData[AKey] := ANewValue;
    DoChanged;
  end;
end;

end.
