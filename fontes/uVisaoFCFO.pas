unit uVisaoFCFO;
//TAG = 10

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
  Buttons, JvExComCtrls, AdvToolBar, JvExDBGrids, JvDBGrid, JvDBGridExport,
  JvComponentBase;

type
  TOpenCustomDBGrid = class (TCustomDBGrid);
  TfVisaoFCFO = class(TForm)
    ImageList1: TImageList;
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
    sbFiltrar: TAdvToolBarButton;
    AdvToolBarButton2: TAdvToolBarButton;
    dbgGrid: TJvDBGrid;
    JvDBGridWordExport1: TJvDBGridWordExport;
    JvDBGridExcelExport1: TJvDBGridExcelExport;
    JvDBGridHTMLExport1: TJvDBGridHTMLExport;
    JvDBGridCSVExport1: TJvDBGridCSVExport;
    JvDBGridXMLExport1: TJvDBGridXMLExport;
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
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure sbAlteraColunaClick(Sender: TObject);
    procedure dbgGridMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
//    procedure Salvar1Click(Sender: TObject);
    procedure Horizontal1Click(Sender: TObject);
    procedure Vertical1Click(Sender: TObject);
    procedure dbgGridTitleClick(Column: TColumn);
    procedure Salvar1Click(Sender: TObject);
    procedure sbFiltrarClick(Sender: TObject);
    procedure dbgGridDblClick(Sender: TObject);
  private
  sl : TStringList; 
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoFCFO: TfVisaoFCFO;
  flag, flag_cor, i : integer;
  colUltColuna : TColumnEh;
  cOrdem, sqlOrdem, SqlWhere : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, uCadastroFCFO,
  uSelecionaFiltro;

const
Cores : array [0..1] of TColor = ($004080FF ,$0088AEFF);



{$R *.dfm}

procedure TfVisaoFCFO.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  fMain.DeletaMenu( fVisaoFCFO );
  fVisaoFCFO := nil;
  Action := caFree;
end;

procedure TfVisaoFCFO.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  flag_cor := 0;
  i:= 0;
  
  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  Ajustatela( fVisaoFCFO );

  CarregaGridj( dbgGrid );

//  cOrdem := OrdemGrid( dbgGrid );

  if pos(' DESC', cOrdem) > 0 then
     flag := 1
  else
     flag := 0;

  if DM.qParTotal.FieldByName('USARFILTROANTES').AsInteger = 1 then
     sbFiltrarClick( self )
  else
     sbAtualizarClick( sender );     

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

  cbPesquisa.Text := TQuery(dbgGrid.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;

end;

procedure TfVisaoFCFO.RxSpeedButton2Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).First;
end;

procedure TfVisaoFCFO.RxSpeedButton7Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Prior;
end;

procedure TfVisaoFCFO.RxSpeedButton8Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Next;
end;

procedure TfVisaoFCFO.RxSpeedButton9Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Last;
end;

procedure TfVisaoFCFO.sbNovoClick(Sender: TObject);
begin
  if fCadastroFCFO = nil then
  begin
    dm.qFCFO.Close;

    Application.CreateForm( TfCadastroFCFO, fCadastroFCFO );
    fMain.AdicionaMenu( fCadastroFCFO );

    DM.qFCFO.Open;

    DM.qFCFO.Append;

    fCadastroFCFO.FCFOCOMPL.Close;
    fCadastroFCFO.FCFOCOMPL.open;

    fCadastroFCFO.FCFOCOMPL.Append;

    fCadastroFCFO.FCFODEF.Close;
    fCadastroFCFO.FCFODEF.open;

    fCadastroFCFO.FCFODEF.Append;

    fCadastroFCFO.Show;
  end
  else
    fCadastroFCFO.Show;
end;

