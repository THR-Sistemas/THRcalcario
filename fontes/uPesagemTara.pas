unit uPesagemTara;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, JvExControls, JvDBLookup, StdCtrls, AdvGlowButton,
  AdvToolBar, RLFilters, RLDraftFilter, CPort, DB, DBTables;

type
  TfPesagemTara = class(TForm)
    Panel2: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    btSair: TAdvGlowButton;
    btLiberar: TAdvGlowButton;
    Panel1: TPanel;
    Label1: TLabel;
    dbPlaca: TJvDBLookupCombo;
    AdvGlowButton1: TAdvGlowButton;
    Shape1: TShape;
    Label2: TLabel;
    lbTaraAtual: TLabel;
    Shape2: TShape;
    Label4: TLabel;
    lbNovaTara: TLabel;
    ComPort: TComPort;
    RLDraftFilter1: TRLDraftFilter;
    Memo1: TMemo;
    dsVeiculo: TDataSource;
    qVeiculo: TQuery;
    qVeiculoIDVEICULO: TIntegerField;
    qVeiculoPLACA: TStringField;
    qVeiculoTARA: TFloatField;
    qVeiculoPESOLIQUIDO: TFloatField;
    qVeiculoCODTRANSPORTADORA: TStringField;
    qVeiculoIDTIPOVEICULO: TIntegerField;
    qAuxVeiculo: TQuery;
    dsAuxVeiculo: TDataSource;
    qAuxVeiculoCODCOLIGADA: TSmallintField;
    qAuxVeiculoIDVEICULO: TIntegerField;
    qAuxVeiculoDESCRICAO: TStringField;
    qAuxVeiculoTIPO: TStringField;
    qAuxVeiculoPLACA: TStringField;
    qAuxVeiculoTARA: TFloatField;
    qAuxVeiculoPESOLIQUIDO: TFloatField;
    qAuxVeiculoDATACRIACAO: TDateTimeField;
    qAuxVeiculoUSUARIOCRIACAO: TStringField;
    qAuxVeiculoDATAALTERACAO: TDateTimeField;
    qAuxVeiculoUSUARIOALTERACAO: TStringField;
    qAuxVeiculoIDTIPOVEICULO: TIntegerField;
    qAuxVeiculoCODETD: TStringField;
    qAux: TQuery;
    edtPeso: TEdit;
    btZerar: TAdvGlowButton;
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure CapturaPesagem;
    procedure ComPortRxChar(Sender: TObject; Count: Integer);
    procedure btSairClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure dbPlacaChange(Sender: TObject);
    procedure PosicionaRegistro;
    procedure btLiberarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure edtPesoKeyPress(Sender: TObject; var Key: Char);
    procedure edtPesoExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    NovaTaraAux, NovaTara, TaraAtual : Integer;
  end;

var
  fPesagemTara: TfPesagemTara;
  i : Integer;

implementation

uses uMain, uFuncCustom, uDM;

{$R *.dfm}

