unit untCadastroFatura;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, DBCtrls, Buttons, RXCtrls, ExtCtrls, DB, DBTables,
  JvExControls, JvDBLookup, AdvGlowButton, AdvToolBar;

type
  TfrmCadastroFatura = class(TForm)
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
    dbIdentificador: TDBEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    lcbFilial: TJvDBLookupCombo;
    lcbNomeFilial: TJvDBLookupCombo;
    lcbPlano: TJvDBLookupCombo;
    lcbNomePlano: TJvDBLookupCombo;
    lcbProduto: TJvDBLookupCombo;
    lcbNomeProduto: TJvDBLookupCombo;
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
    procedure lcbFilialEnter(Sender: TObject);
    procedure lcbNomeFilialEnter(Sender: TObject);
    procedure lcbPlanoEnter(Sender: TObject);
    procedure lcbNomePlanoEnter(Sender: TObject);
    procedure lcbProdutoEnter(Sender: TObject);
    procedure lcbNomeProdutoEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCadastroFatura: TfrmCadastroFatura;
  Erro: String;

implementation

uses uDM, uFuncCustom, uMain, udmRelFat, untVisaoRelFat;

{$R *.dfm}

procedure TfrmCadastroFatura.VerificaCampos(Sender: TObject);
begin
  IF lcbFilial.Text    = '' then Erro := Erro + 'Filial' + Chr(10);
  IF lcbPlano.Text     = '' then Erro := Erro + 'Plano' + Chr(10);
  IF lcbProduto.Text   = '' then Erro := Erro + 'Produto' + Chr(10);

  If Erro <> '' Then
  Begin
     MessageDlg('O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
     if lcbProduto.CanFocus then lcbProduto.SetFocus;
  end;
end;

procedure TfrmCadastroFatura.sbPrimeiroClick(Sender: TObject);
begin
  Erro := '';

  if dmRelFat.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021802.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmRelFat.qryVisao.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmRelFat.qryCadastro, Self );
          dmRelFat.qryCadastro.Cancel;
          dmRelFat.qryVisao.First;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmRelFat.qryCadastro, Self );
         dmRelFat.qryCadastro.Cancel;
         dmRelFat.qryVisao.First;
      end;
    end;
  end
  else
  begin
    dmRelFat.qryVisao.First;
  end;
end;

procedure TfrmCadastroFatura.sbAnteriorClick(Sender: TObject);
begin
  Erro := '';

  if dmRelFat.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021802.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmRelFat.qryVisao.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmRelFat.qryCadastro, Self );
          dmRelFat.qryCadastro.Cancel;
          dmRelFat.qryVisao.Prior;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmRelFat.qryCadastro, Self );
         dmRelFat.qryCadastro.Cancel;
         dmRelFat.qryVisao.Prior;
      end;
    end;
  end
  else
  begin
    dmRelFat.qryVisao.Prior;
  end;
end;

procedure TfrmCadastroFatura.sbProximoClick(Sender: TObject);
begin
  Erro := '';

  if dmRelFat.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021802.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmRelFat.qryVisao.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmRelFat.qryCadastro, Self );
          dmRelFat.qryCadastro.Cancel;
          dmRelFat.qryVisao.Next;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmRelFat.qryCadastro, Self );
         dmRelFat.qryCadastro.Cancel;
         dmRelFat.qryVisao.Next;
      end;
    end;
  end
  else
  begin
    dmRelFat.qryVisao.Next;
  end;
end;

procedure TfrmCadastroFatura.sbUltimoClick(Sender: TObject);
begin
  Erro := '';

  if dmRelFat.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021802.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmRelFat.qryVisao.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmRelFat.qryCadastro, Self );
          dmRelFat.qryCadastro.Cancel;
          dmRelFat.qryVisao.Last;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmRelFat.qryCadastro, Self );
         dmRelFat.qryCadastro.Cancel;
         dmRelFat.qryVisao.Last;
      end;
    end;
  end
  else
  begin
    dmRelFat.qryVisao.Last;
  end;
end;

procedure TfrmCadastroFatura.btSairClick(Sender: TObject);
var botao : integer;
begin
  if dmRelFat.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    if fMain.A021802.Enabled = true then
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
        dmRelFat.qryCadastro.Cancel;
        Self.Close;
      end;
    end
    else
    begin
      dmRelFat.qryCadastro.Cancel;
      Self.Close;
    end
  end
  else
  begin
    dmRelFat.qryCadastro.Cancel;
    Self.Close;
  end;
end;

procedure TfrmCadastroFatura.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( frmCadastroFatura );
  frmCadastroFatura := nil;
  Action := caFree;
end;

procedure TfrmCadastroFatura.btokClick(Sender: TObject);
begin
   btSairClick(Sender);
end;

procedure TfrmCadastroFatura.btNovoClick(Sender: TObject);
begin
  if dmRelFat.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    IF fMain.A021802.Enabled then
    begin
      if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        btSalvarClick( sender );
        dmRelFat.qryCadastro.Append;
      end
      else
      begin
        dmRelFat.qryCadastro.Cancel;
        dmRelFat.qryCadastro.Append;
      end;
    end
    else
    begin
      dmRelFat.qryCadastro.Cancel;
      dmRelFat.qryCadastro.Append;
    end;
  end
  else
  begin
      dmRelFat.qryCadastro.Append;
  end;

