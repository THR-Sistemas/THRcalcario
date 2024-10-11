unit untResumoVendas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, ImgList, Grids, DBGrids, DB, DBTables,
  RXCtrls, StdCtrls, Mask, RXDBCtrl, ppCtrls, ppVar, ppPrnabl, ppClass,
  ppBands, ppCache, ppDB, ppDBPipe, ppComm, ppRelatv, ppProd, ppReport,
  ppTxPipe, DBGridEh, ExtCtrls, JvExControls, JvComponent, JvSpeedButton,
  GridsEh, AdvToolBar, JvExDBGrids, JvDBGrid, JvExMask, JvToolEdit,
  AdvGlowButton, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinsDefaultPainters,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxEdit, cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, DBCtrls, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinValentine, dxSkinXmas2008Blue, Math;

type
  TOpenCustomDBGrid = class (TCustomDBGrid);
  TfResumoVendas = class(TForm)
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    dbgResumo: TDBGridEh;
    AdvToolBar2: TAdvToolBar;
    sbInicio: TDBAdvGlowButton;
    sbAnterior: TDBAdvGlowButton;
    sbProximo: TDBAdvGlowButton;
    sbUltimo: TDBAdvGlowButton;
    AdvToolBarSeparator1: TAdvToolBarSeparator;
    cbPesquisa: TComboBox;
    AdvToolBarSeparator2: TAdvToolBarSeparator;
    edPesquisa: TEdit;
    sbPesquisar: TAdvGlowButton;
    sbEditar: TAdvToolBarMenuButton;
    sbAtualizar: TAdvToolBarButton;
    sbAlteraColuna: TAdvToolBarButton;
    edDataFim: TJvDateEdit;
    edDataINi: TJvDateEdit;
    AdvToolBarSeparator3: TAdvToolBarSeparator;
    lbDataInicial: TLabel;
    lbDataFinal: TLabel;
    AdvToolBarSeparator4: TAdvToolBarSeparator;
    sbFiltar: TAdvToolBarButton;
    pnlRastrear: TJvCaptionPanel;
    Panel2: TAdvDockPanel;
    AdvToolBar4: TAdvToolBar;
    btSair: TAdvGlowButton;
    AdvDockPanel2: TAdvDockPanel;
    AdvToolBar3: TAdvToolBar;
    AdvGlowButton1: TAdvGlowButton;
    AdvGlowButton2: TAdvGlowButton;
    AdvToolBarSeparator5: TAdvToolBarSeparator;
    sbFiltrar: TAdvToolBarButton;
    Label1: TLabel;
    Label2: TLabel;
    DBText1: TDBText;
    cxGrid3: TDBGridEh;
    cxGrid2: TDBGridEh;
    cxGrid1: TDBGridEh;
    procedure sbAtualizarClick(Sender: TObject);
    procedure sbPesquisarClick(Sender: TObject);
    procedure sbFiltarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sbAlteraColunaClick(Sender: TObject);
    procedure dbgResumoTitleClick(Column: TColumnEh);
    procedure dbgResumoMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure dbgResumoColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure sbEditarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure sbFiltrarClick(Sender: TObject);
    procedure sbPesquisa;
    procedure dbgResumoDblClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure InsereMovimento( idmov: integer ; vlTotalItem : Real ; nseqP:Integer);
    procedure FormCreate(Sender: TObject);
    procedure AdvGlowButton2Click(Sender: TObject);
    procedure AtualizaTela;
    procedure pnlRastrearButtonClick(Sender: TObject;
      Button: TJvCapBtnStyle);
  private
    cOrdem, campo, sqlWhere, sqlPrincipal : String;
    colUltColuna : TColumnEh;
    Flag : integer;
    procedure AgrupaMovimentos( ids : string );
    procedure informacoesForm;
//    procedure faturar( valorNota: Double );
    { Private declarations }
  public
    { Public declaorations }
  end;

var
  fResumoVendas: TfResumoVendas;

implementation

uses uMain, uDMResumoVendas, uDM, uFuncCustom, uConfiguraColuna,
  uSelecionaFiltro;

{$R *.dfm}

procedure TfResumoVendas.sbAtualizarClick(Sender: TObject);
var I: integer;
    cOrdem1: String;
begin

  campo :=  dmResumoVendas.qVisaoResumoCODCFO.AsString;

  dmResumoVendas.qVisaoResumo.Close;
  dmResumoVendas.qVisaoResumo.ParamByName( 'P_CODCOLIGADA' ).AsInteger := fMain.Empresa;
  dmResumoVendas.qVisaoResumo.ParamByName( 'P_DATAEMISSAOINI' ).AsDateTime := edDataINi.Date;
  dmResumoVendas.qVisaoResumo.ParamByName( 'P_DATAEMISSAOFIM' ).AsDateTime := edDataFim.Date;

  if sqlWhere <> '' then
     dmResumoVendas.qVisaoResumo.SQL[21] := ' WHERE ( ' + sqlWhere + ' ) '
  else
     dmResumoVendas.qVisaoResumo.SQL[21] := ' ';

  if cOrdem <> '' then
     dmResumoVendas.qVisaoResumo.SQL[30] := ' ORDER BY ' + cOrdem;

  sbPesquisa;

  dmResumoVendas.qVisaoResumo.Open;


  if dmResumoVendas.qVisaoResumo.IsEmpty then
  begin
    if Pos( ' - ( ', Caption ) > 0 then
       Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );
    Caption := Caption + ' - ( 0 )';
  end
  else
  begin
    if Pos( ' - ( ', Caption ) > 0 then
       Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );
    Caption := Caption + ' - ( '+IntToStr( TQuery( dbgResumo.DataSource.DataSet ).RecordCount ) + ' ) ';//DBSumList1.SumCollection[0].SumValue )+' )';
  end;

  for i := 0 to dbgResumo.Columns.Count - 1 do
  begin
    if dbgResumo.Columns[i].FieldName = cOrdem1 then
     begin
        dbgResumo.Columns[i].Title.Font.Color := clRed;
        cbPesquisa.Text := dbgResumo.Fields[i].DisplayName;
     end
     else
       dbgResumo.Columns[i].Title.Font.Color := clNavy;
  end;
end;

procedure TfResumoVendas.sbPesquisarClick(Sender: TObject);
begin
  sbPesquisa;
  sbAtualizarClick( Sender );

  informacoesForm;
end;

procedure TfResumoVendas.sbPesquisa;
VAR I : integer;
begin
  If (cbPesquisa.Text <> '') and
     (edPesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmResumoVendas.qVisaoResumo.FieldCount -1 do
      begin
        If dmResumoVendas.qVisaoResumo.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          if sqlWhere = '' then
          begin
            //testa qual é o tipo exigido pelo campo selecionado
            If (dmResumoVendas.qVisaoResumo.Fields[I].DataType = ftinteger)  or
               (dmResumoVendas.qVisaoResumo.Fields[I].DataType = ftsmallint) or
               (dmResumoVendas.qVisaoResumo.Fields[I].DataType = ftfloat) then
            begin
              //testa se o mesmo é inteiro conforme exigido para
              //não ter problema de erro no tipo do dado informado
              If IsInteger(edPesquisa.Text) then
                 dmResumoVendas.qVisaoResumo.SQL[22] := ' WHERE ( ' + dmResumoVendas.qVisaoResumo.Fields[I].FieldName + ' = ' + edPesquisa.Text + ' ) '
              else
                 dmResumoVendas.qVisaoResumo.SQL[22] := ' WHERE ( ' + dmResumoVendas.qVisaoResumo.Fields[I].FieldName + ' = ' + edPesquisa.Text + ' ) ' ;
            end
            Else if (dmResumoVendas.qVisaoResumo.Fields[I].DataType = ftString) then
              dmResumoVendas.qVisaoResumo.SQL[22] := ' WHERE ( ' + dmResumoVendas.qVisaoResumo.Fields[I].FieldName + ' like ' + QuotedStr( '%' + edPesquisa.Text + '%' ) + ' ) '
            else
              dmResumoVendas.qVisaoResumo.SQL[22] := ' WHERE ( ' + dmResumoVendas.qVisaoResumo.Fields[I].FieldName + ' = ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , StrToDate( edPesquisa.Text ) ) ) + ' ) ';
          end
          else
          begin
            //testa qual é o tipo exigido pelo campo selecionado
            If (dmResumoVendas.qVisaoResumo.Fields[I].DataType = ftinteger)  or
               (dmResumoVendas.qVisaoResumo.Fields[I].DataType = ftsmallint) or
               (dmResumoVendas.qVisaoResumo.Fields[I].DataType = ftfloat) then
            begin
              //testa se o mesmo é inteiro conforme exigido para
              //não ter problema de erro no tipo do dado informado
              If IsInteger(edPesquisa.Text) then
                 dmResumoVendas.qVisaoResumo.SQL[22] := ' AND ( ' + dmResumoVendas.qVisaoResumo.Fields[I].FieldName + ' = ' + edPesquisa.Text + ' ) '
              else
                 dmResumoVendas.qVisaoResumo.SQL[22] := ' AND ( ' + dmResumoVendas.qVisaoResumo.Fields[I].FieldName + ' = ' + edPesquisa.Text + ' ) ' ;
            end
            Else if (dmResumoVendas.qVisaoResumo.Fields[I].DataType = ftString) then
              dmResumoVendas.qVisaoResumo.SQL[22] := ' AND ( ' + dmResumoVendas.qVisaoResumo.Fields[I].FieldName + ' like ' + QuotedStr( '%' + edPesquisa.Text + '%' ) + ' ) '
            else
              dmResumoVendas.qVisaoResumo.SQL[22] := ' AND ( ' + dmResumoVendas.qVisaoResumo.Fields[I].FieldName + ' = ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , StrToDate( edPesquisa.Text ) ) ) + ' ) ';
          end;
        end;
      END;
  end
  else
    dmResumoVendas.qVisaoResumo.SQL[22] := ' ' ;

