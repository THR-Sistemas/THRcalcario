unit uCadastroTipoVeiculo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, DBLookupEh, ToolEdit, DBGridEh,
  JvExControls, JvComponent, JvSpeedButton, JvDBLookup, JvExMask,
  JvToolEdit, JvDBControls, AdvGlowButton, AdvToolBar;

type
  TfCadastroTipoVeiculo = class(TForm)
    pCheque: TPanel;
    Label2: TLabel;
    dbCodClassifica1: TDBEdit;
    Label3: TLabel;
    dbDescricao: TDBEdit;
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
    DBCheckBox1: TDBCheckBox;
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
    procedure DBCheckBox1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private

    { Private declarations }
  public
    mudanca: boolean;  
    { Public declarations }
  end;

var
  fCadastroTipoVeiculo: TfCadastroTipoVeiculo;
  Erro : string;

implementation

uses uDM, uDMTipoVeiculo, uMain, uFuncCustom, uVisaoIndice,
  uVisaoTipoVeiculo;

{$R *.dfm}

procedure TfCadastroTipoVeiculo.btSalvarClick(Sender: TObject);
var campo : string;
    qUltimo: TQuery;
begin
  qUltimo := TQuery.Create(nil);
  qUltimo.DatabaseName := DM.CRM.DatabaseName;

  Erro := '';
  VerificaCampos( sender );

  if (Erro = '') and (dmTipoVeiculo.qCadastro.State in [dsInsert , dsEdit]) then
  begin
    if (dmTipoVeiculo.qCadastro.State in [dsInsert]) then
    BEGIN
      qUltimo.SQL.Clear;
      QUltimo.SQL.Add( ' SELECT ISNULL( MAX( IDTIPOVEICULO ), 0 ) + 1 ULTIMO FROM CRMTIPOVEICULO ' );
      qUltimo.Open;

      dmTipoVeiculo.qCadastroIDTIPOVEICULO.AsInteger := qUltimo.FieldByName( 'ULTIMO' ).AsInteger;
      if not mudanca then

    END;

    campo := IntToStr( dmTipoVeiculo.qCadastroIDTIPOVEICULO.Value );

    fMain.MudaFonteTiraGrifado( dmTipoVeiculo.qCadastro, Self );

    dmTipoVeiculo.qCadastro.Post;

    IF FormAtivo(fVisaoTipoVeiculo) then
       fVisaoTipoVeiculo.sbAtualizarClick( sender );

     dmTipoVeiculo.qVisao.Locate('IDTIPOVEICULO', campo, [loCaseInsensitive, loPartialKey]);


  end;
end;