procedure TfPesagemTara.AdvGlowButton1Click(Sender: TObject);
begin
  if Trim(dbPlaca.Text) = '' then
    Application.MessageBox('Favor informar a Placa!', 'CRMi', MB_ICONWARNING)
  else
  begin
    if NovaTara > 0 then
    begin
      if Application.MessageBox('Deseja acumular a próxima pesagem de tara?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo then
        NovaTara := 0;
    end;

    CapturaPesagem;
  end;
end;

procedure TfPesagemTara.CapturaPesagem;
begin
//  if ComPort.Connected then
  ComPort.Close;

  try
    ComPort.Open;
  except
    ComPort.ShowSetupDialog;
    ComPort.Open;
  end;

  Memo1.Lines.Clear;

  i := 0;
end;

procedure TfPesagemTara.ComPortRxChar(Sender: TObject; Count: Integer);
var Str: String;
begin
  ComPort.ReadStr(Str, Count);

  if i <= 3 then
  begin
     Memo1.Text := Memo1.Text + str;
     Inc(i);
  end;

  try
//    if i = 4 then
//    begin
//      i := 5;

      if StrToInt(copy(Memo1.Text, 2, 6)) > 80000 then
        StrToInt('A');

      NovaTaraAux := StrToInt(copy(Memo1.Text, 2, 6));
      lbNovaTara.Caption := FormatFloat('###,###,###,##0', NovaTara + NovaTaraAux);
      NovaTara := NovaTara + NovaTaraAux;
//    end;
  except
    begin
      ComPort.Close;
      lbNovaTara.Caption := FormatFloat('###,###,###,##0', 0);
      NovaTara := 0;
      Application.MessageBox('Erro! Favor executar a pesagem novamente.', 'CRMi', MB_ICONWARNING);
    end;
  end;

  ComPort.Close;
end;

procedure TfPesagemTara.btSairClick(Sender: TObject);
begin
  dbPlacaChange(Nil);
end;

procedure TfPesagemTara.FormCreate(Sender: TObject);
begin
  qVeiculo.Close;
  qVeiculo.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qVeiculo.Open;

  qAuxVeiculo.Close;
  qAuxVeiculo.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qAuxVeiculo.Open;
end;

procedure TfPesagemTara.dbPlacaChange(Sender: TObject);
begin
  if Trim(dbPlaca.Text) = '' then
  begin
    NovaTara := 0;
    TaraAtual := 0;
  end
  else
  begin
    NovaTara := 0;
    TaraAtual := Round(qVeiculoTARA.Value);
  end;

  PosicionaRegistro;
end;

procedure TfPesagemTara.PosicionaRegistro;
begin
  lbTaraAtual.Caption := FormatFloat('###,###,###,##0', TaraAtual);
  lbNovaTara.Caption := FormatFloat('###,###,###,##0', NovaTara);
  edtPeso.Text := FormatFloat('###,###,###,##0', NovaTara);
end;

procedure TfPesagemTara.btLiberarClick(Sender: TObject);
var campo : String;
begin
  if (NovaTara > 0) and (Application.MessageBox('Confirma a atualização de tara deste veículo?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes) then
  begin
    try
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' UPDATE CRMVEICULO SET TARA = ' + Decimal(NovaTara) + ', USUARIOALTERACAO = ' + QuotedStr(fMain.Usuario) + ', DATAALTERACAO = ' + QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) +
                   '  WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDVEICULO = ' + qVeiculoIDVEICULO.AsString);
      qAux.ExecSQL;

//      campo := qVeiculoPLACA.Value;

      qVeiculo.Close;
      qVeiculo.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      qVeiculo.Open;

//      qVeiculo.Locate('CODCOLIGADA;IDVEICULO', VarArrayOf([fMain.Empresa, campo]), []);  *)
      dbPlacaChange(Nil);
    except on e: exception do
      Application.MessageBox('Erro ao atualizar tara do veículo!', 'CRMi', MB_ICONERROR);
    end;
  end;
end;

procedure TfPesagemTara.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fPesagemTara );

  if ComPort.Connected then
     ComPort.Close;

  fPesagemTara := Nil;
  Action := caFree;
end;

procedure TfPesagemTara.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F4 then
    AdvGlowButton1Click(Nil)
  else if Key = VK_ESCAPE then
    Close;
end;

procedure TfPesagemTara.FormShow(Sender: TObject);
begin
  with DM do
  begin
   qAux.Close;
   qAux.SQL.Clear;
   qAux.SQL.Add('SELECT * FROM CRMUSUARIO WHERE UPPER(CODUSUARIO) = ' + QuotedStr(UpperCase(fMain.Usuario)));
   qAux.Open;

   if qAux.FieldByName('PESAGEMMANUAL').AsString = 'S' then
   begin
     edtPeso.Visible := True;
     AdvGlowButton1.Enabled := False;
     edtPeso.SetFocus;
   end
   else
   begin
     edtPeso.Visible := False;
     AdvGlowButton1.Enabled := True;
   end;
  end;
end;

procedure TfPesagemTara.edtPesoKeyPress(Sender: TObject; var Key: Char);
begin
  if not (Key in ['0'..'9', #35, #36, #37, #38, #13, #8]) then
    Abort;
end;

procedure TfPesagemTara.edtPesoExit(Sender: TObject);
begin
  try
    NovaTara := StrToInt((Sender as TEdit).Text);
  except
    NovaTara := 0;
  end;
end;

end.