end;


procedure TfResumoVendas.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (edPesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmResumoVendas.qVisaoResumo.FieldCount -1 do
      begin
        If dmResumoVendas.qVisaoResumo.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmResumoVendas.qVisaoResumo.Fields[I].DataType = ftinteger)  or
             (dmResumoVendas.qVisaoResumo.Fields[I].DataType = ftsmallint) or
             (dmResumoVendas.qVisaoResumo.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(edPesquisa.Text) then
               dmResumoVendas.qVisaoResumo.Locate(dmResumoVendas.qVisaoResumo.Fields[I].FieldName,edPesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmResumoVendas.qVisaoResumo.Locate(dmResumoVendas.qVisaoResumo.Fields[I].FieldName,edPesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfResumoVendas.FormShow(Sender: TObject);
var I: integer;
begin
  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  CarregaGrid( dbgResumo );

  cOrdem := OrdemGrid( dbgResumo );

  Ajustatela(Self);

  cbPesquisa.Clear;

  dm.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMDEFAULTUSUARIO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND CODUSUARIO = ' + QuotedStr( fMain.Usuario ) );
  DM.QAux.SQL.Add( ' AND TAGGRID = ' + IntToStr( dbgResumo.Tag ) );
  DM.QAux.Open;

  IF DM.QAux.IsEmpty THEN
  BEGIN
    edDataFim.Date := Now;
    edDataINi.Date := Now - 15;
  END
  ELSE
  BEGIN
    edDataINi.Date := DM.QAux.FIELDBYNAME( 'DATAINICIAL' ).AsDateTime;
    edDataFim.Date := DM.QAux.FIELDBYNAME( 'DATAFINAL' ).AsDateTime;
  END;

  For I:= 0 to dmResumoVendas.qVisaoResumo.FieldCount -1 do
  begin
    if dmResumoVendas.qVisaoResumo.Fields[i].Tag = 1 then
      cbPesquisa.AddItem( dmResumoVendas.qVisaoResumo.Fields[i].DisplayName, Self );
  end;

  edPesquisa.SetFocus;



  if DM.qParTotal.FieldByName('USARFILTROANTES').AsInteger = 1 then
     sbFiltrarClick( self )
  else
     sbAtualizarClick( sender );

end;

procedure TfResumoVendas.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fResumoVendas );
  fResumoVendas := nil;
  Action := caFree;
end;

procedure TfResumoVendas.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtual := dbgResumo;
  fConfiguraColuna.ShowModal;
end;

procedure TfResumoVendas.dbgResumoTitleClick(Column: TColumnEh);
var i, idColuna: integer;
    cOrdem1: String;
begin
  //guardo o Index da Coluna para alterar a fonte do título da mesma
   IdColuna := Column.Index;
   cbPesquisa.Text := Column.Title.Caption;

   //heranca
   colUltColuna := Column;
   cOrdem1 := Column.FieldName;

   if Flag = 0 then
   begin
     cOrdem := cOrdem1;
     Flag := 1;
   end
   else
   begin
     cOrdem := cOrdem1 + ' DESC';
     Flag := 0;
   end;

   SalvaGrid( dbgResumo, true, flag );

   for i := 0 to dbgResumo.FieldCount - 1 do
       dbgResumo.Columns[i].Title.Font.Color := clNavy;

   dbgResumo.Columns[idColuna].Title.Font.Color := clRed;

   sbAtualizarClick(Self);
end;

procedure TfResumoVendas.dbgResumoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  try
  if TQuery(dbgResumo.DataSource.DataSet).IsEmpty then
     exit;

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
    if ( (DataLink.Fields[dbgResumo.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbgResumo.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgResumo.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgResumo.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgResumo.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgResumo.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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
  except
  end;
end;

procedure TfResumoVendas.dbgResumoColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGrid( dbgResumo, true, flag );
end;

procedure TfResumoVendas.sbEditarClick(Sender: TObject);
VAR VLRTOTAL : DOUBLE;
begin
  VLRTOTAL := StrToFloat( InputBox( 'Informe o Valor a Faturar:', 'CRMi' , '0,00'  ) )  ;

  

  pnlRastrear.Visible := true;

end;

procedure TfResumoVendas.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if Key = VK_F1 then
     //Application.HelpJump(HelpCaminhoes);

  if fMain.A050601.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;
end;

procedure TfResumoVendas.FormKeyPress(Sender: TObject; var Key: Char);
begin
  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if (Key = #13) and (DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) then
  begin
    IF edPesquisa.Focused then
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

procedure TfResumoVendas.sbFiltrarClick(Sender: TObject);
begin
  fMain.cTabFiltro := 'CRMRESUMO';
  Application.CreateForm(TfSelecionaFiltro, fSelecionaFiltro );
  fSelecionaFiltro.cCampos     := GetDataField( TQuery( dbgResumo.DataSource.DataSet ), 1 );
  fSelecionaFiltro.cDescCampos := GetDataField( TQuery( dbgResumo.DataSource.DataSet ), 2 );
  fSelecionaFiltro.cTipoCampos := GetDataField( TQuery( dbgResumo.DataSource.DataSet ), 3 );

  fSelecionaFiltro.ShowModal;
  if not fMain.flag_cancela then
  begin
     SqlWhere := fMain.cWhereFiltro;
     sbAtualizarClick(Self);
  end;
end;

procedure TfResumoVendas.dbgResumoDblClick(Sender: TObject);
begin
  if fMain.A050601.Enabled then
     sbEditarClick(Sender);
end;

procedure TfResumoVendas.btSairClick(Sender: TObject);
begin
  pnlRastrear.Visible := false;
  sbAtualizarClick(Sender);
end;

procedure TfResumoVendas.AdvGlowButton1Click(Sender: TObject);
var Quantidade, VALORUNITARIO: real;
    qConsulta, qSelItem: TQuery;
    nummov, SQLPRINCIPAL, CODTMVPRINCIPAL, SERIEPRINCIPAL, cId: STRING;
    codcolcfo, cont: integer;
begin
  VALORUNITARIO := 0;

  SQLPRINCIPAL := ' SELECT * FROM TTMVSERIE A, TTMV B ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' WHERE A.CODTMV = B.CODTMV ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' AND A.CODCOLIGADA = B.CODCOLIGADA ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' AND A.PRINCIPAL = 1 ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' AND A.CODTMV = ( SELECT CRMPARAMETROS.CODTMVMAE FROM CRMPARAMETROS ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' ) ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa );

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( SQLPRINCIPAL );
  DM.QAux.Open;

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Principal não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  CODTMVPRINCIPAL := DM.QAux.FieldByName( 'CODTMV' ).AsString;
  SERIEPRINCIPAL  := DM.QAux.FieldByName( 'SERIE' ).AsString;

  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT * FROM TITMMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( dmResumoVendas.qryEsquerdaIDMOV.AsInteger ) );
  qConsulta.Open;

  nummov := FormatFloat(RetornaMascaraMovimento(CODTMVPRINCIPAL), ValorAutomatico(EspacosDir( SERIEPRINCIPAL, 3) + '00000' + dmResumoVendas.qryEsquerdaCODFILIAL.AsString , 'T'));
//  nummov := ZerosEsq(IntToStr(ValorAutomatico(EspacosDir( SERIEPRINCIPAL, 3) + '00000' + dmResumoVendas.qryEsquerdaCODFILIAL.AsString , 'T')),6);
//  nummov := ZerosEsq(IntToStr(ValorAutomatico(EspacosDir( SERIEPRINCIPAL, 3) + RetornaMascaraMovimento(CODTMVPRINCIPAL) + dmResumoVendas.qryEsquerdaCODFILIAL.AsString , 'T')),6);

  if ( cxGrid3.SelectedRows.Count > 1 ) then
  begin
    if ( Application.MessageBox( 'Aviso: Você selecionou mais de um movimento para emitir nota. '+#13+
                                 'Esse movimento será agrupado para emissão. Deseja Continuar?','CRMi', MB_YESNO or MB_ICONQUESTION ) = mrYes ) then
    begin
      for cont := 0 to cxGrid3.SelectedRows.Count - 1 do
      begin
        dmResumoVendas.qryEsquerda.GotoBookmark( pointer( cxGrid3.SelectedRows.items[cont] ) );

        if cId <> '' then cId := cId + ',';

        cId := cId + dmResumoVendas.qryEsquerdaIDMOV.AsString;

      end;
      AgrupaMovimentos( cId );
    end;
  end
  else
  if ( Application.MessageBox( 'Aviso: Deseja Passar o Movimento todo para Emissão de Nota?','CRMi', MB_YESNO or MB_ICONQUESTION ) = mrYes ) then
  BEGIN
    Quantidade := qConsulta.FieldByName( 'QUANTIDADE' ).AsFloat;
    qSelItem := TQuery.Create(nil);
    qSelItem.DatabaseName := DM.CRM.DatabaseName;

    qSelItem.Close;
    qSelItem.SQL.Clear;
    qSelItem.SQL.Add( ' SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
    qSelItem.SQL.Add( ' AND IDMOV IN ( SELECT IDMOVORIGEM FROM CRMRELAC WHERE CODCOLORIGEM = ' + IntToStr(fMain.Empresa) );
    qSelItem.SQL.Add( ' AND IDMOVDESTINO = ' + IntToStr(dmResumoVendas.qryEsquerdaIDMOV.AsInteger) );
    qSelItem.SQL.Add( ' ) ' );
    qSelItem.Open;

    codcolcfo := qSelItem.FieldByName('CODCOLCFO').AsInteger;

    qSelItem.Close;
    qSelItem.SQL.Clear;
    qSelItem.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
    qSelItem.SQL.Add( ' AND IDMOV IN ( SELECT IDMOVORIGEM FROM CRMRELAC WHERE CODCOLORIGEM = ' + IntToStr(fMain.Empresa) );
    qSelItem.SQL.Add( ' AND IDMOVDESTINO = ' + IntToStr(dmResumoVendas.qryEsquerdaIDMOV.AsInteger) );
    qSelItem.SQL.Add( ' ) ' );
    qSelItem.Open;

    DM.QAux1.Close;
    DM.QAux1.SQL.Clear;
    DM.QAux1.SQL.Add( ' SELECT B.CODINDICE, ISNULL( B.COEFICIENTE, 0 ) COEFICIENTE, CAST( B.UNITARIO AS VARCHAR ) UNITARIO FROM CRMINDEX A, CRMITMINDEX B  ' );
    DM.QAux1.SQL.Add( ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' );
    DM.QAux1.SQL.Add( ' AND A.IDINDEX = B.IDINDEX ' );
    DM.QAux1.SQL.Add( ' and B.IDPRD2 + ''-'' + cast( B.UNITARIO as varchar ) = ' + QuotedStr( qSelItem.FieldByName('IDPRD2').AsString ) );
    DM.QAux1.SQL.Add( ' AND B.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux1.SQL.Add( ' AND A.CODCFO = ' + QuotedStr( dmResumoVendas.qryEsquerdaCODCFO.AsString ) );
    DM.QAux1.SQL.Add( ' AND A.CODCOLCFO = ' + IntToStr( codcolcfo ) );
    DM.QAux1.Open;

    IF DM.QAux1.FieldByName('COEFICIENTE').AsFloat > 0 THEN
       VALORUNITARIO := DM.QAux1.FieldByName('COEFICIENTE').AsFloat
    ELSE
       VALORUNITARIO := qSelItem.FieldByName('VROP1').AsFloat;

    IF ( DM.QAux1.IsEmpty ) THEN
    begin
      if ( Application.MessageBox( 'Aviso: Não existe Indice cadastrado para esse item. Será levado o valor Cheio. Confirma?', 'CRMi', MB_YESNO or MB_ICONQUESTION ) = mrNo ) then
          Exit;
    end;

    if not( DM.QAux1.IsEmpty ) THEN
    begin
      qConsulta.SQL.Clear;
      qConsulta.SQL.Add( ' UPDATE TITMMOV SET PRECOUNITARIO = ' + Decimal( qSelItem.FieldByName('VROP1').AsFloat ) );
      qConsulta.SQL.Add( ' , QUANTIDADE = VALORTOTALITEM / ' + Decimal( qSelItem.FieldByName('VROP1').AsFloat ) );
      qConsulta.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      qConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( dmResumoVendas.qryEsquerdaIDMOV.AsInteger ) );
      qConsulta.ExecSQL;
    end;

    qConsulta.SQL.Clear;
    qConsulta.SQL.Add( ' UPDATE TMOV SET CODTMV = ' + QuotedStr( DM.qParTotal.FIELDBYNAME( 'CODTMVMAE' ).AsString ) );
    qConsulta.SQL.Add( ' , NUMEROMOV = ' + QuotedStr( nummov ) );
    qConsulta.SQL.Add( ' , SERIE = ' + QuotedStr( SERIEPRINCIPAL ) );
    qConsulta.SQL.Add( ' , CODTDO = 55 ' );
    qConsulta.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( dmResumoVendas.qryEsquerdaIDMOV.AsInteger ) );
    qConsulta.ExecSQL;

    geraTRbNucleus( dmResumoVendas.qryEsquerdaIDMOV.AsInteger );
    geraFinanceiro( dmResumoVendas.qryEsquerdaIDMOV.AsInteger, DM.qParTotal.FIELDBYNAME( 'CODTMVMAE' ).AsString  );

    qSelItem.Close;
    qSelItem.Free;

  END
  else
  BEGIN
    Quantidade := StrToFloat( InputBox('CRMi', 'Informe o valor a ser enviada:', FloatToStr( qConsulta.FieldByName( 'VALORTOTALITEM' ).AsFloat )  )  );

    IF Quantidade >  qConsulta.FieldByName( 'VALORTOTALITEM' ).AsFloat THEN
    BEGIN
      Application.MessageBox( 'Aviso: Valor Informado excede ao total do Item! Favor Corrigir.', 'CRMi', MB_OK or MB_ICONHAND );
      Exit;
    END;

    InsereMovimento( dmResumoVendas.qryEsquerdaIDMOV.AsInteger, Quantidade, dmResumoVendas.qryBaixoNSEQITMMOV.AsInteger );
  END;

  qConsulta.Close;
  qConsulta.Free;

  AtualizaTela;
end;

procedure TfResumoVendas.InsereMovimento( idmov: integer;  vlTotalItem :Real; nseqP:Integer );
var qUpdate, qSelItem, qSelItem1, qSelTTMV, qSelMov, qrySelTRB: TQuery;
    contador, idprd, nIdmov, nSeq, CODCOLCFO : integer;
    nummov, CODTMVPRINCIPAL, CODTMVCLASSE, SERIECLASSE, SERIEPRINCIPAL, SERIECONSIDERADA, placa, especie, sqlPlaca, ESTADO, CODCFO : string;
    valorUn, quantidade, valorcl, valorttrb, PESO, pesobruto, pesoliquido, QuantidadeTotal: Real;
    VALORTOTAL : BOOLEAN;

begin

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Principal não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  sqlPlaca := ' SELECT DISTINCT REPLACE( B.PLACA, ''-'', '''' ) PLACA, B.CODETD ';
  sqlPlaca := sqlPlaca + ' FROM CRMPESAGEM A, CRMVEICULO B, CRMITMMOVIMENTO C ';
  sqlPlaca := sqlPlaca + ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ';
  sqlPlaca := sqlPlaca + ' AND A.IDVEICULO = B.IDVEICULO ';
  sqlPlaca := sqlPlaca + ' AND A.IDPESAGEM = C.IDPESAGEM ';
  sqlPlaca := sqlPlaca + ' AND A.CODCOLIGADA = C.CODCOLIGADA ' ;
  sqlPlaca := sqlPlaca + ' AND C.IDMOV = ' + IntToStr( idmov ) ;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( sqlPlaca );
  DM.QAux.Open;

  Placa := DM.QAux.FieldByName( 'PLACA' ).AsString;

  ESTADO := DM.QAux.FieldByName( 'CODETD' ).AsString;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( sqlPrincipal );
  DM.QAux.Open;

  CODTMVPRINCIPAL := DM.QAux.FieldByName( 'CODTMV' ).AsString;
  SERIEPRINCIPAL  := DM.QAux.FieldByName( 'SERIE' ).AsString;

  qUpdate := TQuery.Create( nil );
  qUpdate.DataBaseName := DM.CRM.DatabaseName;

  qSelItem := TQuery.Create( nil );
  qSelItem.DatabaseName := DM.CRM.DatabaseName;

  qSelItem1 := TQuery.Create( nil );
  qSelItem1.DatabaseName := DM.CRM.DatabaseName;

  qSelTTMV := TQuery.Create( nil );
  qSelTTMV.DatabaseName := DM.CRM.DatabaseName;

  qrySelTRB := TQuery.Create( nil );
  qrySelTRB.DatabaseName := DM.CRM.DatabaseName;

  qSelMov := TQuery.Create( nil );
  qSelMov.DatabaseName := DM.CRM.DatabaseName;

  contador := 0;

  qSelItem1.Close;
  qSelItem1.SQL.Clear;
  qSelItem1.SQL.Add( ' SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  qSelItem1.SQL.Add( ' AND IDMOV IN ( SELECT IDMOVORIGEM FROM CRMRELAC WHERE CODCOLORIGEM = ' + IntToStr(fMain.Empresa) );
  qSelItem1.SQL.Add( ' AND IDMOVDESTINO = ' + IntToStr(idmov) );
  qSelItem1.SQL.Add( ' ) ' );
  qSelItem1.Open;

  CODCOLCFO := qSelItem1.FieldByName('CODCOLCFO').AsInteger;
  CODCFO := qSelItem1.FieldByName('CODCFO').AsString;

  qSelItem1.Close;
  qSelItem1.SQL.Clear;
  qSelItem1.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  qSelItem1.SQL.Add( ' AND IDMOV IN ( SELECT IDMOVORIGEM FROM CRMRELAC WHERE CODCOLORIGEM = ' + IntToStr(fMain.Empresa) );
  qSelItem1.SQL.Add( ' AND IDMOVDESTINO = ' + IntToStr(idmov) );
  qSelItem1.SQL.Add( ' ) ' );
  qSelItem1.Open;

  valorUn := qSelItem1.FieldByName( 'VROP1' ).AsFloat;

  DM.QAux1.Close;
  DM.QAux1.SQL.Clear;
  DM.QAux1.SQL.Add( ' SELECT B.CODINDICE, ISNULL( B.COEFICIENTE, 0 ) COEFICIENTE, CAST( B.UNITARIO AS VARCHAR ) UNITARIO FROM CRMINDEX A, CRMITMINDEX B  ' );
  DM.QAux1.SQL.Add( ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' );
  DM.QAux1.SQL.Add( ' AND A.IDINDEX = B.IDINDEX ' );
  DM.QAux1.SQL.Add( ' and B.IDPRD2 + ''-'' + cast( B.UNITARIO as varchar ) = ' + QuotedStr( qSelItem1.FieldByName('IDPRD2').AsString ) );
  DM.QAux1.SQL.Add( ' AND B.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux1.SQL.Add( ' AND A.CODCFO = ' + QuotedStr( CODCFO ) );
  DM.QAux1.SQL.Add( ' AND A.CODCOLCFO = ' + IntToStr( CODCOLCFO ) );
  DM.QAux1.Open;

  IF ( DM.qAux1.IsEmpty ) THEN
  begin
      if ( Application.MessageBox( 'Aviso: Não existe índice cadastrado para esse item. Será levado o valor Cheio. Confirma?', 'CRMi', MB_YESNO or MB_ICONQUESTION ) = mrNo ) then
          Exit;
  end;

  qSelMov.Close;
  qSelMov.SQL.Clear;
  qSelMov.SQL.Add( ' SELECT * FROM TMOV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  qSelMov.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
  qSelMov.Open;

  qSelItem.Close;
  qSelItem.SQL.Clear;
  qSelItem.SQL.Add( ' SELECT * FROM TITMMOV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
  qSelItem.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( nseqP ) );
  qSelItem.Open;

  SERIECONSIDERADA := SERIEPRINCIPAL;

  qSelTTMV.Close;
  qSelTTMV.SQL.Clear;
  qSelTTMV.SQL.Add( ' SELECT * FROM TTMV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  qSelTTMV.SQL.Add( ' AND CODTMV = ' + QuotedStr( CODTMVPRINCIPAL) );
  qSelTTMV.Open;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM TITMTMV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND CODTMV = ' + QuotedStr( CODTMVPRINCIPAL ) );
  DM.QAux.Open;

  nidmov := valorAutomatico('IDMOV', 'T');

  CorrigeNotaPulada(EspacosDir( SERIEPRINCIPAL, 3) + '00000'+ qSelMov.FieldByName( 'CODFILIAL' ).AsString, 'T', RetornaMascaraMovimento(CODTMVPRINCIPAL), SERIEPRINCIPAL);

  nummov := FormatFloat(RetornaMascaraMovimento(CODTMVPRINCIPAL), ValorAutomatico(EspacosDir( SERIEPRINCIPAL, 3) + '00000'+ qSelMov.FieldByName( 'CODFILIAL' ).AsString, 'T'));
//  nummov := ZerosEsq(IntToStr(ValorAutomatico(EspacosDir( SERIEPRINCIPAL, 3) + '00000'+ qSelMov.FieldByName( 'CODFILIAL' ).AsString, 'T')),6);
//  nummov := ZerosEsq(IntToStr(ValorAutomatico(EspacosDir( SERIEPRINCIPAL, 3) + RetornaMascaraMovimento(CODTMVPRINCIPAL) + qSelMov.FieldByName( 'CODFILIAL' ).AsString, 'T')),6);

  InsertMov('TMOV', 'CODCOLIGADA;IDMOV;CODFILIAL;CODLOC;CODCFO;CODCFONATUREZA;NUMEROMOV;SERIE;CODTMV;TIPO;STATUS;DATAEMISSAO;' +
                    'DATASAIDA;NORDEM;CODCPG;VALORBRUTO;VALORLIQUIDO;VALOROUTROS;CODMOEVALORLIQUIDO;DATAMOVIMENTO;' +
                    'FRETECIFOUFOB;CODTRA;CODCFOAUX;CODUSUARIO;DATAENTREGA;USUARIOCRIACAO;DATACRIACAO;VALORBRUTOINTERNO;' +
                    'CODCOLCFO;INTEGRAAPLICACAO;IDNAT;CODTDO;CODCXA;CODCOLCXA;CODLOTE;PLACA;CODETDPLACA;DATALANCAMENTO;ESPECIE;STATUSEXPORTCONT;HORASAIDA;DATACONTABILIZACAO;COMISSAOREPRES;INDUSOOBJ;ABATIMENTOICMS;VALORDESCCONDICIONAL;VALORDESPCONDICIONAL;VALORMERCADORIAS',
                    VarArrayOf( [ fMain.Empresa, nIdmov,  qSelMov.FieldByName( 'CODFILIAL' ).AsString, qSelMov.FieldByName( 'CODLOC' ).AsString, qSelMov.FieldByName( 'CODCFO' ).AsString,
                                  qSelMov.FieldByName( 'CODCFO' ).AsString, nummov, SERIECONSIDERADA , CODTMVPRINCIPAL , 'A', 'A',
                                  FormatDateTime('YYYY-MM-DD', Now), FormatDateTime('YYYY-MM-DD', Now),
                                  qSelMov.FieldByName( 'NORDEM' ).AsString, qSelMov.FieldByName( 'CODCPG' ).AsString,
                                  StringReplace(StringReplace(FloatToStr(qSelMov.FieldByName( 'VALORBRUTO' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                  StringReplace(StringReplace(FloatToStr(qSelMov.FieldByName( 'VALORLIQUIDO' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                  StringReplace(StringReplace(FloatToStr(qSelMov.FieldByName( 'VALORBRUTO' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                  'R$', FormatDateTime('MM/DD/YYYY', trunc(now)), qSelMov.FieldByName( 'FRETECIFOUFOB' ).AsString, qSelMov.FieldByName( 'CODTRA' ).AsString, 'CXXXXXXXXXX',
                                  fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(qSelMov.FieldByName( 'DATAENTREGA' ).AsDateTime)),
                                  fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)),
                                  StringReplace(StringReplace(FloatToStr(qSelMov.FieldByName( 'VALORBRUTO' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                  qSelMov.FieldByName( 'CODCOLCFO' ).AsInteger, 'T', qSelMov.FieldByName( 'IDNAT' ).AsInteger, '55',
                                  qSelTTMV.FieldByName('CODCXALAN').AsString, qSelTTMV.FieldByName('CODCOLCXA').AsString, DM.QAux.FieldByName('CODLOTESALDUS').AsString, PLACA, ESTADO, FormatDateTime('MM/DD/YYYY', trunc(now)), 'GRANEL', 0,
                                  FormatDateTime('MM/DD/YYYY HH:NN:SS', Now), FormatDateTime('MM/DD/YYYY', Now), 0, 0, 0, 0, 0, 0
                                  ] ));

  InsertMov('TMOVCOMPL', 'CODCOLIGADA;IDMOV;NFENVIADA',
             VarArrayOf( [fMain.Empresa, nIdmov, 0] ), False);

  if (RetornaTipoContribuinteCliente(qSelMov.FieldByName( 'CODCFO' ).AsString, fMain.Empresa) = 0) and
     (Pos('ARGILA', RetornaNomeProduto(qSelItem.FieldByName('IDPRD').AsInteger, fMain.Empresa)) = 0) then
    InsertMov('TMOVFISCAL', 'CODCOLIGADA;IDMOV;OPERACAOCONSUMIDORFINAL;OPERACAOPRESENCIAL;DATAINICIOCREDITO;CONTRIBUINTECREDENCIADO',
               VarArrayOf( [fMain.Empresa, nIdmov, 1, 1, FormatDateTime('MM/DD/YYYY', Now), 0] ), False)
  else
    InsertMov('TMOVFISCAL', 'CODCOLIGADA;IDMOV;OPERACAOCONSUMIDORFINAL;OPERACAOPRESENCIAL;DATAINICIOCREDITO;CONTRIBUINTECREDENCIADO',
               VarArrayOf( [fMain.Empresa, nIdmov, 0, 1, FormatDateTime('MM/DD/YYYY', Now), 0] ), False);

  nseq := 1;

  qSelItem.First;

  contador := contador + 1;

  QuantidadeTotal := 0;

  while not qSelItem.Eof do
  begin
    IF ( DM.QAux1.FieldByName( 'COEFICIENTE' ).AsFloat = 0 ) THEN
    begin
      quantidade := qSelItem.FieldByName('QUANTIDADE').AsInteger;

      valorUn := qSelItem.FieldByName('PRECOUNITARIO').AsFloat;
    END;

    QuantidadeTotal := QuantidadeTotal + quantidade;

    InsertMov('TITMMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;NUMEROSEQUENCIAL;IDPRD;QUANTIDADE;PRECOUNITARIO;DATAEMISSAO;' +
                         'CODUND;QUANTIDADEARECEBER;QUANTIDADEORIGINAL;VALORTOTALITEM;IDNAT;CST;CODFILIAL;CODLOC',
                            VarArrayOf( [ fMain.Empresa, nIdmov, nseq, nseq, qSelItem.FieldByName('IDPRD').AsInteger,
                                          StringReplace(StringReplace(FloatToStr( vlTotalItem / valorUn  ), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          StringReplace(StringReplace(FloatToStr(valorUn), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          FormatDateTime('MM/DD/YYYY', trunc(now)),
                                          qSelItem.FieldByName('CODUND').AsString,
                                          StringReplace(StringReplace(FloatToStr(vlTotalItem / valorUn), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          StringReplace(StringReplace(FloatToStr(vlTotalItem / valorUn), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          StringReplace(StringReplace(FloatToStr(vlTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          qSelItem.FieldByName('IDNAT').AsInteger, '000' , qSelMov.FieldByName( 'CODFILIAL' ).Value, qSelItem.FieldByName('CODLOC').AsString ] ));
    quantidade := vlTotalItem / valorUn;

    { FORMULA = TITMMOVFISCAL.VLRTOTTRIB = ((TITMMOV.QUANTIDADE*TITMMOV.PRECOUNITARIO) * (TPRDFISCAL.ALIQTOTTRIB/100)) }
    if TipoMovimentoCategoriaVendas(fMain.Empresa, CODTMVPRINCIPAL) then
//      InsertMov( 'TITMMOVFISCAL', 'CODCOLIGADA;IDMOV;NSEQITMMOV;VLRTOTTRIB ',
//                 VarArrayOf( [fMain.Empresa, nIdmov, nseq,
//                 (((vlTotalItem / valorUn) * valorUn) * (RetornaAliquotaProduto(fMain.Empresa, qSelItem.FieldByName('IDPRD').AsInteger) / 100))] ));
      InsertMov( 'TITMMOVFISCAL', 'CODCOLIGADA;IDMOV;NSEQITMMOV;VALORIBPTFEDERAL;VALORIBPTESTADUAL;VALORIBPTMUNICIPAL;CHAVEIBPT;VLRTOTTRIB ',
                 VarArrayOf( [fMain.Empresa, idmov, nseq,
                 ((vlTotalItem) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTFEDERAL') / 100)),
                 ((vlTotalItem) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTESTADUAL') / 100)),
                 ((vlTotalItem) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTMUNICIPAL') / 100)),
                 RetornaCampoAliquotaProduto(fMain.Empresa, idprd, 'CHAVEIBPT'),
                 ((vlTotalItem) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTFEDERAL') / 100)) +
                 ((vlTotalItem) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTESTADUAL') / 100)) +
                 ((vlTotalItem) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTMUNICIPAL') / 100))
                 ] ), False);

    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' UPDATE TITMMOV SET PRECOUNITARIO = ROUND ( PRECOUNITARIO, 2)'  );
    qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(nIdmov));
    qUpdate.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr(nseq));
    qUpdate.ExecSQL;

    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' UPDATE TITMMOV SET QUANTIDADE = ( QUANTIDADE - ' + Decimal( quantidade ) );
    qUpdate.SQL.Add( ' ) WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov));
    qUpdate.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr(nseqP));
    qUpdate.ExecSQL;

{    qrySelTRB.Close;
    qrySelTRB.SQL.Clear;
    qrySelTRB.SQL.Add( ' SELECT A.IDPRD, B.CODTRB, A.PRECOUNITARIO * '+ Decimal( quantidade ) +' BASEDECALCULO, B.ALIQUOTA FROM TITMMOV A, TTRBMOV B ' );
    qrySelTRB.SQL.Add( ' WHERE A.CODCOLIGADA = B.CODCOLIGADA AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qrySelTRB.SQL.Add( ' AND A.IDMOV = B.IDMOV AND A.IDMOV = ' + IntToStr(idmov) );
    qrySelTRB.SQL.Add( ' AND A.NSEQITMMOV = B.NSEQITMMOV AND A.NSEQITMMOV = ' + IntToStr(nseqP) );
    qrySelTRB.SQL.Add( ' GROUP BY A.IDPRD, B.CODTRB ' );
    qrySelTRB.Open;

{    WHILE NOT qrySelTRB.Eof DO
    BEGIN

      InsertMov('TTRBMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;CODTRB;BASEDECALCULO;ALIQUOTA;VALOR;BASEDECALCULOCALCULADA;EDITADO',
                             VarArrayOf( [ fMain.Empresa, nIdmov, nseq, qrySelTRB.FieldByName('CODTRB').AsString,
                                           StringReplace(StringReplace(FloatToStr( qrySelTRB.FieldByName('BASEDECALCULO').AsFloat ), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                           StringReplace(StringReplace(FloatToStr( qrySelTRB.FieldByName('ALIQUOTA').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                           StringReplace(StringReplace(FloatToStr( qrySelTRB.FieldByName('BASEDECALCULO').AsFloat * (qrySelTRB.FieldByName('ALIQUOTA').AsFloat / 100) ), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                           StringReplace(StringReplace(FloatToStr( qrySelTRB.FieldByName('BASEDECALCULO').AsFloat ), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                           0 ] ));
      qrySelTRB.Next;
    END;  }

    nseq := nseq + 1;
    qSelItem.Next;
  end;

  geraTRbNucleus(  nIdmov );

//  InsertMov( 'CRMRELAC' , 'CODCOLORIGEM;IDMOVORIGEM;CODCOLDESTINO;IDMOVDESTINO',  VarArrayOf( [ fMain.Empresa, idmov, fMain.Empresa, nIdmov ] ) );

  qSelItem.close;
  qSelItem.SQL.Clear;
  qSelItem.SQL.Add( ' SELECT SUM(VALORTOTALITEM) TOT FROM TITMMOV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(Nidmov) );
  qSelItem.Open;

  vlTotalItem := qSelItem.FieldByName('TOT').AsFloat;

  qSelItem.close;
  qSelItem.SQL.Clear;
  qSelItem.SQL.Add( ' SELECT SUM(VALOR) TOT FROM TTRBMOV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(Nidmov) );
  qSelItem.Open;

  valorttrb := qSelItem.FieldByName('TOT').AsFloat;

  qSelItem.close;
  qSelItem.SQL.Clear;
  qSelItem.SQL.Add( ' SELECT SUM(QUANTIDADE) TOT FROM TITMMOV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(nIdmov) );
  qSelItem.Open;

  pesoliquido := qSelItem.FieldByName('TOT').AsFloat;

  qSelItem.close;
  qSelItem.SQL.Clear;
  qSelItem.SQL.Add( ' SELECT TARA TOT FROM CRMVEICULO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  qSelItem.SQL.Add( ' AND PLACA = ' + QuotedStr(Placa) );
  qSelItem.Open;

  pesobruto := pesoliquido + qSelItem.FieldByName('TOT').AsFloat;

  especie := 'GRANEL';

  qSelItem.close;
  qSelItem.SQL.Clear;
  qSelItem.SQL.Add( ' UPDATE TMOV SET VALORBRUTO = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
  qSelItem.SQL.Add( ' , VALOROUTROS = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
  qSelItem.SQL.Add( ' , VALORLIQUIDO = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem ), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
  qSelItem.SQL.Add( ' , PESOLIQUIDO = ' + Decimal( pesoliquido ) );
  qSelItem.SQL.Add( ' , PESOBRUTO = ' + Decimal( pesobruto ) );
  qSelItem.SQL.Add( ' , ESPECIE = ' + QuotedStr( especie ) );
//  qSelItem.SQL.Add( ' , QUANTIDADE = ' + Decimal( QuantidadeTotal ) );
  qSelItem.SQL.Add( ' , QUANTIDADE = 1 ' );
  qSelItem.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
  qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(Nidmov) );
  qSelItem.ExecSQL;

  qUpdate.Close;
  qUpdate.SQL.Clear;
  qUpdate.SQL.Add( ' UPDATE TMOV SET VALORBRUTO = ROUND ( VALORBRUTO, 2)'  );
  qUpdate.SQL.Add( ' , VALOROUTROS = ROUND ( VALORBRUTO, 2)'  );
  qUpdate.SQL.Add( ' , VALORLIQUIDO = ROUND ( VALORLIQUIDO, 2)'  );
  qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(Nidmov));
  qUpdate.ExecSQL;

  qUpdate.Close;
  qUpdate.SQL.Clear;
  qUpdate.SQL.Add( ' UPDATE TTRBMOV SET BASEDECALCULO = ROUND ( BASEDECALCULO, 2)'  );
  qUpdate.SQL.Add( ' , VALOR = ROUND ( VALOR, 2)'  );
  qUpdate.SQL.Add( ' , BASEDECALCULOCALCULADA = ROUND ( BASEDECALCULOCALCULADA, 2)'  );
  qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(Nidmov) );
  qUpdate.ExecSQL;

  geraFinanceiro( nIdmov, CODTMVPRINCIPAL );  

  qSelItem.Close;
  qSelItem.Free;

  qSelItem1.Close;
  qSelItem1.Free;

  qSelMov.Close;
  qSelMov.Free;

  qSelTTMV.Close;
  qSelTTMV.Free;

  qUpdate.Close;
  qUpdate.Free;

  DM.AlinhaValoresNotaFiscal(nIdMov);
end;

procedure TfResumoVendas.FormCreate(Sender: TObject);
begin
  sqlPrincipal := ' SELECT * FROM TTMVSERIE A, TTMV B ';
  sqlPrincipal := sqlPrincipal + ' WHERE A.CODTMV = B.CODTMV ';
  sqlPrincipal := sqlPrincipal + ' AND A.CODCOLIGADA = B.CODCOLIGADA ';
  sqlPrincipal := sqlPrincipal + ' AND A.PRINCIPAL = 1 ';
  sqlPrincipal := sqlPrincipal + ' AND A.CODTMV = ( SELECT CRMPARAMETROS.CODTMVMAE FROM CRMPARAMETROS ';
  sqlPrincipal := sqlPrincipal + ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' ) ';
  sqlPrincipal := sqlPrincipal + ' AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa );
end;

procedure TfResumoVendas.AdvGlowButton2Click(Sender: TObject);
var Quantidade: real;
    qConsulta: TQuery;
begin
  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT * FROM TMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( dmResumoVendas.qryDireitaIDMOV.AsInteger ) );
  qConsulta.Open;

  if qConsulta.FieldByName( 'STATUS' ).AsString = 'F' THEN
  BEGIN
    Application.MessageBox( 'Aviso: Nota Fiscal eletrônica já emitida!'+#13+' Movimento não pode ser estornado.' , 'CRMi', MB_OK or MB_ICONASTERISK );
    Exit;
  END;

  if ( Application.MessageBox( 'Aviso: Deseja estornar a nota Emitida?','CRMi', MB_YESNO or MB_ICONQUESTION ) = mrYes ) then
  BEGIN
    qConsulta.SQL.Clear;
    qConsulta.SQL.Add( ' UPDATE TMOV SET CODTMV = ' + QuotedStr( DM.qParTotal.FIELDBYNAME( 'CODTMVCLASSE' ).AsString ) + ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( dmResumoVendas.qryDireitaIDMOV.AsInteger ) );
    qConsulta.ExecSQL;
  END;

  qConsulta.Close;
  qConsulta.Free;

  AtualizaTela;
end;

procedure TfResumoVendas.AtualizaTela;
begin
  IF FormAtivo( fResumoVendas ) THEN
  BEGIN
    dmResumoVendas.qryDireita.Close;
    dmResumoVendas.qryDireita.ParamByName( 'P_CODCOLIGADA' ).AsInteger := fMain.Empresa;
    dmResumoVendas.qryDireita.ParamByName( 'P_DATAEMISSAOINI' ).AsDateTime := fResumoVendas.edDataINi.Date;
    dmResumoVendas.qryDireita.ParamByName( 'P_DATAEMISSAOFIM' ).AsDateTime := fResumoVendas.edDataFim.Date;
    dmResumoVendas.qryDireita.ParamByName( 'CODCFO' ).AsString :=     dmResumoVendas.qVisaoResumoCODCFO.AsString;
    dmResumoVendas.qryDireita.Open;

    dmResumoVendas.qryEsquerda.Close;
    dmResumoVendas.qryEsquerda.ParamByName( 'P_CODCOLIGADA' ).AsInteger := fMain.Empresa;
    dmResumoVendas.qryEsquerda.ParamByName( 'P_DATAEMISSAOINI' ).AsDateTime := fResumoVendas.edDataINi.Date;
    dmResumoVendas.qryEsquerda.ParamByName( 'P_DATAEMISSAOFIM' ).AsDateTime := fResumoVendas.edDataFim.Date;
    dmResumoVendas.qryEsquerda.ParamByName( 'CODCFO' ).AsString :=     dmResumoVendas.qVisaoResumoCODCFO.AsString;
    dmResumoVendas.qryEsquerda.Open;
  END;
end;

procedure TfResumoVendas.pnlRastrearButtonClick(Sender: TObject;
  Button: TJvCapBtnStyle);
begin
  pnlRastrear.Visible := FALSE;
end;

procedure TfResumoVendas.AgrupaMovimentos( ids : string);
var qrySelecionados, qryItemSelecionados, qryUpdate, qrySelTTMV, qrySelTRB: TQuery;
    CODTMVPRINCIPAL, SERIEPRINCIPAL, nummov: STRING;
    Contador, nidmov, nseq: INTEGER;
    vlTotalItem, valorttrb, QuantidadeTotal : REAL;
begin

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( sqlPrincipal );
  DM.QAux.Open;

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Principal não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  CODTMVPRINCIPAL := DM.QAux.FieldByName( 'CODTMV' ).AsString;
  SERIEPRINCIPAL  := DM.QAux.FieldByName( 'SERIE' ).AsString;

  qryUpdate := TQuery.Create( nil );
  qryUpdate.DataBaseName := DM.CRM.DatabaseName;

  qryItemSelecionados := TQuery.Create( nil );
  qryItemSelecionados.DatabaseName := DM.CRM.DatabaseName;

  qrySelTTMV := TQuery.Create( nil );
  qrySelTTMV.DatabaseName := DM.CRM.DatabaseName;

  qrySelecionados := TQuery.Create( nil );
  qrySelecionados.DatabaseName := DM.CRM.DatabaseName;

  qrySelTRB := TQuery.Create( nil );
  qrySelTRB.DatabaseName := DM.CRM.DatabaseName;

  contador := 0;

  qrySelecionados.Close;
  qrySelecionados.SQL.Clear;
  qrySelecionados.SQL.Add( ' SELECT CODFILIAL, CODLOC, CODCFO, CODCOLCFO, CODTRA, MAX( NORDEM ) NORDEM, MAX( CODCPG ) CODCPG, ' );
  qrySelecionados.SQL.Add( ' SUM( VALORBRUTO ) VALORBRUTO, SUM( VALORLIQUIDO ) VALORLIQUIDO, SUM( VALOROUTROS ) VALOROUTROS, ' );
  qrySelecionados.SQL.Add( ' MAX( FRETECIFOUFOB ) FRETECIFOUFOB, MAX( DATAENTREGA ) DATAENTREGA, ' );
  qrySelecionados.SQL.Add( ' MAX( IDNAT ) IDNAT FROM TMOV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  qrySelecionados.SQL.Add( ' AND IDMOV IN ( ' + ids + ' ) ' );
  qrySelecionados.SQL.Add( ' GROUP BY CODFILIAL, CODLOC, CODCFO, CODCOLCFO, CODTRA ' );
  qrySelecionados.Open;

  qryItemSelecionados.Close;
  qryItemSelecionados.SQL.Clear;
  qryItemSelecionados.SQL.Add( ' SELECT IDPRD, PRECOUNITARIO, CODUND, SUM( QUANTIDADE )QUANTIDADE, ' );
  qryItemSelecionados.SQL.Add( ' SUM( QUANTIDADE ) * PRECOUNITARIO VALORTOTALITEM, MAX( IDNAT ) IDNAT, MAX( CST ) CST FROM TITMMOV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  qryItemSelecionados.SQL.Add( ' AND IDMOV IN ( ' + ids + ' ) ' );
  qryItemSelecionados.SQL.Add( ' GROUP BY IDPRD, PRECOUNITARIO, CODUND ' );
  qryItemSelecionados.Open;

  qrySelTTMV.Close;
  qrySelTTMV.SQL.Clear;
  qrySelTTMV.SQL.Add( ' SELECT * FROM TTMV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  qrySelTTMV.SQL.Add( ' AND CODTMV = ' + QuotedStr( CODTMVPRINCIPAL) );
  qrySelTTMV.Open;

  nidmov := valorAutomatico('IDMOV', 'T');

  CorrigeNotaPulada(EspacosDir( SERIEPRINCIPAL, 3) + '00000', 'T', RetornaMascaraMovimento(CODTMVPRINCIPAL), SERIEPRINCIPAL);

  nummov := FormatFloat(RetornaMascaraMovimento(CODTMVPRINCIPAL), ValorAutomatico(EspacosDir( SERIEPRINCIPAL, 3) + '00000', 'T'));
//  nummov := ZerosEsq(IntToStr(ValorAutomatico(EspacosDir( SERIEPRINCIPAL, 3) + RetornaMascaraMovimento(CODTMVPRINCIPAL), 'T')),6);
//  nummov := ZerosEsq(IntToStr(ValorAutomatico(EspacosDir( SERIEPRINCIPAL, 3) + '00000', 'T')),6);

  InsertMov('TMOV', 'CODCOLIGADA;IDMOV;CODFILIAL;CODLOC;CODCFO;CODCFONATUREZA;NUMEROMOV;SERIE;CODTMV;TIPO;STATUS;DATAEMISSAO;' +
                    'DATASAIDA;NORDEM;CODCPG;VALORBRUTO;VALORLIQUIDO;VALOROUTROS;CODMOEVALORLIQUIDO;DATAMOVIMENTO;' +
                    'FRETECIFOUFOB;CODTRA;CODCFOAUX;CODUSUARIO;DATAENTREGA;USUARIOCRIACAO;DATACRIACAO;VALORBRUTOINTERNO;' +
                    'CODCOLCFO;INTEGRAAPLICACAO;IDNAT;CODTDO;ESPECIE;STATUSEXPORTCONT;HORASAIDA;DATACONTABILIZACAO;COMISSAOREPRES;INDUSOOBJ;ABATIMENTOICMS;VALORDESCCONDICIONAL;VALORDESPCONDICIONAL;VALORMERCADORIAS',
                    VarArrayOf( [ fMain.Empresa, nIdmov,  qrySelecionados.FieldByName( 'CODFILIAL' ).AsInteger, qrySelecionados.FieldByName( 'CODLOC' ).AsString, qrySelecionados.FieldByName( 'CODCFO' ).AsString,
                                  qrySelecionados.FieldByName( 'CODCFO' ).AsString, nummov, SERIEPRINCIPAL , CODTMVPRINCIPAL , 'A', 'A',
                                  FormatDateTime('YYYY-MM-DD', Now), FormatDateTime('YYYY-MM-DD', Now),
                                  qrySelecionados.FieldByName( 'NORDEM' ).AsString, qrySelecionados.FieldByName( 'CODCPG' ).AsString,
                                  StringReplace(StringReplace(FloatToStr(qrySelecionados.FieldByName( 'VALORBRUTO' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                  StringReplace(StringReplace(FloatToStr(qrySelecionados.FieldByName( 'VALORLIQUIDO' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                  StringReplace(StringReplace(FloatToStr(qrySelecionados.FieldByName( 'VALOROUTROS' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                  'R$', FormatDateTime('MM/DD/YYYY', trunc(now)), qrySelecionados.FieldByName( 'FRETECIFOUFOB' ).AsString, qrySelecionados.FieldByName( 'CODTRA' ).AsString, 'CXXXXXXXXXX',
                                  fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(qrySelecionados.FieldByName( 'DATAENTREGA' ).AsDateTime)),
                                  fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)),
                                  StringReplace(StringReplace(FloatToStr(qrySelecionados.FieldByName( 'VALORBRUTO' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                  qrySelecionados.FieldByName( 'CODCOLCFO' ).AsInteger, 'T', qrySelecionados.FieldByName( 'IDNAT' ).AsInteger, 'NF', 'GRANEL', 0,
                                  FormatDateTime('MM/DD/YYYY HH:NN:SS', Now), FormatDateTime('MM/DD/YYYY', Now), 0, 0, 0, 0, 0, 0 ] ));

  InsertMov('TMOVCOMPL', 'CODCOLIGADA;IDMOV;NFENVIADA',
             VarArrayOf( [fMain.Empresa, nIdmov, 0] ), False);

  if (RetornaTipoContribuinteCliente(qrySelecionados.FieldByName( 'CODCFO' ).AsString, fMain.Empresa) = 0) and
     (Pos('ARGILA', RetornaNomeProduto(qryItemSelecionados.FieldByName('IDPRD').AsInteger, fMain.Empresa)) = 0) then
    InsertMov('TMOVFISCAL', 'CODCOLIGADA;IDMOV;OPERACAOCONSUMIDORFINAL;OPERACAOPRESENCIAL;DATAINICIOCREDITO;CONTRIBUINTECREDENCIADO',
               VarArrayOf( [fMain.Empresa, nIdmov, 1, 1, FormatDateTime('MM/DD/YYYY', Now), 0] ), False)
  else
    InsertMov('TMOVFISCAL', 'CODCOLIGADA;IDMOV;OPERACAOCONSUMIDORFINAL;OPERACAOPRESENCIAL;DATAINICIOCREDITO;CONTRIBUINTECREDENCIADO',
               VarArrayOf( [fMain.Empresa, nIdmov, 0, 1, FormatDateTime('MM/DD/YYYY', Now), 0] ), False);

  nseq := 1;

  qryItemSelecionados.First;

  contador := contador + 1;

  QuantidadeTotal := 0;

  while not qryItemSelecionados.Eof do
  begin
    QuantidadeTotal := QuantidadeTotal + qryItemSelecionados.FieldByName('QUANTIDADE').AsFloat;

    InsertMov('TITMMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;NUMEROSEQUENCIAL;IDPRD;QUANTIDADE;PRECOUNITARIO;DATAEMISSAO;' +
                         'CODUND;QUANTIDADEARECEBER;QUANTIDADEORIGINAL;VALORTOTALITEM;IDNAT;CST',
                            VarArrayOf( [ fMain.Empresa, nIdmov, nseq, nseq, qryItemSelecionados.FieldByName('IDPRD').AsInteger,
                                          StringReplace(StringReplace(FloatToStr( qryItemSelecionados.FieldByName('QUANTIDADE').AsFloat ), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          StringReplace(StringReplace(FloatToStr(qryItemSelecionados.FieldByName('PRECOUNITARIO').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          FormatDateTime('MM/DD/YYYY', trunc(now)),
                                          qryItemSelecionados.FieldByName('CODUND').AsString,
                                          StringReplace(StringReplace(FloatToStr(qryItemSelecionados.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          StringReplace(StringReplace(FloatToStr(qryItemSelecionados.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          StringReplace(StringReplace(FloatToStr(qryItemSelecionados.FieldByName('QUANTIDADE').AsFloat * qryItemSelecionados.FieldByName('PRECOUNITARIO').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          qryItemSelecionados.FieldByName('IDNAT').AsInteger, qryItemSelecionados.FieldByName('CST').AsString ] ));

    { FORMULA = TITMMOVFISCAL.VLRTOTTRIB = ((TITMMOV.QUANTIDADE*TITMMOV.PRECOUNITARIO) * (TPRDFISCAL.ALIQTOTTRIB/100)) }
    if TipoMovimentoCategoriaVendas(fMain.Empresa, CODTMVPRINCIPAL) then
//      InsertMov( 'TITMMOVFISCAL', 'CODCOLIGADA;IDMOV;NSEQITMMOV;VLRTOTTRIB ',
 //                VarArrayOf( [fMain.Empresa, nIdmov, nseq,
 //                ((qryItemSelecionados.FieldByName('QUANTIDADE').AsFloat * RoundTo(qryItemSelecionados.FieldByName('PRECOUNITARIO').AsFloat, -2)) * (RetornaAliquotaProduto(fMain.Empresa, qryItemSelecionados.FieldByName('IDPRD').AsInteger) / 100))] ));
      InsertMov( 'TITMMOVFISCAL', 'CODCOLIGADA;IDMOV;NSEQITMMOV;VALORIBPTFEDERAL;VALORIBPTESTADUAL;VALORIBPTMUNICIPAL;CHAVEIBPT;VLRTOTTRIB ',
                 VarArrayOf( [fMain.Empresa, nIdmov, nseq,
                 ((qryItemSelecionados.FieldByName('QUANTIDADE').AsFloat * RoundTo(qryItemSelecionados.FieldByName('PRECOUNITARIO').AsFloat, -2)) * (RetornaAliquotaProduto(fMain.Empresa, qryItemSelecionados.FieldByName('IDPRD').AsInteger, 'ALIQIBPTFEDERAL') / 100)),
                 ((qryItemSelecionados.FieldByName('QUANTIDADE').AsFloat * RoundTo(qryItemSelecionados.FieldByName('PRECOUNITARIO').AsFloat, -2)) * (RetornaAliquotaProduto(fMain.Empresa, qryItemSelecionados.FieldByName('IDPRD').AsInteger, 'ALIQIBPTESTADUAL') / 100)),
                 ((qryItemSelecionados.FieldByName('QUANTIDADE').AsFloat * RoundTo(qryItemSelecionados.FieldByName('PRECOUNITARIO').AsFloat, -2)) * (RetornaAliquotaProduto(fMain.Empresa, qryItemSelecionados.FieldByName('IDPRD').AsInteger, 'ALIQIBPTMUNICIPAL') / 100)),
                 RetornaCampoAliquotaProduto(fMain.Empresa, qryItemSelecionados.FieldByName('IDPRD').AsInteger, 'CHAVEIBPT'),
                 ((qryItemSelecionados.FieldByName('QUANTIDADE').AsFloat * RoundTo(qryItemSelecionados.FieldByName('PRECOUNITARIO').AsFloat, -2)) * (RetornaAliquotaProduto(fMain.Empresa, qryItemSelecionados.FieldByName('IDPRD').AsInteger, 'ALIQIBPTFEDERAL') / 100)) +
                 ((qryItemSelecionados.FieldByName('QUANTIDADE').AsFloat * RoundTo(qryItemSelecionados.FieldByName('PRECOUNITARIO').AsFloat, -2)) * (RetornaAliquotaProduto(fMain.Empresa, qryItemSelecionados.FieldByName('IDPRD').AsInteger, 'ALIQIBPTESTADUAL') / 100)) +
                 ((qryItemSelecionados.FieldByName('QUANTIDADE').AsFloat * RoundTo(qryItemSelecionados.FieldByName('PRECOUNITARIO').AsFloat, -2)) * (RetornaAliquotaProduto(fMain.Empresa, qryItemSelecionados.FieldByName('IDPRD').AsInteger, 'ALIQIBPTMUNICIPAL') / 100))
                 ] ), False);

    qryUpdate.Close;
    qryUpdate.SQL.Clear;
    qryUpdate.SQL.Add( ' UPDATE TITMMOV SET PRECOUNITARIO = ROUND ( PRECOUNITARIO, 2)'  );
    qryUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(nIdmov));
    qryUpdate.ExecSQL;

    qrySelTRB.Close;
    qrySelTRB.SQL.Clear;
    qrySelTRB.SQL.Add( ' SELECT A.IDPRD, B.CODTRB, SUM( B.BASEDECALCULO ) BASEDECALCULO, AVG( B.ALIQUOTA ) ALIQUOTA FROM TITMMOV A, TTRBMOV B ' );
    qrySelTRB.SQL.Add( ' WHERE A.CODCOLIGADA = B.CODCOLIGADA AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qrySelTRB.SQL.Add( ' AND A.IDMOV = B.IDMOV AND A.IDMOV IN ( ' + ids + ' ) ' );
    qrySelTRB.SQL.Add( ' AND A.NSEQITMMOV = B.NSEQITMMOV AND A.IDPRD = ' + IntToStr( qryItemSelecionados.FieldByName('IDPRD').AsInteger ) );
    qrySelTRB.SQL.Add( ' GROUP BY A.IDPRD, B.CODTRB ' );
    qrySelTRB.Open;

    nseq := nseq + 1;
    qryItemSelecionados.Next;
  end;

  qryUpdate.Close;
  qryUpdate.SQL.Clear;
  qryUpdate.SQL.Add( ' UPDATE TITMMOV SET VALORTOTALITEM = ROUND ( PRECOUNITARIO * QUANTIDADE , 2)'  );
  qryUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(nIdmov));
  qryUpdate.ExecSQL;

  geraTRbNucleus( nidmov );

  qryItemSelecionados.close;
  qryItemSelecionados.SQL.Clear;
  qryItemSelecionados.SQL.Add( ' SELECT SUM(VALORTOTALITEM) TOT FROM TITMMOV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  qryItemSelecionados.SQL.Add( ' AND IDMOV = ' + IntToStr(Nidmov) );
  qryItemSelecionados.Open;

  vlTotalItem := qryItemSelecionados.FieldByName('TOT').AsFloat;

  qryItemSelecionados.close;
  qryItemSelecionados.SQL.Clear;
  qryItemSelecionados.SQL.Add( ' SELECT SUM(VALOR) TOT FROM TTRBMOV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  qryItemSelecionados.SQL.Add( ' AND IDMOV = ' + IntToStr(Nidmov) );
  qryItemSelecionados.Open;

  valorttrb := qryItemSelecionados.FieldByName('TOT').AsFloat;

  qryUpdate.close;
  qryUpdate.SQL.Clear;
  qryUpdate.SQL.Add( ' UPDATE TMOV SET VALORBRUTO = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
  qryUpdate.SQL.Add( ' , VALOROUTROS = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
  qryUpdate.SQL.Add( ' , VALORLIQUIDO = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem + valorttrb), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
//  qryUpdate.SQL.Add( ' , QUANTIDADE = ' + Decimal(QuantidadeTotal));
  qryUpdate.SQL.Add( ' , QUANTIDADE = 1 ');
  qryUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
  qryUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(Nidmov) );
  qryUpdate.ExecSQL;

  qryUpdate.Close;
  qryUpdate.SQL.Clear;
  qryUpdate.SQL.Add( ' UPDATE TMOV SET VALORBRUTO = ROUND ( VALORBRUTO, 2)'  );
  qryUpdate.SQL.Add( ' , VALOROUTROS = ROUND ( VALORBRUTO, 2)'  );
  qryUpdate.SQL.Add( ' , VALORLIQUIDO = ROUND ( VALORLIQUIDO, 2)'  );
  qryUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(Nidmov));
  qryUpdate.ExecSQL;

  qryUpdate.Close;
  qryUpdate.SQL.Clear;
  qryUpdate.SQL.Add( ' UPDATE TMOV SET STATUS = ''C'' '  );
  qryUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryUpdate.SQL.Add( ' AND IDMOV IN (' + ids + ' ) ' );
  qryUpdate.ExecSQL;

  qryUpdate.Close;
  qryUpdate.Free;

  qryItemSelecionados.Close;
  qryItemSelecionados.Free;

  qrySelTTMV.Close;
  qrySelTTMV.Free;

  qrySelecionados.Close;
  qrySelecionados.Free;

  qrySelTRB.Close;
  qrySelTRB.Free;

  DM.AlinhaValoresNotaFiscal(nIdMov);
end;

procedure TfResumoVendas.informacoesForm;
begin
  dm.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMDEFAULTUSUARIO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND CODUSUARIO = ' + QuotedStr( fMain.Usuario ) );
  DM.QAux.SQL.Add( ' AND TAGGRID = ' + IntToStr( dbgResumo.Tag ) );
  DM.QAux.Open;

  IF DM.QAux.IsEmpty THEN
  BEGIN
    InsertMov( 'CRMDEFAULTUSUARIO', 'CODCOLIGADA;CODUSUARIO;TAGGRID;DATAINICIAL;DATAFINAL',
               VarArrayOf( [ fMain.Empresa, fMain.Usuario, dbgResumo.Tag,
                             FormatDateTime( 'MM/DD/YYYY', Trunc( edDataINi.Date ) ),
                             FormatDateTime( 'MM/DD/YYYY', Trunc( edDataFim.Date ) )
                              ] ) );
  END
  ELSE
  BEGIN
    dm.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' UPDATE CRMDEFAULTUSUARIO SET DATAINICIAL = ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', Trunc( edDataINi.Date ) ) ) );
    DM.QAux.SQL.Add( ' , DATAFINAL = ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', Trunc( edDataFim.Date ) ) ) );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND CODUSUARIO = ' + QuotedStr( fMain.Usuario ) );
    DM.QAux.SQL.Add( ' AND TAGGRID = ' + IntToStr( dbgResumo.Tag ) );    
    DM.QAux.ExecSQL;
  END;
end;

end.
