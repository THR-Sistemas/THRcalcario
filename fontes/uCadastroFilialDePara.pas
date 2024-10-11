unit uCadastroFilialDePara;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, DBLookupEh, ToolEdit, DBGridEh,
  JvExControls, JvComponent, JvSpeedButton, JvDBLookup, JvExMask,
  JvToolEdit, JvDBControls, AdvGlowButton, AdvToolBar;

type
  TfCadastroFilialDePara = class(TForm)
    pCheque: TPanel;
    Label2: TLabel;
    dbCodClassifica1: TDBEdit;
    Label3: TLabel;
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
    lcbFilialDe: TJvDBLookupCombo;
    Label1: TLabel;
    lcbFilialPara: TJvDBLookupCombo;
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
    procedure dbCodEmpresaChange(Sender: TObject);
    procedure dbCodEmpresaMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure btNovoClick(Sender: TObject);
    procedure VerificaCadastro;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCadastroFilialDePara: TfCadastroFilialDePara;
  Erro : string;

implementation

uses uDM, udmFilialDePara, uMain, uFuncCustom, uVisaoFilialDePara;

{$R *.dfm}

procedure TfCadastroFilialDePara.btSalvarClick(Sender: TObject);
var campo, campo1 : string;
begin

  Erro := '';
  VerificaCampos( sender );

  if (Erro = '') and (dmFilialDePara.qFilialDePara.State in [dsInsert]) then
  begin
     VerificaCadastro;
  end;

  if (Erro = '') and (dmFilialDePara.qFilialDePara.State in [dsEdit, dsInsert]) then
  begin

    dmFilialDePara.qFilialDeParaCODCOLIGADA.Value := fMain.Empresa;

    campo := dmFilialDePara.qFilialDeParaCODFILIALDE.AsString;
    campo1 := dmFilialDePara.qFilialDeParaCODFILIALPARA.AsString;

    fMain.MudaFonteTiraGrifado( dmFilialDePara.qFilialDePara, Self );

    dmFilialDePara.qFilialDePara.Post;

    IF FormAtivo(fVisaoFilialDePara) then
       fVisaoFilialDePara.sbAtualizarClick( sender );

    dmFilialDePara.qFilialDePara.Locate('CODCOLIGADA;CODFILIALDE;CODFILIALPARA', VarArrayOf([fMain.Empresa, campo, campo1]), [loCaseInsensitive, loPartialKey]);


  end;
end;

