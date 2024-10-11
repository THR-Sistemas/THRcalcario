unit uCadastroBI;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, DBCtrls, Buttons, RXCtrls, ExtCtrls, DB, DBTables,
  JvExControls, JvDBLookup, AdvGlowButton, AdvToolBar;

type
  TfCadastroBI = class(TForm)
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
    dbmInstrucao: TDBMemo;
    Label3: TLabel;
    dbDescricao: TDBEdit;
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
  fCadastroBI: TfCadastroBI;
  Erro: String;

implementation

uses uDM, uFuncCustom, uMain, udmBI, uVisaoBI;

{$R *.dfm}

procedure TfCadastroBI.VerificaCampos(Sender: TObject);
begin
  IF Trim(dbDescricao.Text)   = '' then Erro := 'Descrição' + Chr(10);
  IF Trim(dbmInstrucao.Lines.Text)   = '' then Erro := Erro + 'Instrução' + Chr(10);

  If Erro <> '' Then
     MessageDlg('O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
end;

procedure TfCadastroBI.sbPrimeiroClick(Sender: TObject);
begin
  Erro := '';

  if dmBI.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021602.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmBI.qVisao.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmBI.qCadastro, Self );
          dmBI.qCadastro.Cancel;
          dmBI.qVisao.First;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmBI.qCadastro, Self );
         dmBI.qCadastro.Cancel;
         dmBI.qVisao.First;
      end;
    end;
  end
  else
  begin
    dmBI.qVisao.First;
  end;
end;

procedure TfCadastroBI.sbAnteriorClick(Sender: TObject);
begin
  Erro := '';

  if dmBI.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021602.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmBI.qVisao.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmBI.qCadastro, Self );
          dmBI.qCadastro.Cancel;
          dmBI.qVisao.Prior;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmBI.qCadastro, Self );
         dmBI.qCadastro.Cancel;
         dmBI.qVisao.Prior;
      end;
    end;
  end
  else
  begin
    dmBI.qVisao.Prior;
  end;
end;

procedure TfCadastroBI.sbProximoClick(Sender: TObject);
begin
  Erro := '';

  if dmBI.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021602.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmBI.qVisao.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmBI.qCadastro, Self );
          dmBI.qCadastro.Cancel;
          dmBI.qVisao.Next;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmBI.qCadastro, Self );
         dmBI.qCadastro.Cancel;
         dmBI.qVisao.Next;
      end;
    end;
  end
  else
  begin
    dmBI.qVisao.Next;
  end;
end;

procedure TfCadastroBI.sbUltimoClick(Sender: TObject);
begin
  Erro := '';

  if dmBI.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021602.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmBI.qVisao.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmBI.qCadastro, Self );
          dmBI.qCadastro.Cancel;
          dmBI.qVisao.Last;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmBI.qCadastro, Self );
         dmBI.qCadastro.Cancel;
         dmBI.qVisao.Last;
      end;
    end;
  end
  else
  begin
    dmBI.qVisao.Last;
  end;
end;

procedure TfCadastroBI.btSairClick(Sender: TObject);
var botao : integer;
begin
  if dmBI.qCadastro.State in [dsEdit, dsInsert] then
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
        dmBI.qCadastro.Cancel;
        Self.Close;
      end;
    end
    else
    begin
      dmBI.qCadastro.Cancel;
      Self.Close;
    end
  end
  else
  begin
    dmBI.qCadastro.Cancel;
    Self.Close;
  end;
end;

procedure TfCadastroBI.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fCadastroBI );
  fCadastroBI := nil;
  Action := caFree;
end;

procedure TfCadastroBI.btokClick(Sender: TObject);
begin
   btSairClick(Sender);
end;

procedure TfCadastroBI.btNovoClick(Sender: TObject);
begin
  if dmBI.qCadastro.State in [dsEdit, dsInsert] then
  begin
    IF fMain.A021602.Enabled then
    begin
      if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        btSalvarClick( sender );
        dmBI.qCadastro.Append;
      end
      else
      begin
        dmBI.qCadastro.Cancel;
        dmBI.qCadastro.Append;
      end;
    end
    else
    begin
      dmBI.qCadastro.Cancel;
      dmBI.qCadastro.Append;
    end;
  end
  else
  begin
      dmBI.qCadastro.Append;
  end;

end;

procedure TfCadastroBI.btSalvarClick(Sender: TObject);
var campo : string;
begin

  Erro := '';
  VerificaCampos( sender );

  if (Erro = '') and (dmBI.qCadastro.State in [dsEdit, dsInsert]) then
  begin

    dmBI.qCadastroCODCOLIGADA.AsInteger := fMain.Empresa;

    if dmBI.qCadastro.State in [dsInsert] then
       dmBI.qCadastroIDCRMBI.AsFloat := valorAutomatico('CRMBI', 'C');

    campo := FloatToStr(dmBI.qCadastroIDCRMBI.Value);

    fMain.MudaFonteTiraGrifado( dmBI.qCadastro, Self );

    dmBI.qCadastro.Post;

    IF FormAtivo(fVisaoBI) then
       fVisaoBI.sbAtualizarClick( sender );

    dmBI.qVisao.Locate('IDCRMBI', campo, [loCaseInsensitive, loPartialKey]);
  end;
end;

procedure TfCadastroBI.btCancelarClick(Sender: TObject);
begin
  if dmBI.qCadastro.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('Deseja Cancelar as Alterações?', 'Cancelar', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      fMain.MudaFonteTiraGrifado( dmBI.qCadastro, Self );
      dmBI.qCadastro.Cancel;
    end;
  end;
end;

procedure TfCadastroBI.FormShow(Sender: TObject);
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

procedure TfCadastroBI.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroBI.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmBI.qCadastro, Self );
end;

procedure TfCadastroBI.dbCodigoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, dmBI.qCadastro, TDBEdit(Sender).Name, TDBEdit(Sender).Hint);
end;

end.