procedure TfVisaoFCFO.sbExcluirClick(Sender: TObject);
VAR qSelect : TQuery;
begin

  if (Application.MessageBox('[00301] - Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
  begin
     dm.QAux.Close;
     dm.QAux.SQL.Clear;
     dm.QAux.SQL.Add( ' DELETE FCFOCOMPL WHERE CODCOLIGADA = ' + INTTOSTR( DM.qFCFOCODCOLIGADA.VALUE ) );
     dm.QAux.SQL.Add( ' AND CODCFO = ' + QuotedStr( DM.qFCFOCODCFO.VALUE ) );
     DM.QAux.ExecSQL;

     dm.QAux.Close;
     dm.QAux.SQL.Clear;
     dm.QAux.SQL.Add( ' DELETE FCFODEF WHERE CODCOLIGADA = ' + INTTOSTR( fMain.Empresa ) );
     dm.QAux.SQL.Add( ' AND CODCFO = ' + QuotedStr( DM.qFCFOCODCFO.VALUE ) );
     DM.QAux.ExecSQL;

     dm.QAux.Close;
     dm.QAux.SQL.Clear;
     dm.QAux.SQL.Add( ' DELETE FCFOCONT WHERE CODCOLIGADA = ' + INTTOSTR( fMain.Empresa ) );
     dm.QAux.SQL.Add( ' AND CODCFO = ' + QuotedStr( DM.qFCFOCODCFO.VALUE ) );
     DM.QAux.ExecSQL;

     dm.QAux.Close;
     dm.QAux.SQL.Clear;
     dm.QAux.SQL.Add( ' DELETE FCFO WHERE CODCOLIGADA = ' + INTTOSTR( DM.qFCFOCODCOLIGADA.VALUE ) );
     dm.QAux.SQL.Add( ' AND CODCFO = ' + QuotedStr( DM.qFCFOCODCFO.VALUE ) );
     DM.QAux.ExecSQL;
  end;

  sbAtualizarClick( sender );
end;

procedure TfVisaoFCFO.sbEditarClick(Sender: TObject);
begin
  dm.qFCFO.Close;

  if fCadastroFCFO = nil then
  begin
    Application.CreateForm( TfCadastroFCFO, fCadastroFCFO );
    fMain.AdicionaMenu( fCadastroFCFO );
    DM.qFCFO.Open;
    fCadastroFCFO.FCFODEF.DataSource := DM.dsFCFO;
    fCadastroFCFO.Show;
  end
  else
    fCadastroFCFO.Show;
end;

procedure TfVisaoFCFO.sbAtualizarClick(Sender: TObject);
var campo : string;
    i : integer;
    cOrdem1 : string;
begin

  if pos(' DESC', cOrdem) > 0 then
     cOrdem1 := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     cOrdem1 := cOrdem;

  campo := TQuery( dbgGrid.DataSource.DataSet ).FieldByName('IDCFO').AsString;

  if SqlWhere = '' then
  begin
    TQuery( dbgGrid.DataSource.DataSet ).Close;
    TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear;
    TQuery( dbgGrid.DataSource.DataSet ).SQL.Add( ' SELECT * FROM ( ' + DM.sqlFCFO + ' ) X ');

    if cOrdem <> '' then
       TQuery( dbgGrid.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

    TQuery( dbgGrid.DataSource.DataSet ).Params[0].Value := fMain.Empresa;
    TQuery( dbgGrid.DataSource.DataSet ).Open;

  END
  ELSE
  BEGIN
    TQuery( dbgGrid.DataSource.DataSet ).Close;
    TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear;
    TQuery( dbgGrid.DataSource.DataSet ).SQL.Add( ' SELECT * FROM ( ' + DM.sqlFCFO + ' ) X WHERE ' + SqlWhere);

    if cOrdem <> '' then
       TQuery( dbgGrid.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

    TQuery( dbgGrid.DataSource.DataSet ).Params[0].Value := fMain.Empresa;
    TQuery( dbgGrid.DataSource.DataSet ).Open;

    if Pos( ' - ( ', Caption ) > 0 then
       Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );
    Caption := Caption + ' - ( '+IntToStr( TQuery( dbgGrid.DataSource.DataSet ).RecordCount )+' )';

  END;

    if Pos( ' - ( ', Caption ) > 0 then
       Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );
    Caption := Caption + ' - ( '+IntToStr( TQuery( dbgGrid.DataSource.DataSet ).RecordCount )+' )';

    if campo <> '' then
       TQuery( dbgGrid.DataSource.DataSet ).Locate('IDCFO', campo, [loCaseInsensitive, loPartialKey] );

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

procedure TfVisaoFCFO.sbFiltarClick(Sender: TObject);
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

procedure TfVisaoFCFO.dbgGridColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbgGrid, true, FLAG );
end;

procedure TfVisaoFCFO.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  //if Key = VK_F1 then
     //Application.HelpJump(HelpCaminhoes);

  if fMain.A020904.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
        sbExcluirClick( Sender );
  end;

  if fMain.A020904.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
        abort;
  end;

  if fMain.A020903.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A020901.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoFCFO.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoFCFO.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbgGrid;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoFCFO.dbgGridMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbgGrid.DataSource.DataSet).IsEmpty then
     exit;

  try
  begin
    with TDBGrid(Sender) do
    begin
        FirstCol := 1;
        FirstRow := 1;

      { obter a célula através das coordenadas do mouse }
      TDrawGrid(TDBGrid(Sender)).MouseToCell(X, Y, ACol, ARow);

      { só irá mostrar os Hints se o mouse estiver sobre uma célula }
      if ((ACol < FirstCol) or (ARow < FirstRow))then
      begin
        Cursor:=crDefault;
        Exit;
      end;
    end;


    with TOpenCustomDBGrid(TDBGrid(Sender)) do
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

