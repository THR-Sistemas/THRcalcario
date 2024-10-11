unit uVisaoFormaPgto;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, ImgList, Grids, DBGrids, DB, DBTables,
  StdCtrls, Mask, ppCtrls, ppVar, ppPrnabl, ppClass,
  ppBands, ppCache, ppDB, ppDBPipe, ppComm, ppRelatv, ppProd, ppReport,
  ppTxPipe, DBGridEh, ExtCtrls, JvExControls, JvComponent, JvSpeedButton,
  GridsEh, AdvToolBar;

type
  TfVisaoFormaPgto = class(TForm)
    ImageList1: TImageList;
    dbgGrid: TDBGridEh;
    AdvDockPanel1: TAdvDockPanel;
    p1: TAdvToolBar;
    sbNovo: TAdvToolBarButton;
    sbEditar: TAdvToolBarMenuButton;
    sbExcluir: TAdvToolBarButton;
    sbAtualizar: TAdvToolBarButton;
    sbAlteraColuna: TAdvToolBarButton;
    p2: TAdvToolBar;
    RxSpeedButton2: TAdvToolBarButton;
    RxSpeedButton7: TAdvToolBarButton;
    RxSpeedButton8: TAdvToolBarButton;
    RxSpeedButton9: TAdvToolBarButton;
    AdvToolBarSeparator1: TAdvToolBarSeparator;
    AdvToolBarMenuButton2: TAdvToolBarMenuButton;
    AdvToolBarMenuButton3: TAdvToolBarMenuButton;
    sbFiltar: TAdvToolBarButton;
    AdvToolBarMenuButton4: TAdvToolBarMenuButton;
    cbPesquisa: TComboBox;
    ePesquisa: TEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ToolButton1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RxSpeedButton2Click(Sender: TObject);
    procedure RxSpeedButton7Click(Sender: TObject);
    procedure RxSpeedButton8Click(Sender: TObject);
    procedure RxSpeedButton9Click(Sender: TObject);
    procedure sbNovoClick(Sender: TObject);
    procedure sbExcluirClick(Sender: TObject);
    procedure sbEditarClick(Sender: TObject);
    procedure sbAtualizarClick(Sender: TObject);
    procedure sbFiltarClick(Sender: TObject);
    procedure dbgGridColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbgGridDblClick(Sender: TObject);
    procedure dbgGridTitleClick(Column: TColumnEh);
    procedure ePesquisaKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure sbAlteraColunaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoFormaPgto: TfVisaoFormaPgto;
  flag : integer;
  colUltColuna : TColumnEh;
  cOrdem, sqlOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom,
  udmFormaPgto, uCadastroFormaPgto;

{$R *.dfm}

procedure TfVisaoFormaPgto.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  fMain.DeletaMenu( Self );
  fVisaoFormaPgto := nil;
  FreeAndNil(dmFormaPgto);
  Action := caFree;
end;

procedure TfVisaoFormaPgto.ToolButton1Click(Sender: TObject);
begin
  Close;
end;

procedure TfVisaoFormaPgto.FormShow(Sender: TObject);
var i, IdColuna : integer;
    campo : string;
begin

  Ajustatela( fVisaoFormaPgto );

  cOrdem := OrdemGrid( dbgGrid );

  CarregaGrid( dbgGrid );

  if pos(' DESC', cOrdem) > 0 then
     flag := 1
  else
     flag := 0;

  sbNovo.Caption         := '';
  sbEditar.Caption       := '';
  sbExcluir.Caption      := '';
  sbAtualizar.Caption    := '';
  sbAlteraColuna.Caption := '';

  cbPesquisa.Items.Clear;
  For I:= 0 to TQuery( dbgGrid.DataSource.DataSet ).FieldCount -1 do
  begin
      If TQuery( dbgGrid.DataSource.DataSet ).Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DisplayLabel);
         cbPesquisa.Text := TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  sbAtualizarClick( sender );  

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  for i := 0 to dbgGrid.Columns.Count - 1 do
  begin
    if dbgGrid.Columns[i].FieldName = campo then
    BEGIN
      cbPesquisa.Text := TQuery(dbgGrid.DataSource.DataSet).Fields[I].DisplayLabel;
      IdColuna := I;
    END;
  end;

  For i := 0 to dbgGrid.Columns.Count -1 do
      dbgGrid.Columns[i].Title.Font.Color := clNavy;

  dbgGrid.Columns[IdColuna].Title.Font.Color := clRed;


end;

procedure TfVisaoFormaPgto.RxSpeedButton2Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).First;
end;

procedure TfVisaoFormaPgto.RxSpeedButton7Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Prior;
end;

procedure TfVisaoFormaPgto.RxSpeedButton8Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Next;
end;

procedure TfVisaoFormaPgto.RxSpeedButton9Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Last;
end;

procedure TfVisaoFormaPgto.sbNovoClick(Sender: TObject);
begin
  dmFormaPgto.qFormaPgto.Append;
  
  if fCadastroFormaPgto = nil then
  begin
    Application.CreateForm( tfCadastroFormaPgto, fCadastroFormaPgto );
    fMain.AdicionaMenu( fCadastroFormaPgto );
    fCadastroFormaPgto.Show;
  end
  else
    fCadastroFormaPgto.Show;
