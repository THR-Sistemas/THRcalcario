unit uCadastroMotorista;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, DBLookupEh, ToolEdit, DBGridEh,
  JvExControls, JvComponent, JvSpeedButton, JvDBLookup, JvExMask,
  JvToolEdit, JvDBControls, AdvGlowButton, AdvToolBar, Menus, GridsEh,
  ComCtrls;

type
  TfCadastroMotorista = class(TForm)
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
    tsIndent: TTabSheet;
    tsVeiculos: TTabSheet;
    lcbCodCidade: TJvDBLookupCombo;
    dbBairro: TDBEdit;
    dbrua: TDBEdit;
    DBEdit1: TDBEdit;
    dbCertificado: TDBEdit;
    dbRG: TDBEdit;
    dbCPF: TDBEdit;
    dbNome: TDBEdit;
    dbIdentificador: TDBEdit;
    Label1: TLabel;
    Label10: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label12: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label11: TLabel;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar3: TAdvToolBar;
    adNovo: TAdvGlowButton;
    adAlterar: TAdvGlowButton;
    adAtualizar: TAdvGlowButton;
    adExcluir: TAdvGlowButton;
    adEditar: TAdvGlowButton;
    dbgGrid: TDBGridEh;
    pCadastro: TPanel;
    Label7: TLabel;
    Label17: TLabel;
    lcbCodVeiculo: TJvDBLookupCombo;
    lcbNomeVeiculo: TJvDBLookupCombo;
    lcbNomeMotorista: TJvDBLookupCombo;
    lcdCodMotorista: TJvDBLookupCombo;
    Panel1: TPanel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
    Label4: TLabel;
    JvDBLookupCombo1: TJvDBLookupCombo;
    cbok: TSpeedButton;
    cbSair: TSpeedButton;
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
    procedure adNovoClick(Sender: TObject);
    procedure tsVeiculosShow(Sender: TObject);
    procedure adEditarClick(Sender: TObject);
    procedure adExcluirClick(Sender: TObject);
    procedure adAtualizarClick(Sender: TObject);
    procedure adAlterarClick(Sender: TObject);
    procedure cbOkClick(Sender: TObject);
    procedure cbSairClick(Sender: TObject);
    procedure lcbCodVeiculoEnter(Sender: TObject);
    procedure lcbNomeVeiculoEnter(Sender: TObject);
    procedure lcdCodMotoristaEnter(Sender: TObject);
    procedure lcbNomeMotoristaEnter(Sender: TObject);
    procedure dbCPFExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCadastroMotorista: TfCadastroMotorista;
  Erro : string;

implementation

uses uDM, udmMotorista, uMain, uFuncCustom, uVisaoMotorista,
  uConfiguraColuna;

{$R *.dfm}

