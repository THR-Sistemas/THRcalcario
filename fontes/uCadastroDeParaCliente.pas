unit uCadastroDeParaCliente;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, DBLookupEh, ToolEdit, DBGridEh,
  JvExControls, JvComponent, JvSpeedButton, JvDBLookup, JvExMask,
  JvToolEdit, JvDBControls, AdvGlowButton, AdvToolBar, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, Menus, cxButtons, GridsEh,
  ComCtrls;

type
  TfCadastroDeParaCliente = class(TForm)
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
    Label1: TLabel;
    lcbCliente: TJvDBLookupCombo;
    lcbNomeCliente: TJvDBLookupCombo;
    JvDBLookupCombo1: TJvDBLookupCombo;
    Label2: TLabel;
    JvDBLookupCombo2: TJvDBLookupCombo;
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
    procedure lcbCodBemMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure dbDataMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure lcbClienteEnter(Sender: TObject);
    procedure lcbNomeClienteEnter(Sender: TObject);
    procedure lcbClienteChange(Sender: TObject);
    procedure lcbNomeClienteChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    Function StatusTecla (Key: integer): boolean;
    procedure JvDBLookupCombo1Change(Sender: TObject);
  private
  Fecha:boolean;
    { Private declarations }
  public

    { Public declarations }
  end;

var
  fCadastroDeParaCliente: TfCadastroDeParaCliente;
  Erro : string;

implementation

uses uDM, udmClientedePara, uMain, uFuncCustom, uVisaoDeParaCliente,
  uConfiguraColuna;

{$R *.dfm}

procedure TfCadastroDeParaCliente.btNovoClick(Sender: TObject);
begin
  if dmClientedePara.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    IF fMain.A021102.Enabled then
    begin
      if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        btSalvarClick( sender );
        dmClientedePara.qryCadastro.Append;
      end
      else
      begin
        dmClientedePara.qryCadastro.Cancel;
        dmClientedePara.qryCadastro.Append;
      end;
    end
    else
    begin
      dmClientedePara.qryCadastro.Cancel;
      dmClientedePara.qryCadastro.Append;
    end;
  end
  else
  begin
      dmClientedePara.qryCadastro.Append;
  end;

end;

procedure TfCadastroDeParaCliente.btSalvarClick(Sender: TObject);
var campo : string;
begin

  Erro := '';
  VerificaCampos( sender );

  if (Erro = '') and (dmClientedePara.qryCadastro.State in [dsEdit, dsInsert]) then
  begin

    campo := IntToStr( dmClientedePara.qryCadastroIDCLIENTE.Value );

    fMain.MudaFonteTiraGrifado( dmClientedePara.qryCadastro, Self );

    dmClientedePara.qryCadastro.Post;

    IF FormAtivo(fVisaoDeParaCliente) then
       fVisaoDeParaCliente.sbAtualizarClick( sender );

    dmClientedePara.qryVisaoClientedePara.Locate('IDCLIENTE', campo, [loCaseInsensitive, loPartialKey]);
  end;
end;

procedure TfCadastroDeParaCliente.btCancelarClick(Sender: TObject);
begin
  if dmClientedePara.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      fMain.MudaFonteTiraGrifado( dmClientedePara.qryCadastro, Self );
      dmClientedePara.qryCadastro.Cancel;
    end;
  end;

end;

procedure TfCadastroDeParaCliente.btSairClick(Sender: TObject);
var botao : integer;
begin
  Fecha := true;
  if dmClientedePara.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    if fMain.A021102.Enabled = true then
    begin
      botao := Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO);
      if botao = 6 then
      begin
        btSalvarClick( sender );
        if Erro = '' then
           Self.close;
      end

      else
      if botao = 7 then
      begin
        dmClientedePara.qryCadastro.Cancel;
        Self.Close;
      end;
    end
    else
    begin
      dmClientedePara.qryCadastro.Cancel;
      Self.Close;
    end
  end
  else
  begin
    dmClientedePara.qryCadastro.Cancel;
    Self.Close;
  end;

end;

procedure TfCadastroDeParaCliente.sbPrimeiroClick(Sender: TObject);
begin
  Erro := '';

  if dmClientedePara.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021102.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmClientedePara.qryVisaoClientedePara.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmClientedePara.qryCadastro, Self );
          dmClientedePara.qryCadastro.Cancel;
          dmClientedePara.qryVisaoClientedePara.First;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmClientedePara.qryCadastro, Self );
         dmClientedePara.qryCadastro.Cancel;
         dmClientedePara.qryVisaoClientedePara.First;
      end;
    end;
  end
  else
  begin
    dmClientedePara.qryVisaoClientedePara.First;
  end;
end;

procedure TfCadastroDeParaCliente.sbAnteriorClick(Sender: TObject);
begin
  Erro := '';

  if dmClientedePara.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021102.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmClientedePara.qryVisaoClientedePara.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmClientedePara.qryCadastro, Self );
          dmClientedePara.qryCadastro.Cancel;
          dmClientedePara.qryVisaoClientedePara.Prior;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmClientedePara.qryCadastro, Self );
         dmClientedePara.qryCadastro.Cancel;
         dmClientedePara.qryVisaoClientedePara.Prior;
      end;
    end;
  end
  else
  begin
    dmClientedePara.qryVisaoClientedePara.Prior;
  end;
end;