procedure TfVisaoFCFO.Salvar1Click(Sender: TObject);
begin
  If Save.Execute then
  begin
    If Save.FilterIndex = 1 then
    begin
      Save.FileName := Save.FileName + '.txt';
      JvDBGridCSVExport1.FileName := Save.FileName;
    end
    Else If Save.FilterIndex = 2 then
    begin
      Save.FileName := Save.FileName + '.csv';
      JvDBGridCSVExport1.FileName := Save.FileName;
      JvDBGridCSVExport1.Destination := edFile;
    end
    Else If Save.FilterIndex = 3 then
    begin
      Save.FileName := Save.FileName + '.xls';
      JvDBGridExcelExport1.FileName := Save.FileName;
//      JvDBGridExcelExport1.Destination := edFile;
    end
    Else If Save.FilterIndex = 4 then
    begin
      Save.FileName := Save.FileName + '.rtf';
      JvDBGridWordExport1.FileName := Save.FileName;
//      JvDBGridWordExport1.Destination := edFile;
    end
    Else If Save.FilterIndex = 5 then
    begin
      Save.FileName := Save.FileName + '.htm';
      JvDBGridHTMLExport1.FileName := Save.FileName;
//      JvDBGridHTMLExport1.Destination := edFile;
    end
    Else If Save.FilterIndex = 6 then
    begin
      Save.FileName := Save.FileName + '.doc';
      JvDBGridWordExport1.FileName := Save.FileName;
//      JvDBGridWordExport1.Destination := edFile;
    end;

    Save.FileName := 'Arquivo';
  end;
end;

procedure TfVisaoFCFO.Horizontal1Click(Sender: TObject);
begin
//  Imprimir(0, dbgGrid, print);
end;

procedure TfVisaoFCFO.Vertical1Click(Sender: TObject);
begin
//   Imprimir(1, dbgGrid, print);
end;

procedure TfVisaoFCFO.dbgGridTitleClick(Column: TColumn);
var i, idColuna: integer;
begin
   //guardo o Index da Coluna para alterar a fonte do título da mesma
   IdColuna := Column.Index;
   cbPesquisa.Text := Column.Title.Caption;

   //heranca