end;

procedure TfrmCadastroFatura.btSalvarClick(Sender: TObject);
var campo : string;
begin

  Erro := '';
  VerificaCampos( sender );

  if (Erro = '') and (dmRelFat.qryCadastro.State in [dsEdit, dsInsert]) then
  begin

    dmRelFat.qryCadastroCODCOLIGADA.AsInteger := fMain.Empresa;

    if dmRelFat.qryCadastro.State in [dsInsert] then
       dmRelFat.qryCadastroIDRELACFATURA.AsFloat := valorAutomatico('IDRELACFATURA', 'Z');

    campo := FloatToStr(dmRelFat.qryCadastroIDRELACFATURA.Value);

    fMain.MudaFonteTiraGrifado( dmRelFat.qryCadastro, Self );

    dmRelFat.qryCadastro.Post;

    IF FormAtivo(frmVisaoRelFat) then
       frmVisaoRelFat.sbAtualizarClick( sender );

    dmRelFat.qryVisao.Locate('IDRELACFATURA', campo, [loCaseInsensitive, loPartialKey]);
  end;
end;

procedure TfrmCadastroFatura.btCancelarClick(Sender: TObject);
begin
  if dmRelFat.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('Deseja Cancelar as Alterações?', 'Cancelar', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      fMain.MudaFonteTiraGrifado( dmRelFat.qryCadastro, Self );
      dmRelFat.qryCadastro.Cancel;
    end;
  end;
end;

procedure TfrmCadastroFatura.FormShow(Sender: TObject);
begin
   dmRelFat.qryFilial.Close;
   dmRelFat.qryFilial.Params[0].Value := fMain.Empresa;
   dmRelFat.qryFilial.Open;

   dmRelFat.qryPlano.Close;
   dmRelFat.qryPlano.Params[0].Value := fMain.Empresa;
   dmRelFat.qryPlano.Open;

   dmRelFat.qryProduto.Close;
   dmRelFat.qryProduto.Params[0].Value := fMain.Empresa;
   dmRelFat.qryProduto.Open;

   if fMain.A021801.Enabled = false then
      btNovo.Enabled := false;

   if fMain.A021802.Enabled = false then
      btSalvar.Enabled := false;

   DM.qParTotal.Close;
   DM.qParTotal.Params[0].Value := fMain.Empresa;
   DM.qParTotal.Open;
end;

procedure TfrmCadastroFatura.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfrmCadastroFatura.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmRelFat.qryCadastro, Self );
end;

procedure TfrmCadastroFatura.dbCodigoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, dmRelFat.qryCadastro, TDBEdit(Sender).Name, TDBEdit(Sender).Hint);
end;

procedure TfrmCadastroFatura.lcbFilialEnter(Sender: TObject);
begin
   dmRelFat.qryFilial.Close;
   dmRelFat.qryFilial.Params[0].Value := fMain.Empresa;
   dmRelFat.qryFilial.SQL[10] := ' ORDER BY CODFILIAL ';
   dmRelFat.qryFilial.Open;
end;

procedure TfrmCadastroFatura.lcbNomeFilialEnter(Sender: TObject);
begin
   dmRelFat.qryFilial.Close;
   dmRelFat.qryFilial.Params[0].Value := fMain.Empresa;
   dmRelFat.qryFilial.SQL[10] := ' ORDER BY NOME ';
   dmRelFat.qryFilial.Open;
end;

procedure TfrmCadastroFatura.lcbPlanoEnter(Sender: TObject);
begin
   dmRelFat.qryPlano.Close;
   dmRelFat.qryPlano.Params[0].Value := fMain.Empresa;
   dmRelFat.qryPlano.SQL[10] := ' ORDER BY CODTB1FLX ';
   dmRelFat.qryPlano.Open;
end;

procedure TfrmCadastroFatura.lcbNomePlanoEnter(Sender: TObject);
begin
   dmRelFat.qryPlano.Close;
   dmRelFat.qryPlano.Params[0].Value := fMain.Empresa;
   dmRelFat.qryPlano.SQL[10] := ' ORDER BY DESCRICAO ';
   dmRelFat.qryPlano.Open;
end;

procedure TfrmCadastroFatura.lcbProdutoEnter(Sender: TObject);
begin
   dmRelFat.qryProduto.Close;
   dmRelFat.qryProduto.Params[0].Value := fMain.Empresa;
   dmRelFat.qryProduto.SQL[10] := ' ORDER BY CODIGOPRD ';
   dmRelFat.qryProduto.Open;
end;

procedure TfrmCadastroFatura.lcbNomeProdutoEnter(Sender: TObject);
begin
   dmRelFat.qryProduto.Close;
   dmRelFat.qryProduto.Params[0].Value := fMain.Empresa;
   dmRelFat.qryProduto.SQL[10] := ' ORDER BY NOMEFANTASIA ';
   dmRelFat.qryProduto.Open;
end;

end.
