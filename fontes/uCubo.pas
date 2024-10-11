unit uCubo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxClasses, cxCustomData, cxStyles, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, DB,
  DBTables, cxCustomPivotGrid, cxPivotGrid, StdCtrls, ExtCtrls,
  AdvGlowButton, AdvToolBar, DBCtrls, GridsEh, DBGridEh, cxDBPivotGrid,
  ComCtrls, cxPivotGridChartConnection, DBClient, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel;

type
  TfCubo = class(TForm)
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    AdvToolBarContainer1: TAdvToolBarContainer;
    btPesquisar: TAdvGlowButton;
    Panel1: TPanel;
    dsCubo: TDataSource;
    qCubo: TQuery;
    cxPivotGridChartConnection1: TcxPivotGridChartConnection;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    cxDBPivotGrid: TcxDBPivotGrid;
    dbgGrid: TDBGridEh;
    DBMemo1: TDBMemo;
    pnlParametros: TJvCaptionPanel;
    lbStatusIntegracao: TLabel;
    AdvDockPanel2: TAdvDockPanel;
    AdvToolBar3: TAdvToolBar;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    DBGridEh1: TDBGridEh;
    cdsParametros: TClientDataSet;
    dsParametros: TDataSource;
    procedure btPesquisarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure MontaCubo;
    procedure AtribuiParametros;
    procedure btokClick(Sender: TObject);
    procedure CarregaParametros;
    procedure ValidaParametros;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCubo: TfCubo;

implementation

uses udmBI, uMain, uFuncCustom;

{$R *.dfm}

procedure TfCubo.btPesquisarClick(Sender: TObject);
begin
  CarregaParametros;

  if not cdsParametros.IsEmpty then
  begin
    pnlParametros.Top := Round(fCubo.Height / 2) - Round(pnlParametros.Height / 2);
    pnlParametros.Left := Round(fCubo.Width / 2) - Round(pnlParametros.Width / 2);
    pnlParametros.Visible := True;

    DBGridEh1.SetFocus;
  end
  else
    MontaCubo;
end;

procedure TfCubo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  fMain.DeletaMenu(fCubo);

  fCubo := Nil;
  Action := caFree;
end;

procedure TfCubo.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
  begin
    if pnlParametros.Visible then
      btCancelarClick(Nil)
    else
      Close;
  end;
end;

procedure TfCubo.FormShow(Sender: TObject);
begin
  Ajustatela ( fCubo );

//  CarregaGridj( dbgGerencial );
end;

procedure TfCubo.FormCreate(Sender: TObject);
begin
  with dmBI do
  begin
    qVisao.Close;
    qVisao.Params[0].AsInteger := fMain.Empresa;
    qVisao.Open;
  end;

  PageControl1.ActivePageIndex := 0;
  DBGridEh1.SelectedIndex := 1;
end;

procedure TfCubo.btCancelarClick(Sender: TObject);
begin
  pnlParametros.Visible := False;
end;

procedure TfCubo.MontaCubo;
begin
  try
    AtribuiParametros;

    qCubo.Open;

    cxDBPivotGrid.BeginUpdate;
    cxDBPivotGrid.CreateAllFields;
    cxDBPivotGrid.EndUpdate;
  except on e:exception do
    begin
      Application.MessageBox(PChar('Erro ao executar a consulta!' + #13 + e.Message), 'CRMi', MB_ICONINFORMATION);
      Exit;
    end;
  end;

  if not qCubo.IsEmpty then
  begin
    if pnlParametros.Visible then
      btCancelarClick(Nil);

    PageControl1.ActivePageIndex := 1
  end
  else
    Application.MessageBox('Não existe dados para exibição!', 'CRMi', MB_ICONINFORMATION);
end;

procedure TfCubo.AtribuiParametros;
var Aux : String;
begin
  Aux := dmBI.qVisaoINSTRUCAO.AsString;

  cdsParametros.First;

  while not cdsParametros.Eof do
  begin
    if Pos('/', cdsParametros.FieldByName('VALOR').Value) <> 0 then
      Aux := StringReplace(Aux, ':' + cdsParametros.FieldByName('NOME').AsString, QuotedStr(FormatDateTime('YYYY-MM-DD', StrToDate(cdsParametros.FieldByName('VALOR').Value))), [rfReplaceAll, rfIgnoreCase])
    else
      Aux := StringReplace(Aux, ':' + cdsParametros.FieldByName('NOME').AsString, QuotedStr(cdsParametros.FieldByName('VALOR').Value), [rfReplaceAll, rfIgnoreCase]);

    cdsParametros.Next;
  end;

  qCubo.Close;
  qCubo.SQL.Clear;
  qCubo.SQL.Add(Aux);
end;

procedure TfCubo.btokClick(Sender: TObject);
begin
  ValidaParametros;

  MontaCubo;
end;

procedure TfCubo.CarregaParametros;
var Aux, Parametro : String;
begin
  cdsParametros.EmptyDataSet;

  Aux := dmBI.qVisaoINSTRUCAO.AsString + ' ';

  if Pos(':', dmBI.qVisaoINSTRUCAO.AsString) <> 0 then
  begin
    while Trim(Aux) <> '' do
    begin
      Delete(Aux, 1, Pos(':', Aux) - 1);

      if not cdsParametros.Locate('NOME', Trim(Copy(Aux, Pos(':', Aux) + 1, Pos(' ', Aux) - 1)), []) then
      begin
        cdsParametros.Append;
        cdsParametros.FieldByName('NOME').AsString := Trim(Copy(Aux, Pos(':', Aux) + 1, Pos(' ', Aux) - 1));
        cdsParametros.Post;
      end;

      if Pos(':', Aux) = 0 then
        Aux := ''
      else
        Delete(Aux, Pos(':', Aux), Pos(' ', Aux));
    end;
  end;

  cdsParametros.First;
end;

procedure TfCubo.ValidaParametros;
var ParametrosInvalidos : Boolean;
begin
  ParametrosInvalidos := False;

  cdsParametros.DisableControls;
  cdsParametros.First;

  while not cdsParametros.Eof do
  begin
    if Pos('/', cdsParametros.FieldByName('VALOR').Value) <> 0 then
    begin
      try
        StrToDate(cdsParametros.FieldByName('VALOR').Value);
      except
        begin
          ParametrosInvalidos := True;
          Break;
        end;
      end;
    end;

    cdsParametros.Next;
  end;

  cdsParametros.EnableControls;

  if ParametrosInvalidos then
  begin
    Application.MessageBox('Existe(m) parâmetro(s) inválido(s) informado(s)!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;
end;

end.