procedure TfCadastroDeParaCliente.sbProximoClick(Sender: TObject);
begin
  Erro := '';

  if dmClientedePara.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021102.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmClientedePara.qryVisaoClientedePara.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmClientedePara.qryCadastro, Self );
          dmClientedePara.qryCadastro.Cancel;
          dmClientedePara.qryVisaoClientedePara.Next;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmClientedePara.qryCadastro, Self );
         dmClientedePara.qryCadastro.Cancel;
         dmClientedePara.qryVisaoClientedePara.Next;
      end;
    end;
  end
  else
  begin
    dmClientedePara.qryVisaoClientedePara.Next;
  end;
end;

procedure TfCadastroDeParaCliente.sbUltimoClick(Sender: TObject);
begin
  Erro := '';

  if dmClientedePara.qryCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A021102.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmClientedePara.qryVisaoClientedePara.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmClientedePara.qryCadastro, Self );
          dmClientedePara.qryCadastro.Cancel;
          dmClientedePara.qryVisaoClientedePara.Last;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmClientedePara.qryCadastro, Self );
         dmClientedePara.qryCadastro.Cancel;
         dmClientedePara.qryVisaoClientedePara.Last;
      end;
    end;
  end
  else
  begin
    dmClientedePara.qryVisaoClientedePara.Last;
  end;
end;

Function TfCadastroDeParaCliente.StatusTecla (Key: integer): boolean;//função para desabilitar alt+f4
begin
  Result := Odd (GetKeyState (Key)); //Result := se a tecla for pressionada
end;


procedure TfCadastroDeParaCliente.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin

  If Not fecha Then //se a variavel de fechamento fecha estiver falsa
     Action := caNone
  Else // nao realizará  nenhuma operação
  begin
    fMain.DeletaMenu( fCadastroDeParaCliente );
    fCadastroDeParaCliente := nil;
    Action := caFree;
  end;
end;

procedure TfCadastroDeParaCliente.btOKClick(Sender: TObject);
begin
  btSairClick( sender );
end;

procedure TfCadastroDeParaCliente.FormShow(Sender: TObject);
begin

   if fMain.A021101.Enabled = false then
      btNovo.Enabled := false;

   if fMain.A021102.Enabled = false then
      btSalvar.Enabled := false;

   DM.qParTotal.Close;
   DM.qParTotal.Params[0].Value := fMain.Empresa;
   DM.qParTotal.Open;

   dmClientedePara.qCliente.Close;
   dmClientedePara.qCliente.Params[0].Value := fMain.Empresa;
   dmClientedePara.qCliente.Open;

end;

procedure TfCadastroDeParaCliente.VerificaCampos(Sender: TObject);
begin
  IF lcbCliente.Text     = '' then Erro := Erro + 'Nome' + Chr(10);

  If Erro <> '' Then
  Begin
     MessageDlg('Aviso: O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
     lcbCliente.SetFocus;
  end;
end;

procedure TfCadastroDeParaCliente.FormKeyPress(Sender: TObject; var Key: Char);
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
    if btSair.Visible then
       btSairClick( sender );
end;

procedure TfCadastroDeParaCliente.dbIdentificadorChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmClientedePara.qryCadastro, Self );
end;

procedure TfCadastroDeParaCliente.dbIdentificadorMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
 NomeCampoForm(Self, dmClientedePara.qryCadastro, TDBEdit(Sender).Name, TDBEdit(Sender).Hint);
end;

procedure TfCadastroDeParaCliente.lcbCodBemMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, dmClientedePara.qryCadastro, TJvDBLookupCombo(Sender).Name, TJvDBLookupCombo(Sender).Hint);
end;

procedure TfCadastroDeParaCliente.dbDataMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, dmClientedePara.qryCadastro, TJvDBDateEdit(Sender).Name, TJvDBDateEdit(Sender).Hint);
end;

procedure TfCadastroDeParaCliente.lcbClienteEnter(Sender: TObject);
begin
   dmClientedePara.qCliente.Close;
   dmClientedePara.qCliente.Params[0].Value := fMain.Empresa;
   dmClientedePara.qCliente.SQL[10]  := 'ORDER BY CODCFO';
   dmClientedePara.qCliente.Open;
end;

procedure TfCadastroDeParaCliente.lcbNomeClienteEnter(Sender: TObject);
begin
   dmClientedePara.qCliente.Close;
   dmClientedePara.qCliente.Params[0].Value := fMain.Empresa;
   dmClientedePara.qCliente.SQL[10]  := 'ORDER BY NOME';
   dmClientedePara.qCliente.Open;
end;

procedure TfCadastroDeParaCliente.lcbClienteChange(Sender: TObject);
begin
  dmClientedePara.qryCadastroCODCOLCFODE.AsInteger := dmClientedePara.qClienteCODCOLIGADA.AsInteger;
end;

procedure TfCadastroDeParaCliente.lcbNomeClienteChange(Sender: TObject);
begin
  dmClientedePara.qryCadastroCODCOLCFODE.AsInteger := dmClientedePara.qClienteCODCOLIGADA.AsInteger;
end;

procedure TfCadastroDeParaCliente.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   If StatusTecla (VK_LMENU) And (Key = VK_F4) Then //Se esc e Alt+f4 for apertada
      fecha := False; //variavel fecha vai desabilitar

end;

procedure TfCadastroDeParaCliente.JvDBLookupCombo1Change(Sender: TObject);
begin
  dmClientedePara.qryCadastroCODCOLCFOPARA.AsInteger := dmClientedePara.qClienteCODCOLIGADA.AsInteger;
end;

end.


