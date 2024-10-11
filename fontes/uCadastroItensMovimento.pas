unit uCadastroItensMovimento;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, JvExControls, JvDBLookup, Mask, DBCtrls,
  Buttons, DB, DBTables, JvExStdCtrls, JvDBCombobox, JvEdit,
  JvValidateEdit, JvExButtons, JvBitBtn, AdvGlowButton, AdvToolBar,
  ComCtrls, GridsEh, DBGridEh, JvExMask, JvToolEdit, JvDBControls, Grids,
  DBGrids, JvExDBGrids, JvDBGrid, JvCombobox;

type
  TfCadastroItensMovimento = class(TForm)
    Panel2: TPanel;
    dsProduto: TDataSource;
    qProduto: TQuery;
    Panel1: TAdvDockPanel;
    AdvToolBar2: TAdvToolBar;
    btNovo: TAdvGlowButton;
    btSalvar: TAdvGlowButton;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    btSair: TAdvGlowButton;
    PageControl1: TPageControl;
    tsIdentificacao: TTabSheet;
    tsHistorico: TTabSheet;
    Label1: TLabel;
    dbIDMov: TDBText;
    Label2: TLabel;
    dbSeq: TDBText;
    lcbNomeProduto: TJvDBLookupCombo;
    lcbProduto: TJvDBLookupCombo;
    Label3: TLabel;
    gbPesagens: TGroupBox;
    Panel3: TPanel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    vePrecoTabela: TJvValidateEdit;
    veDifPerc: TJvValidateEdit;
    veDifValor: TJvValidateEdit;
    dbHistorico: TDBMemo;
    Label4: TLabel;
    codUnd: TDBEdit;
    Label6: TLabel;
    GroupBox3: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    dbBaseCalculo: TDBText;
    dbValorIPI: TDBText;
    dbAliquota: TDBEdit;
    AdvToolBar1: TAdvToolBar;
    sbPrimeiro: TAdvToolBarButton;
    sbAnterior: TAdvToolBarButton;
    sbProximo: TAdvToolBarButton;
    sbUltimo: TAdvToolBarButton;
    sbPeso: TSpeedButton;
    Label10: TLabel;
    dbQtdeReal: TDBEdit;
    dbPUReal: TDBEdit;
    Label11: TLabel;
    Label14: TLabel;
    dbPTReal: TDBEdit;
    Label5: TLabel;
    dbpPeso: TDBEdit;
    Label12: TLabel;
    dbSPeso: TDBEdit;
    Label13: TLabel;
    dbPesoBruto: TDBEdit;
    Label15: TLabel;
    dbPesoCalibre: TDBEdit;
    qProdutoIDPRD: TIntegerField;
    qProdutoCODIGOPRD: TStringField;
    qProdutoNOMEFANTASIA: TStringField;
    qProdutoIDPRD2: TStringField;
    qProdutoPRECO1: TFloatField;
    qProdutoCODUNDCONTROLE: TStringField;
    qProdutoCODMOEPRECO1: TStringField;
    Label16: TLabel;
    JvDBLookupCombo2: TJvDBLookupCombo;
    JvDBLookupCombo1: TJvDBLookupCombo;
    qNat: TQuery;
    qNatCODNAT: TStringField;
    qNatNOME: TStringField;
    qNatIDNAT: TIntegerField;
    dsNat: TDataSource;
    Label17: TLabel;
    JvDBLookupCombo3: TJvDBLookupCombo;
    JvDBLookupCombo4: TJvDBLookupCombo;
    qryTprdLoc: TQuery;
    qryTprdLocCODLOC: TStringField;
    qryTprdLocNOME: TStringField;
    dtsTprdLoc: TDataSource;
    qIndice: TQuery;
    qIndiceCODINDICE: TStringField;
    qIndiceDESCRICAO: TStringField;
    dsIndice: TDataSource;
    lcbnomecalc: TJvDBLookupCombo;
    lcbCalcrio: TJvDBLookupCombo;
    qcalc: TQuery;
    dscalc: TDataSource;
    qcalcCODCOLIGADA: TSmallintField;
    qcalcCONTROLADOPORLOTE: TIntegerField;
    qcalcIDPRD: TIntegerField;
    qcalcCODIGOPRD: TStringField;
    qcalcCODIGOREDUZIDO: TStringField;
    qcalcNOMEFANTASIA: TStringField;
    qcalcPRECO1: TFloatField;
    qcalcNUMEROCCF: TStringField;
    qcalcCODTB3FAT: TStringField;
    qcalcALIQUOTA: TFloatField;
    qcalcCODMOEPRECO1: TStringField;
    qcalcCODUNDCONTROLE: TStringField;
    qcalcCODTB1FAT: TStringField;
    DBEdit1: TDBEdit;
    Label18: TLabel;
    DBEdit2: TDBEdit;
    Label19: TLabel;
    procedure btSairClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btokClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure btNovoClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btSalvarClick(Sender: TObject);
    procedure VerificaCampos(Sender: TObject);
    procedure lcbProdutoEnter(Sender: TObject);
    procedure lcbNomeProdutoEnter(Sender: TObject);
    procedure lcbProdutoChange(Sender: TObject);
    procedure btCancularClick(Sender: TObject);
    procedure dbDescRealExit(Sender: TObject);
    procedure dbTURealExit(Sender: TObject);
    procedure dbDescDolarExit(Sender: TObject);
    procedure dbTUDolarExit(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure qProdutoAfterOpen(DataSet: TDataSet);
    procedure dbAliquotaChange(Sender: TObject);
    procedure dbQtdeRealEnter(Sender: TObject);
    procedure sbPrimeiroClick(Sender: TObject);
    procedure sbAnteriorClick(Sender: TObject);
    procedure sbProximoClick(Sender: TObject);
    procedure sbUltimoClick(Sender: TObject);
    procedure tsLoteShow(Sender: TObject);
    procedure sbPesoClick(Sender: TObject);
    function verifica( status: string ):boolean ;
    procedure JvDBLookupCombo2Enter(Sender: TObject);
    procedure JvDBLookupCombo1Enter(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure JvDBLookupCombo3Enter(Sender: TObject);
    procedure JvDBLookupCombo4Enter(Sender: TObject);
    procedure lcbCalcrioChange(Sender: TObject);
    procedure lcbnomecalcChange(Sender: TObject);
    procedure lcbCalcrioEnter(Sender: TObject);
    procedure lcbnomecalcEnter(Sender: TObject);
    procedure DBEdit1Change(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCadastroItensMovimento: TfCadastroItensMovimento;
  Erro, conversao : string;
  simula : integer;


implementation

uses uDM, uFuncCustom, uMain, uCadastroMovimento,
  uVisaoMovimento, uCadastroControleBalanca;

{$R *.dfm}

procedure TfCadastroItensMovimento.btSairClick(Sender: TObject);
var botao : integer;
begin
  if simula <> 1 then
  begin
    if DM.qItens.State in [dsEdit, dsInsert] then
    begin
      if TRUE = true then
      begin
        botao := MessageDlg( '[00105] - Aviso: Deseja Salvar as Alterações?',mtConfirmation, [mbYes,mbNo,mbCancel], 0);
        IF botao = 6 then
        begin
          btSalvarClick( sender );
          
          if erro <> '' then
            exit;

          Self.Close;
        end
        else if botao = 7 then
        begin
          DM.qItens.Cancel;
          Self.Close;
        end;
      end;
    end
    else
    begin
      DM.qItens.Cancel;
      Self.Close;
    end;
  end
  else
    Self.Close;
end;

procedure TfCadastroItensMovimento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if not ( dm.qItens.State in [dsInsert, dsEdit] ) then
  begin
    if simula = 1 then
    begin
       DM.qItens.Cancel;
       fMain.DeletaMenu( fCadastroItensMovimento );
       fCadastroItensMovimento := nil;
       Action := caFree;
    end;
    fMain.DeletaMenu( fCadastroItensMovimento );
    fCadastroItensMovimento := nil;
    Action := caFree;

    if simula = 0 then
    begin
      if fCadastroMovimento.lcbCondPagto.CanFocus then
         fCadastroMovimento.lcbCondPagto.SetFocus;
      fCadastroMovimento.sbCalcularClick( sender );
    end;
  end
  else
  begin
    fMain.DeletaMenu( fCadastroItensMovimento );
    fCadastroItensMovimento := nil;
    Action := caFree;
  end;

end;

procedure TfCadastroItensMovimento.FormShow(Sender: TObject);
begin
  if ( DM.qMovimentoSTATUS.AsString <> 'A' ) and ( not fMain.A070218.Enabled ) then
  begin
    fCadastroItensMovimento.dbQtdeReal.Color := clBtnFace;
    fCadastroItensMovimento.dbQtdeReal.ReadOnly := true;
    fCadastroItensMovimento.TabStop := false;
  end
  else
  begin
    fCadastroItensMovimento.dbQtdeReal.Color := clInfoBk;
    fCadastroItensMovimento.dbQtdeReal.ReadOnly := false;
    fCadastroItensMovimento.TabStop := true;
  end;

  if fMain.TipoMov = '1' then
  begin
    lcbProduto.Visible := true;
    lcbNomeProduto.Visible := True;
    lcbCalcrio.Visible := false;
    lcbnomecalc.Visible := false;
    dbPUReal.TabStop := false;

  end
  else
  if (fMain.TipoMov = '2') or (fMain.TipoMov = '3') then
  begin
    lcbCalcrio.Top := lcbProduto.Top;
    lcbnomecalc.Top := lcbNomeProduto.Top;
    lcbCalcrio.Visible := true;
    lcbnomecalc.Visible := True;
    lcbProduto.Visible := false;
    lcbNomeProduto.Visible := false;
    dbPUReal.TabStop := false;    
  end;

   qProduto.Close;
   qProduto.Params[0].Value := fMain.Empresa;
   qProduto.Params[1].Value := DM.qMovimentoCODCFO.AsString;
   qProduto.Open;

   qryTprdLoc.Close;
   qryTprdLoc.Params[0].Value := fMain.Empresa;
   qryTprdLoc.Params[1].Value := DM.qMovimentoCODFILIAL.AsInteger;
   qryTprdLoc.Open;

   qcalc.Close;
   qcalc.Params[0].Value := fMain.Empresa;
   qcalc.Open;

   qNat.Close;
   qNat.Params[0].Value := fMain.Empresa;
   qNat.Open;

   if (fMain.TipoMov = '2') or (fMain.TipoMov = '3') then
      lcbCalcrio.SetFocus
   else
      lcbProduto.SetFocus;

   if TRUE = false then
     btSalvar.Enabled := false;

   sbPeso.Visible := verifica( dm.qMovimentoSTATUS.AsString );

   DBEdit1.Visible := fMain.A060216.Enabled;
   DBEdit1.Enabled := fMain.A060215.Enabled;

   DBEdit2.Visible := fMain.A060114.Enabled;

   PageControl1.ActivePage := tsIdentificacao;
   lcbProdutoChange(Sender);
end;

procedure TfCadastroItensMovimento.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroItensMovimento.btCancelarClick(Sender: TObject);
begin
  if DM.qItens.State in [dsEdit, dsInsert] then
  begin
    if MessageDlg('[00104] - Aviso: Deseja Cancelar as Alterações?', mtConfirmation, [mbYes,mbNo], 0) = mrYes then
    begin
        fMain.MudaFonteTiraGrifado( DM.qItens, Self );
        DM.qItens.Cancel;

        fVisaoMovimento.qVisaoItens.Close;
        fVisaoMovimento.qVisaoItens.Open;

        DM.qVisaoItens1.Close;
        DM.qVisaoItens1.Open;
    end;
  end;
end;

procedure TfCadastroItensMovimento.btNovoClick(Sender: TObject);
begin
  if DM.qItens.State in [dsEdit, dsInsert] then
  begin
    IF TRUE then
    begin
      if (Application.MessageBox('[00409] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        btSalvarClick( sender );

          if Erro <> '' then
             exit;
          
        DM.qItens.Append;
        DM.qItensIDMOV.Value := DM.qMovimentoIDMOV.Value;

        DM.QAux.Close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' SELECT ISNULL(MAX(NSEQITMMOV),0) + 1 ULTIMO FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa)  );
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(DM.qItensIDMOV.Value)  );
        DM.QAux.Open;

        DM.qItensNSEQITMMOV.Value := DM.QAux.FieldByName('ULTIMO').AsInteger;
        DM.qItensMOEDA.Value := 'Real';
      end
      else
      begin
        DM.qItens.Cancel;
        DM.qItens.Append;
        DM.qItensIDMOV.Value := DM.qMovimentoIDMOV.Value;

        DM.QAux.Close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' SELECT ISNULL(MAX(NSEQITMMOV),0) + 1 ULTIMO FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa)  );
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(DM.qItensIDMOV.Value)  );
        DM.QAux.Open;

        DM.qItensNSEQITMMOV.Value := DM.QAux.FieldByName('ULTIMO').AsInteger;
        DM.qItensMOEDA.Value := 'Real';
      end;
    end
    else
    begin
      DM.qItens.Cancel;
      DM.qItens.Append;
      DM.qItensIDMOV.Value := DM.qMovimentoIDMOV.Value;

      DM.QAux.Close;
      DM.QAux.SQL.Clear;
      DM.QAux.SQL.Add( ' SELECT ISNULL(MAX(NSEQITMMOV),0) + 1 ULTIMO FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa)  );
      DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(DM.qItensIDMOV.Value)  );
      DM.QAux.Open;

      DM.qItensNSEQITMMOV.Value := DM.QAux.FieldByName('ULTIMO').AsInteger;
      DM.qItensMOEDA.Value := 'Real';
    end;
  end
  else
  begin
      DM.qItens.Append;
      DM.qItensIDMOV.Value := DM.qMovimentoIDMOV.Value;

      DM.QAux.Close;
      DM.QAux.SQL.Clear;
      DM.QAux.SQL.Add( ' SELECT ISNULL(MAX(NSEQITMMOV),0) + 1 ULTIMO FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa)  );
      DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(DM.qItensIDMOV.Value)  );
      DM.QAux.Open;

      DM.qItensNSEQITMMOV.Value := DM.QAux.FieldByName('ULTIMO').AsInteger;
      DM.qItensMOEDA.Value := 'Real';
  end;

  lcbProduto.SetFocus;

end;

procedure TfCadastroItensMovimento.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
   fmain.flag_comp := false;
   fmain.flag_comp_enter := false;

   AchaComponente( Self );

  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if (Key = #13) and ( DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1 ) and
  (not fmain.flag_comp_enter) then
  begin
    if dbHistorico.Focused then
    begin
      PageControl1.ActivePage:= tsIdentificacao;
      lcbProduto.SetFocus;
    end
    else
    begin
      Key := #0;
      Perform(Wm_NextDlgCtl,0,0);
    end;
  end;

  if (key = #27) and not ( fmain.flag_comp ) then
     btSairClick( sender );
end;

procedure TfCadastroItensMovimento.btSalvarClick(Sender: TObject);
var campo : string;
    qtde, qtdeTotal : Real;
    idprd: integer;
begin
  Erro := '';
  VerificaCampos( sender );

  if dm.qMovimentoSTATUS.Value <> 'A' then
  begin
    if ( ( not fMain.A060014.Enabled ) and ( fMain.TipoMov = '1' ) ) or ( ( not fMain.A060114.Enabled ) and ( fMain.TipoMov = '2' ) ) then
    BEGIN
      Application.MessageBox('[00503] - Aviso: Movimento diferente de Pendente, não pode ser alterado !', 'CRMi', MB_OK+MB_ICONINFORMATION);
      dm.qItens.Cancel;
      exit;
    end;
  end;

  if (Erro = '') and (DM.qItens.State in [dsEdit, dsInsert]) then
  begin
    btSalvar.SetFocus;

    btCancularClick( sender );

    DM.qItensCODCOLIGADA.Value := fMain.Empresa;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' SELECT B.CODINDICE, CAST( B.UNITARIO AS VARCHAR ) UNITARIO, b.VROP1, b.VROP2 FROM CRMINDEX A, CRMITMINDEX B  ' );
    DM.QAux.SQL.Add( ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' );
    DM.QAux.SQL.Add( ' AND A.IDINDEX = B.IDINDEX ' );
    DM.QAux.SQL.Add( ' and B.IDPRD2 +''-''+ cast( B.UNITARIO as varchar ) = ' + QuotedStr( dm.qItensIDPRD2.AsString ) );
    DM.QAux.SQL.Add( ' AND B.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND A.CODCFO = ' + QuotedStr( DM.qMovimentoCODCFO.AsString ) );
    DM.QAux.SQL.Add( ' AND A.CODCOLCFO = ' + IntToStr( DM.qMovimentoCODCOLCFO.AsInteger ) );
    DM.QAux.Open;

    IF DM.qItens.State = dsInsert then
      DM.qItensPRECOUNITARIO.AsFloat := StrToFloat( StringReplace( DM.QAux.FieldByName( 'UNITARIO' ).AsString  , '.', ',', [ rfReplaceAll, rfIgnoreCase ]  ) );

    if Not DM.QAux.IsEmpty THEN
    begin
       DM.qItensCODINDICE.AsString := DM.QAux.FieldByName( 'CODINDICE' ).AsString;

       DM.QAux1.Close;
       DM.QAux1.SQL.Clear;
       DM.QAux1.SQL.Add( ' SELECT INDICE FROM CRMINDICE  ' );
       DM.QAux1.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
       DM.QAux1.SQL.Add( ' AND CODINDICE = ' + QuotedStr( DM.qItensCODINDICE.AsString ) );
       DM.QAux1.Open;

       DM.qItensVROP1.AsFloat := DM.QAux.FieldByName( 'VROP1').AsFloat;  //DM.qItensPRECOUNITARIO.AsFloat * ( DM.QAux1.FieldByName( 'INDICE' ).AsFloat / 100 );
       DM.qItensVROP2.AsFloat := DM.QAux.FieldByName( 'VROP2').AsFloat;  //DM.qItensPRECOUNITARIO.AsFloat * ( ( 100 - DM.QAux1.FieldByName( 'INDICE' ).AsFloat ) / 100 );
    end
    else
       DM.qItensVROP1.AsFloat := DM.qItensPRECOUNITARIO.AsFloat;

    try
      idprd := StrToInt( StringReplace( StringReplace( DM.qItensIDPRD2.AsString , DM.qItensIDPRD.AsString + '-', '', [rfReplaceAll, rfIgnoreCase] ), '-' + DM.QAux.FieldByName( 'UNITARIO' ).AsString, '', [rfReplaceAll, rfIgnoreCase] ) ) ;
    except
      idprd := DM.qItensIDPRD.AsInteger;
    end;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' SELECT DN.IDNAT ' );
    DM.QAux.SQL.Add( ' FROM DNATUREZA DN, CRMCFOCFOP CR ' );
    DM.QAux.SQL.Add( ' WHERE DN.CODCOLIGADA = CR.CODCOLIGADA ' );
    DM.QAux.SQL.Add( ' AND DN.IDNAT = CR.IDNAT ' );
    DM.QAux.SQL.Add( ' AND CR.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND ( CR.IDPRD = ' + IntToStr( idprd ) + ' OR CR.IDPRD IS NULL OR CR.IDPRD = 0 ) ' );
    DM.QAux.SQL.Add( ' AND ( CR.CODTCF = ' + QuotedStr( fCadastroMovimento.qClienteCODTCF.AsString ) + ' OR CR.CODTCF IS NULL ) ' );
    DM.QAux.SQL.Add( ' AND ( CR.IDREGIAO IN ( SELECT IDREGIAO FROM DETDREGIAO WHERE CODCOLIGADA = CR.CODCOLIGADA ' );
    DM.QAux.SQL.Add( ' AND CODETD = ' + QuotedStr( fCadastroMovimento.qClienteCODETD.AsString ) + ' ) OR ' );
    DM.QAux.SQL.Add( ' CODETDREGIAO = ' + QuotedStr( fCadastroMovimento.qClienteCODETD.AsString )+ ' ) ' );
    DM.QAux.SQL.Add( ' AND CR.IDTIPONF = ' + IntToStr( fCadastroMovimento.lcbTipoNf.KeyValue ) );
    DM.QAux.Open;

    IF DM.QAux.IsEmpty THEN
    BEGIN
      Application.MessageBox( 'Aviso: o Produto selecionado não está amarrado a nenhuma natureza Fiscal! Processo Não foi Salvo.', 'CRMi', MB_OK or MB_ICONHAND );
      Exit;
    END;

    DM.qItensIDNAT.AsInteger := DM.QAux.FieldByName( 'IDNAT' ).AsInteger;

    IF not( DM.qMovimento.State IN [dsEdit, dsInsert ] ) then
       dm.qMovimento.Edit;

    dm.qMovimentoIDNAT.AsInteger := DM.QAux.FieldByName( 'IDNAT' ).AsInteger;

    campo := IntToStr(DM.qItensNSEQITMMOV.Value);

    fMain.MudaFonteTiraGrifado( DM.qItens, Self );

    DM.qItens.Post;

    fVisaoMovimento.qVisaoItens.Close;
    fVisaoMovimento.qVisaoItens.Params[0].Value := DM.qMovimentoIDMOVORIGEM.AsInteger;
    fVisaoMovimento.qVisaoItens.Params[1].Value := fMain.Empresa;
    fVisaoMovimento.qVisaoItens.Params[2].Value := dm.qMovimentoIDMOV.AsInteger;
    fVisaoMovimento.qVisaoItens.Open;

    fVisaoMovimento.qVisaoItens.Locate('NSEQITMMOV', campo, [loCaseInsensitive, loPartialKey]);

    DM.qItens.Close;
    DM.qItens.Params[0].Value := fMain.Empresa;
    DM.qItens.Params[1].Value := dm.qMovimentoIDMOV.AsInteger;
    DM.qItens.Params[2].Value := fVisaoMovimento.qVisaoItensNSEQITMMOV.AsInteger;
    DM.qItens.Open;

  end;

  If Erro = '' then
  if btNovo.CanFocus then btNovo.SetFocus;
end;

procedure TfCadastroItensMovimento.VerificaCampos(Sender: TObject);
begin
  If ( lcbProduto.Text = '' ) and ( lcbCalcrio.Text = '' ) then Erro := Erro + 'Produto' + Chr(10);
  If dbQtdeReal.Text = '' then Erro := Erro + 'Quantidade' + Chr(10);
  If dbPUReal.Text = '' then Erro := Erro + 'Preço Unitário' + Chr(10);

  If Erro <> '' Then
  Begin
     MessageDlg('[00560] - Aviso: O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
     if lcbProduto.CanFocus then lcbProduto.SetFocus;
  end;
end;

procedure TfCadastroItensMovimento.lcbProdutoEnter(Sender: TObject);
begin
   qProduto.Close;
   qProduto.Params[0].Value := fMain.Empresa;
   qProduto.Params[1].Value := DM.qMovimentoCODCFO.AsString;
   qProduto.SQL[24] := 'ORDER BY CODIGOPRD';
   qProduto.Open;
end;

procedure TfCadastroItensMovimento.lcbNomeProdutoEnter(Sender: TObject);
begin
   qProduto.Close;
   qProduto.Params[0].Value := fMain.Empresa;
   qProduto.Params[1].Value := DM.qMovimentoCODCFO.AsString;
   qProduto.SQL[24] := 'ORDER BY NOMEFANTASIA';
   qProduto.Open;
end;

procedure TfCadastroItensMovimento.lcbProdutoChange(Sender: TObject);
begin

  fMain.MudaFonteGrifa( DM.qMovimento, Self );

  IF DM.qItens.State IN [dsEdit, dsInsert] then
  begin
{    if DM.qMovimentoCODFILIAL.Value = 1 then
       DM.qItensALIQUOTA.Value := qProdutoALIQUOTA.Value
    else
       DM.qItensALIQUOTA.Value := 0;

    DM.qItensCODTB3FAT.Value := qProdutoCODTB3FAT.Value;  }
    DM.qItensPRECOUNITARIO.Value := qProdutoPRECO1.Value;
    DM.qItensVROP1.Value := qProdutoPRECO1.Value;
    dm.qItensCODUND.Value := qProdutoCODUNDCONTROLE.Value ;
    DM.qItensIDPRD.Value := qProdutoIDPRD.Value;
  end;

end;

procedure TfCadastroItensMovimento.btCancularClick(Sender: TObject);
begin
  if not (DM.qItens.State in [dsEdit, dsInsert]) then
     DM.qItens.Edit;

  DM.qItensVALORTOTALITEM.Value := DM.qItensPRECOUNITARIO.Value * DM.qItensQUANTIDADE.Value;

  DM.qItensBASECALCULOIPI.Value := DM.qItensVALORTOTALITEM.Value;
  DM.qItensVALORIPI.Value := DM.qItensBASECALCULOIPI.Value * (DM.qItensALIQUOTA.Value / 100);

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT INDICE FROM CRMINDICE WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND CODINDICE = ' + QuotedStr( DM.qItensCODINDICE.Value ) );
  DM.QAux.Open;

end;

procedure TfCadastroItensMovimento.dbDescRealExit(Sender: TObject);
begin
  IF ( (DM.qItensVALORDESC.Value > 0) and (DM.qItens.State in [dsEdit, dsInsert]) ) then
  begin
      DM.qItensVALORTOTALUNITARIO.Value := DM.qItensPRECOUNITARIO.Value - DM.qItensVALORDESC.Value;
      DM.qItensVALORDESCDOLAR.Value := DM.qItensVALORDESC.Value / DM.qItensTAXA.Value;
  end;

end;

procedure TfCadastroItensMovimento.dbTURealExit(Sender: TObject);
begin
  if ( (DM.qItensVALORTOTALUNITARIO.Value > 0 ) and (DM.qItens.State in [dsEdit, dsInsert]) ) then
      DM.qItensVALORDESC.Value := DM.qItensPRECOUNITARIO.Value - DM.qItensVALORTOTALUNITARIO.Value
end;

procedure TfCadastroItensMovimento.dbDescDolarExit(Sender: TObject);
begin
  IF ( (DM.qItensVALORDESCDOLAR.Value > 0) and (DM.qItens.State in [dsEdit, dsInsert]) ) then
  begin
     DM.qItensVALORTOTALUNITARIODOLAR.Value := DM.qItensVALORUNITARIODOLAR.Value - DM.qItensVALORDESCDOLAR.Value;
     DM.qItensVALORDESC.Value := DM.qItensVALORDESCDOLAR.Value * DM.qItensTAXA.Value; 
  end;
end;

procedure TfCadastroItensMovimento.dbTUDolarExit(Sender: TObject);
begin
  if ( (DM.qItensVALORTOTALUNITARIODOLAR.Value > 0 ) and (DM.qItens.State in [dsEdit, dsInsert]) ) then
     DM.qItensVALORDESCDOLAR.Value := DM.qItensVALORUNITARIODOLAR.Value - DM.qItensVALORTOTALUNITARIODOLAR.Value
end;

procedure TfCadastroItensMovimento.SpeedButton1Click(Sender: TObject);
begin

  IF DM.qItens.State IN [dsInsert, dsEdit] then
  begin
    dm.QAux.Close;
    dm.QAux.sql.Clear;
    dm.QAux.sql.Add( ' SELECT ISNULL( PESOLIQUIDO, 1)PESOLIQUIDO FROM TPRD ' );
    dm.QAux.sql.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    dm.QAux.sql.Add( '  AND IDPRD = ' + INTTOSTR( DM.qItensIDPRD.Value ) );
    DM.QAux.Open ;
  end;

end;

procedure TfCadastroItensMovimento.qProdutoAfterOpen(DataSet: TDataSet);
begin
 { if dm.qItens.State in [dsInsert,dsEdit] then
     dm.qItensALIQUOTA.Value := qProdutoALIQUOTA.Value; }
end;

procedure TfCadastroItensMovimento.dbAliquotaChange(Sender: TObject);
begin
  if dm.qItens.State in [dsInsert,dsEdit] then
  begin
     dm.qItensVALORIPI.Value :=  dm.qItensBASECALCULOIPI.Value * ( dm.qItensALIQUOTA.Value / 100);
     dm.qItensVALORTOTALITEM.Value := dm.qItensVALORTOTALITEM.Value + dm.qItensVALORIPI.Value;
  end;
end;

procedure TfCadastroItensMovimento.dbQtdeRealEnter(Sender: TObject);
begin
{  if dm.qItens.State in [dsInsert,dsEdit] then
     dm.qItensALIQUOTA.Value := qProdutoALIQUOTA.Value;}
end;

procedure TfCadastroItensMovimento.sbPrimeiroClick(Sender: TObject);
begin
  Erro := '';

  if DM.qItens.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020402.Enabled = true then
      begin
        if (Application.MessageBox('[00263] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          fVisaoMovimento.qVisaoItens.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( DM.qItens, Self );
          DM.qItens.Cancel;
          fVisaoMovimento.qVisaoItens.First;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( DM.qItens, Self );
         DM.qItens.Cancel;
         fVisaoMovimento.qVisaoItens.First;
      end;
    end;
  end
  else
  begin
    fVisaoMovimento.qVisaoItens.First;
  end;
   sbPeso.Visible := verifica( dm.qMovimentoSTATUS.AsString ); 
end;

procedure TfCadastroItensMovimento.sbAnteriorClick(Sender: TObject);
begin
  Erro := '';

  if DM.qItens.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020402.Enabled = true then
      begin
        if (Application.MessageBox('[00263] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          fVisaoMovimento.qVisaoItens.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( DM.qItens, Self );
          DM.qItens.Cancel;
          fVisaoMovimento.qVisaoItens.Prior;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( DM.qItens, Self );
         DM.qItens.Cancel;
         fVisaoMovimento.qVisaoItens.Prior;
      end;
    end;
  end
  else
  begin
    fVisaoMovimento.qVisaoItens.Prior;
  end;
   sbPeso.Visible := verifica( dm.qMovimentoSTATUS.AsString ); 
end;

procedure TfCadastroItensMovimento.sbProximoClick(Sender: TObject);
begin
  Erro := '';

  if DM.qItens.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020402.Enabled = true then
      begin
        if (Application.MessageBox('[00263] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          fVisaoMovimento.qVisaoItens.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( DM.qItens, Self );
          DM.qItens.Cancel;
          fVisaoMovimento.qVisaoItens.Next;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( DM.qItens, Self );
         DM.qItens.Cancel;
         fVisaoMovimento.qVisaoItens.Next;
      end;
    end;
  end
  else
  begin
    fVisaoMovimento.qVisaoItens.Next;
  end;
   sbPeso.Visible := verifica( dm.qMovimentoSTATUS.AsString ); 
end;

procedure TfCadastroItensMovimento.sbUltimoClick(Sender: TObject);
begin
  Erro := '';

  if DM.qItens.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020402.Enabled = true then
      begin
        if (Application.MessageBox('[00263] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          fVisaoMovimento.qVisaoItens.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( DM.qItens, Self );
          DM.qItens.Cancel;
          fVisaoMovimento.qVisaoItens.Last;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( DM.qItens, Self );
         DM.qItens.Cancel;
         fVisaoMovimento.qVisaoItens.Last;
      end;
    end;
  end
  else
  begin
    fVisaoMovimento.qVisaoItens.Last;
  end;
   sbPeso.Visible := verifica( dm.qMovimentoSTATUS.AsString );  
end;

procedure TfCadastroItensMovimento.tsLoteShow(Sender: TObject);
begin
  if DM.qItensQUANTIDADE.Value = 0 then
  BEGIN
    Application.MessageBox( ' [01098] - Aviso: Quantidade deve ser informada! ','CRMi', MB_OK+MB_ICONINFORMATION );
    PageControl1.ActivePage := tsIdentificacao;
    exit;
  END;
end;

procedure TfCadastroItensMovimento.sbPesoClick(Sender: TObject);
begin
  dm.qControleBalanca.Close;
  dm.qControleBalanca.Params[0].Value := fMain.Empresa;
  dm.qControleBalanca.Params[1].Value := dm.qItensIDPESAGEM.AsInteger;
  dm.qControleBalanca.Open;

  fMain.codloc := DM.qItensCODLOC.AsString;

  fMain.Movimento := 'ENTRADA';

  if dm.qItensIDPESAGEM.AsInteger = 0 then
      DM.qControleBalanca.Append;

  if fCadastroControleBalanca = nil then
  begin
    Application.CreateForm( TfCadastroControleBalanca, fCadastroControleBalanca );
    fMain.AdicionaMenu( fCadastroControleBalanca );
    fCadastroControleBalanca.Show;
  end
  else
    fCadastroControleBalanca.Show;
end;

function TfCadastroItensMovimento.verifica(status: string): boolean;
begin
   if status = 'P' then
   begin
     if fmain.A050501.Enabled then
        result := true
     else
        result := false;
   end
   else
     result := false;
end;

procedure TfCadastroItensMovimento.JvDBLookupCombo2Enter(Sender: TObject);
begin
  qNat.Close;
  qNat.Params[0].Value := fMain.Empresa;
  qNat.SQL[10] := ' ORDER BY CODNAT ';
  qNat.Open;
end;

procedure TfCadastroItensMovimento.JvDBLookupCombo1Enter(Sender: TObject);
begin
  qNat.Close;
  qNat.Params[0].Value := fMain.Empresa;
  qNat.SQL[10] := ' ORDER BY NOME ';
  qNat.Open;
end;

procedure TfCadastroItensMovimento.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_F2 then
     btNovoClick( sender );

  if Key = VK_F3 then
     btSalvarClick( sender );

  if Key = VK_F5 then
     btCancelarClick( sender );

  if Key = VK_F6 then
     btOKClick( sender );

  if Key = VK_F9 then
     btSairClick( sender );
end;

procedure TfCadastroItensMovimento.JvDBLookupCombo3Enter(Sender: TObject);
begin
  qryTprdLoc.Close;
  qryTprdLoc.Params[0].Value := fMain.Empresa;
  qryTprdLoc.Params[1].Value := DM.qMovimentoCODFILIAL.AsInteger;
  qryTprdLoc.SQL[10] := ' ORDER BY CODLOC ';
  qryTprdLoc.Open;
end;

procedure TfCadastroItensMovimento.JvDBLookupCombo4Enter(Sender: TObject);
begin
  qryTprdLoc.Close;
  qryTprdLoc.Params[0].Value := fMain.Empresa;
  qryTprdLoc.Params[1].Value := DM.qMovimentoCODFILIAL.AsInteger;
  qryTprdLoc.SQL[10] := ' ORDER BY NOME ';
  qryTprdLoc.Open;
end;

procedure TfCadastroItensMovimento.lcbCalcrioChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( DM.qMovimento, Self );

  IF DM.qItens.State IN [dsEdit, dsInsert] then
  begin
{    if DM.qMovimentoCODFILIAL.Value = 1 then
       DM.qItensALIQUOTA.Value := qProdutoALIQUOTA.Value
    else
       DM.qItensALIQUOTA.Value := 0;

    DM.qItensCODTB3FAT.Value := qProdutoCODTB3FAT.Value;  }
    DM.qItensPRECOUNITARIO.Value := qcalcPRECO1.Value;

    dm.qItensCODUND.Value := qcalcCODUNDCONTROLE.Value ;
    DM.qItensPRECOUNITARIO.Value := qcalcPRECO1.Value;
    DM.qItensIDPRD2.Value := inttostr( qcalcIDPRD.Value );
  end;
end;

procedure TfCadastroItensMovimento.lcbnomecalcChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( DM.qMovimento, Self );

  IF DM.qItens.State IN [dsEdit, dsInsert] then
  begin
{    if DM.qMovimentoCODFILIAL.Value = 1 then
       DM.qItensALIQUOTA.Value := qProdutoALIQUOTA.Value
    else
       DM.qItensALIQUOTA.Value := 0;

    DM.qItensCODTB3FAT.Value := qProdutoCODTB3FAT.Value;  }
    DM.qItensPRECOUNITARIO.Value := qcalcPRECO1.Value;

    dm.qItensCODUND.Value := qcalcCODUNDCONTROLE.Value ;
    DM.qItensPRECOUNITARIO.Value := qcalcPRECO1.Value;
    DM.qItensIDPRD2.Value := inttostr( qcalcIDPRD.Value );
  end;
end;

procedure TfCadastroItensMovimento.lcbCalcrioEnter(Sender: TObject);
begin
   qcalc.Close;
   qcalc.Params[0].Value := fMain.Empresa;
   qcalc.SQL[24] := 'ORDER BY CODIGOPRD';
   qcalc.Open;
end;

procedure TfCadastroItensMovimento.lcbnomecalcEnter(Sender: TObject);
begin
   qcalc.Close;
   qcalc.Params[0].Value := fMain.Empresa;
   qcalc.SQL[24] := 'ORDER BY NOMEFANTASIA';
   qcalc.Open;
end;

procedure TfCadastroItensMovimento.DBEdit1Change(Sender: TObject);
begin
   if dm.qItens.State in [ dsEdit, dsInsert ] then
      
end;

end.

