unit untCadastroAmarracao;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, DBCtrls, Buttons, RXCtrls, ExtCtrls, DB, DBTables,
  JvExControls, JvDBLookup, AdvGlowButton, AdvToolBar;

type
  TfrmCadatroAmarracao = class(TForm)
    Panel2: TPanel;
    AdvDockPanel1: TAdvDockPanel;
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
    Label1: TLabel;
    dbIdent: TDBEdit;
    Label2: TLabel;
    dbDescricao: TDBEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    lcbCodigoPrd: TJvDBLookupCombo;
    lcbNomeProduto: TJvDBLookupCombo;
    lcbCodTcf: TJvDBLookupCombo;
    lcbNomeTCF: TJvDBLookupCombo;
    JvDBLookupCombo1: TJvDBLookupCombo;
    JvDBLookupCombo2: TJvDBLookupCombo;
    lcbNat: TJvDBLookupCombo;
    lcbNomeNat: TJvDBLookupCombo;
    Label6: TLabel;
    RadioGroup1: TRadioGroup;
    dbEstado: TDBEdit;
    Label7: TLabel;
    lcbTipoNf: TJvDBLookupCombo;
    lcbDescrTipoNf: TJvDBLookupCombo;
    Label8: TLabel;
    Label9: TLabel;
    JvDBLookupCombo3: TJvDBLookupCombo;
    JvDBLookupCombo4: TJvDBLookupCombo;
    procedure VerificaCampos(Sender: TObject);
    procedure sbPrimeiroClick(Sender: TObject);
    procedure sbAnteriorClick(Sender: TObject);
    procedure sbProximoClick(Sender: TObject);
    procedure sbUltimoClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btokClick(Sender: TObject);
    procedure btNovoClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbCodigoChange(Sender: TObject);
    procedure dbCodigoMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure lcbCodigoPrdEnter(Sender: TObject);
    procedure lcbNomeProdutoEnter(Sender: TObject);
    procedure lcbCodTcfEnter(Sender: TObject);
    procedure lcbNomeTCFEnter(Sender: TObject);
    procedure JvDBLookupCombo1Enter(Sender: TObject);
    procedure JvDBLookupCombo2Enter(Sender: TObject);
    procedure lcbNatEnter(Sender: TObject);
    procedure lcbNomeNatEnter(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
    procedure lcbTipoNfEnter(Sender: TObject);
    procedure lcbDescrTipoNfEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCadatroAmarracao: TfrmCadatroAmarracao;
  Erro: String;

implementation

uses uDM, uFuncCustom, uMain, udmAmarraCFOP, untVisaoAmarracao;

{$R *.dfm}

procedure TfrmCadatroAmarracao.VerificaCampos(Sender: TObject);
begin
  IF dbDescricao.Text        = '' then Erro := Erro + 'Descrição' + Chr(10);
  if lcbTipoNf.Text          = '' then Erro := Erro + 'Tipo de Nota Fiscal' + Chr(10);
  if lcbTipoNf.KeyValue < 3 then IF lcbCodigoPrd.Text       = '' then Erro := Erro + 'Produto' + Chr(10);
  IF lcbCodTcf.Text          = '' then Erro := Erro + 'Tipo Cliente' + Chr(10);
  if RadioGroup1.ItemIndex = 1 then IF JvDBLookupCombo1.Text   = '' then Erro := Erro + 'Região' + Chr(10);

  If Erro <> '' Then
  Begin
     MessageDlg('O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
     dbDescricao.SetFocus;
  end;
end;

procedure TfrmCadatroAmarracao.sbPrimeiroClick(Sender: TObject);
begin
  Erro := '';

  if dmAmarraCFOP.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021702.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmAmarraCFOP.qryVisao.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmAmarraCFOP.qryCadastro, Self );
          dmAmarraCFOP.qryCadastro.Cancel;
          dmAmarraCFOP.qryVisao.First;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmAmarraCFOP.qryCadastro, Self );
         dmAmarraCFOP.qryCadastro.Cancel;
         dmAmarraCFOP.qryVisao.First;
      end;
    end;
  end
  else
  begin
    dmAmarraCFOP.qryVisao.First;
  end;
