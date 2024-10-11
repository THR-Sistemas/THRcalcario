unit uCadastroDePara;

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
  TfCadastroDePara = class(TForm)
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
    pGrid: TPanel;
    dbgGrid: TDBGridEh;
    AdvDockPanel2: TAdvDockPanel;
    AdvToolBar4: TAdvToolBar;
    AdvGlowButton1: TAdvGlowButton;
    AdvGlowButton2: TAdvGlowButton;
    AdvGlowButton3: TAdvGlowButton;
    AdvGlowButton4: TAdvGlowButton;
    AdvGlowButton5: TAdvGlowButton;
    Panel3: TPanel;
    Label4: TLabel;
    Label18: TLabel;
    lcbProduto: TJvDBLookupCombo;
    lcbNomeProduto: TJvDBLookupCombo;
    lcbNomeIndice: TJvDBLookupCombo;
    lcbIndice: TJvDBLookupCombo;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    lcbCliente: TJvDBLookupCombo;
    lcbNomeCliente: TJvDBLookupCombo;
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
    procedure adAlterarClick(Sender: TObject);
    procedure lcbClienteEnter(Sender: TObject);
    procedure lcbNomeClienteEnter(Sender: TObject);
    procedure lcbClienteChange(Sender: TObject);
    procedure lcbNomeClienteChange(Sender: TObject);
    procedure lcbProdutoEnter(Sender: TObject);
    procedure lcbNomeProdutoEnter(Sender: TObject);
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure AdvGlowButton5Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure AdvGlowButton3Click(Sender: TObject);
    procedure AdvGlowButton4Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    Function StatusTecla (Key: integer): boolean;
    procedure dbgGridDblClick(Sender: TObject);
  private
  Fecha:boolean;
    { Private declarations }
  public

    { Public declarations }
  end;

var
  fCadastroDePara: TfCadastroDePara;
  Erro : string;

implementation

uses uDM, udmDePara, uMain, uFuncCustom, uVisaoDePara,
  uConfiguraColuna;

{$R *.dfm}

procedure TfCadastroDePara.btNovoClick(Sender: TObject);
begin
  if dmDePara.qCadastro.State in [dsEdit, dsInsert] then
  begin
    IF fMain.A020902.Enabled then
    begin
      if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        btSalvarClick( sender );
        dmDePara.qCadastro.Append;
      end
      else
      begin
        dmDePara.qCadastro.Cancel;
        dmDePara.qCadastro.Append;
      end;
    end
    else
    begin
      dmDePara.qCadastro.Cancel;
      dmDePara.qCadastro.Append;
    end;
  end
  else
  begin
      dmDePara.qCadastro.Append;
  end;

end;

procedure TfCadastroDePara.btSalvarClick(Sender: TObject);
var campo : string;
begin

  Erro := '';
  VerificaCampos( sender );

  if (Erro = '') and (dmDePara.qCadastro.State in [dsEdit, dsInsert]) then
  begin

    dmDePara.qCadastroCODCOLIGADA.Value := fMain.Empresa;

    if dmDePara.qCadastro.State in [dsInsert] then
    begin
       dmDePara.qCadastroIDCLIENTEDEPARA.Value := valorAutomatico('IDCLIENTEDEPARA', 'C');
    end;

    campo := IntToStr( dmDePara.qCadastroIDCLIENTEDEPARA.Value );

    fMain.MudaFonteTiraGrifado( dmDePara.qCadastro, Self );

    dmDePara.qCadastro.Post;

    IF FormAtivo(fVisaoDePara) then
       fVisaoDePara.sbAtualizarClick( sender );

    dmDePara.qVisao.Locate('IDCLIENTEDEPARA', campo, [loCaseInsensitive, loPartialKey]);
  end;
end;

procedure TfCadastroDePara.btCancelarClick(Sender: TObject);
begin
  if dmDePara.qCadastro.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      fMain.MudaFonteTiraGrifado( dmDePara.qCadastro, Self );
      dmDePara.qCadastro.Cancel;
    end;
  end;

end;

