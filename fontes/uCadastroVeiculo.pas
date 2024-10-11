unit uCadastroVeiculo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, DBLookupEh, ToolEdit, DBGridEh,
  JvExControls, JvComponent, JvSpeedButton, JvDBLookup, JvExMask,                 
  JvToolEdit, JvDBControls, AdvGlowButton, AdvToolBar, JvExStdCtrls,
  JvCombobox, JvDBCombobox;

type
  TfCadastroVeiculo = class(TForm)
    pCheque: TPanel;
    dbIdentificador: TDBEdit;
    Label1: TLabel;
    Label10: TLabel;
    dbNome: TDBEdit;
    Label2: TLabel;
    dbPesoLiquido: TDBEdit;
    Label5: TLabel;
    Label6: TLabel;
    dbPlaca: TDBEdit;
    Label8: TLabel;
    dbTara: TDBEdit;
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
    Panel1: TPanel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
    cbTipo: TJvDBComboBox;
    DBLookupComboBox1: TDBLookupComboBox;
    Label3: TLabel;
    DBComboBox1: TDBComboBox;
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
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCadastroVeiculo: TfCadastroVeiculo;
  Erro : string;

implementation

uses uDM, udmVeiculo, uMain, uFuncCustom, uVisaoVeiculo;

{$R *.dfm}

procedure TfCadastroVeiculo.btNovoClick(Sender: TObject);
begin
  if dmVeiculo.qCadastro.State in [dsEdit, dsInsert] then
  begin
    IF fMain.A020602.Enabled then
    begin
      if (Application.MessageBox('[00260] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        btSalvarClick( sender );
        dmVeiculo.qCadastro.Append;
      end
      else
      begin
        dmVeiculo.qCadastro.Cancel;
        dmVeiculo.qCadastro.Append;
      end;
    end
    else
    begin
      dmVeiculo.qCadastro.Cancel;
      dmVeiculo.qCadastro.Append;
    end;
  end
  else
  begin
      dmVeiculo.qCadastro.Append;
  end;

end;

procedure TfCadastroVeiculo.btSalvarClick(Sender: TObject);
var campo : string;
begin

  Erro := '';
  VerificaCampos( sender );

  if (Erro = '') and (dmVeiculo.qCadastro.State in [dsEdit, dsInsert]) then
  begin

    dmVeiculo.qCadastroCODCOLIGADA.Value := fMain.Empresa;

    if dmVeiculo.qCadastro.State in [dsInsert] then
    begin
       dmVeiculo.qCadastroIDVEICULO.Value := valorAutomatico('IDVEICULO', 'C');
    end;

    campo := IntToStr( dmVeiculo.qCadastroIDVEICULO.Value );

    fMain.MudaFonteTiraGrifado( dmVeiculo.qCadastro, Self );

    dmVeiculo.qCadastro.Post;

    IF FormAtivo(fVisaoVeiculo) then
       fVisaoVeiculo.sbAtualizarClick( sender );

    dmVeiculo.qVisao.Locate('IDVEICULO', campo, [loCaseInsensitive, loPartialKey]);
  end;
end;

procedure TfCadastroVeiculo.btCancelarClick(Sender: TObject);
begin
  if dmVeiculo.qCadastro.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      fMain.MudaFonteTiraGrifado( dmVeiculo.qCadastro, Self );
      dmVeiculo.qCadastro.Cancel;
    end;
  end;

end;

procedure TfCadastroVeiculo.btSairClick(Sender: TObject);
var botao : integer;
begin
  if dmVeiculo.qCadastro.State in [dsEdit, dsInsert] then
  begin
    if fMain.A020602.Enabled = true then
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
        dmVeiculo.qCadastro.Cancel;
        Self.Close;
      end;
    end
    else
    begin
      dmVeiculo.qCadastro.Cancel;
      Self.Close;
    end
  end
  else
  begin
    dmVeiculo.qCadastro.Cancel;
    Self.Close;
  end;

end;

procedure TfCadastroVeiculo.sbPrimeiroClick(Sender: TObject);
begin
  Erro := '';

  if dmVeiculo.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020602.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmVeiculo.qVisao.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmVeiculo.qCadastro, Self );
          dmVeiculo.qCadastro.Cancel;
          dmVeiculo.qVisao.First;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmVeiculo.qCadastro, Self );
         dmVeiculo.qCadastro.Cancel;
         dmVeiculo.qVisao.First;
      end;
    end;
  end
  else
  begin
    dmVeiculo.qVisao.First;
  end;
end;

