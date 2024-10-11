unit uVisaoTabelaPreco;
//TAG = 6

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, ImgList, Grids, DBGrids, DB, DBTables,
  StdCtrls, Mask, ppCtrls, ppVar, ppPrnabl, ppClass,
  ppBands, ppCache, ppDB, ppDBPipe, ppComm, ppRelatv, ppProd, ppReport,
  ppTxPipe, DBGridEh, ExtCtrls, RXSplit, formula, ppDBBDE, ppPDFDevice,
  ppStrtch, ppSubRpt, ppModule, raCodMod, ppParameter, JvExControls,
  JvComponent, JvSpeedButton, JvExMask, JvToolEdit, daDataView, daQueryDataView, daDBBDE,
  daDataModule, daSQl, ppEndUsr, ppRegion, ppTypes, DBCtrlsEh, DBLookupEh, TXComp,
  DBSumLst, Menus, MapiControl, JvExExtCtrls, JvSplit, DBCtrls, ToolEdit, JvDBLookup,
  PrnDbgeh, DBGridEhImpExp, GridsEh, JvMemoryDataset, JvExStdCtrls, JvEdit,
  Buttons, JvExComCtrls, AdvToolBar;

type                                           
  TOpenCustomDBGridEh = class (TCustomDBGridEh);
  TfVisaoTabelaPreco = class(TForm)
    ImageList1: TImageList;
    dbgGrid: TDBGridEh;
    pImprimeGrid: TPopupMenu;
    Imprimir1: TMenuItem;
    Horizontal1: TMenuItem;
    Vertical1: TMenuItem;
    Salvar1: TMenuItem;
    Save: TSaveDialog;
    Print: TPrintDBGridEh;
    AdvDockPanel1: TAdvDockPanel;
    p1: TAdvToolBar;
    sbNovo: TAdvToolBarButton;
    sbEditar: TAdvToolBarMenuButton;
    sbExcluir: TAdvToolBarButton;
    sbAtualizar: TAdvToolBarButton;
    sbAlteraColuna: TAdvToolBarButton;
    AdvToolBarButton2: TAdvToolBarButton;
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
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure sbAlteraColunaClick(Sender: TObject);
    procedure dbgGridMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure Salvar1Click(Sender: TObject);
    procedure Horizontal1Click(Sender: TObject);
    procedure Vertical1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoTabelaPreco: TfVisaoTabelaPreco;
  flag : integer;
  colUltColuna : TColumnEh;
  cOrdem, sqlOrdem : String;

implementation

uses uDM, udmTabelaPreco, uMain, uConfiguraColuna, uFuncCustom, 
  uCadastroTabelaPreco;

{$R *.dfm}

procedure TfVisaoTabelaPreco.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  fMain.DeletaMenu( fVisaoTabelaPreco );
  fVisaoTabelaPreco := nil;
  Action := caFree;
end;

procedure TfVisaoTabelaPreco.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  Ajustatela( fVisaoTabelaPreco );

  CarregaGrid( dbgGrid );

  cOrdem := OrdemGrid( dbgGrid );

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

  //cbPesquisa.Text := TQuery(dbgGrid.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;

end;

procedure TfVisaoTabelaPreco.RxSpeedButton2Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).First;
end;

procedure TfVisaoTabelaPreco.RxSpeedButton7Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Prior;
end;

procedure TfVisaoTabelaPreco.RxSpeedButton8Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Next;
end;

procedure TfVisaoTabelaPreco.RxSpeedButton9Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Last;
end;

procedure TfVisaoTabelaPreco.sbNovoClick(Sender: TObject);
begin
  if fCadastroTabelaPreco = nil then
  begin
    dmTabelaPreco.qCadastro.Append;
    Application.CreateForm( TfCadastroTabelaPreco, fCadastroTabelaPreco );
    fMain.AdicionaMenu( fCadastroTabelaPreco );
    fCadastroTabelaPreco.Show;
  end
  else
    fCadastroTabelaPreco.Show;
end;

