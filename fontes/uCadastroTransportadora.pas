unit uCadastroTransportadora;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, DBLookupEh, ToolEdit, DBGridEh,
  JvExControls, JvComponent, JvSpeedButton, JvDBLookup, JvExMask,
  JvToolEdit, JvDBControls, AdvGlowButton, AdvToolBar, ComCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter,
  GridsEh, Menus;

type
  TfCadastroTransportadora = class(TForm)
    pCheque: TPanel;
    Panel2: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    sbPrimeiro: TAdvToolBarButton;
    sbAnterior: TAdvToolBarButton;
    sbProximo: TAdvToolBarButton;
    sbUltimo: TAdvToolBarButton;
    AdvToolBar2: TAdvToolBar;
    btNovo: TAdvGlowButton;
    btSalvar: TAdvGlowButton;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    btSair: TAdvGlowButton;
    PageControl1: TPageControl;
    tsIdent: TTabSheet;
    tsVeiculos: TTabSheet;
    Panel1: TPanel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
    dbBairro: TDBEdit;
    Label3: TLabel;
    dbrua: TDBEdit;
    Label9: TLabel;
    lcbCodCidade: TJvDBLookupCombo;
    Label11: TLabel;
    DBEdit1: TDBEdit;
    Label12: TLabel;
    DBEdit2: TDBEdit;
    Label4: TLabel;
    dbCertificado: TDBEdit;
    Label8: TLabel;
    dbRG: TDBEdit;
    Label6: TLabel;
    dbCPF: TDBEdit;
    Label5: TLabel;
    Label2: TLabel;
    dbIdentificador: TDBEdit;
    Label1: TLabel;
    dbNome: TDBEdit;
    Label10: TLabel;
    pCadastro: TPanel;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar3: TAdvToolBar;
    adNovo: TAdvGlowButton;
    adAlterar: TAdvGlowButton;
    adAtualizar: TAdvGlowButton;
    adExcluir: TAdvGlowButton;
    adEditar: TAdvGlowButton;
    lcbCodVeiculo: TJvDBLookupCombo;
    lcbNomeVeiculo: TJvDBLookupCombo;
    Label7: TLabel;
    dbgGrid: TDBGridEh;
    JvDBLookupCombo1: TJvDBLookupCombo;
    qCliente: TQuery;
    qClienteCODCFO: TStringField;
    qClienteNOME: TStringField;
    qClienteNOMEFANTASIA: TStringField;
    qClienteTELEFONE: TStringField;
    qClienteFAX: TStringField;
    qClienteEMAIL: TStringField;
    qClienteCODCOLIGADA: TSmallintField;
    qClienteCGCCFO: TStringField;
    qClienteCIDADE: TStringField;
    qClienteCODETD: TStringField;
    qClienteATIVO: TSmallintField;
    qClienteCFOIMOB: TSmallintField;
    dsCliente: TDataSource;
    Label17: TLabel;
    lcbCliente: TJvDBLookupCombo;
    JvDBLookupCombo5: TJvDBLookupCombo;
    cbok: TSpeedButton;
    cbSair: TSpeedButton;
    Label18: TLabel;
    lcdCodMotorista: TJvDBLookupCombo;
    lcbNomeMotorista: TJvDBLookupCombo;
    DBEdit3: TDBEdit;
    Label19: TLabel;
    DBCheckBox1: TDBCheckBox;
    Label20: TLabel;
    lcbTTRA: TJvDBLookupCombo;
    lcbTTRA2: TJvDBLookupCombo;
    qTTRA: TQuery;
    dsTTRA: TDataSource;
    qTTRACODTRA: TStringField;
    qTTRANOME: TStringField;
    qTTRANOMEFANTASIA: TStringField;
    Label21: TLabel;
    JvDBLookupCombo2: TJvDBLookupCombo;
    JvDBLookupCombo3: TJvDBLookupCombo;
    Label22: TLabel;
    JvDBLookupCombo4: TJvDBLookupCombo;
    JvDBLookupCombo6: TJvDBLookupCombo;
    qTCPG: TQuery;
    dsTCPG: TDataSource;
    qTCPGCODCPG: TStringField;
    qTCPGNOME: TStringField;
    dsGCCUSTO: TDataSource;
    qGCCUSTO: TQuery;
    qGCCUSTOCODCCUSTO: TStringField;
    qGCCUSTONOME: TStringField;
    procedure btNovoClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure sbPrimeiroClick(Sender: TObject);
    procedure sbAnteriorClick(Sender: TObject);
    procedure sbProximoClick(Sender: TObject);
    procedure sbUltimoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btOKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure VerificaCampos(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbIdentificadorChange(Sender: TObject);
    procedure dbIdentificadorMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure lcbCodBemEnter(Sender: TObject);
    procedure lcbDescEquipamentoEnter(Sender: TObject);
    procedure lcbCodBemMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure dbDataMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure tsVeiculosShow(Sender: TObject);
    procedure adAlterarClick(Sender: TObject);
    procedure adAtualizarClick(Sender: TObject);
    procedure adExcluirClick(Sender: TObject);
    procedure adEditarClick(Sender: TObject);
    procedure adNovoClick(Sender: TObject);
    procedure cbOkClick(Sender: TObject);
    procedure cbSairClick(Sender: TObject);
    procedure lcbCodVeiculoEnter(Sender: TObject);
    procedure lcbNomeVeiculoEnter(Sender: TObject);
    procedure lcdCodMotoristaEnter(Sender: TObject);
    procedure lcbNomeMotoristaEnter(Sender: TObject);
    procedure dbCertificadoExit(Sender: TObject);
    procedure lcbClienteChange(Sender: TObject);
    procedure lcbClienteEnter(Sender: TObject);
    procedure JvDBLookupCombo5Enter(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCadastroTransportadora: TfCadastroTransportadora;
  Erro : string;

implementation

uses uDM, udmTransportadora, uMain, uFuncCustom, uVisaoTransportadora,
  uConfiguraColuna;

{$R *.dfm}

procedure TfCadastroTransportadora.btNovoClick(Sender: TObject);
begin
  if dmTransportadora.qCadastro.State in [dsEdit, dsInsert] then
  begin
    IF fMain.A020502.Enabled then
    begin
      if (Application.MessageBox('[00260] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        btSalvarClick( sender );
        dmTransportadora.qCadastro.Append;
      end
      else
      begin
        dmTransportadora.qCadastro.Cancel;
        dmTransportadora.qCadastro.Append;
      end;
    end
    else
    begin
      dmTransportadora.qCadastro.Cancel;
      dmTransportadora.qCadastro.Append;
    end;
  end
  else
  begin
      dmTransportadora.qCadastro.Append;
  end;

end;

procedure TfCadastroTransportadora.btSalvarClick(Sender: TObject);
var campo : string;
begin
  Erro := '';
  VerificaCampos( sender );

  if (Erro = '') and (dmTransportadora.qCadastro.State in [dsEdit, dsInsert]) then
  begin
    if dmTransportadora.qCadastro.State = dsInsert then
      dmTransportadora.qCadastroCODTRANSPORTADORA.Value := ZerosEsq(IntToStr(valorAutomatico('IDTRANSPORTADORA', 'C')),6);

    dmTransportadora.qCadastroCODCOLIGADA.Value := fMain.Empresa;

    campo := dmTransportadora.qCadastroCODTRANSPORTADORA.Value;

    fMain.MudaFonteTiraGrifado( dmTransportadora.qCadastro, Self );

    dmTransportadora.qCadastro.Post;

    IF FormAtivo(fVisaoTransporte) then
       fVisaoTransporte.sbAtualizarClick( sender );

    dmTransportadora.qVisao.Locate('CODTRANSPORTADORA', campo, [loCaseInsensitive, loPartialKey]);
  end;
end;

procedure TfCadastroTransportadora.btCancelarClick(Sender: TObject);
begin
  if dmTransportadora.qCadastro.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('[00261] - Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      fMain.MudaFonteTiraGrifado( dmTransportadora.qCadastro, Self );
      dmTransportadora.qCadastro.Cancel;
    end;
  end;

end;

procedure TfCadastroTransportadora.btSairClick(Sender: TObject);
var botao : integer;
begin
  if dmTransportadora.qCadastro.State in [dsEdit, dsInsert] then
  begin
    if fMain.A020502.Enabled = true then
    begin
      botao := Application.MessageBox('[00262] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO);
      if botao = 6 then
      begin
        btSalvarClick( sender );
        if Erro = '' then
           Self.close;
      end

      else
      if botao = 7 then
      begin
        dmTransportadora.qCadastro.Cancel;
        Self.Close;
      end;
    end
    else
    begin
      dmTransportadora.qCadastro.Cancel;
      Self.Close;
    end
  end
  else
  begin
    dmTransportadora.qCadastro.Cancel;
    Self.Close;
  end;

end;

procedure TfCadastroTransportadora.sbPrimeiroClick(Sender: TObject);
begin
  Erro := '';

  if dmTransportadora.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020502.Enabled = true then
      begin
        if (Application.MessageBox('[00263] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmTransportadora.qVisao.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTransportadora.qCadastro, Self );
          dmTransportadora.qCadastro.Cancel;
          dmTransportadora.qVisao.First;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmTransportadora.qCadastro, Self );
         dmTransportadora.qCadastro.Cancel;
         dmTransportadora.qVisao.First;
      end;
    end;
  end
  else
  begin
    dmTransportadora.qVisao.First;
  end;
end;

procedure TfCadastroTransportadora.sbAnteriorClick(Sender: TObject);
begin
  Erro := '';

  if dmTransportadora.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020502.Enabled = true then
      begin
        if (Application.MessageBox('[00264] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmTransportadora.qVisao.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTransportadora.qCadastro, Self );
          dmTransportadora.qCadastro.Cancel;
          dmTransportadora.qVisao.Prior;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmTransportadora.qCadastro, Self );
         dmTransportadora.qCadastro.Cancel;
         dmTransportadora.qVisao.Prior;
      end;
    end;
  end
  else
  begin
    dmTransportadora.qVisao.Prior;
  end;
end;

procedure TfCadastroTransportadora.sbProximoClick(Sender: TObject);
begin
  Erro := '';

  if dmTransportadora.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020502.Enabled = true then
      begin
        if (Application.MessageBox('[00265] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmTransportadora.qVisao.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTransportadora.qCadastro, Self );
          dmTransportadora.qCadastro.Cancel;
          dmTransportadora.qVisao.Next;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmTransportadora.qCadastro, Self );
         dmTransportadora.qCadastro.Cancel;
         dmTransportadora.qVisao.Next;
      end;
    end;
  end
  else
  begin
    dmTransportadora.qVisao.Next;
  end;
end;

procedure TfCadastroTransportadora.sbUltimoClick(Sender: TObject);
begin
  Erro := '';

  if dmTransportadora.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020502.Enabled = true then
      begin
        if (Application.MessageBox('[00266] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmTransportadora.qVisao.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTransportadora.qCadastro, Self );
          dmTransportadora.qCadastro.Cancel;
          dmTransportadora.qVisao.Last;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmTransportadora.qCadastro, Self );
         dmTransportadora.qCadastro.Cancel;
         dmTransportadora.qVisao.Last;
      end;
    end;
  end
  else
  begin
    dmTransportadora.qVisao.Last;
  end;
end;

procedure TfCadastroTransportadora.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fCadastroTransportadora );
  fCadastroTransportadora := nil;
  Action := caFree;
end;

procedure TfCadastroTransportadora.btOKClick(Sender: TObject);
begin
  btSairClick( sender );
end;

procedure TfCadastroTransportadora.FormShow(Sender: TObject);
begin

   if fMain.A020501.Enabled = false then
      btNovo.Enabled := false;

   if fMain.A020502.Enabled = false then
      btSalvar.Enabled := false;

   DM.qParTotal.Close;
   DM.qParTotal.Params[0].Value := fMain.Empresa;
   DM.qParTotal.Open;

   qCliente.Close;
   qCliente.Params[0].Value := fMain.Empresa;

   if DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString <> '' then
     qCliente.Open;

   qTTRA.Close;
   qTTRA.Params[0].Value := fMain.Empresa;
   qTTRA.Open;

   dmTransportadora.qMotorista.Close;
   dmTransportadora.qMotorista.Params[0].Value := fMain.Empresa;
   dmTransportadora.qMotorista.Open;

   dmTransportadora.qVeiculo.Close;
   dmTransportadora.qVeiculo.Params[0].Value := fMain.Empresa;
   dmTransportadora.qVeiculo.Open;

   dmTransportadora.qTra.Close;
   dmTransportadora.qTra.Params[0].Value := fMain.Empresa;
   dmTransportadora.qTra.Open;

   dmTransportadora.qEtd.Close;
   dmTransportadora.qEtd.Open;

   CarregaGrid( dbgGrid );   

end;

procedure TfCadastroTransportadora.VerificaCampos(Sender: TObject);
begin
//  IF lcbCodBem.Text     = '' then Erro := Erro + 'Transportadora' + Chr(10);
  IF dbNome.Text     = '' then Erro := Erro + 'Nome' + Chr(10);
  IF lcbTTRA.Text     = '' then Erro := Erro + 'Código TRA' + Chr(10);

  If Erro <> '' Then
  Begin
     MessageDlg('[00267] - Aviso: O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
//     lcbCodBem.SetFocus;
  end
end;

procedure TfCadastroTransportadora.FormKeyPress(Sender: TObject; var Key: Char);
begin
   fmain.flag_comp := false;
   fmain.flag_comp_enter := false;

   AchaComponente( Self );

  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if (Key = #13) and ( DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1 ) and
  (not fmain.flag_comp_enter) then
  begin
    Key := #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;

  if (key = #27) and not ( fmain.flag_comp ) then
     btSairClick( sender );
end;

procedure TfCadastroTransportadora.dbIdentificadorChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmTransportadora.qCadastro, Self );
end;

procedure TfCadastroTransportadora.dbIdentificadorMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
 NomeCampoForm(Self, dmTransportadora.qCadastro, TDBEdit(Sender).Name, TDBEdit(Sender).Hint);
end;

procedure TfCadastroTransportadora.lcbCodBemEnter(Sender: TObject);
begin
   dmTransportadora.qTra.Close;
   dmTransportadora.qTra.Params[0].Value := fMain.Empresa;
   dmTransportadora.qTra.SQL[10] := 'ORDER BY CODTRA';
   dmTransportadora.qTra.Open;
end;

procedure TfCadastroTransportadora.lcbDescEquipamentoEnter(
  Sender: TObject);
begin
   dmTransportadora.qTra.Close;
   dmTransportadora.qTra.Params[0].Value := fMain.Empresa;
   dmTransportadora.qTra.SQL[10] := 'ORDER BY NOME';
   dmTransportadora.qTra.Open;
end;

procedure TfCadastroTransportadora.lcbCodBemMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, dmTransportadora.qCadastro, TJvDBLookupCombo(Sender).Name, TJvDBLookupCombo(Sender).Hint);
end;

procedure TfCadastroTransportadora.dbDataMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, dmTransportadora.qCadastro, TJvDBDateEdit(Sender).Name, TJvDBDateEdit(Sender).Hint);
end;

procedure TfCadastroTransportadora.tsVeiculosShow(Sender: TObject);
begin
  dmTransportadora.qVisaoVeiculo.Close;
  dmTransportadora.qVisaoVeiculo.Params[0].Value := fMain.Empresa;
  dmTransportadora.qVisaoVeiculo.Params[1].Value := dmTransportadora.qVisaoCODTRANSPORTADORA.AsString;
  dmTransportadora.qVisaoVeiculo.Open;
end;

procedure TfCadastroTransportadora.adAlterarClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtual := dbgGrid;
  fConfiguraColuna.ShowModal;
end;

procedure TfCadastroTransportadora.adAtualizarClick(Sender: TObject);
begin
  tsVeiculosShow(Self);

  dmTransportadora.qVeiculo.Close;
  dmTransportadora.qVeiculo.Open;
end;

procedure TfCadastroTransportadora.adExcluirClick(Sender: TObject);
begin
  if ( Application.MessageBox( 'Aviso: Deseja Realmente Exluir ?', 'CRMi', MB_YESNO or MB_ICONQUESTION ) =  mrYes ) then
  begin
    dm.QAux.Close;
    dm.QAux.SQL.Clear;
    dm.QAux.SQL.Add( 'DELETE CRMVEICULOTRANSPORTADORA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND CODTRANSPORTADORA = ' + QuotedStr( dmTransportadora.qVisaoVeiculoCODTRANSPORTADORA.AsString ) );
//    DM.QAux.SQL.Add( ' AND CODMOTORISTA = ' + QuotedStr( dmTransportadora.qVisaoVeiculoCODMOTORISTA.AsString )  );
    DM.QAux.SQL.Add( ' AND IDVEICULO = ' + IntToStr( dmTransportadora.qVisaoVeiculoIDVEICULO.AsInteger ) );
    try
      DM.QAux.ExecSQL;
      Application.MessageBox( 'Aviso: Excluido com Sucesso!','CRMi',MB_OK + MB_ICONINFORMATION );

      adAtualizarClick( Self );

    except On E:EDBEngineError Do
      begin
         Application.MessageBox( PChar(' Aviso: Erro ao Excluir o Registro! '+#13+'Contate o Administrador e informe o seguinte erro:'+#13+ e.message ) , 'CRMi',MB_OK or MB_ICONERROR );
      end;
    end;
  end;
end;

procedure TfCadastroTransportadora.adEditarClick(Sender: TObject);
begin
  dmTransportadora.qCadastroVeiculo.Close;
  dmTransportadora.qCadastroVeiculo.Params[0].Value := fMain.Empresa ;
  dmTransportadora.qCadastroVeiculo.Params[1].Value := dmTransportadora.qVisaoVeiculoCODTRANSPORTADORA.AsString;
//  dmTransportadora.qCadastroVeiculo.Params[2].Value := dmTransportadora.qVisaoVeiculoCODMOTORISTA.AsString;
  dmTransportadora.qCadastroVeiculo.Params[2].Value := dmTransportadora.qVisaoVeiculoIDVEICULO.AsInteger;
  dmTransportadora.qCadastroVeiculo.Open;

  pCadastro.Visible := TRUE;

  dbgGrid.Enabled := False;

  AdvDockPanel1.Enabled := False;

end;

procedure TfCadastroTransportadora.adNovoClick(Sender: TObject);
begin
  dmTransportadora.qMotorista.Close;
  dmTransportadora.qMotorista.Params[0].Value := fMain.Empresa;
  dmTransportadora.qMotorista.Open;

  dmTransportadora.qVeiculo.Close;
  dmTransportadora.qVeiculo.Params[0].Value := fMain.Empresa;
  dmTransportadora.qVeiculo.Open;

  dmTransportadora.qCadastroVeiculo.Close;
  dmTransportadora.qCadastroVeiculo.Open;

  dmTransportadora.qCadastroVeiculo.Append;

  pCadastro.Visible := TRUE;

  dbgGrid.Enabled := False;

  AdvDockPanel1.Enabled := False;

end;

procedure TfCadastroTransportadora.cbOkClick(Sender: TObject);
var Msg : String;

  function VeiculoJaCadastrado(): Boolean;
  begin
    with DM do
    begin
      QAux.Close;
      QAux.SQL.Clear;
      QAux.SQL.Add(' SELECT * FROM CRMVEICULOTRANSPORTADORA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDVEICULO = ' + IntToStr(dmTransportadora.qVeiculoIDVEICULO.AsInteger) +
                   ' AND CODTRANSPORTADORA <> ' + QuotedStr(dmTransportadora.qCadastroCODTRANSPORTADORA.AsString));
      QAux.Open;

      Result := not QAux.IsEmpty;
    end;
  end;

  function VeiculoJaCadastradoOutraTransp(): Boolean;
  begin
    with DM do
    begin
      QAux.Close;
      QAux.SQL.Clear;
      QAux.SQL.Add(' SELECT * FROM CRMVEICULOTRANSPORTADORA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   ' AND IDVEICULO = ' + IntToStr(dmTransportadora.qVeiculoIDVEICULO.AsInteger) +
                   ' AND CODTRANSPORTADORA = ' + QuotedStr(dmTransportadora.qCadastroCODTRANSPORTADORA.AsString));
      QAux.Open;

      Result := not QAux.IsEmpty;
    end;
  end;
begin
  try
  begin
    if ( dmTransportadora.qCadastroVeiculo.State in [ dsEdit, dsInsert ] ) then
    begin
      if lcbCodVeiculo.Text = '' then
      begin
        Application.MessageBox( 'Aviso: Informe o Veículo a Vincular!','CRMi', MB_OK or MB_ICONASTERISK );
        lcbCodVeiculo.SetFocus;
        Exit;
      end;(*
      else if VeiculoJaCadastrado then
      begin
        Application.MessageBox( 'Aviso: Veículo já cadastrado para outra Transportadora!','CRMi', MB_OK or MB_ICONASTERISK );
        lcbCodVeiculo.SetFocus;
        Exit;
      end
      else if VeiculoJaCadastradoOutraTransp then
      begin
        Application.MessageBox( 'Aviso: Veículo já cadastrado para esta Transportadora!','CRMi', MB_OK or MB_ICONASTERISK );
        lcbCodVeiculo.SetFocus;
        Exit;
      end; *)

{      if lcdCodMotorista.Text = '' then
      begin
        Application.MessageBox( 'Aviso: Informe o Motorista a Vincular!','CRMi', MB_OK or MB_ICONASTERISK );
        lcdCodMotorista.SetFocus;
        Exit;
      end;
 }
      dmTransportadora.qCadastroVeiculo.Post;
    end;

    pCadastro.Visible := false;

    dbgGrid.Enabled := True;

    AdvDockPanel1.Enabled := True;

    adAtualizarClick( Self );    
  end;
  except On E:EDBEngineError Do
    begin
      Msg := e.Message;
      
      if Pos('IX_VEICULOTRANSPORTADORA', Msg) <> 0 then
        Application.MessageBox( PChar(' Aviso: Veículo já cadastrado para esta ou outra transportadora!') , 'CRMi',MB_OK or MB_ICONWARNING )
      else
        Application.MessageBox( PChar(' Aviso: Erro ao Incluir o Registro! '+#13+'Contate o Administrador e informe o seguinte erro:'+#13+ e.message ) , 'CRMi',MB_OK or MB_ICONERROR );
    end;
  end;

end;

procedure TfCadastroTransportadora.cbSairClick(Sender: TObject);
begin
  if ( dmTransportadora.qCadastroVeiculo.State in [ dsEdit, dsInsert ] ) then
  begin
    IF ( Application.MessageBox( 'Aviso: Deseja cancelar as alterações?','CRMi', MB_YESNO or MB_ICONQUESTION ) = mrNo ) then
        Exit;
  end;
  pCadastro.Visible := false;

  dbgGrid.Enabled := True;

  AdvDockPanel1.Enabled := True;

end;

procedure TfCadastroTransportadora.lcbCodVeiculoEnter(Sender: TObject);
begin
  dmTransportadora.qVeiculo.Close;
  dmTransportadora.qVeiculo.Params[0].Value := fMain.Empresa;
  dmTransportadora.qVeiculo.SQL[10] := ' ORDER BY PLACA ';
  dmTransportadora.qVeiculo.Open;
end;

procedure TfCadastroTransportadora.lcbNomeVeiculoEnter(Sender: TObject);
begin
  dmTransportadora.qVeiculo.Close;
  dmTransportadora.qVeiculo.Params[0].Value := fMain.Empresa;
  dmTransportadora.qVeiculo.SQL[10] := ' ORDER BY DESCRICAO ';
  dmTransportadora.qVeiculo.Open;
end;

procedure TfCadastroTransportadora.lcdCodMotoristaEnter(Sender: TObject);
begin
  dmTransportadora.qMotorista.Close;
  dmTransportadora.qMotorista.Params[0].Value := fMain.Empresa;
  dmTransportadora.qMotorista.SQL[10] := ' ORDER BY CODMOTORISTA ';
  dmTransportadora.qMotorista.Open;
end;

procedure TfCadastroTransportadora.lcbNomeMotoristaEnter(Sender: TObject);
begin
  dmTransportadora.qMotorista.Close;
  dmTransportadora.qMotorista.Params[0].Value := fMain.Empresa;
  dmTransportadora.qMotorista.SQL[10] := ' ORDER BY NOME ';
  dmTransportadora.qMotorista.Open;
end;

procedure TfCadastroTransportadora.dbCertificadoExit(Sender: TObject);
begin
  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMTRANSPORTADORA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND CNPJ = ' + QuotedStr( dbCPF.Text ) );
  DM.QAux.Open;

  IF NOT DM.QAux.IsEmpty THEN
  BEGIN
    Application.MessageBox( ' Aviso: Cnpj já Cadastrado nessa Coligada! ','CRMi', MB_OK or MB_ICONHAND );
    dbCPF.SetFocus;
    Exit;
  END;
end;

procedure TfCadastroTransportadora.lcbClienteChange(Sender: TObject);
begin
   dmTransportadora.qCadastroCODCOLCFO.AsInteger := qClienteCODCOLIGADA.AsInteger;
end;

procedure TfCadastroTransportadora.lcbClienteEnter(Sender: TObject);
begin
  qCliente.Close;
  qCliente.Params[0].Value := fMain.Empresa;
  qCliente.SQL[10] := ' ORDER BY CODCFO ';
  qCliente.Open;
end;

procedure TfCadastroTransportadora.JvDBLookupCombo5Enter(Sender: TObject);
begin
  qCliente.Close;
  qCliente.Params[0].Value := fMain.Empresa;
  qCliente.SQL[10] := ' ORDER BY NOME ';
  qCliente.Open;
end;

procedure TfCadastroTransportadora.FormKeyDown(Sender: TObject;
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

procedure TfCadastroTransportadora.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;

  qTCPG.Close;
  qTCPG.Params[0].AsInteger := fMain.Empresa;

  qGCCUSTO.Close;
  qGCCUSTO.Params[0].AsInteger := fMain.Empresa;

  if Trim(DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString) <> '' then
  begin
    qTCPG.Open;
    qGCCUSTO.Open;
  end;
end;

end.


