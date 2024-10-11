unit uVisaoTransportadora;
//TAG = 4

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
  Buttons, JvExComCtrls, AdvToolBar, JvExDBGrids, JvDBGrid;

type
  TOpenCustomDBGridEh = class (TCustomDBGridEh);
  TfVisaoTransporte = class(TForm)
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
    dbgGrid1: TDBGridEh;
    SaveDialog1: TSaveDialog;
    PopupMenu1: TPopupMenu;
    ExecutarArquivo1: TMenuItem;
    N1: TMenuItem;
    Aprovao1: TMenuItem;
    OramentoGerarPedido1: TMenuItem;
    EstornarMovimento1: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    Estorno1: TMenuItem;
    OramentoMotivonoaprovao1: TMenuItem;
    N2: TMenuItem;
    Anlise1: TMenuItem;
    SaldoProduto1: TMenuItem;
    Raastreamento1: TMenuItem;
    N3: TMenuItem;
    PreoMdio1: TMenuItem;
    N6: TMenuItem;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    PrintDBGridEh1: TPrintDBGridEh;
    dbgGrid: TJvDBGrid;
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
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure sbAlteraColunaClick(Sender: TObject);
    procedure dbgGridMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure Salvar1Click(Sender: TObject);
    procedure Horizontal1Click(Sender: TObject);
    procedure Vertical1Click(Sender: TObject);
    procedure dbgGridTitleClick(Column: TColumn);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoTransporte: TfVisaoTransporte;
  flag : integer;
  colUltColuna : TColumnEh;
  cOrdem, sqlOrdem : String;

implementation

uses uDM, udmTransportadora, uMain, uConfiguraColuna, uFuncCustom, uCadastroMotorista,
  uCadastroTransportadora;

{$R *.dfm}

procedure TfVisaoTransporte.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  fMain.DeletaMenu( fVisaoTransporte );
  fVisaoTransporte := nil;
  Action := caFree;
end;

procedure TfVisaoTransporte.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  dmTransportadora.qVisao.Close;
  dmTransportadora.qVisao.Params[0].Value := fMain.Empresa;
  dmTransportadora.qVisao.Open;

  Ajustatela( fVisaoTransporte );

  CarregaGridj( dbgGrid );

  CarregaGrid( dbgGrid1 );

//  cOrdem := OrdemGrid( dbgGrid );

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

  cbPesquisa.Text := TQuery(dbgGrid.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;

end;

procedure TfVisaoTransporte.RxSpeedButton2Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).First;
end;

procedure TfVisaoTransporte.RxSpeedButton7Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Prior;
end;

procedure TfVisaoTransporte.RxSpeedButton8Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Next;
end;

procedure TfVisaoTransporte.RxSpeedButton9Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Last;
end;

procedure TfVisaoTransporte.sbNovoClick(Sender: TObject);
begin
  if fCadastroTransportadora = nil then
  begin
    dmTransportadora.qCadastro.Close;
    dmTransportadora.qCadastro.Open;
    dmTransportadora.qCadastro.Append;
    Application.CreateForm( TfCadastroTransportadora, fCadastroTransportadora );
    fMain.AdicionaMenu( fCadastroTransportadora );
    fCadastroTransportadora.Show;
  end
  else
    fCadastroTransportadora.Show;
end;

procedure TfVisaoTransporte.sbExcluirClick(Sender: TObject);
VAR qSelect : TQuery;
begin

  if (Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
  begin
    DM.QAux.Close;
    DM.QAux.SQL.Clear ;
    DM.QAux.SQL.Add( ' DELETE CRMTRANSPORTADORA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND CODTRANSPORTADORA = ' + IntToStr( TQuery( dbgGrid.DataSource.DataSet ).FieldByName( 'CODTRANSPORTADORA' ).AsInteger ) );
    DM.QAux.ExecSQL;
  end;

  sbAtualizarClick( sender );
end;

procedure TfVisaoTransporte.sbEditarClick(Sender: TObject);
begin
  if fCadastroTransportadora = nil then
  begin
    Application.CreateForm( TfCadastroTransportadora, fCadastroTransportadora );
    fMain.AdicionaMenu( fCadastroTransportadora );
    fCadastroTransportadora.Show;
  end
  else
    fCadastroTransportadora.Show;

end;

procedure TfVisaoTransporte.sbAtualizarClick(Sender: TObject);
var campo : string;
    i : integer;
    cOrdem1 : string;
begin

  if pos(' DESC', cOrdem) > 0 then
     cOrdem1 := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     cOrdem1 := cOrdem;

  campo := TQuery( dbgGrid.DataSource.DataSet ).FieldByName('CODTRANSPORTADORA').AsString;

  TQuery( dbgGrid.DataSource.DataSet ).Close;
  TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear;
  TQuery( dbgGrid.DataSource.DataSet ).SQL.Add( ' SELECT * FROM ( ' + dmTransportadora.SqlMotorista + ' ) X ');

  if cOrdem <> '' then
     TQuery( dbgGrid.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbgGrid.DataSource.DataSet ).Params[0].Value := fMain.Empresa;
  TQuery( dbgGrid.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
     Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );
  Caption := Caption + ' - ( '+IntToStr( TQuery( dbgGrid.DataSource.DataSet ).RecordCount )+' )';

  if campo <> '' then
     TQuery( dbgGrid.DataSource.DataSet ).Locate('CODTRANSPORTADORA', campo, [loCaseInsensitive, loPartialKey] );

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

procedure TfVisaoTransporte.sbFiltarClick(Sender: TObject);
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

procedure TfVisaoTransporte.dbgGridColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbgGrid, true, FLAG );
end;