procedure TfCadastroTipoVeiculo.btCancelarClick(Sender: TObject);
begin
  if dmTipoVeiculo.qCadastro.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('[00460] - Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      fMain.MudaFonteTiraGrifado( dmTipoVeiculo.qCadastro, Self );
      dmTipoVeiculo.qCadastro.Cancel;
    end;
  end;

end;

procedure TfCadastroTipoVeiculo.btSairClick(Sender: TObject);
var botao : integer;
begin
  if dmTipoVeiculo.qCadastro.State in [dsEdit, dsInsert] then
  begin
    if fMain.A021202.Enabled = true then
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
        dmTipoVeiculo.qCadastro.Cancel;
        Self.Close;
      end;
    end
    else
    begin
      dmTipoVeiculo.qCadastro.Cancel;
      Self.Close;
    end
  end
  else
  begin
    dmTipoVeiculo.qCadastro.Cancel;
    Self.Close;
  end;

end;

procedure TfCadastroTipoVeiculo.sbPrimeiroClick(Sender: TObject);
begin
  Erro := '';

  if dmTipoVeiculo.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021202.Enabled = true then
      begin
        if (Application.MessageBox('[00462] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmTipoVeiculo.qVisao.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTipoVeiculo.qCadastro, Self );
          dmTipoVeiculo.qCadastro.Cancel;
          dmTipoVeiculo.qVisao.First;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmTipoVeiculo.QCadastro, Self );
         dmTipoVeiculo.qCadastro.Cancel;
         dmTipoVeiculo.qVisao.First;
      end;
    end;
  end
  else
  begin
    dmTipoVeiculo.qVisao.First;
  end;

end;

procedure TfCadastroTipoVeiculo.sbAnteriorClick(Sender: TObject);
begin
  Erro := '';

  if dmTipoVeiculo.QCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021202.Enabled = true then
      begin
        if (Application.MessageBox('[00463] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmTipoVeiculo.qVisao.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTipoVeiculo.QCadastro, Self );
          dmTipoVeiculo.QCadastro.Cancel;
          dmTipoVeiculo.qVisao.Prior;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmTipoVeiculo.QCadastro, Self );
         dmTipoVeiculo.QCadastro.Cancel;
         dmTipoVeiculo.qVisao.Prior;
      end;
    end;
  end
  else
  begin
    dmTipoVeiculo.qVisao.Prior;
  end;

end;

procedure TfCadastroTipoVeiculo.sbProximoClick(Sender: TObject);
begin
  Erro := '';

  if dmTipoVeiculo.QCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021202.Enabled = true then
      begin
        if (Application.MessageBox('[00464] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmTipoVeiculo.qVisao.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTipoVeiculo.QCadastro, Self );
          dmTipoVeiculo.QCadastro.Cancel;
          dmTipoVeiculo.qVisao.Next;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmTipoVeiculo.QCadastro, Self );
         dmTipoVeiculo.QCadastro.Cancel;
         dmTipoVeiculo.qVisao.Next;
      end;
    end;
  end
  else
  begin
    dmTipoVeiculo.qVisao.Next;
  end;


end;

procedure TfCadastroTipoVeiculo.sbUltimoClick(Sender: TObject);
begin
  Erro := '';

  if dmTipoVeiculo.QCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021202.Enabled = true then
      begin
        if (Application.MessageBox('[00465] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmTipoVeiculo.qVisao.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTipoVeiculo.QCadastro, Self );
          dmTipoVeiculo.QCadastro.Cancel;
          dmTipoVeiculo.qVisao.Last;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmTipoVeiculo.QCadastro, Self );
         dmTipoVeiculo.QCadastro.Cancel;
         dmTipoVeiculo.qVisao.Last;
      end;
    end;
  end
  else
  begin
    dmTipoVeiculo.qVisao.Last;
  end;


end;

procedure TfCadastroTipoVeiculo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fCadastroTipoVeiculo );
  fCadastroTipoVeiculo := nil;
  Action := caFree;
end;

procedure TfCadastroTipoVeiculo.btOKClick(Sender: TObject);
begin
  btSairClick( sender );
end;

procedure TfCadastroTipoVeiculo.FormShow(Sender: TObject);
begin

   if fMain.A021201.Enabled = false then
      btNovo.Enabled := false;

   if fMain.A021202.Enabled = false then
      btSalvar.Enabled := false;

   DM.qParTotal.Close;
   DM.qParTotal.Params[0].Value := fMain.Empresa;
   DM.qParTotal.Open;

end;

procedure TfCadastroTipoVeiculo.VerificaCampos(Sender: TObject);
begin
//  If dbCodClassifica1.Text = '' then Erro := Erro + 'Código' + Chr(10);
  IF dbDescricao.Text   = '' then Erro := Erro + 'Descrição' + Chr(10);

  If Erro <> '' Then
  Begin
     MessageDlg('[00468] - Aviso: O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
     dbDescricao.SetFocus;
  end;
end;

procedure TfCadastroTipoVeiculo.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroTipoVeiculo.dbCodEmpresaChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmTipoVeiculo.QCadastro, Self );
end;

procedure TfCadastroTipoVeiculo.dbCodEmpresaMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
 NomeCampoForm(Self, dmTipoVeiculo.QCadastro, TDBEdit(Sender).Name, TDBEdit(Sender).Hint);
end;

procedure TfCadastroTipoVeiculo.btNovoClick(Sender: TObject);
begin
  if dmTipoVeiculo.QCadastro.State in [dsEdit, dsInsert] then
  begin
    IF fMain.A021202.Enabled then
    begin
      if (Application.MessageBox('[00466] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        btSalvarClick( sender );

        if Erro <> '' then
           exit;

        dmTipoVeiculo.QCadastro.Append;
      end
      else
      begin
        dmTipoVeiculo.QCadastro.Cancel;
        dmTipoVeiculo.QCadastro.Append;
      end;
    end
    else
    begin
      dmTipoVeiculo.QCadastro.Cancel;
      dmTipoVeiculo.QCadastro.Append;
    end;
  end
  else
  begin
      dmTipoVeiculo.QCadastro.Append;
  end;


end;

procedure TfCadastroTipoVeiculo.DBCheckBox1Click(Sender: TObject);
begin
  mudanca := true;
end;

procedure TfCadastroTipoVeiculo.FormKeyDown(Sender: TObject; var Key: Word;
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