procedure TfCadastroFilialDePara.btCancelarClick(Sender: TObject);
begin
  if dmFilialDePara.qFilialDePara.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('[00460] - Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      fMain.MudaFonteTiraGrifado( dmFilialDePara.qFilialDePara, Self );
      dmFilialDePara.qFilialDePara.Cancel;
    end;
  end;

end;

procedure TfCadastroFilialDePara.btSairClick(Sender: TObject);
var botao : integer;
begin
  if dmFilialDePara.qFilialDePara.State in [dsEdit, dsInsert] then
  begin
    if fMain.A020702.Enabled = true then
    begin
      botao := Application.MessageBox('[00461] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO);
      if botao = 6 then
      begin
        btSalvarClick( sender );

        if Erro <> '' then
           exit;

        Self.close;
      end

      else
      if botao = 7 then
      begin
        dmFilialDePara.qFilialDePara.Cancel;
        Self.Close;
      end;
    end
    else
    begin
      dmFilialDePara.qFilialDePara.Cancel;
      Self.Close;
    end
  end
  else
  begin
    dmFilialDePara.qFilialDePara.Cancel;
    Self.Close;
  end;

end;

procedure TfCadastroFilialDePara.sbPrimeiroClick(Sender: TObject);
begin
  Erro := '';

  if dmFilialDePara.qFilialDePara.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020702.Enabled = true then
      begin
        if (Application.MessageBox('[00462] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmFilialDePara.qFilialDePara.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFilialDePara.qFilialDePara, Self );
          dmFilialDePara.qFilialDePara.Cancel;
          dmFilialDePara.qFilialDePara.First;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmFilialDePara.qFilialDePara, Self );
         dmFilialDePara.qFilialDePara.Cancel;
         dmFilialDePara.qFilialDePara.First;
      end;
    end;
  end
  else
  begin
    dmFilialDePara.qFilialDePara.First;
  end;

end;

procedure TfCadastroFilialDePara.sbAnteriorClick(Sender: TObject);
begin
  Erro := '';

  if dmFilialDePara.qFilialDePara.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020702.Enabled = true then
      begin
        if (Application.MessageBox('[00463] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmFilialDePara.qFilialDePara.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFilialDePara.qFilialDePara, Self );
          dmFilialDePara.qFilialDePara.Cancel;
          dmFilialDePara.qFilialDePara.Prior;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmFilialDePara.qFilialDePara, Self );
         dmFilialDePara.qFilialDePara.Cancel;
         dmFilialDePara.qFilialDePara.Prior;
      end;
    end;
  end
  else
  begin
    dmFilialDePara.qFilialDePara.Prior;
  end;

  dbCodClassifica1.ReadOnly := true;
end;

procedure TfCadastroFilialDePara.sbProximoClick(Sender: TObject);
begin
  Erro := '';

  if dmFilialDePara.qFilialDePara.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020702.Enabled = true then
      begin
        if (Application.MessageBox('[00464] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmFilialDePara.qFilialDePara.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFilialDePara.qFilialDePara, Self );
          dmFilialDePara.qFilialDePara.Cancel;
          dmFilialDePara.qFilialDePara.Next;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmFilialDePara.qFilialDePara, Self );
         dmFilialDePara.qFilialDePara.Cancel;
         dmFilialDePara.qFilialDePara.Next;
      end;
    end;
  end
  else
  begin
    dmFilialDePara.qFilialDePara.Next;
  end;


end;

procedure TfCadastroFilialDePara.sbUltimoClick(Sender: TObject);
begin
  Erro := '';

  if dmFilialDePara.qFilialDePara.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020702.Enabled = true then
      begin
        if (Application.MessageBox('[00465] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmFilialDePara.qFilialDePara.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFilialDePara.qFilialDePara, Self );
          dmFilialDePara.qFilialDePara.Cancel;
          dmFilialDePara.qFilialDePara.Last;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmFilialDePara.qFilialDePara, Self );
         dmFilialDePara.qFilialDePara.Cancel;
         dmFilialDePara.qFilialDePara.Last;
      end;
    end;
  end
  else
  begin
    dmFilialDePara.qFilialDePara.Last;
  end;


end;

procedure TfCadastroFilialDePara.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fCadastroFilialDePara );
  fCadastroFilialDePara := nil;
  Action := caFree;
end;

procedure TfCadastroFilialDePara.btOKClick(Sender: TObject);
begin
  btSairClick( sender );
end;

procedure TfCadastroFilialDePara.FormShow(Sender: TObject);
begin

   if fMain.A020701.Enabled = false then
      btNovo.Enabled := false;

   if fMain.A020702.Enabled = false then
      btSalvar.Enabled := false;

   DM.qParTotal.Close;
   DM.qParTotal.Params[0].Value := fMain.Empresa;
   DM.qParTotal.Open;

end;

procedure TfCadastroFilialDePara.VerificaCampos(Sender: TObject);
begin
//  If dbCodClassifica1.Text = '' then Erro := Erro + 'Código' + Chr(10);
  IF lcbFilialDe.Text   = '' then Erro := Erro + 'Filial De' + Chr(10);

  IF lcbFilialPara.Text   = '' then Erro := Erro + 'Filial Para' + Chr(10);

  If Erro <> '' Then
  Begin
     MessageDlg('[00468] - Aviso: O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
  end;
end;

procedure TfCadastroFilialDePara.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroFilialDePara.dbCodEmpresaChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmFilialDePara.qFilialDePara, Self );
end;

procedure TfCadastroFilialDePara.dbCodEmpresaMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
 NomeCampoForm(Self, dmFilialDePara.qFilialDePara, TDBEdit(Sender).Name, TDBEdit(Sender).Hint);
end;

procedure TfCadastroFilialDePara.btNovoClick(Sender: TObject);
begin
  if dmFilialDePara.qFilialDePara.State in [dsEdit, dsInsert] then
  begin
    IF fMain.A020702.Enabled then
    begin
      if (Application.MessageBox('[00466] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        btSalvarClick( sender );

        if Erro <> '' then
           exit;

        dmFilialDePara.qFilialDePara.Append;
      end
      else
      begin
        dmFilialDePara.qFilialDePara.Cancel;
        dmFilialDePara.qFilialDePara.Append;
      end;
    end
    else
    begin
      dmFilialDePara.qFilialDePara.Cancel;
      dmFilialDePara.qFilialDePara.Append;
    end;
  end
  else
  begin
      dmFilialDePara.qFilialDePara.Append;
  end;


end;

procedure TfCadastroFilialDePara.VerificaCadastro;
begin
(*
  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMFILIALDEPARA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND CODINDICE = ' + QuotedStr(dbCodClassifica1.Text) );
  DM.QAux.Open;

  if not DM.QAux.IsEmpty then
  begin
    Application.MessageBox('[00467] - Aviso: Código Já Existente !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
    Erro := 'A';
  end;

  DM.QAux.Close; *)
end;

procedure TfCadastroFilialDePara.FormCreate(Sender: TObject);
begin
  with dmFilialDePara do
  begin
    qFilial.Close;
    qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qFilial.Open;

    qFilial2.Close;
    qFilial2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qFilial2.Open;
  end;
end;

end.