//   colUltColuna := Column;
   cOrdem := Column.FieldName;
   if SqlWhere = '' then
   begin
     if flag = 1 then
     begin
      TQuery( dbgGrid.DataSource.DataSet ).Close;
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear;
      sqlOrdem := ' SELECT * FROM ( ' + DM.sqlFCFO + ' ) X  ORDER BY ' + Column.FieldName;
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Add (sqlOrdem);
      TQuery( dbgGrid.DataSource.DataSet ).Params[0].Value := fmain.Empresa;
      TQuery( dbgGrid.DataSource.DataSet ).sql.SaveToFile('CRMCFO.txt');
      TQuery( dbgGrid.DataSource.DataSet ).Open;
      flag := 0;
     end
     else
     if flag = 0 then
     begin
      TQuery( dbgGrid.DataSource.DataSet ).Close;
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear;
      sqlOrdem := ' SELECT * FROM ( ' + DM.sqlFCFO + ' ) X  ORDER BY ' + Column.FieldName + ' DESC';
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Add (sqlOrdem);
      TQuery( dbgGrid.DataSource.DataSet ).Params[0].Value := fmain.Empresa;
      TQuery( dbgGrid.DataSource.DataSet ).sql.SaveToFile('CRMCFO.txt');
      TQuery( dbgGrid.DataSource.DataSet ).Open;
      flag := 1;
     end;
   end
   else
   begin
     if flag = 1 then
     begin
      TQuery( dbgGrid.DataSource.DataSet ).Close;
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear;
      sqlOrdem := ' SELECT * FROM ( ' + DM.sqlFCFO + ' ) X WHERE ' + SqlWhere + ' ORDER BY ' + Column.FieldName;
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Add (sqlOrdem);
      TQuery( dbgGrid.DataSource.DataSet ).Params[0].Value := fmain.Empresa;
      TQuery( dbgGrid.DataSource.DataSet ).sql.SaveToFile('CRMCFO.txt');
      TQuery( dbgGrid.DataSource.DataSet ).Open;
      flag := 0;
     end
     else
     if flag = 0 then
     begin
      TQuery( dbgGrid.DataSource.DataSet ).Close;
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear;
      sqlOrdem := ' SELECT * FROM ( ' + DM.sqlFCFO + ' ) X WHERE ' + SqlWhere + ' ORDER BY ' + Column.FieldName + ' DESC';
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Add (sqlOrdem);
      TQuery( dbgGrid.DataSource.DataSet ).Params[0].Value := fmain.Empresa;
      TQuery( dbgGrid.DataSource.DataSet ).sql.SaveToFile('CRMCFO.txt');
      TQuery( dbgGrid.DataSource.DataSet ).Open;
      flag := 1;
     end;
   end;


   For i := 0 to dbgGrid.Columns.Count -1 do
     dbgGrid.Columns[i].Title.Font.Color := clNavy;

   dbgGrid.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj ( dbgGrid, True, flag );

end;

procedure TfVisaoFCFO.sbFiltrarClick(Sender: TObject);
begin
  fMain.cTabFiltro := 'CRMFCFO';
  Application.CreateForm(TfSelecionaFiltro, fSelecionaFiltro );
  fSelecionaFiltro.cCampos     := GetDataField( TQuery( dbgGrid.DataSource.DataSet ), 1 );
  fSelecionaFiltro.cDescCampos := GetDataField( TQuery( dbgGrid.DataSource.DataSet ), 2 );
  fSelecionaFiltro.cTipoCampos := GetDataField( TQuery( dbgGrid.DataSource.DataSet ), 3 );

  fSelecionaFiltro.ShowModal;
  if not fMain.flag_cancela then
  begin
     SqlWhere := fMain.cWhereFiltro;
     sbAtualizarClick(Self);
  end;
end;

procedure TfVisaoFCFO.dbgGridDblClick(Sender: TObject);
begin
  if fMain.A020903.Enabled then
     sbEditarClick(Sender);
end;

end.