procedure TfCadastroMotorista.btNovoClick(Sender: TObject);
begin
  if dmMotorista.qCadastro.State in [dsEdit, dsInsert] then
  begin
    IF fMain.A020402.Enabled then
    begin
      if (Application.MessageBox('[00260] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        btSalvarClick( sender );
        dmMotorista.qCadastro.Append;
      end
      else
      begin
        dmMotorista.qCadastro.Cancel;
        dmMotorista.qCadastro.Append;
      end;
    end
    else
    begin
      dmMotorista.qCadastro.Cancel;
      dmMotorista.qCadastro.Append;
    end;
  end
  else
  begin
      dmMotorista.qCadastro.Append;
  end;

end;

procedure TfCadastroMotorista.btSalvarClick(Sender: TObject);
var campo : string;
begin

  Erro := '';
  VerificaCampos( sender );

  if (Erro = '') and (dmMotorista.qCadastro.State in [dsEdit, dsInsert]) then
  begin

    dmMotorista.qCadastroCODCOLIGADA.Value := fMain.Empresa;

    if dmMotorista.qCadastro.State in [dsInsert] then
    begin
       dmMotorista.qCadastroCODMOTORISTA.Value := ZerosEsq(IntToStr(valorAutomatico('IDMOTORISTA', 'C')),6);
    end;

    campo := dmMotorista.qCadastroCODMOTORISTA.Value;

    fMain.MudaFonteTiraGrifado( dmMotorista.qCadastro, Self );

    dmMotorista.qCadastro.Post;

    IF FormAtivo(fVisaoMotorista) then
       fVisaoMotorista.sbAtualizarClick( sender );

    dmMotorista.qVisao.Locate('CODMOTORISTA', campo, [loCaseInsensitive, loPartialKey]);
  end;
end;

procedure TfCadastroMotorista.btCancelarClick(Sender: TObject);
begin
  if dmMotorista.qCadastro.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('[00261] - Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      fMain.MudaFonteTiraGrifado( dmMotorista.qCadastro, Self );
      dmMotorista.qCadastro.Cancel;
    end;
  end;

end;

procedure TfCadastroMotorista.btSairClick(Sender: TObject);
var botao : integer;
begin
  if dmMotorista.qCadastro.State in [dsEdit, dsInsert] then
  begin
    if fMain.A020402.Enabled = true then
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
        dmMotorista.qCadastro.Cancel;
        Self.Close;
      end;
    end
    else
    begin
      dmMotorista.qCadastro.Cancel;
      Self.Close;
    end
  end
  else
  begin
    dmMotorista.qCadastro.Cancel;
    Self.Close;
  end;

end;

procedure TfCadastroMotorista.sbPrimeiroClick(Sender: TObject);
begin
  Erro := '';

  if dmMotorista.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020402.Enabled = true then
      begin
        if (Application.MessageBox('[00263] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmMotorista.qVisao.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmMotorista.qCadastro, Self );
          dmMotorista.qCadastro.Cancel;
          dmMotorista.qVisao.First;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmMotorista.qCadastro, Self );
         dmMotorista.qCadastro.Cancel;
         dmMotorista.qVisao.First;
      end;
    end;
  end
  else
  begin
    dmMotorista.qVisao.First;
  end;
end;

procedure TfCadastroMotorista.sbAnteriorClick(Sender: TObject);
begin
  Erro := '';

  if dmMotorista.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020402.Enabled = true then
      begin
        if (Application.MessageBox('[00264] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmMotorista.qVisao.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmMotorista.qCadastro, Self );
          dmMotorista.qCadastro.Cancel;
          dmMotorista.qVisao.Prior;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmMotorista.qCadastro, Self );
         dmMotorista.qCadastro.Cancel;
         dmMotorista.qVisao.Prior;
      end;
    end;
  end
  else
  begin
    dmMotorista.qVisao.Prior;
  end;
end;

procedure TfCadastroMotorista.sbProximoClick(Sender: TObject);
begin
  Erro := '';

  if dmMotorista.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020402.Enabled = true then
      begin
        if (Application.MessageBox('[00265] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmMotorista.qVisao.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmMotorista.qCadastro, Self );
          dmMotorista.qCadastro.Cancel;
          dmMotorista.qVisao.Next;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmMotorista.qCadastro, Self );
         dmMotorista.qCadastro.Cancel;
         dmMotorista.qVisao.Next;
      end;
    end;
  end
  else
  begin
    dmMotorista.qVisao.Next;
  end;
end;

procedure TfCadastroMotorista.sbUltimoClick(Sender: TObject);
begin
  Erro := '';

  if dmMotorista.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020402.Enabled = true then
      begin
        if (Application.MessageBox('[00266] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmMotorista.qVisao.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmMotorista.qCadastro, Self );
          dmMotorista.qCadastro.Cancel;
          dmMotorista.qVisao.Last;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmMotorista.qCadastro, Self );
         dmMotorista.qCadastro.Cancel;
         dmMotorista.qVisao.Last;
      end;
    end;
  end
  else
  begin
    dmMotorista.qVisao.Last;
  end;
end;

procedure TfCadastroMotorista.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fCadastroMotorista );
  fCadastroMotorista := nil;
  Action := caFree;
end;

procedure TfCadastroMotorista.btOKClick(Sender: TObject);
begin
  btSairClick( sender );
end;

procedure TfCadastroMotorista.FormShow(Sender: TObject);
begin

   if fMain.A020401.Enabled = false then
      btNovo.Enabled := false;

   if fMain.A020402.Enabled = false then
      btSalvar.Enabled := false;

   DM.qParTotal.Close;
   DM.qParTotal.Params[0].Value := fMain.Empresa;
   DM.qParTotal.Open;

   dmMotorista.qTra.Close;
   dmMotorista.qTra.Params[0].Value := fMain.Empresa;
   dmMotorista.qTra.Open;

   dmMotorista.qEtd.Close;
   dmMotorista.qEtd.Open;

   CarregaGrid( dbgGrid );
end;

procedure TfCadastroMotorista.VerificaCampos(Sender: TObject);
begin
  IF dbNome.Text     = '' then Erro := Erro + 'Nome' + Chr(10);

  If Erro <> '' Then
  Begin
     MessageDlg('[00267] - Aviso: O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
     dbNome.SetFocus;
  end;
end;

procedure TfCadastroMotorista.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroMotorista.dbIdentificadorChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmMotorista.qCadastro, Self );
end;

procedure TfCadastroMotorista.dbIdentificadorMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
 NomeCampoForm(Self, dmMotorista.qCadastro, TDBEdit(Sender).Name, TDBEdit(Sender).Hint);
end;

procedure TfCadastroMotorista.lcbCodBemEnter(Sender: TObject);
begin
   dmMotorista.qTra.Close;
   dmMotorista.qTra.Params[0].Value := fMain.Empresa;
   dmMotorista.qTra.SQL[10] := 'ORDER BY CODTRA';
   dmMotorista.qTra.Open;
end;

procedure TfCadastroMotorista.lcbDescEquipamentoEnter(
  Sender: TObject);
begin
   dmMotorista.qTra.Close;
   dmMotorista.qTra.Params[0].Value := fMain.Empresa;
   dmMotorista.qTra.SQL[10] := 'ORDER BY NOME';
   dmMotorista.qTra.Open;
end;

procedure TfCadastroMotorista.lcbCodBemMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, dmMotorista.qCadastro, TJvDBLookupCombo(Sender).Name, TJvDBLookupCombo(Sender).Hint);
end;

procedure TfCadastroMotorista.dbDataMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, dmMotorista.qCadastro, TJvDBDateEdit(Sender).Name, TJvDBDateEdit(Sender).Hint);
end;

procedure TfCadastroMotorista.adNovoClick(Sender: TObject);
begin
  dmMotorista.qTransportadora.Close;
  dmMotorista.qTransportadora.Params[0].Value := fMain.Empresa;
  dmMotorista.qTransportadora.Open;

  dmMotorista.qVeiculo.Close;
  dmMotorista.qVeiculo.Params[0].Value := fMain.Empresa;
  dmMotorista.qVeiculo.Open;

  dmMotorista.qCadastroVeiculo.Close;
  dmMotorista.qCadastroVeiculo.Open;

  dmMotorista.qCadastroVeiculo.Append;

  pCadastro.Visible := TRUE;

  dbgGrid.Enabled := False;

  AdvDockPanel1.Enabled := False;
end;

procedure TfCadastroMotorista.tsVeiculosShow(Sender: TObject);
begin
  dmMotorista.qVisaoVeiculo.Close;
  dmMotorista.qVisaoVeiculo.Params[0].Value := fMain.Empresa;
  dmMotorista.qVisaoVeiculo.Params[1].Value := dmMotorista.qVisaoCODMOTORISTA.AsString;
  dmMotorista.qVisaoVeiculo.Open;
end;

procedure TfCadastroMotorista.adEditarClick(Sender: TObject);
begin
  dmMotorista.qCadastroVeiculo.Close;
  dmMotorista.qCadastroVeiculo.Params[0].Value := fMain.Empresa ;
  dmMotorista.qCadastroVeiculo.Params[1].Value := dmMotorista.qVisaoVeiculoCODTRANSPORTADORA.AsString;
  dmMotorista.qCadastroVeiculo.Params[2].Value := dmMotorista.qVisaoVeiculoCODMOTORISTA.AsString;
  dmMotorista.qCadastroVeiculo.Params[3].Value := dmMotorista.qVisaoVeiculoIDVEICULO.AsInteger;
  dmMotorista.qCadastroVeiculo.Open;

  pCadastro.Visible := TRUE;

  dbgGrid.Enabled := False;

  AdvDockPanel1.Enabled := False;
end;

procedure TfCadastroMotorista.adExcluirClick(Sender: TObject);
begin
  if ( Application.MessageBox( 'Aviso: Deseja Realmente Exluir ?', 'CRMi', MB_YESNO or MB_ICONQUESTION ) =  mrYes ) then
  begin
    dm.QAux.Close;
    dm.QAux.SQL.Clear;
    dm.QAux.SQL.Add( 'DELETE CRMVEICULOTRANSPORTADORA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND CODTRANSPORTADORA = ' + QuotedStr( dmMotorista.qVisaoVeiculoCODTRANSPORTADORA.AsString ) );
    DM.QAux.SQL.Add( ' AND CODMOTORISTA = ' + QuotedStr( dmMotorista.qVisaoVeiculoCODMOTORISTA.AsString )  );
    DM.QAux.SQL.Add( ' AND IDVEICULO = ' + IntToStr( dmMotorista.qVisaoVeiculoIDVEICULO.AsInteger ) );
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

procedure TfCadastroMotorista.adAtualizarClick(Sender: TObject);
begin
  tsVeiculosShow(Self);
end;

procedure TfCadastroMotorista.adAlterarClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtual := dbgGrid;
  fConfiguraColuna.ShowModal;
end;

procedure TfCadastroMotorista.cbOkClick(Sender: TObject);
begin
  try
  begin
    if ( dmMotorista.qCadastroVeiculo.State in [ dsEdit, dsInsert ] ) then
    begin
      if lcbCodVeiculo.Text = '' then
      begin
        Application.MessageBox( 'Aviso: Informe o Veículo a Vincular!','CRMi', MB_OK or MB_ICONASTERISK );
        lcbCodVeiculo.SetFocus;
        Exit;
      end;

      if lcdCodMotorista.Text = '' then
      begin
        Application.MessageBox( 'Aviso: Informe o Motorista a Vincular!','CRMi', MB_OK or MB_ICONASTERISK );
        lcdCodMotorista.SetFocus;
        Exit;
      end;

      dmMotorista.qCadastroVeiculo.Post;
    end;

    pCadastro.Visible := false;

    dbgGrid.Enabled := True;

    AdvDockPanel1.Enabled := True;

    adAtualizarClick( Self );    
  end;
  except On E:EDBEngineError Do
    begin
      Application.MessageBox( PChar(' Aviso: Erro ao Incluir o Registro! '+#13+'Contate o Administrador e informe o seguinte erro:'+#13+ e.message ) , 'CRMi',MB_OK or MB_ICONERROR );
    end;
  end;

end;

procedure TfCadastroMotorista.cbSairClick(Sender: TObject);
begin
  if ( dmMotorista.qCadastroVeiculo.State in [ dsEdit, dsInsert ] ) then
  begin
    IF ( Application.MessageBox( 'Aviso: Deseja cancelar as alterações?','CRMi', MB_YESNO or MB_ICONQUESTION ) = mrNo ) then
        Exit;
  end;
  pCadastro.Visible := false;

  dbgGrid.Enabled := True;

  AdvDockPanel1.Enabled := True;
end;

procedure TfCadastroMotorista.lcbCodVeiculoEnter(Sender: TObject);
begin
  dmMotorista.qVeiculo.Close;
  dmMotorista.qVeiculo.Params[0].Value := fMain.Empresa;
  dmMotorista.qVeiculo.SQL[10] := ' ORDER BY IDVEICULO ';
  dmMotorista.qVeiculo.Open;
end;

procedure TfCadastroMotorista.lcbNomeVeiculoEnter(Sender: TObject);
begin
  dmMotorista.qVeiculo.Close;
  dmMotorista.qVeiculo.Params[0].Value := fMain.Empresa;
  dmMotorista.qVeiculo.SQL[10] := ' ORDER BY DESCRICAO ';
  dmMotorista.qVeiculo.Open;
end;

procedure TfCadastroMotorista.lcdCodMotoristaEnter(Sender: TObject);
begin
  dmMotorista.qTransportadora.Close;
  dmMotorista.qTransportadora.Params[0].Value := fMain.Empresa;
  dmMotorista.qTransportadora.SQL[10] := ' ORDER BY CODTRANSPORTADORA ';
  dmMotorista.qTransportadora.Open;
end;

procedure TfCadastroMotorista.lcbNomeMotoristaEnter(Sender: TObject);
begin
  dmMotorista.qTransportadora.Close;
  dmMotorista.qTransportadora.Params[0].Value := fMain.Empresa;
  dmMotorista.qTransportadora.SQL[10] := ' ORDER BY NOME ';
  dmMotorista.qTransportadora.Open;
end;

procedure TfCadastroMotorista.dbCPFExit(Sender: TObject);
begin
  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMMOTORISTA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND CPF = ' + QuotedStr( dbCPF.Text ) );
  DM.QAux.Open;

  IF NOT DM.QAux.IsEmpty THEN
  BEGIN
    Application.MessageBox( ' Aviso: Cnpj já Cadastrado nessa Coligada! ','CRMi', MB_OK or MB_ICONHAND );
    dbCPF.SetFocus;
    Exit;
  END;
end;

end.