procedure TfCadastroDePara.btSairClick(Sender: TObject);
var botao : integer;
begin
  Fecha := true;
  if dmDePara.qCadastro.State in [dsEdit, dsInsert] then
  begin
    if fMain.A020902.Enabled = true then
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
        dmDePara.qCadastro.Cancel;
        Self.Close;
      end;
    end
    else
    begin
      dmDePara.qCadastro.Cancel;
      Self.Close;
    end
  end
  else
  begin
    dmDePara.qCadastro.Cancel;
    Self.Close;
  end;

end;

procedure TfCadastroDePara.sbPrimeiroClick(Sender: TObject);
begin
  Erro := '';

  if dmDePara.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020902.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmDePara.qVisao.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmDePara.qCadastro, Self );
          dmDePara.qCadastro.Cancel;
          dmDePara.qVisao.First;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmDePara.qCadastro, Self );
         dmDePara.qCadastro.Cancel;
         dmDePara.qVisao.First;
      end;
    end;
  end
  else
  begin
    dmDePara.qVisao.First;
  end;
end;

procedure TfCadastroDePara.sbAnteriorClick(Sender: TObject);
begin
  Erro := '';

  if dmDePara.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020902.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmDePara.qVisao.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmDePara.qCadastro, Self );
          dmDePara.qCadastro.Cancel;
          dmDePara.qVisao.Prior;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmDePara.qCadastro, Self );
         dmDePara.qCadastro.Cancel;
         dmDePara.qVisao.Prior;
      end;
    end;
  end
  else
  begin
    dmDePara.qVisao.Prior;
  end;
end;

procedure TfCadastroDePara.sbProximoClick(Sender: TObject);
begin
  Erro := '';

  if dmDePara.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020902.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmDePara.qVisao.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmDePara.qCadastro, Self );
          dmDePara.qCadastro.Cancel;
          dmDePara.qVisao.Next;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmDePara.qCadastro, Self );
         dmDePara.qCadastro.Cancel;
         dmDePara.qVisao.Next;
      end;
    end;
  end
  else
  begin
    dmDePara.qVisao.Next;
  end;
end;

procedure TfCadastroDePara.sbUltimoClick(Sender: TObject);
begin
  Erro := '';

  if dmDePara.qCadastro.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020902.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          dmDePara.qVisao.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmDePara.qCadastro, Self );
          dmDePara.qCadastro.Cancel;
          dmDePara.qVisao.Last;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( dmDePara.qCadastro, Self );
         dmDePara.qCadastro.Cancel;
         dmDePara.qVisao.Last;
      end;
    end;
  end
  else
  begin
    dmDePara.qVisao.Last;
  end;
end;

Function TfCadastroDePara.StatusTecla (Key: integer): boolean;//função para desabilitar alt+f4
begin
  Result := Odd (GetKeyState (Key)); //Result := se a tecla for pressionada
end;


procedure TfCadastroDePara.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin

  If Not fecha Then //se a variavel de fechamento fecha estiver falsa
     Action := caNone
  Else // nao realizará  nenhuma operação
  begin
    fMain.DeletaMenu( fCadastroDePara );
    fCadastroDePara := nil;
    Action := caFree;
  end;
end;

procedure TfCadastroDePara.btOKClick(Sender: TObject);
begin
  btSairClick( sender );
end;

procedure TfCadastroDePara.FormShow(Sender: TObject);
begin

   if fMain.A020901.Enabled = false then
      btNovo.Enabled := false;

   if fMain.A020902.Enabled = false then
      btSalvar.Enabled := false;

   DM.qParTotal.Close;
   DM.qParTotal.Params[0].Value := fMain.Empresa;
   DM.qParTotal.Open;

   dmDePara.qCliente.Close;
   dmDePara.qCliente.Params[0].Value := fMain.Empresa;
   dmDePara.qCliente.Open;

   CarregaGrid( dbgGrid );


end;

procedure TfCadastroDePara.VerificaCampos(Sender: TObject);
begin
  IF lcbCliente.Text     = '' then Erro := Erro + 'Nome' + Chr(10);

  If Erro <> '' Then
  Begin
     MessageDlg('Aviso: O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
     lcbCliente.SetFocus;
  end;
end;

procedure TfCadastroDePara.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroDePara.dbIdentificadorChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmDePara.qCadastro, Self );
end;

