unit uCadastroMotivo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, DBCtrls, Buttons, RXCtrls, ExtCtrls, DB, DBTables,
  JvExControls, JvDBLookup, AdvGlowButton, AdvToolBar;

type
  TfCadastroMotivo = class(TForm)
    Panel2: TPanel;
    dbCodigo: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    qEtd: TQuery;
    dsEtd: TDataSource;
    qEtdCODETD: TStringField;
    qEtdNOME: TStringField;
    qNat: TQuery;
    dsNat: TDataSource;
    qNatIDNAT: TIntegerField;
    qNatCODNAT: TStringField;
    qNatNOME: TStringField;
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
    dbValor: TDBMemo;
    Label3: TLabel;
    dbIdentificacao: TDBEdit;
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
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCadastroMotivo: TfCadastroMotivo;
  Erro: String;

implementation

uses uDM, uFuncCustom, uMain, udmMotivo, uVisaoMotivo;

{$R *.dfm}

procedure TfCadastroMotivo.VerificaCampos(Sender: TObject);
begin
  IF dbValor.Text   = '' then Erro := Erro + 'Motivo' + Chr(10);

  If Erro <> '' Then
  Begin
     MessageDlg('O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
     dbValor.SetFocus;
  end;
end;

procedure TfCadastroMotivo.sbPrimeiroClick(Sender: TObject);
begin
  Erro := '';

  if dmMotivo.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021602.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmMotivo.qVisao.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmMotivo.qCadastro, Self );
          dmMotivo.qCadastro.Cancel;
          dmMotivo.qVisao.First;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmMotivo.qCadastro, Self );
         dmMotivo.qCadastro.Cancel;
         dmMotivo.qVisao.First;
      end;
    end;
  end
  else
  begin
    dmMotivo.qVisao.First;
  end;
end;

procedure TfCadastroMotivo.sbAnteriorClick(Sender: TObject);
begin
  Erro := '';

  if dmMotivo.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021602.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmMotivo.qVisao.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmMotivo.qCadastro, Self );
          dmMotivo.qCadastro.Cancel;
          dmMotivo.qVisao.Prior;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmMotivo.qCadastro, Self );
         dmMotivo.qCadastro.Cancel;
         dmMotivo.qVisao.Prior;
      end;
    end;
  end
  else
  begin
    dmMotivo.qVisao.Prior;
  end;
end;

procedure TfCadastroMotivo.sbProximoClick(Sender: TObject);
begin
  Erro := '';

  if dmMotivo.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021602.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmMotivo.qVisao.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmMotivo.qCadastro, Self );
          dmMotivo.qCadastro.Cancel;
          dmMotivo.qVisao.Next;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmMotivo.qCadastro, Self );
         dmMotivo.qCadastro.Cancel;
         dmMotivo.qVisao.Next;
      end;
    end;
  end
  else
  begin
    dmMotivo.qVisao.Next;
  end;
end;

procedure TfCadastroMotivo.sbUltimoClick(Sender: TObject);
begin
  Erro := '';

  if dmMotivo.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021602.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmMotivo.qVisao.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmMotivo.qCadastro, Self );
          dmMotivo.qCadastro.Cancel;
          dmMotivo.qVisao.Last;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmMotivo.qCadastro, Self );
         dmMotivo.qCadastro.Cancel;
         dmMotivo.qVisao.Last;
      end;
    end;
  end
  else
  begin
    dmMotivo.qVisao.Last;
  end;
end;

procedure TfCadastroMotivo.btSairClick(Sender: TObject);
var botao : integer;
begin
  if dmMotivo.qCadastro.State in [dsEdit, dsInsert] then
  begin
    if fMain.A021602.Enabled = true then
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
        dmMotivo.qCadastro.Cancel;
        Self.Close;
      end;
    end
    else
    begin
      dmMotivo.qCadastro.Cancel;
      Self.Close;
    end
  end
  else
  begin
    dmMotivo.qCadastro.Cancel;
    Self.Close;
  end;
end;

procedure TfCadastroMotivo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fCadastroMotivo );
  fCadastroMotivo := nil;
  Action := caFree;
end;

procedure TfCadastroMotivo.btokClick(Sender: TObject);
begin
   btSairClick(Sender);
end;

procedure TfCadastroMotivo.btNovoClick(Sender: TObject);
begin
  if dmMotivo.qCadastro.State in [dsEdit, dsInsert] then
  begin
    IF fMain.A021602.Enabled then
    begin
      if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        btSalvarClick( sender );
        dmMotivo.qCadastro.Append;
      end
      else
      begin
        dmMotivo.qCadastro.Cancel;
        dmMotivo.qCadastro.Append;
      end;
    end
    else
    begin
      dmMotivo.qCadastro.Cancel;
      dmMotivo.qCadastro.Append;
    end;
  end
  else
  begin
      dmMotivo.qCadastro.Append;
  end;

end;

procedure TfCadastroMotivo.btSalvarClick(Sender: TObject);
var campo : string;
begin

  Erro := '';
  VerificaCampos( sender );

  if (Erro = '') and (dmMotivo.qCadastro.State in [dsEdit, dsInsert]) then
  begin

    dmMotivo.qCadastroCODCOLIGADA.AsInteger := fMain.Empresa;

    if dmMotivo.qCadastro.State in [dsInsert] then
       dmMotivo.qCadastroIDMOTIVO.AsFloat := valorAutomatico('IDMOTIVO', 'Z');

    campo := FloatToStr(dmMotivo.qCadastroIDMOTIVO.Value);

    fMain.MudaFonteTiraGrifado( dmMotivo.qCadastro, Self );

    dmMotivo.qCadastro.Post;

    IF FormAtivo(fVisaoMotivo) then
       fVisaoMotivo.sbAtualizarClick( sender );

    dmMotivo.qCadastro.Locate('IDMOTIVO', campo, [loCaseInsensitive, loPartialKey]);
  end;
end;

procedure TfCadastroMotivo.btCancelarClick(Sender: TObject);
begin
  if dmMotivo.qCadastro.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('Deseja Cancelar as Alterações?', 'Cancelar', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      fMain.MudaFonteTiraGrifado( dmMotivo.qCadastro, Self );
      dmMotivo.qCadastro.Cancel;
    end;
  end;
end;

procedure TfCadastroMotivo.FormShow(Sender: TObject);
begin
   qEtd.Close;
   qEtd.Open;

   qNat.Close;
   qNat.Params[0].Value := fMain.Empresa;
   qNat.Open;

   if fMain.A021601.Enabled = false then
      btNovo.Enabled := false;

   if fMain.A021602.Enabled = false then
      btSalvar.Enabled := false;

   DM.qParTotal.Close;
   DM.qParTotal.Params[0].Value := fMain.Empresa;
   DM.qParTotal.Open;
end;

procedure TfCadastroMotivo.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroMotivo.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmMotivo.qCadastro, Self );
end;

procedure TfCadastroMotivo.dbCodigoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, dmMotivo.qCadastro, TDBEdit(Sender).Name, TDBEdit(Sender).Hint);
end;

end.