end;

procedure TfrmCadatroAmarracao.sbAnteriorClick(Sender: TObject);
begin
  Erro := '';

  if dmAmarraCFOP.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021702.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmAmarraCFOP.qryVisao.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmAmarraCFOP.qryCadastro, Self );
          dmAmarraCFOP.qryCadastro.Cancel;
          dmAmarraCFOP.qryVisao.Prior;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmAmarraCFOP.qryCadastro, Self );
         dmAmarraCFOP.qryCadastro.Cancel;
         dmAmarraCFOP.qryVisao.Prior;
      end;
    end;
  end
  else
  begin
    dmAmarraCFOP.qryVisao.Prior;
  end;
end;

procedure TfrmCadatroAmarracao.sbProximoClick(Sender: TObject);
begin
  Erro := '';

  if dmAmarraCFOP.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021702.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmAmarraCFOP.qryVisao.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmAmarraCFOP.qryCadastro, Self );
          dmAmarraCFOP.qryCadastro.Cancel;
          dmAmarraCFOP.qryVisao.Next;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmAmarraCFOP.qryCadastro, Self );
         dmAmarraCFOP.qryCadastro.Cancel;
         dmAmarraCFOP.qryVisao.Next;
      end;
    end;
  end
  else
  begin
    dmAmarraCFOP.qryVisao.Next;
  end;
end;

procedure TfrmCadatroAmarracao.sbUltimoClick(Sender: TObject);
begin
  Erro := '';

  if dmAmarraCFOP.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021702.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmAmarraCFOP.qryVisao.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmAmarraCFOP.qryCadastro, Self );
          dmAmarraCFOP.qryCadastro.Cancel;
          dmAmarraCFOP.qryVisao.Last;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmAmarraCFOP.qryCadastro, Self );
         dmAmarraCFOP.qryCadastro.Cancel;
         dmAmarraCFOP.qryVisao.Last;
      end;
    end;
  end
  else
  begin
    dmAmarraCFOP.qryVisao.Last;
  end;
end;

procedure TfrmCadatroAmarracao.btSairClick(Sender: TObject);
var botao : integer;
begin
  if dmAmarraCFOP.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    if fMain.A021702.Enabled = true then
    begin
      botao := Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO);
      if botao = 6 then
      begin
        btSalvarClick( sender );
        if Erro = '' then
           Self.close;
      end

      else
      if botao = 7 then
      begin
        dmAmarraCFOP.qryCadastro.Cancel;
        Self.Close;
      end;
    end
    else
    begin
      dmAmarraCFOP.qryCadastro.Cancel;
      Self.Close;
    end
  end
  else
  begin
    dmAmarraCFOP.qryCadastro.Cancel;
    Self.Close;
  end;
end;

procedure TfrmCadatroAmarracao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( frmCadatroAmarracao );
  frmCadatroAmarracao := nil;
  Action := caFree;
end;

procedure TfrmCadatroAmarracao.btokClick(Sender: TObject);
begin
   btSairClick(Sender);
end;

procedure TfrmCadatroAmarracao.btNovoClick(Sender: TObject);
begin
  if dmAmarraCFOP.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    IF fMain.A021702.Enabled then
    begin
      if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        btSalvarClick( sender );
        dmAmarraCFOP.qryCadastro.Append;
      end
      else
      begin
        dmAmarraCFOP.qryCadastro.Cancel;
        dmAmarraCFOP.qryCadastro.Append;
      end;
    end
    else
    begin
      dmAmarraCFOP.qryCadastro.Cancel;
      dmAmarraCFOP.qryCadastro.Append;
    end;
  end
  else
  begin
      dmAmarraCFOP.qryCadastro.Append;
  end;

end;

