unit uVisaoMotivo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, ImgList, Grids, DBGrids, DB, DBTables,
  StdCtrls, Mask, ppCtrls, ppVar, ppPrnabl, ppClass,
  ppBands, ppCache, ppDB, ppDBPipe, ppComm, ppRelatv, ppProd, ppReport,
  ppTxPipe, DBGridEh, ExtCtrls, JvExControls, JvComponent, JvSpeedButton,
  GridsEh, AdvToolBar;

type
  TfVisaoMotivo = class(TForm)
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
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoMotivo: TfVisaoMotivo;
  flag : integer;
  colUltColuna : TColumnEh;
  cOrdem, sqlOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom,
  udmMotivo, uCadastroMotivo;

{$R *.dfm}

procedure TfVisaoMotivo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  fMain.DeletaMenu( Self );
  fVisaoMotivo := nil;
  Action := caFree;
end;

procedure TfVisaoMotivo.ToolButton1Click(Sender: TObject);
begin
  Close;
end;

procedure TfVisaoMotivo.FormShow(Sender: TObject);
var i, IdColuna : integer;
    campo : string;
begin

  Ajustatela( fVisaoMotivo );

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

procedure TfVisaoMotivo.RxSpeedButton2Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).First;
end;

procedure TfVisaoMotivo.RxSpeedButton7Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Prior;
end;

procedure TfVisaoMotivo.RxSpeedButton8Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Next;
end;

procedure TfVisaoMotivo.RxSpeedButton9Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Last;
end;

procedure TfVisaoMotivo.sbNovoClick(Sender: TObject);
begin
  dmMotivo.qCadastro.Append;
  
  if fCadastroMotivo = nil then
  begin
    Application.CreateForm( tfCadastroMotivo, fCadastroMotivo );
    fMain.AdicionaMenu( fCadastroMotivo );
    fCadastroMotivo.Show;
  end
  else
    fCadastroMotivo.Show;
end;

procedure TfVisaoMotivo.sbExcluirClick(Sender: TObject);
var qryDelete: TQuery;
begin
  qryDelete := TQuery.Create(nil);
  qryDelete.DatabaseName := DM.CRM.DatabaseName;

  if MessageDlg('[00113] - Aviso: Deseja Realmente Excluir Esse Registro?', mtConfirmation, [mbYes,mbNo], 0) = mrYes then
  try
    begin
      qryDelete.SQL.Clear;
      qryDelete.SQL.Add( ' DELETE CRMMOTIVONAPROVA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      qryDelete.SQL.Add( ' AND IDMOTIVO = ' + IntToStr( dmMotivo.qVisaoIDMOTIVO.AsInteger ) );
      qryDelete.ExecSQL;

      sbAtualizarClick(Sender);
    end;
  except
    MessageDlg('[00114] - Erro: Impossível Excluir Registro!', mtError, [mbOK], 0);
  end;
end;

procedure TfVisaoMotivo.sbEditarClick(Sender: TObject);
begin
  if fCadastroMotivo = nil then
  begin
    Application.CreateForm( tfCadastroMotivo, fCadastroMotivo );
    fMain.AdicionaMenu( fCadastroMotivo );
    fCadastroMotivo.Show;
  end
  else
    fCadastroMotivo.Show;
end;

procedure TfVisaoMotivo.sbAtualizarClick(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Close;
  TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear; 

  sqlOrdem := ' SELECT * FROM CRMMOTIVONAPROVA WHERE CODCOLIGADA = :CODCOLIGADA ';

  IF cOrdem <> '' THEN
     sqlOrdem := sqlOrdem + ' ORDER BY ' + cOrdem;

  TQuery( dbgGrid.DataSource.DataSet ).SQL.Add (sqlOrdem);
  TQuery( dbgGrid.DataSource.DataSet ).Params[0].Value := fMain.Empresa;
  TQuery( dbgGrid.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
     Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );
  Caption := Caption + ' - ( '+IntToStr( TQuery( dbgGrid.DataSource.DataSet ).RecordCount )+' )';

end;

procedure TfVisaoMotivo.sbFiltarClick(Sender: TObject);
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

procedure TfVisaoMotivo.dbgGridColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGrid ( dbgGrid, True, flag );
end;

procedure TfVisaoMotivo.dbgGridDblClick(Sender: TObject);
begin
  if fMain.A021603.Enabled = true then
     sbEditarClick( sender );

end;

procedure TfVisaoMotivo.dbgGridTitleClick(Column: TColumnEh);
var I,IdColuna : integer;
begin
   //guardo o Index da Coluna para alterar a fonte do título da mesma
   IdColuna := Column.Index;
   cbPesquisa.Text := Column.Title.Caption;

   //heranca
   colUltColuna := Column;
   cOrdem := Column.FieldName;

   if flag = 1 then
   begin
      TQuery( dbgGrid.DataSource.DataSet ).Close;
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear;
      sqlOrdem := ' SELECT * FROM CRMMOTIVONAPROVA WHERE CODCOLIGADA = :CODCOLIGADA ORDER BY ' + Column.FieldName;
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Add (sqlOrdem);
      sbAtualizarClick( Self );
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      TQuery( dbgGrid.DataSource.DataSet ).Close;
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear;
      sqlOrdem := ' SELECT * FROM CRMMOTIVONAPROVA WHERE CODCOLIGADA = :CODCOLIGADA ORDER BY ' + Column.FieldName + ' DESC';
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Add (sqlOrdem);
      sbAtualizarClick( Self );
      flag := 1;
   end;

   For i := 0 to dbgGrid.Columns.Count -1 do
     dbgGrid.Columns[i].Title.Font.Color := clNavy;

   dbgGrid.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGrid ( dbgGrid, True, flag );

end;

procedure TfVisaoMotivo.ePesquisaKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
     sbFiltarClick( sender );
end;

procedure TfVisaoMotivo.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );
end;

procedure TfVisaoMotivo.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoMotivo.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtual := dbgGrid;
  fConfiguraColuna.ShowModal;
end;

end.