procedure TfCadastroDePara.dbIdentificadorMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
 NomeCampoForm(Self, dmDePara.qCadastro, TDBEdit(Sender).Name, TDBEdit(Sender).Hint);
end;

procedure TfCadastroDePara.lcbCodBemMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, dmDePara.qCadastro, TJvDBLookupCombo(Sender).Name, TJvDBLookupCombo(Sender).Hint);
end;

procedure TfCadastroDePara.dbDataMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, dmDePara.qCadastro, TJvDBDateEdit(Sender).Name, TJvDBDateEdit(Sender).Hint);
end;

procedure TfCadastroDePara.adAlterarClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtual := dbgGrid;
  fConfiguraColuna.ShowModal;
end;

procedure TfCadastroDePara.lcbClienteEnter(Sender: TObject);
begin
   dmDePara.qCliente.Close;
   dmDePara.qCliente.Params[0].Value := fMain.Empresa;
   dmDePara.qCliente.SQL[10]  := 'ORDER BY CODCFO';
   dmDePara.qCliente.Open;
end;

procedure TfCadastroDePara.lcbNomeClienteEnter(Sender: TObject);
begin
   dmDePara.qCliente.Close;
   dmDePara.qCliente.Params[0].Value := fMain.Empresa;
   dmDePara.qCliente.SQL[10]  := 'ORDER BY NOME';
   dmDePara.qCliente.Open;
end;

procedure TfCadastroDePara.lcbClienteChange(Sender: TObject);
begin
  dmDePara.qCadastroCODCOLCFO.AsInteger := dmDePara.qClienteCODCOLIGADA.AsInteger;
end;

procedure TfCadastroDePara.lcbNomeClienteChange(Sender: TObject);
begin
  dmDePara.qCadastroCODCOLCFO.AsInteger := dmDePara.qClienteCODCOLIGADA.AsInteger;
end;

procedure TfCadastroDePara.lcbProdutoEnter(Sender: TObject);
begin
  dmDePara.qProduto.Close;
  dmDePara.qProduto.Params[0].Value := fMain.Empresa;
  dmDePara.qProduto.SQL[10] := 'ORDER BY CODIGOPRD';
  dmDePara.qProduto.Open;
end;

procedure TfCadastroDePara.lcbNomeProdutoEnter(Sender: TObject);
begin
  dmDePara.qProduto.Close;
  dmDePara.qProduto.Params[0].Value := fMain.Empresa;
  dmDePara.qProduto.SQL[10] := 'ORDER BY NOMEFANTASIA';
  dmDePara.qProduto.Open;
end;

procedure TfCadastroDePara.AdvGlowButton1Click(Sender: TObject);
begin
  if dmDePara.qCadastro.State = dsInsert then
  begin
    if ( Application.MessageBox( 'Aviso: Para continuar o Cadastro e preciso salvar as informações. Deseja continuar?', 'CRMi', MB_YESNO or MB_ICONQUESTION ) = mrYes ) then
    begin
      btSalvarClick(Sender);
      btCancelar.Enabled := false;
      btSair.Enabled := false;
    end
    else
      PageControl1.ActivePage := tsIndent;

  end;
  dmDePara.qIndice.Close;
  dmDePara.qIndice.Params[0].Value := fMain.Empresa;
  dmDePara.qIndice.Open;

  dmDePara.qProduto.Close;
  dmDePara.qProduto.Params[0].Value := fMain.Empresa;
  dmDePara.qProduto.Open;

  dmDePara.qCadastroItem.Append;

  Panel3.Visible := TRUE;

  dbgGrid.Enabled := FALSE;

  AdvDockPanel2.Enabled := FALSE;

  Panel2.Enabled := FALSE;

end;