procedure TfrmCadatroAmarracao.btSalvarClick(Sender: TObject);
var campo : string;
begin

  Erro := '';
  VerificaCampos( sender );

  if (Erro = '') and (dmAmarraCFOP.qryCadastro.State in [dsEdit, dsInsert]) then
  begin

    dmAmarraCFOP.qryCadastroCODCOLIGADA.AsInteger := fMain.Empresa;

    if dmAmarraCFOP.qryCadastro.State in [dsInsert] then
       dmAmarraCFOP.qryCadastroIDCFOCFOP.AsFloat := valorAutomatico('IDCFOCFOP', 'Z');

    campo := FloatToStr(dmAmarraCFOP.qryCadastroIDCFOCFOP.Value);

    fMain.MudaFonteTiraGrifado( dmAmarraCFOP.qryCadastro, Self );

    dmAmarraCFOP.qryCadastroEOUR.AsInteger := RadioGroup1.ItemIndex;

    dmAmarraCFOP.qryCadastro.Post;

    IF FormAtivo(frmVisaoAmarracao) then
       frmVisaoAmarracao.sbAtualizarClick( sender );

    dmAmarraCFOP.qryCadastro.Locate('IDCFOCFOP', campo, [loCaseInsensitive, loPartialKey]);
  end;
end;

procedure TfrmCadatroAmarracao.btCancelarClick(Sender: TObject);
begin
  if dmAmarraCFOP.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('Deseja Cancelar as Alterações?', 'Cancelar', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      fMain.MudaFonteTiraGrifado( dmAmarraCFOP.qryCadastro, Self );
      dmAmarraCFOP.qryCadastro.Cancel;
    end;
  end;
end;

procedure TfrmCadatroAmarracao.FormShow(Sender: TObject);
begin
   dmAmarraCFOP.qryProduto.Close;
   dmAmarraCFOP.qryProduto.Params[0].Value := fMain.Empresa;
   dmAmarraCFOP.qryProduto.Open;

   dmAmarraCFOP.qryTCF.Close;
   dmAmarraCFOP.qryTCF.Params[0].Value := fMain.Empresa;
   dmAmarraCFOP.qryTCF.Open;

   dmAmarraCFOP.qryRegiao.Close;
   dmAmarraCFOP.qryRegiao.Params[0].Value := fMain.Empresa;
   dmAmarraCFOP.qryRegiao.Open;

   dmAmarraCFOP.qryNat.Close;
   dmAmarraCFOP.qryNat.Params[0].Value := fMain.Empresa;
   dmAmarraCFOP.qryNat.Open;

   dmAmarraCFOP.qryTipoNF.Close;
   dmAmarraCFOP.qryTipoNF.Params[0].Value := fMain.Empresa;
   dmAmarraCFOP.qryTipoNF.Open;

   if fMain.A021701.Enabled = false then
      btNovo.Enabled := false;

   if fMain.A021702.Enabled = false then
      btSalvar.Enabled := false;

   RadioGroup1.ItemIndex := dmAmarraCFOP.qryCadastroEOUR.AsInteger;

   DM.qParTotal.Close;
   DM.qParTotal.Params[0].Value := fMain.Empresa;
   DM.qParTotal.Open;
end;

procedure TfrmCadatroAmarracao.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfrmCadatroAmarracao.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmAmarraCFOP.qryCadastro, Self );
end;

procedure TfrmCadatroAmarracao.dbCodigoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, dmAmarraCFOP.qryCadastro, TDBEdit(Sender).Name, TDBEdit(Sender).Hint);
end;

procedure TfrmCadatroAmarracao.lcbCodigoPrdEnter(Sender: TObject);
begin
   dmAmarraCFOP.qryProduto.Close;
   dmAmarraCFOP.qryProduto.SQL[10] := ' ORDER BY CODIGOPRD ';
   dmAmarraCFOP.qryProduto.Params[0].Value := fMain.Empresa;
   dmAmarraCFOP.qryProduto.Open;
end;

procedure TfrmCadatroAmarracao.lcbNomeProdutoEnter(Sender: TObject);
begin
   dmAmarraCFOP.qryProduto.Close;
   dmAmarraCFOP.qryProduto.SQL[10] := ' ORDER BY NOMEFANTASIA ';
   dmAmarraCFOP.qryProduto.Params[0].Value := fMain.Empresa;
   dmAmarraCFOP.qryProduto.Open;
