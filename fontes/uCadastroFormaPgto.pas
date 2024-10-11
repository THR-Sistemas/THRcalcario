unit uCadastroFormaPgto;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, DBCtrls, Buttons, RXCtrls, ExtCtrls, DB, DBTables,
  JvExControls, JvDBLookup, AdvGlowButton, AdvToolBar;

type
  TfCadastroFormaPgto = class(TForm)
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
    lcbCodCPG: TJvDBLookupCombo;
    lcbNOMECPG: TJvDBLookupCombo;
    gbParametros: TGroupBox;
    Label2: TLabel;
    dbPEDPGTOTIPO: TDBEdit;
    Label3: TLabel;
    dbPEDPGTONPARC: TDBEdit;
    Label5: TLabel;
    dbPEDCOBTIPO: TDBEdit;
    Label4: TLabel;
    dbPEDPGTOPRAZOST: TDBEdit;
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
    procedure Label2DblClick(Sender: TObject);
    procedure Label3DblClick(Sender: TObject);
    procedure Label4DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCadastroFormaPgto: TfCadastroFormaPgto;
  Erro: String;

implementation

uses uDM, uFuncCustom, uMain, udmFormaPgto, uVisaoFormaPgto;

{$R *.dfm}

procedure TfCadastroFormaPgto.VerificaCampos(Sender: TObject);
begin
  IF lcbNOMECPG.Text   = '' then Erro := Erro + 'Forma de Pagamento' + Chr(10);

  IF dbPEDPGTOTIPO.Text   = '' then Erro := Erro + 'Parâmetro PEDPGTOTIPO' + Chr(10);

  IF dbPEDPGTONPARC.Text   = '' then Erro := Erro + 'Parâmetro PEDPGTONPARC' + Chr(10);

  IF dbPEDPGTOPRAZOST.Text   = '' then Erro := Erro + 'Parâmetro PEDPGTOPRAZOST' + Chr(10);

  If Erro <> '' Then
  Begin
     MessageDlg('O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
//     dbValor.SetFocus;
  end;
end;

procedure TfCadastroFormaPgto.sbPrimeiroClick(Sender: TObject);
begin
  Erro := '';

  if dmFormaPgto.qFormaPgto.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021902.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmFormaPgto.qFormaPgto.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFormaPgto.qFormaPgto, Self );
          dmFormaPgto.qFormaPgto.Cancel;
          dmFormaPgto.qFormaPgto.First;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmFormaPgto.qFormaPgto, Self );
         dmFormaPgto.qFormaPgto.Cancel;
         dmFormaPgto.qFormaPgto.First;
      end;
    end;
  end
  else
  begin
    dmFormaPgto.qFormaPgto.First;
  end;
end;

procedure TfCadastroFormaPgto.sbAnteriorClick(Sender: TObject);
begin
  Erro := '';

  if dmFormaPgto.qFormaPgto.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021902.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmFormaPgto.qFormaPgto.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFormaPgto.qFormaPgto, Self );
          dmFormaPgto.qFormaPgto.Cancel;
          dmFormaPgto.qFormaPgto.Prior;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmFormaPgto.qFormaPgto, Self );
         dmFormaPgto.qFormaPgto.Cancel;
         dmFormaPgto.qFormaPgto.Prior;
      end;
    end;
  end
  else
  begin
    dmFormaPgto.qFormaPgto.Prior;
  end;
end;

procedure TfCadastroFormaPgto.sbProximoClick(Sender: TObject);
begin
  Erro := '';

  if dmFormaPgto.qFormaPgto.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021902.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmFormaPgto.qFormaPgto.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFormaPgto.qFormaPgto, Self );
          dmFormaPgto.qFormaPgto.Cancel;
          dmFormaPgto.qFormaPgto.Next;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmFormaPgto.qFormaPgto, Self );
         dmFormaPgto.qFormaPgto.Cancel;
         dmFormaPgto.qFormaPgto.Next;
      end;
    end;
  end
  else
  begin
    dmFormaPgto.qFormaPgto.Next;
  end;
end;

procedure TfCadastroFormaPgto.sbUltimoClick(Sender: TObject);
begin
  Erro := '';

  if dmFormaPgto.qFormaPgto.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021902.Enabled = true then
      begin
        if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmFormaPgto.qFormaPgto.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFormaPgto.qFormaPgto, Self );
          dmFormaPgto.qFormaPgto.Cancel;
          dmFormaPgto.qFormaPgto.Last;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmFormaPgto.qFormaPgto, Self );
         dmFormaPgto.qFormaPgto.Cancel;
         dmFormaPgto.qFormaPgto.Last;
      end;
    end;
  end
  else
  begin
    dmFormaPgto.qFormaPgto.Last;
  end;
end;