end;

procedure TfVisaoFormaPgto.sbExcluirClick(Sender: TObject);
var qryDelete: TQuery;
begin
  qryDelete := TQuery.Create(nil);
  qryDelete.DatabaseName := DM.CRM.DatabaseName;

  if MessageDlg('[00113] - Aviso: Deseja Realmente Excluir Esse Registro?', mtConfirmation, [mbYes,mbNo], 0) = mrYes then
  try
    begin
      qryDelete.SQL.Clear;
      qryDelete.SQL.Add( ' DELETE CRMMOTIVONAPROVA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
//      qryDelete.SQL.Add( ' AND IDMOTIVO = ' + IntToStr( dmFormaPgto.qVisaoIDMOTIVO.AsInteger ) );
      qryDelete.ExecSQL;

      sbAtualizarClick(Sender);
    end;
  except
    MessageDlg('[00114] - Erro: Impossível Excluir Registro!', mtError, [mbOK], 0);
  end;
end;

procedure TfVisaoFormaPgto.sbEditarClick(Sender: TObject);
begin
  if fCadastroFormaPgto = nil then
  begin
    Application.CreateForm( tfCadastroFormaPgto, fCadastroFormaPgto );
    fMain.AdicionaMenu( fCadastroFormaPgto );
    fCadastroFormaPgto.Show;
  end
  else
    fCadastroFormaPgto.Show;
end;

procedure TfVisaoFormaPgto.sbAtualizarClick(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Close;
  TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear; 
  TQuery( dbgGrid.DataSource.DataSet ).SQL.Add(dmFormaPgto.SQLPadrao);

  IF cOrdem <> '' THEN
     sqlOrdem := ' ORDER BY ' + cOrdem;

  TQuery( dbgGrid.DataSource.DataSet ).SQL.Add (sqlOrdem);

  TQuery( dbgGrid.DataSource.DataSet ).Params[0].Value := fMain.Empresa;
  TQuery( dbgGrid.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
     Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );
     
  Caption := Caption + ' - ( '+IntToStr( TQuery( dbgGrid.DataSource.DataSet ).RecordCount )+' )';
end;

procedure TfVisaoFormaPgto.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to TQuery( dbgGrid.DataSource.DataSet ).FieldCount -1 do
      begin
        If TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DataType = ftinteger)  or
             (TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DataType = ftsmallint) or
             (TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               TQuery( dbgGrid.DataSource.DataSet ).Locate(TQuery( dbgGrid.DataSource.DataSet ).Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            TQuery( dbgGrid.DataSource.DataSet ).Locate(TQuery( dbgGrid.DataSource.DataSet ).Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoFormaPgto.dbgGridColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGrid ( dbgGrid, True, flag );
end;

procedure TfVisaoFormaPgto.dbgGridDblClick(Sender: TObject);
begin
  if fMain.A021903.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoFormaPgto.dbgGridTitleClick(Column: TColumnEh);
var I,IdColuna : integer;
begin
   //guardo o Index da Coluna para alterar a fonte do título da mesma
   IdColuna := Column.Index;
   cbPesquisa.Text := Column.Title.Caption;

   //heranca
   colUltColuna := Column;
   cOrdem := Column.FieldName;

   if cOrdem = 'CODCPG' then
     cOrdem := 'A.CODCPG';

   if flag = 1 then
   begin
      TQuery( dbgGrid.DataSource.DataSet ).Close;
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear;
      sqlOrdem := dmFormaPgto.SQLPadrao + ' ORDER BY ' + cOrdem;
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Add (sqlOrdem);
      TQuery( dbgGrid.DataSource.DataSet ).Params[0].Value := fMain.Empresa;
      TQuery( dbgGrid.DataSource.DataSet ).Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      TQuery( dbgGrid.DataSource.DataSet ).Close;
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear;
      sqlOrdem := dmFormaPgto.SQLPadrao + ' ORDER BY ' + cOrdem + ' DESC';
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Add (sqlOrdem);
      TQuery( dbgGrid.DataSource.DataSet ).Params[0].Value := fMain.Empresa;
      TQuery( dbgGrid.DataSource.DataSet ).Open;
      flag := 1;
   end;

   For i := 0 to dbgGrid.Columns.Count -1 do
     dbgGrid.Columns[i].Title.Font.Color := clNavy;

   dbgGrid.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGrid ( dbgGrid, True, flag );

end;

procedure TfVisaoFormaPgto.ePesquisaKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
     sbFiltarClick( sender );
end;

procedure TfVisaoFormaPgto.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );
end;

procedure TfVisaoFormaPgto.FormKeyPress(Sender: TObject; var Key: Char);
begin
  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if (Key = #13)  then
  begin
    Key := #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;

  if key = #27 then
     Self.Close;
end;

procedure TfVisaoFormaPgto.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtual := dbgGrid;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoFormaPgto.FormCreate(Sender: TObject);
begin
  Application.CreateForm(TdmFormaPgto, dmFormaPgto);
end;

end.