end;

procedure TfrmCadatroAmarracao.lcbCodTcfEnter(Sender: TObject);
begin
   dmAmarraCFOP.qryTCF.Close;
   dmAmarraCFOP.qryTCF.SQL[10] := ' ORDER BY CODTCF ';
   dmAmarraCFOP.qryTCF.Params[0].Value := fMain.Empresa;
   dmAmarraCFOP.qryTCF.Open;
end;

procedure TfrmCadatroAmarracao.lcbNomeTCFEnter(Sender: TObject);
begin
   dmAmarraCFOP.qryTCF.Close;
   dmAmarraCFOP.qryTCF.SQL[10] := ' ORDER BY DESCRICAO ';
   dmAmarraCFOP.qryTCF.Params[0].Value := fMain.Empresa;
   dmAmarraCFOP.qryTCF.Open;
end;

procedure TfrmCadatroAmarracao.JvDBLookupCombo1Enter(Sender: TObject);
begin
   dmAmarraCFOP.qryRegiao.Close;
   dmAmarraCFOP.qryRegiao.SQL[10] := ' ORDER BY CODREGIAO ';
   dmAmarraCFOP.qryRegiao.Params[0].Value := fMain.Empresa;
   dmAmarraCFOP.qryRegiao.Open;
end;

procedure TfrmCadatroAmarracao.JvDBLookupCombo2Enter(Sender: TObject);
begin
   dmAmarraCFOP.qryRegiao.Close;
   dmAmarraCFOP.qryRegiao.SQL[10] := ' ORDER BY DESCRICAO ';
   dmAmarraCFOP.qryRegiao.Params[0].Value := fMain.Empresa;
   dmAmarraCFOP.qryRegiao.Open;
end;

procedure TfrmCadatroAmarracao.lcbNatEnter(Sender: TObject);
begin
   dmAmarraCFOP.qryNat.Close;
   dmAmarraCFOP.qryNat.SQL[10] := ' ORDER BY CODNAT ';
   dmAmarraCFOP.qryNat.Params[0].Value := fMain.Empresa;
   dmAmarraCFOP.qryNat.Open;
end;

procedure TfrmCadatroAmarracao.lcbNomeNatEnter(Sender: TObject);
begin
   dmAmarraCFOP.qryNat.Close;
   dmAmarraCFOP.qryNat.SQL[10] := ' ORDER BY NOME ';
   dmAmarraCFOP.qryNat.Params[0].Value := fMain.Empresa;
   dmAmarraCFOP.qryNat.Open;
end;

procedure TfrmCadatroAmarracao.RadioGroup1Click(Sender: TObject);
begin
    if RadioGroup1.ItemIndex = 0 then
    begin
      dbEstado.ReadOnly := False;
      JvDBLookupCombo1.ReadOnly := true;
      JvDBLookupCombo2.ReadOnly := true;
    end
    else
    begin
      dbEstado.ReadOnly := true;
      JvDBLookupCombo1.ReadOnly := false;
      JvDBLookupCombo2.ReadOnly := false;
    end;
end;

procedure TfrmCadatroAmarracao.lcbTipoNfEnter(Sender: TObject);
begin
   dmAmarraCFOP.qryTipoNF.Close;
   dmAmarraCFOP.qryTipoNF.SQL[10] := ' ORDER BY IDTIPONF ';
   dmAmarraCFOP.qryTipoNF.Params[0].Value := fMain.Empresa;
   dmAmarraCFOP.qryTipoNF.Open;
end;

procedure TfrmCadatroAmarracao.lcbDescrTipoNfEnter(Sender: TObject);
begin
   dmAmarraCFOP.qryTipoNF.Close;
   dmAmarraCFOP.qryTipoNF.SQL[10] := ' ORDER BY DESCRICAO ';
   dmAmarraCFOP.qryTipoNF.Params[0].Value := fMain.Empresa;
   dmAmarraCFOP.qryTipoNF.Open;

end;

end.