procedure TfCadastroVeiculo.sbAnteriorClick(Sender: TObject);
begin
  Erro := '';

  if dmVeiculo.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020602.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmVeiculo.qVisao.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmVeiculo.qCadastro, Self );
          dmVeiculo.qCadastro.Cancel;
          dmVeiculo.qVisao.Prior;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmVeiculo.qCadastro, Self );
         dmVeiculo.qCadastro.Cancel;
         dmVeiculo.qVisao.Prior;
      end;
    end;
  end
  else
  begin
    dmVeiculo.qVisao.Prior;
  end;
end;

procedure TfCadastroVeiculo.sbProximoClick(Sender: TObject);
begin
  Erro := '';

  if dmVeiculo.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020602.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmVeiculo.qVisao.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmVeiculo.qCadastro, Self );
          dmVeiculo.qCadastro.Cancel;
          dmVeiculo.qVisao.Next;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmVeiculo.qCadastro, Self );
         dmVeiculo.qCadastro.Cancel;
         dmVeiculo.qVisao.Next;
      end;
    end;
  end
  else
  begin
    dmVeiculo.qVisao.Next;
  end;
end;

procedure TfCadastroVeiculo.sbUltimoClick(Sender: TObject);
begin
  Erro := '';

  if dmVeiculo.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020602.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmVeiculo.qVisao.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmVeiculo.qCadastro, Self );
          dmVeiculo.qCadastro.Cancel;
          dmVeiculo.qVisao.Last;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmVeiculo.qCadastro, Self );
         dmVeiculo.qCadastro.Cancel;
         dmVeiculo.qVisao.Last;
      end;
    end;
  end
  else
  begin
    dmVeiculo.qVisao.Last;
  end;
end;

procedure TfCadastroVeiculo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fCadastroVeiculo );
  fCadastroVeiculo := nil;
  Action := caFree;
end;

procedure TfCadastroVeiculo.btOKClick(Sender: TObject);
begin
  btSairClick( sender );
end;

procedure TfCadastroVeiculo.FormShow(Sender: TObject);
begin

   if fMain.A020601.Enabled = false then
      btNovo.Enabled := false;

   if fMain.A020602.Enabled = false then
      btSalvar.Enabled := false;

   DM.qParTotal.Close;
   DM.qParTotal.Params[0].Value := fMain.Empresa;
   DM.qParTotal.Open;

   dmVeiculo.qTra.Close;
   dmVeiculo.qTra.Params[0].Value := fMain.Empresa;
   dmVeiculo.qTra.Open;

   dmVeiculo.qEtd.Close;
   dmVeiculo.qEtd.Open;

   dmVeiculo.qTipoVeiculo.Close;
   dmVeiculo.qTipoVeiculo.Open;
end;

procedure TfCadastroVeiculo.VerificaCampos(Sender: TObject);
begin
  IF dbNome.Text     = '' then Erro := Erro + 'Descrição' + Chr(10);
  IF DBLookupComboBox1.Text     = '' then Erro := Erro + 'Tipo de Veículo' + Chr(10);
  IF Trim(dbPlaca.Text)     = '-' then Erro := Erro + 'Placa' + Chr(10);
  IF DBComboBox1.Text     = '' then Erro := Erro + 'U.F.' + Chr(10);

  If Erro <> '' Then
  Begin
     MessageDlg('Aviso: O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
//     lcbCodBem.SetFocus;
  end;
end;

procedure TfCadastroVeiculo.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroVeiculo.dbIdentificadorChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmVeiculo.qCadastro, Self );
end;

procedure TfCadastroVeiculo.dbIdentificadorMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
 NomeCampoForm(Self, dmVeiculo.qCadastro, TDBEdit(Sender).Name, TDBEdit(Sender).Hint);
end;

procedure TfCadastroVeiculo.lcbCodBemEnter(Sender: TObject);
begin
   dmVeiculo.qTra.Close;
   dmVeiculo.qTra.Params[0].Value := fMain.Empresa;
   dmVeiculo.qTra.SQL[10] := 'ORDER BY CODTRA';
   dmVeiculo.qTra.Open;
end;

procedure TfCadastroVeiculo.lcbDescEquipamentoEnter(
  Sender: TObject);
begin
   dmVeiculo.qTra.Close;
   dmVeiculo.qTra.Params[0].Value := fMain.Empresa;
   dmVeiculo.qTra.SQL[10] := 'ORDER BY NOME';
   dmVeiculo.qTra.Open;
end;

procedure TfCadastroVeiculo.lcbCodBemMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, dmVeiculo.qCadastro, TJvDBLookupCombo(Sender).Name, TJvDBLookupCombo(Sender).Hint);
end;

procedure TfCadastroVeiculo.dbDataMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, dmVeiculo.qCadastro, TJvDBDateEdit(Sender).Name, TJvDBDateEdit(Sender).Hint);
end;

procedure TfCadastroVeiculo.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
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

end.