procedure TfCadastroFormaPgto.btSairClick(Sender: TObject);
var botao : integer;
begin
  if dmFormaPgto.qFormaPgto.State in [dsEdit, dsInsert] then
  begin
    if fMain.A021902.Enabled = true then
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
        dmFormaPgto.qFormaPgto.Cancel;
        Self.Close;
      end;
    end
    else
    begin
      dmFormaPgto.qFormaPgto.Cancel;
      Self.Close;
    end
  end
  else
  begin
    dmFormaPgto.qFormaPgto.Cancel;
    Self.Close;
  end;
end;

procedure TfCadastroFormaPgto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fCadastroFormaPgto );
  fCadastroFormaPgto := nil;
  Action := caFree;
end;

procedure TfCadastroFormaPgto.btokClick(Sender: TObject);
begin
   btSairClick(Sender);
end;

procedure TfCadastroFormaPgto.btNovoClick(Sender: TObject);
begin
  if dmFormaPgto.qFormaPgto.State in [dsEdit, dsInsert] then
  begin
    IF fMain.A021902.Enabled then
    begin
      if (Application.MessageBox('Deseja Salvar as Alterações?', 'Salvar', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        btSalvarClick( sender );
        dmFormaPgto.qFormaPgto.Append;
      end
      else
      begin
        dmFormaPgto.qFormaPgto.Cancel;
        dmFormaPgto.qFormaPgto.Append;
      end;
    end
    else
    begin
      dmFormaPgto.qFormaPgto.Cancel;
      dmFormaPgto.qFormaPgto.Append;
    end;
  end
  else
  begin
      dmFormaPgto.qFormaPgto.Append;
  end;

  lcbCodCPG.SetFocus;
end;

procedure TfCadastroFormaPgto.btSalvarClick(Sender: TObject);
var campo : string;
begin

  Erro := '';
  VerificaCampos( sender );

  if (Erro = '') and (dmFormaPgto.qFormaPgto.State in [dsEdit, dsInsert]) then
  begin
    dmFormaPgto.qFormaPgtoCODCOLIGADA.AsInteger := fMain.Empresa;

    fMain.MudaFonteTiraGrifado( dmFormaPgto.qFormaPgto, Self );

    dmFormaPgto.qFormaPgto.Post;

    IF FormAtivo(fVisaoFormaPgto) then
       fVisaoFormaPgto.sbAtualizarClick( sender );
  end;
end;

procedure TfCadastroFormaPgto.btCancelarClick(Sender: TObject);
begin
  if dmFormaPgto.qFormaPgto.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('Deseja Cancelar as Alterações?', 'Cancelar', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      fMain.MudaFonteTiraGrifado( dmFormaPgto.qFormaPgto, Self );
      dmFormaPgto.qFormaPgto.Cancel;
    end;
  end;
end;

procedure TfCadastroFormaPgto.FormShow(Sender: TObject);
begin
  with dmFormaPgto do
  begin
    qCPG.Close;
    qCPG.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qCPG.Open;
  end;

   if fMain.A021901.Enabled = false then
      btNovo.Enabled := false;

   if fMain.A021902.Enabled = false then
      btSalvar.Enabled := false;

   DM.qParTotal.Close;
   DM.qParTotal.Params[0].Value := fMain.Empresa;
   DM.qParTotal.Open;

   lcbCodCPG.SetFocus;
end;

procedure TfCadastroFormaPgto.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroFormaPgto.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmFormaPgto.qFormaPgto, Self );
end;

procedure TfCadastroFormaPgto.dbCodigoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, dmFormaPgto.qFormaPgto, TDBEdit(Sender).Name, TDBEdit(Sender).Hint);
end;

procedure TfCadastroFormaPgto.Label2DblClick(Sender: TObject);
var Msg : String;
begin
  Msg := 'Opções de Preenchimento' + #13 + #13 +
         '0 - Direto' + #13 +
         '1 - Fora semana' + #13 +
         '2 - Fora quinzena' + #13 +
         '3 - Fora mes' + #13 +
         '4 - Fora Dezena' + #13 +
         '5 - Dias 10/20/30' + #13 +
         '6 - Dias 15/30' + #13 +
         '7 - Dias 1/5/10/15/20/25/30' + #13 +
         '8 - Dias 5/15/25' + #13 +
         '9 - Próxima Segunda-feira' + #13 +
         '10 - Próxima Terça-Feira' + #13 +
         '11 - Próxima Quarta-Feira' + #13 +
         '12 - Próxima Quinta-Feira' + #13 +
         '13 - Próxima Sexta-Feira' + #13 +
         '14 - Fora Quinquidio';


  Application.MessageBox(PChar(Msg), 'CRMi', MB_ICONINFORMATION);
end;

procedure TfCadastroFormaPgto.Label3DblClick(Sender: TObject);
var Msg : String;
begin
  Msg := 'Número de Parcelas';

  Application.MessageBox(PChar(Msg), 'CRMi', MB_ICONINFORMATION);
end;

procedure TfCadastroFormaPgto.Label4DblClick(Sender: TObject);
var Msg : String;
begin
  Msg := 'Detalhamento do Desdobramento das Parcelas';


  Application.MessageBox(PChar(Msg), 'CRMi', MB_ICONINFORMATION);
end;

end.