procedure TfCadastroDePara.AdvGlowButton5Click(Sender: TObject);
begin
  dmDePara.qIndice.Close;
  dmDePara.qIndice.Params[0].Value := fMain.Empresa;
  dmDePara.qIndice.Open;

  dmDePara.qProduto.Close;
  dmDePara.qProduto.Params[0].Value := fMain.Empresa;
  dmDePara.qProduto.Open;

  Panel3.Visible := TRUE;

  dbgGrid.Enabled := FALSE;

  AdvDockPanel2.Enabled := FALSE;

  Panel2.Enabled := FALSE;  
end;

procedure TfCadastroDePara.cxButton2Click(Sender: TObject);
begin
  IF ( dmDePara.qCadastroItem.State IN [dsEdit,dsInsert] ) then
  begin
    if ( Application.MessageBox( 'Aviso: Deseja Cancelar as Alterações?', 'CRMi' , MB_YESNO or MB_ICONQUESTION ) = mrYes ) then
    begin
      dmDePara.qCadastroItem.Cancel;

      Panel3.Visible := FALSE;

      dbgGrid.Enabled := TRUE;

      AdvDockPanel2.Enabled := TRUE;

      Panel2.Enabled := TRUE;

    end;
  end
  else
  begin
    Panel3.Visible := FALSE;

    dbgGrid.Enabled := TRUE;

    AdvDockPanel2.Enabled := TRUE;

    Panel2.Enabled := TRUE;
  end;
end;

procedure TfCadastroDePara.cxButton1Click(Sender: TObject);
begin
  IF ( dmDePara.qCadastroItem.State IN [dsEdit,dsInsert] ) then
  begin
    if lcbProduto.Text = '' then
    begin
      ShowMessage( 'Aviso: Produto deve ser Informado!' );
      lcbProduto.SetFocus;
      Exit;
    end;

    if lcbIndice.Text = '' then
    begin
      ShowMessage( 'Aviso: Índice deve ser Informado!' );
      lcbIndice.SetFocus;
      Exit;
    end;

    dmDePara.qCadastroItem.Post;

    Panel3.Visible := FALSE;

    dbgGrid.Enabled := TRUE;

    AdvDockPanel2.Enabled := TRUE;

    Panel2.Enabled := TRUE;

    btCancelar.Enabled := true;

    btSair.Enabled := true;
  end;
end;

procedure TfCadastroDePara.AdvGlowButton3Click(Sender: TObject);
begin
  dmDePara.qVisaoItem.Close;
  dmDePara.qVisaoItem.Params[0].Value := fMain.Empresa;
  dmDePara.qVisaoItem.Params[1].Value := dmDePara.qCadastroIDCLIENTEDEPARA.AsInteger;
  dmDePara.qVisaoItem.Open;
end;

procedure TfCadastroDePara.AdvGlowButton4Click(Sender: TObject);
begin
  if ( Application.MessageBox( 'Aviso: Deseja Realmente excluir o item selecionado?','CRMi', MB_YESNO or MB_ICONQUESTION ) = mrYes ) then
  begin
    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' DELETE CRMDEPARAPRODUTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDCLIENTEDEPARA = ' + IntToStr( dmDePara.qVisaoItemIDCLIENTEDEPARA.AsInteger ) );
    DM.QAux.SQL.Add( ' AND CODIGOPRDDE = ' + IntToStr( dmDePara.qVisaoItemCODIGOPRDDE.AsInteger ) );
    DM.QAux.SQL.Add( ' AND CODIGOPRDPARA = ' + IntToStr( dmDePara.qVisaoItemCODIGOPRDPARA.AsInteger ) );    
    TRY
      BEGIN
        DM.QAux.ExecSQL;

        ShowMessage( 'Aviso: Excluído com Sucesso!' );
      end;
    except
      begin
        Application.MessageBox( 'Erro: Erro na Exclusão! Contate o Administrador.','CRMi', MB_OK or MB_ICONHAND );
      end;
    end;
  end;

  AdvGlowButton3Click( Sender );
end;

procedure TfCadastroDePara.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   If StatusTecla (VK_LMENU) And (Key = VK_F4) Then //Se esc e Alt+f4 for apertada
      fecha := False; //variavel fecha vai desabilitar

end;

procedure TfCadastroDePara.dbgGridDblClick(Sender: TObject);
begin
  AdvGlowButton5Click( Sender );
end;

end.