procedure TfVisaoTabelaPreco.sbExcluirClick(Sender: TObject);
begin

  if (Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
  begin
     DM.QAux.Close;
     DM.QAux.SQL.Clear;
     DM.QAux.SQL.Add( ' DELETE CRMITMINDEX  WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
     DM.QAux.SQL.Add( ' AND IDINDEX = ' + QuotedStr( TQuery( dbgGrid.DataSource.DataSet ).FieldByName( 'IDINDEX' ).AsString ) );
     DM.QAux.ExecSQL;

     DM.QAux.Close;
     DM.QAux.SQL.Clear;
     DM.QAux.SQL.Add( ' DELETE CRMINDEX  WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
     DM.QAux.SQL.Add( ' AND IDINDEX = ' + QuotedStr( TQuery( dbgGrid.DataSource.DataSet ).FieldByName( 'IDINDEX' ).AsString ) );

     try
       DM.QAux.ExecSQL;
     Except
     on E: Exception do
      ShowMessage('Erro: ' + e.Message);
     end;
  end;
  sbAtualizarClick( sender );
end;

procedure TfVisaoTabelaPreco.sbEditarClick(Sender: TObject);
begin
  if fCadastroTabelaPreco = nil then
  begin
    Application.CreateForm( TfCadastroTabelaPreco, fCadastroTabelaPreco );
    fMain.AdicionaMenu( fCadastroTabelaPreco );
    fCadastroTabelaPreco.Show;
  end
  else
    fCadastroTabelaPreco.Show;
end;

procedure TfVisaoTabelaPreco.sbAtualizarClick(Sender: TObject);
var campo : string;
    i : integer;
    cOrdem1 : string;
begin

  if pos(' DESC', cOrdem) > 0 then
     cOrdem1 := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     cOrdem1 := cOrdem;

  campo := TQuery( dbgGrid.DataSource.DataSet ).FieldByName('IDINDEX').AsString;

  TQuery( dbgGrid.DataSource.DataSet ).Close;
  TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear;
  TQuery( dbgGrid.DataSource.DataSet ).SQL.Add( ' SELECT * FROM ( ' + dmTabelaPreco.sqlMotorista + ' )x WHERE CODCOLIGADA =:P_CODCOLIGADA ');

  if cOrdem <> '' then
     TQuery( dbgGrid.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbgGrid.DataSource.DataSet ).Params[0].Value := fMain.Empresa;
  TQuery( dbgGrid.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
     Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );
  Caption := Caption + ' - ( '+IntToStr( TQuery( dbgGrid.DataSource.DataSet ).RecordCount )+' )';

  if campo <> '' then
     TQuery( dbgGrid.DataSource.DataSet ).Locate('IDINDEX', campo, [loCaseInsensitive, loPartialKey] );

  for i := 0 to dbgGrid.Columns.Count - 1 do
  begin
    if dbgGrid.Columns[i].FieldName = cOrdem1 then
     begin
        dbgGrid.Columns[i].Title.Font.Color := clRed;
     end
     else
     dbgGrid.Columns[i].Title.Font.Color := clNavy;
  end;

end;

procedure TfVisaoTabelaPreco.sbFiltarClick(Sender: TObject);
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

procedure TfVisaoTabelaPreco.dbgGridColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGrid( dbgGrid, true, FLAG );
end;

procedure TfVisaoTabelaPreco.dbgGridDblClick(Sender: TObject);
begin
  if fMain.A020803.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoTabelaPreco.dbgGridTitleClick(Column: TColumnEh);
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
      sqlOrdem := ' SELECT * FROM ( ' + dmTabelaPreco.sqlMotorista + ' )x WHERE CODCOLIGADA =:P_CODCOLIGADA ORDER BY ' + Column.FieldName;
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Add (sqlOrdem);
      TQuery( dbgGrid.DataSource.DataSet ).Params[0].Value := fmain.Empresa;
      TQuery( dbgGrid.DataSource.DataSet ).Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      TQuery( dbgGrid.DataSource.DataSet ).Close;
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear;
      sqlOrdem := ' SELECT * FROM ( ' + dmTabelaPreco.sqlMotorista + ' )x WHERE CODCOLIGADA =:P_CODCOLIGADA ORDER BY ' + Column.FieldName + ' DESC';
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Add (sqlOrdem);
      TQuery( dbgGrid.DataSource.DataSet ).Params[0].Value := fmain.Empresa;
      TQuery( dbgGrid.DataSource.DataSet ).Open;
      flag := 1;
   end;


   For i := 0 to dbgGrid.Columns.Count -1 do
     dbgGrid.Columns[i].Title.Font.Color := clNavy;

   dbgGrid.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGrid ( dbgGrid, True, flag );

end;

procedure TfVisaoTabelaPreco.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  //if Key = VK_F1 then
     //Application.HelpJump(HelpCaminhoes);

  if fMain.A020804.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
        sbExcluirClick( Sender );
  end;

  if fMain.A020804.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
        abort;
  end;

  if fMain.A020803.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A020801.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoTabelaPreco.FormKeyPress(Sender: TObject; var Key: Char);
begin
  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if (Key = #13) and (DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) then
  begin
    IF ePesquisa.Focused then
    begin
       sbFiltarClick( sender);
    end
    else
    begin
      Key := #0;
      Perform(Wm_NextDlgCtl,0,0);
    end;
  end;

  if key = #27 then
     Self.Close;
end;

procedure TfVisaoTabelaPreco.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtual := dbgGrid;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoTabelaPreco.dbgGridMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbgGrid.DataSource.DataSet).IsEmpty then
     exit;

  try
  begin
    with TDBGridEh(Sender) do
    begin
        FirstCol := 1;
        FirstRow := 1;

      { obter a célula através das coordenadas do mouse }
      TDrawGrid(TDBGridEh(Sender)).MouseToCell(X, Y, ACol, ARow);

      { só irá mostrar os Hints se o mouse estiver sobre uma célula }
      if ((ACol < FirstCol) or (ARow < FirstRow))then
      begin
        Cursor:=crDefault;
        Exit;
      end;
    end;


    with TOpenCustomDBGridEh(TDBGridEh(Sender)) do
    begin
      { localiza o registro de acordo com as coordenadas }
      Aux:= DataLink.ActiveRecord;
      //DataLink.ActiveRecord := ARow - FirstRow;
      DataLink.ActiveRecord := aRow - 1;
  //    ShowMessage(InttoStr(dbMovimento.Columns.Items[aCol-1].Index));
      { retorna o valor do registro/coluna sobre qual o mouse está
  posicionado }

      DecimalSeparator := ',';
      if ( (DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
           (DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
      begin
         if DataLink.Fields[ACol-1].DisplayText <> '' then
            s:=DataLink.Fields[ACol-1].DisplayText
      end
      else if DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType= TStringField then
      begin
         if DataLink.Fields[ACol-1].DisplayText <> '' then
            s:=DataLink.Fields[ACol-1].DisplayText
      end
      else if DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
      begin
         if DataLink.Fields[ACol-1].DisplayText <> '' then
            s:=DataLink.Fields[ACol-1].DisplayText
      end
      else if DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
      begin
         if DataLink.Fields[ACol-1].DisplayText <> '' then
            s:=DataLink.Fields[ACol-1].DisplayText
      end
      else if DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
      begin
         if DataLink.Fields[ACol-1].DisplayText <> '' then
            s :=  DataExtenso( StrToDate( DataLink.Fields[ACol-1].DisplayText) );
      end;

      if (Hint <> S) then
      begin
        Hint:= S;
        ShowHint := false;
        ShowHint := true;;
      end;

      DataLink.ActiveRecord:= Aux;
    end;
  end
  except
  end;
end;

procedure TfVisaoTabelaPreco.Salvar1Click(Sender: TObject);
begin
  If Save.Execute then
  begin
    If Save.FilterIndex = 1 then
    begin
      Save.FileName := Save.FileName + '.txt';
      SaveDBGridEhToExportFile(TDBGridEhExportAsText,dbgGrid,Save.FileName,true);
    end
    Else If Save.FilterIndex = 2 then
    begin
      Save.FileName := Save.FileName + '.csv';
      SaveDBGridEhToExportFile(TDBGridEhExportAsCSV,dbgGrid,Save.FileName,true);
    end
    Else If Save.FilterIndex = 3 then
    begin
      Save.FileName := Save.FileName + '.xls';
      SaveDBGridEhToExportFile(TDBGridEhExportAsXLS,dbgGrid,Save.FileName,true);
    end
    Else If Save.FilterIndex = 4 then
    begin
      Save.FileName := Save.FileName + '.rtf';
      SaveDBGridEhToExportFile(TDBGridEhExportAsRTF,dbgGrid,Save.FileName,true);
    end
    Else If Save.FilterIndex = 5 then
    begin
      Save.FileName := Save.FileName + '.htm';
      SaveDBGridEhToExportFile(TDBGridEhExportAsHTML,dbgGrid,Save.FileName,true);
    end;

    Save.FileName := 'Arquivo';
  end;
end;

procedure TfVisaoTabelaPreco.Horizontal1Click(Sender: TObject);
begin
  Imprimir(0, dbgGrid, print);
end;

procedure TfVisaoTabelaPreco.Vertical1Click(Sender: TObject);
begin
   Imprimir(1, dbgGrid, print);
end;

end.