procedure TfVisaoTransporte.dbgGridDblClick(Sender: TObject);
begin
  if fMain.A020503.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoTransporte.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  //if Key = VK_F1 then
     //Application.HelpJump(HelpCaminhoes);

  if fMain.A020504.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
        sbExcluirClick( Sender );
  end;

  if fMain.A020504.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
        abort;
  end;

  if fMain.A020503.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A020501.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoTransporte.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoTransporte.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbgGrid;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoTransporte.dbgGridMouseMove(Sender: TObject;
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

procedure TfVisaoTransporte.Salvar1Click(Sender: TObject);
begin
  If Save.Execute then
  begin
    If Save.FilterIndex = 1 then
    begin
      Save.FileName := Save.FileName + '.txt';
      SaveDBGridEhToExportFile(TDBGridEhExportAsText,dbgGrid1,Save.FileName,true);
    end
    Else If Save.FilterIndex = 2 then
    begin
      Save.FileName := Save.FileName + '.csv';
      SaveDBGridEhToExportFile(TDBGridEhExportAsCSV,dbgGrid1,Save.FileName,true);
    end
    Else If Save.FilterIndex = 3 then
    begin
      Save.FileName := Save.FileName + '.xls';
      SaveDBGridEhToExportFile(TDBGridEhExportAsXLS,dbgGrid1,Save.FileName,true);
    end
    Else If Save.FilterIndex = 4 then
    begin
      Save.FileName := Save.FileName + '.rtf';
      SaveDBGridEhToExportFile(TDBGridEhExportAsRTF,dbgGrid1,Save.FileName,true);
    end
    Else If Save.FilterIndex = 5 then
    begin
      Save.FileName := Save.FileName + '.htm';
      SaveDBGridEhToExportFile(TDBGridEhExportAsHTML,dbgGrid1,Save.FileName,true);
    end;

    Save.FileName := 'Arquivo';
  end;
end;

procedure TfVisaoTransporte.Horizontal1Click(Sender: TObject);
begin
  Imprimir(0, dbgGrid1, print);
end;

procedure TfVisaoTransporte.Vertical1Click(Sender: TObject);
begin
   Imprimir(1, dbgGrid1, print);
end;

procedure TfVisaoTransporte.dbgGridTitleClick(Column: TColumn);
var I,IdColuna : integer;
begin
   //guardo o Index da Coluna para alterar a fonte do título da mesma
   IdColuna := Column.Index;
   cbPesquisa.Text := Column.Title.Caption;

   //heranca
//   colUltColuna := Column;
   cOrdem := Column.FieldName;

   TQuery( dbgGrid.DataSource.DataSet ).Close;
   TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear;

   if flag = 1 then
   begin
      sqlOrdem := ' SELECT * FROM ( ' + dmTransportadora.SqlMotorista + ' ) X  ORDER BY ' + Column.FieldName;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      sqlOrdem := ' SELECT * FROM ( ' + dmTransportadora.SqlMotorista + ' ) X  ORDER BY ' + Column.FieldName + ' DESC';
      flag := 1;
   end;

    TQuery( dbgGrid.DataSource.DataSet ).SQL.Add (sqlOrdem);
    TQuery( dbgGrid.DataSource.DataSet ).Params[0].Value := fmain.Empresa;
    TQuery( dbgGrid.DataSource.DataSet ).Open;


   For i := 0 to dbgGrid.Columns.Count -1 do
     dbgGrid.Columns[i].Title.Font.Color := clNavy;

   dbgGrid.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj ( dbgGrid, True, flag );
end;

end.






