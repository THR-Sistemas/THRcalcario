unit uCadastroIndice;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, DBLookupEh, ToolEdit, DBGridEh,
  JvExControls, JvComponent, JvSpeedButton, JvDBLookup, JvExMask,
  JvToolEdit, JvDBControls, AdvGlowButton, AdvToolBar;

type
  TfCadastroIndice = class(TForm)
    pCheque: TPanel;
    Label2: TLabel;
    dbCodClassifica1: TDBEdit;
    Label3: TLabel;
    dbDescricao: TDBEdit;
    Label4: TLabel;
    dbCampoLivre: TDBEdit;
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
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCadastroIndice: TfCadastroIndice;
  Erro : string;

implementation

uses uDM, udmIndice, uMain, uFuncCustom, uVisaoIndice;

{$R *.dfm}

procedure TfCadastroIndice.btSalvarClick(Sender: TObject);
var campo : string;
begin

  Erro := '';
  VerificaCampos( sender );

  if (Erro = '') and (dmIndice.qIndice.State in [dsInsert]) then
  begin
     VerificaCadastro;
     dmIndice.qIndiceCODINDICE.AsString := ZerosEsq( IntToStr( valorAutomatico( 'IDINDICE', 'C' ) ), 6 );
  end;

  if (Erro = '') and (dmIndice.qIndice.State in [dsEdit, dsInsert]) then
  begin

    dmIndice.qIndiceCODCOLIGADA.Value := fMain.Empresa;

    campo := dmIndice.qIndiceCODINDICE.Value;

    fMain.MudaFonteTiraGrifado( dmIndice.qIndice, Self );

    dmIndice.qIndice.Post;

    IF FormAtivo(fVisaoIndice) then
       fVisaoIndice.sbAtualizarClick( sender );

    dmIndice.qIndice.Locate('CODINDICE', campo, [loCaseInsensitive, loPartialKey]);


  end;
end;

procedure TfCadastroIndice.btCancelarClick(Sender: TObject);
begin
  if dmIndice.qIndice.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('[00460] - Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      fMain.MudaFonteTiraGrifado( dmIndice.qIndice, Self );
      dmIndice.qIndice.Cancel;
    end;
  end;

end;

procedure TfCadastroIndice.btSairClick(Sender: TObject);
var botao : integer;
begin
  if dmIndice.qIndice.State in [dsEdit, dsInsert] then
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
        dmIndice.qIndice.Cancel;
        Self.Close;
      end;
    end
    else
    begin
      dmIndice.qIndice.Cancel;
      Self.Close;
    end
  end
  else
  begin
    dmIndice.qIndice.Cancel;
    Self.Close;
  end;

end;

procedure TfCadastroIndice.sbPrimeiroClick(Sender: TObject);
begin
  Erro := '';

  if dmIndice.qIndice.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020702.Enabled = true then
      begin
        if (Application.MessageBox('[00462] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmIndice.qIndice.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmIndice.qIndice, Self );
          dmIndice.qIndice.Cancel;
          dmIndice.qIndice.First;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmIndice.qIndice, Self );
         dmIndice.qIndice.Cancel;
         dmIndice.qIndice.First;
      end;
    end;
  end
  else
  begin
    dmIndice.qIndice.First;
  end;

end;

procedure TfCadastroIndice.sbAnteriorClick(Sender: TObject);
begin
  Erro := '';

  if dmIndice.qIndice.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020702.Enabled = true then
      begin
        if (Application.MessageBox('[00463] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmIndice.qIndice.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmIndice.qIndice, Self );
          dmIndice.qIndice.Cancel;
          dmIndice.qIndice.Prior;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmIndice.qIndice, Self );
         dmIndice.qIndice.Cancel;
         dmIndice.qIndice.Prior;
      end;
    end;
  end
  else
  begin
    dmIndice.qIndice.Prior;
  end;

  dbCodClassifica1.ReadOnly := true;
end;

procedure TfCadastroIndice.sbProximoClick(Sender: TObject);
begin
  Erro := '';

  if dmIndice.qIndice.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020702.Enabled = true then
      begin
        if (Application.MessageBox('[00464] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmIndice.qIndice.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmIndice.qIndice, Self );
          dmIndice.qIndice.Cancel;
          dmIndice.qIndice.Next;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmIndice.qIndice, Self );
         dmIndice.qIndice.Cancel;
         dmIndice.qIndice.Next;
      end;
    end;
  end
  else
  begin
    dmIndice.qIndice.Next;
  end;


end;

procedure TfCadastroIndice.sbUltimoClick(Sender: TObject);
begin
  Erro := '';

  if dmIndice.qIndice.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020702.Enabled = true then
      begin
        if (Application.MessageBox('[00465] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmIndice.qIndice.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmIndice.qIndice, Self );
          dmIndice.qIndice.Cancel;
          dmIndice.qIndice.Last;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmIndice.qIndice, Self );
         dmIndice.qIndice.Cancel;
         dmIndice.qIndice.Last;
      end;
    end;
  end
  else
  begin
    dmIndice.qIndice.Last;
  end;


end;

procedure TfCadastroIndice.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fCadastroIndice );
  fCadastroIndice := nil;
  Action := caFree;
end;

procedure TfCadastroIndice.btOKClick(Sender: TObject);
begin
  btSairClick( sender );
end;

procedure TfCadastroIndice.FormShow(Sender: TObject);
begin

   if fMain.A020701.Enabled = false then
      btNovo.Enabled := false;

   if fMain.A020702.Enabled = false then
      btSalvar.Enabled := false;

   DM.qParTotal.Close;
   DM.qParTotal.Params[0].Value := fMain.Empresa;
   DM.qParTotal.Open;

end;

procedure TfCadastroIndice.VerificaCampos(Sender: TObject);
begin
//  If dbCodClassifica1.Text = '' then Erro := Erro + 'Código' + Chr(10);
  IF dbDescricao.Text   = '' then Erro := Erro + 'Descrição' + Chr(10);

  If Erro <> '' Then
  Begin
     MessageDlg('[00468] - Aviso: O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
     dbDescricao.SetFocus;
  end;
end;

procedure TfCadastroIndice.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroIndice.dbCodEmpresaChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmIndice.qIndice, Self );
end;

procedure TfCadastroIndice.dbCodEmpresaMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
 NomeCampoForm(Self, dmIndice.qIndice, TDBEdit(Sender).Name, TDBEdit(Sender).Hint);
end;

procedure TfCadastroIndice.btNovoClick(Sender: TObject);
begin
  if dmIndice.qIndice.State in [dsEdit, dsInsert] then
  begin
    IF fMain.A020702.Enabled then
    begin
      if (Application.MessageBox('[00466] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        btSalvarClick( sender );

        if Erro <> '' then
           exit;

        dmIndice.qIndice.Append;
      end
      else
      begin
        dmIndice.qIndice.Cancel;
        dmIndice.qIndice.Append;
      end;
    end
    else
    begin
      dmIndice.qIndice.Cancel;
      dmIndice.qIndice.Append;
    end;
  end
  else
  begin
      dmIndice.qIndice.Append;
  end;


end;

procedure TfCadastroIndice.VerificaCadastro;
begin

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMINDICE WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND CODINDICE = ' + QuotedStr(dbCodClassifica1.Text) );
  DM.QAux.Open;

  if not DM.QAux.IsEmpty then
  begin
    Application.MessageBox('[00467] - Aviso: Código Já Existente !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
    Erro := 'A';
  end;

  DM.QAux.Close;
end;

end.





