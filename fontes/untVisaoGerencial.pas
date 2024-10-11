unit untVisaoGerencial;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, JvExDBGrids, JvDBGrid, ExtCtrls, AdvGlowButton,
  StdCtrls, Mask, JvExMask, JvToolEdit, AdvToolBar, JvExControls,
  JvDBLookup, ComCtrls;

type
  TfVisaoGerencial = class(TForm)
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    AdvToolBarContainer1: TAdvToolBarContainer;
    Label3: TLabel;
    Label4: TLabel;
    dtInicio: TJvDateEdit;
    dtFim: TJvDateEdit;
    btPesquisar: TAdvGlowButton;
    Panel1: TPanel;
    lbTotalCliente: TLabel;
    Panel2: TPanel;
    edtCliente: TEdit;
    Label1: TLabel;
    AdvToolBarContainer2: TAdvToolBarContainer;
    btRelatorio: TAdvGlowButton;
    Label2: TLabel;
    lcbFilial: TJvDBLookupCombo;
    AdvToolBarContainer3: TAdvToolBarContainer;
    sbAlteraColuna: TAdvToolBarButton;
    AdvGlowButton1: TAdvGlowButton;
    pgcPrincipal: TPageControl;
    TabSheet1: TTabSheet;
    dbgGerencial: TJvDBGrid;
    TabSheet2: TTabSheet;
    JvDBGrid1: TJvDBGrid;
    procedure btPesquisarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edtClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CarregaDetalhe(Cliente: String);
    procedure CarregaDetalheFrete(Transportadora: String);
    procedure dbgGerencialDblClick(Sender: TObject);
    procedure btRelatorioClick(Sender: TObject);
    procedure sbAlteraColunaClick(Sender: TObject);
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure JvDBGrid1DblClick(Sender: TObject);
    procedure pgcPrincipalChange(Sender: TObject);
    procedure dbgGerencialTitleClick(Column: TColumn);
  private
    { Private declarations }
  public
    { Public declarations }
    cOrdem : String;
    Flag : Integer;
  end;

var
  fVisaoGerencial: TfVisaoGerencial;

implementation

uses udmGerencial, uFuncCustom, uMain, untVisaoGerencialDetalhe,
  uVisaoLiberacaoGerencial, uConfiguraColuna, uDM, DB;

{$R *.dfm}

procedure TfVisaoGerencial.btPesquisarClick(Sender: TObject);
begin
  with DM do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' DELETE FROM CRMDATAREL WHERE ITEM_ID = -1 ');
    qAux.ExecSQL;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' INSERT INTO CRMDATAREL(ITEM_ID, DATAINI, DATAFIN) VALUES (-1, ' +
                 QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ', ' +
                 QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)) + ')');
    qAux.ExecSQL;
  end;

  with dmGerencial do
  begin
    if pgcPrincipal.ActivePageIndex = 0 then
    begin
      if lcbFilial.Text = '' then
      begin
        Application.MessageBox('Favor informar a Filial!', 'CRMi', MB_ICONWARNING);
        Exit;
      end;

      qVisaoResumo.Close;
      qVisaoResumo.SQL.Clear;
      qVisaoResumo.SQL.Add(' SELECT A.CODCFO, ' +
                           '        A.CODFILIAL, ' +
                           '        A.CODCOLCFO, ' +
                           '        A.NOME, ' +
                           '        SUM(ISNULL(A.QTDEPESAGEM, 0)) QTDEPESAGEM, ' +
                           '        SUM(ISNULL(A.VALORPESAGEM, 0)) VALORPESAGEM, ' +
                           '        SUM(ISNULL(A.QTDECOMNOTA, 0)) QTDECOMNOTA, ' +
                           '        SUM(ISNULL(A.VALORCOMNOTA, 0)) VALORCOMNOTA, ' +
                           '        SUM(ISNULL(A.QTDEPESAGEM_COMPRA, 0)) QTDEPESAGEM_COMPRA, ' +
                           '        SUM(ISNULL(A.VALORPESAGEM_COMPRA, 0)) VALORPESAGEM_COMPRA, ' +
                           '        SUM(ISNULL(A.QTDEFRETE, 0))  QTDEFRETE, ' +
                           '        SUM(ISNULL(A.VALORFRETE, 0)) VALORFRETE, ' +
                           '        SUM(ISNULL(A.QTDEPESAGEM, 0)) - SUM(ISNULL(A.QTDECOMNOTA, 0)) QTDEDIFERENCA, ' +
                           '        SUM(ISNULL(A.VALORPESAGEM, 0)) - SUM(ISNULL(A.VALORCOMNOTA, 0)) VALORDIFERENCA, ' +
                           '        MAX(A.CODCXAGERENCIAL) CODCXAGERENCIAL, ' +
                           '        MAX(A.CODCPG) CODCPG, ' +
                           '        MAX(A.CODCCUSTOGERENCIAL) CODCCUSTOGERENCIAL ' +
                           ' FROM ( ');


      qVisaoResumo.SQL.Add(sqlResumoSN);

      qVisaoResumo.SQL.Add(' GROUP BY A.CODCOLIGADA, A.CODFILIAL, A.CODCFO , A.CODCOLCFO, E.NOME ');

      qVisaoResumo.SQL.Add(' UNION ');

      qVisaoResumo.SQL.Add(sqlResumoCN);

      qVisaoResumo.SQL.Add(' GROUP BY A.CODCOLIGADA, A.CODFILIAL, D.CODCFO, A.CODCOLCFO, D.NOME ');

      qVisaoResumo.SQL.Add(' UNION ');

      qVisaoResumo.SQL.Add(sqlResumoCalcario);

      qVisaoResumo.SQL.Add(' GROUP BY A.CODCOLIGADA, A.CODFILIAL, E.CODCFO, A.CODCOLCFO, E.NOME ');

      qVisaoResumo.SQL.Add(' UNION ');

      qVisaoResumo.SQL.Add(sqlResumoFrete);

      qVisaoResumo.SQL.Add(' GROUP BY A.CODCOLIGADA, A.CODFILIAL, A.CODCFO, A.CODCOLCFO, E.NOME ');

      qVisaoResumo.SQL.Add(' UNION ');

      qVisaoResumo.SQL.Add(sqlResumoCompra);

      qVisaoResumo.SQL.Add(' GROUP BY A.CODCOLIGADA, A.CODFILIAL, A.CODCFO, A.CODCOLCFO, E.NOME ');

      qVisaoResumo.SQL.Add(' ) A WHERE 1 = 1 ');

      if Trim(edtCliente.Text) <> '' then
        qVisaoResumo.SQL.Add(' AND A.NOME LIKE ' + QuotedStr(Trim(edtCliente.Text)));

      if Trim(lcbFilial.Text) <> '' then
        qVisaoResumo.SQL.Add(' AND A.CODFILIAL = ' + lcbFilial.KeyValue);

      qVisaoResumo.SQL.Add(' GROUP BY A.CODCFO, A.CODFILIAL, A.CODCOLCFO, A.NOME ' +
                           ' ORDER BY 2');

      qVisaoResumo.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      qVisaoResumo.ParamByName('CODFILIAL').Value := lcbFilial.KeyValue;
      qVisaoResumo.ParamByName('DATAINICIAL').Value := dtInicio.Date;
      qVisaoResumo.ParamByName('DATAFINAL').Value := dtFim.Date;
//      qVisaoResumo.SQL.SaveToFile('C:\SQL.txt');
      qVisaoResumo.Open;
    end
    else if pgcPrincipal.ActivePageIndex = 1 then
    begin
      qVisaoResumoFrete.Close;
      qVisaoResumoFrete.SQL.Clear;
      qVisaoResumoFrete.SQL.Add(sqlResumoFretePagar);

//      if Trim(edtCliente.Text) <> '' then
//        qVisaoResumo.SQL.Add(' AND A.NOME LIKE ' + QuotedStr(Trim(edtCliente.Text)));

      qVisaoResumoFrete.SQL.Add(' GROUP BY X.CODCOLIGADA, X.TRANSPORTADORA, X.CODCFO_TRA ' +
                                ' ORDER BY X.CODCOLIGADA, X.TRANSPORTADORA, X.CODCFO_TRA ');

      qVisaoResumoFrete.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      qVisaoResumoFrete.ParamByName('DATAINICIAL').Value := dtInicio.Date;
      qVisaoResumoFrete.ParamByName('DATAFINAL').Value := dtFim.Date;
//      qVisaoResumoFrete.SQL.SaveToFile('C:\SQL.txt');
      qVisaoResumoFrete.Open;
    end;
  end;
end;

procedure TfVisaoGerencial.FormShow(Sender: TObject);
begin
  pgcPrincipal.ActivePageIndex := 0;

  Ajustatela ( fVisaoGerencial );

  CarregaGridj( dbgGerencial );

  dtInicio.Date := Now;
  dtFim.Date := Now;

  with DM do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMDATAREL WHERE ITEM_ID = -1 ');
    qAux.Open;

    if not qAux.isEmpty then
    begin
      dtInicio.Date := qAux.FieldByName('DATAINI').AsDateTime;
      dtFim.Date := qAux.FieldByName('DATAFIN').AsDateTime;
    end;
  end;

  dtInicio.SetFocus;
end;

procedure TfVisaoGerencial.FormCreate(Sender: TObject);
begin
  if dmGerencial = Nil then
    Application.CreateForm(TdmGerencial, dmGerencial);
end;

procedure TfVisaoGerencial.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu(fVisaoGerencial);

  if fLiberacaoGerencial = Nil then
    FreeAndNil(dmGerencial);

  fVisaoGerencial := Nil;
  Action := caFree;
end;

procedure TfVisaoGerencial.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    Close;
end;

procedure TfVisaoGerencial.edtClienteKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
    btPesquisarClick(Nil);
end;

procedure TfVisaoGerencial.CarregaDetalhe(Cliente: String);
begin
  with dmGerencial do
  begin
    qVisaoDetalhe.Close;
    qVisaoDetalhe.SQL.Clear;
    qVisaoDetalhe.SQL.Add(' SELECT A.CODFILIAL, ' +
                          '        A.CODCOLIGADA, ' +
                          '        A.CODCFO, ' +
                          '        A.NOME, ' +
                          '        A.CODIGOPRD, ' +
                          '        A.IDPRD, ' +
                          '        A.DESCRICAO, ' +
                          '        CAST(A.CODCPG AS VARCHAR(10)) CODCPG, ' +
                          '        SUM(ISNULL(A.QTDEPESAGEM, 0)) QTDEPESAGEM, ' +
                          '        SUM(ISNULL(A.VALORPESAGEM, 0)) VALORPESAGEM, ' +
                          '        SUM(ISNULL(A.QTDECOMNOTA, 0)) QTDECOMNOTA, ' +
                          '        SUM(ISNULL(A.VALORCOMNOTA, 0)) VALORCOMNOTA, ' +
                          '        SUM(ISNULL(A.QTDEPESAGEM_COMPRA, 0)) QTDEPESAGEM_COMPRA, ' +
                          '        SUM(ISNULL(A.VALORPESAGEM_COMPRA, 0)) VALORPESAGEM_COMPRA, ' +
                          '        SUM(ISNULL(A.QTDEFRETE, 0)) QTDEFRETE, ' +
                          '        SUM(ISNULL(A.VALORFRETE, 0)) VALORFRETE, ' +
                          '        SUM(ISNULL(A.QTDEPESAGEM, 0)) - SUM(ISNULL(A.QTDECOMNOTA, 0)) QTDEDIFERENCA, ' +
                          '        SUM(ISNULL(A.VALORPESAGEM, 0)) - SUM(ISNULL(A.VALORCOMNOTA, 0)) VALORDIFERENCA, ' +
                          '        MAX(A.OBSERVACAOPRODUTO) OBSERVACAOPRODUTO ' +
                          ' FROM ( ');


    qVisaoDetalhe.SQL.Add(sqlDetalheSN);
    qVisaoDetalhe.SQL.Add('   AND E.CODCFO = :CODCFO ');

    qVisaoDetalhe.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO , E.NOME, D.CODIGOPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

    qVisaoDetalhe.SQL.Add(' UNION ');

    qVisaoDetalhe.SQL.Add(sqlDetalheCN);
    qVisaoDetalhe.SQL.Add('   AND D.CODCFO = :CODCFO ');

    qVisaoDetalhe.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, D.CODCFO, D.NOME, C.CODIGOPRD, C.IDPRD, C.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

    qVisaoDetalhe.SQL.Add(' UNION ');

    qVisaoDetalhe.SQL.Add(sqlDetalheCalcario);
    qVisaoDetalhe.SQL.Add('   AND E.CODCFO = :CODCFO ');

    qVisaoDetalhe.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGOPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

    qVisaoDetalhe.SQL.Add(' UNION ');

    qVisaoDetalhe.SQL.Add(sqlDetalheFrete);
    qVisaoDetalhe.SQL.Add('   AND E.CODCFO = :CODCFO ');

    qVisaoDetalhe.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGOPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

    qVisaoDetalhe.SQL.Add(' UNION ');

    qVisaoDetalhe.SQL.Add(sqlDetalheCompra);
    qVisaoDetalhe.SQL.Add('   AND E.CODCFO = :CODCFO ');

    qVisaoDetalhe.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGOPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

    qVisaoDetalhe.SQL.Add(' ) A WHERE 1 = 1 ');

//    qVisaoDetalhe.SQL.Add(' AND A.CODCPG IS NOT NULL ');

    qVisaoDetalhe.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, A.CODCPG, A.CODCFO, A.NOME, A.CODIGOPRD, A.IDPRD, A.DESCRICAO, A.CODCPG ' +
                          ' ORDER BY 1, 3');

    qVisaoDetalhe.ParamByName('CODCFO').Value := Cliente;
    qVisaoDetalhe.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qVisaoDetalhe.ParamByName('CODFILIAL').Value := lcbFilial.KeyValue;
    qVisaoDetalhe.ParamByName('DATAINICIAL').Value := dtInicio.Date;
    qVisaoDetalhe.ParamByName('DATAFINAL').Value := dtFim.Date;
//    qVisaoDetalhe.SQL.SaveToFile('C:\SQL.txt');
    qVisaoDetalhe.Open;

    Application.CreateForm(TfVisaoGerencialDetalhe, fVisaoGerencialDetalhe);
    fMain.AdicionaMenu( fVisaoGerencialDetalhe );
    fVisaoGerencialDetalhe.ShowModal;
  end;
end;

procedure TfVisaoGerencial.dbgGerencialDblClick(Sender: TObject);
begin
  CarregaDetalhe(dmGerencial.qVisaoResumoCODCFO.Value);
end;

procedure TfVisaoGerencial.btRelatorioClick(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
  begin
    with dmGerencial do
    begin
      Periodo := FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', dtFim.Date);

      qGerencial.Close;
      qGerencial.SQL.Clear;
      qGerencial.SQL.Add(' SELECT A.CODCFO, ' +
                         '        A.CODFILIAL, ' +
                         '        A.NOME, ' +
                         '        A.CODIGOPRD, ' +
                         '        A.DESCRICAO, ' +
                         '        CAST(A.CODCPG AS VARCHAR(10)) CODCPG, ' +
                         '        SUM(ISNULL(A.QTDEPESAGEM, 0)) QTDEPESAGEM, ' +
                         '        SUM(ISNULL(A.VALORPESAGEM, 0)) VALORPESAGEM, ' +
                         '        SUM(ISNULL(A.QTDECOMNOTA, 0)) QTDECOMNOTA, ' +
                         '        SUM(ISNULL(A.VALORCOMNOTA, 0)) VALORCOMNOTA, ' +
                         '        SUM(ISNULL(A.QTDEPESAGEM_COMPRA, 0)) QTDEPESAGEM_COMPRA, ' +
                         '        SUM(ISNULL(A.VALORPESAGEM_COMPRA, 0)) VALORPESAGEM_COMPRA, ' +
                         '        SUM(ISNULL(A.QTDEFRETE, 0)) QTDEFRETE, ' +
                         '        SUM(ISNULL(A.VALORFRETE, 0)) VALORFRETE, ' +
                         '        SUM(ISNULL(A.QTDEPESAGEM, 0)) - SUM(ISNULL(A.QTDECOMNOTA, 0)) QTDEDIFERENCA, ' +
                         '        SUM(ISNULL(A.VALORPESAGEM, 0)) - SUM(ISNULL(A.VALORCOMNOTA, 0)) VALORDIFERENCA, ' +
                         '        MAX(A.OBSERVACAOPRODUTO) OBSERVACAOPRODUTO ' + 
                         ' FROM ( ');


      qGerencial.SQL.Add(sqlDetalheSN);

      qGerencial.SQL.Add(' GROUP BY A.CODCOLIGADA, A.CODFILIAL, E.CODCFO , E.NOME, D.CODIGOPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

      qGerencial.SQL.Add(' UNION ');

      qGerencial.SQL.Add(sqlDetalheCN);

      qGerencial.SQL.Add(' GROUP BY A.CODCOLIGADA, A.CODFILIAL, D.CODCFO, D.NOME, C.CODIGOPRD, C.IDPRD, C.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

      qGerencial.SQL.Add(' UNION ');

      qGerencial.SQL.Add(sqlDetalheCalcario);

      qGerencial.SQL.Add(' GROUP BY A.CODCOLIGADA, A.CODFILIAL, E.CODCFO, E.NOME, D.CODIGOPRD , D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

      qGerencial.SQL.Add(' UNION ');

      qGerencial.SQL.Add(sqlDetalheFrete);

      qGerencial.SQL.Add(' GROUP BY A.CODCOLIGADA, A.CODFILIAL, E.CODCFO, E.NOME, D.CODIGOPRD , D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

      qGerencial.SQL.Add(' UNION ');

      qGerencial.SQL.Add(sqlDetalheCompra);

      qGerencial.SQL.Add(' GROUP BY A.CODCOLIGADA, A.CODFILIAL, E.CODCFO, E.NOME, D.CODIGOPRD , D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

      qGerencial.SQL.Add(' ) A WHERE 1 = 1 ');

  //    qGerencial.SQL.Add(' AND A.CODCPG IS NOT NULL ');

      if Trim(edtCliente.Text) <> '' then
        qGerencial.SQL.Add(' AND A.NOME LIKE ' + QuotedStr(Trim(edtCliente.Text)));

      qGerencial.SQL.Add(' GROUP BY A.CODCFO, A.CODFILIAL, A.NOME, A.CODIGOPRD, A.DESCRICAO, A.CODCPG ');

//      qGerencial.SQL.Add(' HAVING SUM(ISNULL(A.VALORPESAGEM, 0)) - SUM(ISNULL(A.VALORCOMNOTA, 0)) > 0 ');

      qGerencial.SQL.Add(' ORDER BY 1, 3 ');

      qGerencial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      qGerencial.ParamByName('CODFILIAL').Value := lcbFilial.KeyValue;
      qGerencial.ParamByName('DATAINICIAL').Value := dtInicio.Date;
      qGerencial.ParamByName('DATAFINAL').Value := dtFim.Date;
//      qGerencial.SQL.SaveToFile('C:\CRMi\SQL_RELATORIO.txt');
      qGerencial.Open;

      if qGerencial.IsEmpty then
        Application.MessageBox('Não existe dados para exibição!', 'CRMi', MB_ICONWARNING)
      else
        pprGerencial.Print;
    end;
  end
  else
  begin
    dmGerencial.Periodo := FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', dtFim.Date);

    if dmGerencial.qVisaoResumoFrete.IsEmpty then
    begin
      Application.MessageBox('Não existe dados para exibição!', 'CRMi', MB_ICONWARNING);
      Exit;
    end
    else if dmGerencial.qVisaoDetalheFrete.IsEmpty then
    begin
      with dmGerencial do
      begin
        qVisaoDetalheFrete.Close;
        qVisaoDetalheFrete.SQL.Clear;
        qVisaoDetalheFrete.SQL.Add(sqlDetalheFretePagar);

        qVisaoDetalheFrete.SQL.Add(' GROUP BY X.CODCOLIGADA, X.CODFILIAL, X.TRANSPORTADORA, X.CODCPG, X.CODCCUSTO, X.PRODUTO, X.CODCFO_TRA, X.CODTB1FLX ' +
                                   ' ORDER BY X.CODCOLIGADA, X.CODFILIAL, X.TRANSPORTADORA, X.CODCPG, X.CODCCUSTO, X.PRODUTO, X.CODCFO_TRA, X.CODTB1FLX ');

        qVisaoDetalheFrete.ParamByName('CODCFO_TRA').Value := qVisaoResumoFreteCODCFO_TRA.AsString;
        qVisaoDetalheFrete.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
        qVisaoDetalheFrete.ParamByName('DATAINICIAL').Value := dtInicio.Date;
        qVisaoDetalheFrete.ParamByName('DATAFINAL').Value := dtFim.Date;
//        qVisaoDetalheFrete.SQL.SaveToFile('C:\SQL.txt');
        qVisaoDetalheFrete.Open;
      end;
    end;

    with dmGerencial do
    begin
      if qVisaoDetalheFrete.IsEmpty then
        Application.MessageBox('Não existe dados para exibição!', 'CRMi', MB_ICONWARNING)
      else
        pprRelGerencialFretePagar.Print;
    end;
  end;
end;

procedure TfVisaoGerencial.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbgGerencial;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoGerencial.AdvGlowButton1Click(Sender: TObject);
begin
  if lcbFilial.Text = '' then
  begin
    Application.MessageBox('Favor informar a Filial!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if pgcPrincipal.ActivePageIndex = 0 then
  begin
    if dmGerencial.qVisaoResumo.IsEmpty then
    begin
      Application.MessageBox('Não existe dados para exibição!', 'CRMi', MB_ICONWARNING);
      Exit;
    end;
  end
  else if pgcPrincipal.ActivePageIndex = 1 then
  begin
  end;

  with dmGerencial do
  begin
    TipoImpressao := 'IMPRESSAO';
    
    qRelDemonstrativo.Close;
    qRelDemonstrativo.SQL.Clear;
    qRelDemonstrativo.SQL.Add(' SELECT A.CODFILIAL, ' +
                              '        A.CODCOLIGADA, ' +
                              '        A.CODCFO, ' +
                              '        A.NOME, ' +
                              '        A.CODIGOPRD, ' +
                              '        A.IDPRD, ' +
                              '        A.DESCRICAO, ' +
                              '        CAST(A.CODCPG AS VARCHAR(10)) CODCPG, ' +
                              '        CAST( SUM(ISNULL(A.QTDEPESAGEM, 0)) AS NUMERIC(14,2)) QTDEPESAGEM, ' +
                              '        CAST( SUM(ISNULL(A.VALORPESAGEM, 0)) AS NUMERIC(14,2)) VALORPESAGEM, ' +
                              '        CAST( SUM(ISNULL(A.QTDECOMNOTA, 0)) AS NUMERIC(14,2)) QTDECOMNOTA, ' +
                              '        CAST( SUM(ISNULL(A.VALORCOMNOTA, 0)) AS NUMERIC(14,2)) VALORCOMNOTA, ' +
                              '        CAST( SUM(ISNULL(A.QTDEPESAGEM_COMPRA, 0)) AS NUMERIC(14,2)) QTDEPESAGEM_COMPRA, ' +
                              '        CAST( SUM(ISNULL(A.VALORPESAGEM_COMPRA, 0)) AS NUMERIC(14,2)) VALORPESAGEM_COMPRA, ' +
                              '        CAST( SUM(ISNULL(A.QTDEFRETE, 0)) AS NUMERIC(14,2)) QTDEFRETE, ' +
                              '        CAST( SUM(ISNULL(A.VALORFRETE, 0)) AS NUMERIC(14,2)) VALORFRETE, ' +
                              '        CAST( SUM(ISNULL(A.QTDEPESAGEM, 0)) - SUM(ISNULL(A.QTDECOMNOTA, 0)) AS NUMERIC(14,2)) QTDEDIFERENCA, ' +
                              '        CAST( SUM(ISNULL(A.VALORPESAGEM, 0)) - SUM(ISNULL(A.VALORCOMNOTA, 0)) AS NUMERIC(14,2)) VALORDIFERENCA, ' +
                              '        MAX(A.OBSERVACAOPRODUTO) OBSERVACAOPRODUTO ' +
                              ' FROM ( ');


    qRelDemonstrativo.SQL.Add(sqlDetalheSN);
    qRelDemonstrativo.SQL.Add('   AND E.CODCFO = ' + QuotedStr(qVisaoResumoCODCFO.AsString));

    qRelDemonstrativo.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO , E.NOME, D.CODIGOPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

    qRelDemonstrativo.SQL.Add(' UNION ');

    qRelDemonstrativo.SQL.Add(sqlDetalheCN);
    qRelDemonstrativo.SQL.Add('   AND D.CODCFO = ' + QuotedStr(qVisaoResumoCODCFO.AsString));

    qRelDemonstrativo.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, D.CODCFO, D.NOME, C.CODIGOPRD, C.IDPRD, C.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

    qRelDemonstrativo.SQL.Add(' UNION ');

    qRelDemonstrativo.SQL.Add(sqlDetalheCalcario);
    qRelDemonstrativo.SQL.Add('   AND E.CODCFO = ' + QuotedStr(qVisaoResumoCODCFO.AsString));

    qRelDemonstrativo.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGOPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

    qRelDemonstrativo.SQL.Add(' UNION ');

    qRelDemonstrativo.SQL.Add(sqlDetalheFrete);
    qRelDemonstrativo.SQL.Add('   AND E.CODCFO = ' + QuotedStr(qVisaoResumoCODCFO.AsString));

    qRelDemonstrativo.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGOPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

    qRelDemonstrativo.SQL.Add(' UNION ');

    qRelDemonstrativo.SQL.Add(sqlDetalheCompra);
    qRelDemonstrativo.SQL.Add('   AND E.CODCFO = ' + QuotedStr(qVisaoResumoCODCFO.AsString));

    qRelDemonstrativo.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGOPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

    qRelDemonstrativo.SQL.Add(' ) A WHERE 1 = 1 ');

//    qVisaoDetalhe.SQL.Add(' AND A.CODCPG IS NOT NULL ');

    qRelDemonstrativo.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, A.CODCFO, A.NOME, A.CODIGOPRD, A.IDPRD, A.DESCRICAO, A.CODCPG ' +
                              ' ORDER BY 1, 3');

//    qRelDemonstrativo.ParamByName('CODCFO').Value := qVisaoResumoCODCFO.AsString;
    qRelDemonstrativo.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qRelDemonstrativo.ParamByName('CODFILIAL').Value := lcbFilial.KeyValue;
    qRelDemonstrativo.ParamByName('DATAINICIAL').Value := dtInicio.Date;
    qRelDemonstrativo.ParamByName('DATAFINAL').Value := dtFim.Date;
//    qRelDemonstrativo.SQL.SaveToFile('C:\SQL_PRINCIPAL.txt');
    qRelDemonstrativo.Open;

    if (qVisaoResumoQTDEFRETE.AsFloat > 0) then
    begin
      qRelDemonstrativoFrete.Close;
      qRelDemonstrativoFrete.SQL.Clear;
      qRelDemonstrativoFrete.SQL.Add(' SELECT A.CODFILIAL, ' +
                                     '        A.CODCOLIGADA, ' +
                                     '        A.CODCFO, ' +
                                     '        A.NOME, ' +
                                     '        A.CODIGOPRD, ' +
                                     '        A.IDPRD, ' +
                                     '        A.DESCRICAO, ' +
                                     '        CAST(A.CODCPG AS VARCHAR(10)) CODCPG, ' +
                                     '        CAST( SUM(ISNULL(A.QTDEPESAGEM, 0)) AS NUMERIC(14,2)) QTDEPESAGEM, ' +
                                     '        CAST( SUM(ISNULL(A.VALORPESAGEM, 0)) AS NUMERIC(14,2)) VALORPESAGEM, ' +
                                     '        CAST( SUM(ISNULL(A.QTDECOMNOTA, 0)) AS NUMERIC(14,2)) QTDECOMNOTA, ' +
                                     '        CAST( SUM(ISNULL(A.VALORCOMNOTA, 0)) AS NUMERIC(14,2)) VALORCOMNOTA, ' +
                                     '        CAST( SUM(ISNULL(A.QTDEPESAGEM_COMPRA, 0)) AS NUMERIC(14,2)) QTDEPESAGEM_COMPRA, ' +
                                     '        CAST( SUM(ISNULL(A.VALORPESAGEM_COMPRA, 0)) AS NUMERIC(14,2)) VALORPESAGEM_COMPRA, ' +
                                     '        CAST( SUM(ISNULL(A.QTDEFRETE, 0)) AS NUMERIC(14,2)) QTDEFRETE, ' +
                                     '        CAST( SUM(ISNULL(A.VALORFRETE, 0)) AS NUMERIC(14,2)) VALORFRETE, ' +
                                     '        CAST( SUM(ISNULL(A.QTDEPESAGEM, 0)) - SUM(ISNULL(A.QTDECOMNOTA, 0)) AS NUMERIC(14,2)) QTDEDIFERENCA, ' +
                                     '        CAST( SUM(ISNULL(A.VALORPESAGEM, 0)) - SUM(ISNULL(A.VALORCOMNOTA, 0)) AS NUMERIC(14,2)) VALORDIFERENCA ' +
                                     ' FROM ( ');

      qRelDemonstrativoFrete.SQL.Add(sqlDetalheFrete);
      qRelDemonstrativoFrete.SQL.Add('   AND E.CODCFO = ' + QuotedStr(qVisaoResumoCODCFO.AsString));

//      qRelDemonstrativoFrete.SQL.Add('   AND A.CODCPG = ' + QuotedStr(qVisaoResumoCODCPG.AsString));

      qRelDemonstrativoFrete.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGOPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

      qRelDemonstrativoFrete.SQL.Add(' ) A WHERE 1 = 1 ');

      qRelDemonstrativoFrete.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, A.CODCFO, A.NOME, A.CODIGOPRD, A.IDPRD, A.DESCRICAO, A.CODCPG ' +
                                     ' ORDER BY 1, 3');

//      qRelDemonstrativoFrete.ParamByName('CODCFO').Value := qVisaoResumoCODCFO.AsString;
      qRelDemonstrativoFrete.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      qRelDemonstrativoFrete.ParamByName('CODFILIAL').Value := lcbFilial.KeyValue;
      qRelDemonstrativoFrete.ParamByName('DATAINICIAL').Value := dtInicio.Date;
      qRelDemonstrativoFrete.ParamByName('DATAFINAL').Value := dtFim.Date;
//      qRelDemonstrativoFrete.SQL.SaveToFile('C:\SQL_FRETE.txt');
      qRelDemonstrativoFrete.Open;
    end
    else
      qRelDemonstrativoFrete.Close;

    if (qVisaoResumoQTDEPESAGEM_COMPRA.AsFloat > 0) then
    begin
      qRelDemonstrativoCompra.Close;
      qRelDemonstrativoCompra.SQL.Clear;
      qRelDemonstrativoCompra.SQL.Add(' SELECT A.CODFILIAL, ' +
                                      '        A.CODCOLIGADA, ' +
                                      '        A.CODCFO, ' +
                                      '        A.NOME, ' +
                                      '        A.CODIGOPRD, ' +
                                      '        A.IDPRD, ' +
                                      '        CASE A.IDPRD WHEN 271 THEN ''ARGILA 1B2A'' ELSE A.DESCRICAO END AS DESCRICAO, ' +
                                      '        CAST(A.CODCPG AS VARCHAR(10)) CODCPG, ' +
                                      '        CAST( SUM(ISNULL(A.QTDEPESAGEM, 0)) AS NUMERIC(14,2)) QTDEPESAGEM, ' +
                                      '        CAST( SUM(ISNULL(A.VALORPESAGEM, 0)) AS NUMERIC(14,2)) VALORPESAGEM, ' +
                                      '        CAST( SUM(ISNULL(A.QTDECOMNOTA, 0)) AS NUMERIC(14,2)) QTDECOMNOTA, ' +
                                      '        CAST( SUM(ISNULL(A.VALORCOMNOTA, 0)) AS NUMERIC(14,2)) VALORCOMNOTA, ' +
                                      '        CAST( SUM(ISNULL(A.QTDEPESAGEM_COMPRA, 0)) AS NUMERIC(14,2)) QTDEPESAGEM_COMPRA, ' +
                                      '        CAST( SUM(ISNULL(A.VALORPESAGEM_COMPRA, 0)) AS NUMERIC(14,2)) VALORPESAGEM_COMPRA, ' +
                                      '        CAST( SUM(ISNULL(A.QTDEFRETE, 0)) AS NUMERIC(14,2)) QTDEFRETE, ' +
                                      '        CAST( SUM(ISNULL(A.VALORFRETE, 0)) AS NUMERIC(14,2)) VALORFRETE, ' +
                                      '        CAST( SUM(ISNULL(A.QTDEPESAGEM, 0)) - SUM(ISNULL(A.QTDECOMNOTA, 0)) AS NUMERIC(14,2)) QTDEDIFERENCA, ' +
                                      '        CAST( SUM(ISNULL(A.VALORPESAGEM, 0)) - SUM(ISNULL(A.VALORCOMNOTA, 0)) AS NUMERIC(14,2)) VALORDIFERENCA ' +
                                      ' FROM ( ');

      qRelDemonstrativoCompra.SQL.Add(sqlDetalheCompra);
      qRelDemonstrativoCompra.SQL.Add('   AND A.CODCFO = ' + QuotedStr(qVisaoResumoCODCFO.AsString));

//      qRelDemonstrativoCompra.SQL.Add('   AND A.CODCPG = ' + QuotedStr(qVisaoResumoCODCPG.AsString));

      qRelDemonstrativoCompra.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGOPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO, A.CODCPG ');

      qRelDemonstrativoCompra.SQL.Add(' ) A WHERE 1 = 1 ');

      qRelDemonstrativoCompra.SQL.Add(' GROUP BY A.CODFILIAL, A.CODCOLIGADA, A.CODCFO, A.NOME, A.CODIGOPRD, A.IDPRD, A.DESCRICAO, A.CODCPG ' +
                                      ' ORDER BY 1, 3');

//      qRelDemonstrativoCompra.ParamByName('CODCFO').Value := qVisaoResumoCODCFO.AsString;
      qRelDemonstrativoCompra.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      qRelDemonstrativoCompra.ParamByName('CODFILIAL').Value := lcbFilial.KeyValue;
      qRelDemonstrativoCompra.ParamByName('DATAINICIAL').Value := dtInicio.Date;
      qRelDemonstrativoCompra.ParamByName('DATAFINAL').Value := dtFim.Date;
//      qRelDemonstrativoCompra.SQL.SaveToFile('C:\SQL_COMPRA.txt');
      qRelDemonstrativoCompra.Open;
    end
    else
      qRelDemonstrativoCompra.Close;

    if (qVisaoResumoVALORFRETE.AsFloat = 0) then
      ppSubReport2.Visible := False
    else
      ppSubReport2.Visible := True;

    if (qVisaoResumoVALORPESAGEM_COMPRA.AsFloat = 0) then
      ppSubReport1.Visible := False
    else
      ppSubReport1.Visible := True;

    if qRelDemonstrativo.IsEmpty then
      Application.MessageBox('Não existe dados para exibição!', 'CRMi', MB_ICONWARNING)
    else
      pprRelDemonstrativo.Print;
  end;
end;

procedure TfVisaoGerencial.CarregaDetalheFrete(Transportadora: String);
begin
  with dmGerencial do
  begin
    qVisaoDetalheFrete.Close;
    qVisaoDetalheFrete.SQL.Clear;
    qVisaoDetalheFrete.SQL.Add(sqlDetalheFretePagar);

    qVisaoDetalheFrete.SQL.Add(' GROUP BY X.CODCOLIGADA, X.CODFILIAL, X.TRANSPORTADORA, X.CODCPG, X.CODCCUSTO, X.PRODUTO, X.CODCFO_TRA, X.CODTB1FLX ' +
                               ' ORDER BY X.CODCOLIGADA, X.CODFILIAL, X.TRANSPORTADORA, X.CODCPG, X.CODCCUSTO, X.PRODUTO, X.CODCFO_TRA, X.CODTB1FLX ');

    qVisaoDetalheFrete.ParamByName('CODCFO_TRA').Value := Transportadora;
    qVisaoDetalheFrete.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qVisaoDetalheFrete.ParamByName('DATAINICIAL').Value := dtInicio.Date;
    qVisaoDetalheFrete.ParamByName('DATAFINAL').Value := dtFim.Date;
//    qVisaoDetalheFrete.SQL.SaveToFile('C:\SQL.txt');
    qVisaoDetalheFrete.Open;

    Application.CreateForm(TfVisaoGerencialDetalhe, fVisaoGerencialDetalhe);
    fMain.AdicionaMenu( fVisaoGerencialDetalhe );
    fVisaoGerencialDetalhe.ShowModal;
  end;
end;

procedure TfVisaoGerencial.JvDBGrid1DblClick(Sender: TObject);
begin
  if Trim(dmGerencial.qVisaoResumoFrete.FieldByName('CODCFO_TRA').AsString) = '' then
    Application.MessageBox('Não existe cliente cadastrado para esta transportadora!', 'CRMi', MB_ICONWARNING)
  else
    CarregaDetalheFrete(dmGerencial.qVisaoResumoFrete.FieldByName('CODCFO_TRA').AsString);
end;

procedure TfVisaoGerencial.pgcPrincipalChange(Sender: TObject);
begin
//  AdvGlowButton1.Enabled := pgcPrincipal.ActivePageIndex = 0;
end;

procedure TfVisaoGerencial.dbgGerencialTitleClick(Column: TColumn);
var I,IdColuna : integer;
begin
   IdColuna := Column.Index;
   cOrdem := Column.FieldName;

   if cOrdem = 'CODCFO' then
     cOrdem := '1'
   else if cOrdem = 'CODFILIAL' then
     cOrdem := '2'
   else if cOrdem = 'CODCOLCFO' then
     cOrdem := '3'
   else if cOrdem = 'NOME' then
     cOrdem := '4'
   else if cOrdem = 'QTDEPESAGEM' then
     cOrdem := '5'
   else if cOrdem = 'VALORPESAGEM' then
     cOrdem := '6'
   else if cOrdem = 'QTDECOMNOTA' then
     cOrdem := '7'
   else if cOrdem = 'VALORCOMNOTA' then
     cOrdem := '8'
   else if cOrdem = 'QTDEPESAGEM_COMPRA' then
     cOrdem := '9'
   else if cOrdem = 'VALORPESAGEM_COMPRA' then
     cOrdem := '10'
   else if cOrdem = 'QTDEFRETE' then
     cOrdem := '11'
   else if cOrdem = 'VALORFRETE' then
     cOrdem := '12'
   else if cOrdem = 'QTDEDIFERENCA' then
     cOrdem := '13'
   else if cOrdem = 'VALORDIFERENCA' then
     cOrdem := '14'
   else if cOrdem = 'CODCXAGERENCIAL' then
     cOrdem := '15'
   else if cOrdem = 'CODCPG' then
     cOrdem := '16'
   else if cOrdem = 'CODCCUSTOGERENCIAL' then
     cOrdem := '17'
   else
     cOrdem := '1';

    with dmGerencial do
    begin
      if lcbFilial.Text = '' then
      begin
        Application.MessageBox('Favor informar a Filial!', 'CRMi', MB_ICONWARNING);
        Exit;
      end;

      qVisaoResumo.Close;
      qVisaoResumo.SQL.Clear;
      qVisaoResumo.SQL.Add(' SELECT A.CODCFO, ' +
                           '        A.CODFILIAL, ' +
                           '        A.CODCOLCFO, ' +
                           '        A.NOME, ' +
                           '        SUM(ISNULL(A.QTDEPESAGEM, 0)) QTDEPESAGEM, ' +
                           '        SUM(ISNULL(A.VALORPESAGEM, 0)) VALORPESAGEM, ' +
                           '        SUM(ISNULL(A.QTDECOMNOTA, 0)) QTDECOMNOTA, ' +
                           '        SUM(ISNULL(A.VALORCOMNOTA, 0)) VALORCOMNOTA, ' +
                           '        SUM(ISNULL(A.QTDEPESAGEM_COMPRA, 0)) QTDEPESAGEM_COMPRA, ' +
                           '        SUM(ISNULL(A.VALORPESAGEM_COMPRA, 0)) VALORPESAGEM_COMPRA, ' +
                           '        SUM(ISNULL(A.QTDEFRETE, 0))  QTDEFRETE, ' +
                           '        SUM(ISNULL(A.VALORFRETE, 0)) VALORFRETE, ' +
                           '        SUM(ISNULL(A.QTDEPESAGEM, 0)) - SUM(ISNULL(A.QTDECOMNOTA, 0)) QTDEDIFERENCA, ' +
                           '        SUM(ISNULL(A.VALORPESAGEM, 0)) - SUM(ISNULL(A.VALORCOMNOTA, 0)) VALORDIFERENCA, ' +
                           '        MAX(A.CODCXAGERENCIAL) CODCXAGERENCIAL, ' +
                           '        MAX(A.CODCPG) CODCPG, ' +
                           '        MAX(A.CODCCUSTOGERENCIAL) CODCCUSTOGERENCIAL ' +
                           ' FROM ( ');


      qVisaoResumo.SQL.Add(sqlResumoSN);

      qVisaoResumo.SQL.Add(' GROUP BY A.CODCOLIGADA, A.CODFILIAL, A.CODCFO , A.CODCOLCFO, E.NOME ');

      qVisaoResumo.SQL.Add(' UNION ');

      qVisaoResumo.SQL.Add(sqlResumoCN);

      qVisaoResumo.SQL.Add(' GROUP BY A.CODCOLIGADA, A.CODFILIAL, D.CODCFO, A.CODCOLCFO, D.NOME ');

      qVisaoResumo.SQL.Add(' UNION ');

      qVisaoResumo.SQL.Add(sqlResumoCalcario);

      qVisaoResumo.SQL.Add(' GROUP BY A.CODCOLIGADA, A.CODFILIAL, E.CODCFO, A.CODCOLCFO, E.NOME ');

      qVisaoResumo.SQL.Add(' UNION ');

      qVisaoResumo.SQL.Add(sqlResumoFrete);

      qVisaoResumo.SQL.Add(' GROUP BY A.CODCOLIGADA, A.CODFILIAL, A.CODCFO, A.CODCOLCFO, E.NOME ');

      qVisaoResumo.SQL.Add(' UNION ');

      qVisaoResumo.SQL.Add(sqlResumoCompra);

      qVisaoResumo.SQL.Add(' GROUP BY A.CODCOLIGADA, A.CODFILIAL, A.CODCFO, A.CODCOLCFO, E.NOME ');

      qVisaoResumo.SQL.Add(' ) A WHERE 1 = 1 ');

      if Trim(edtCliente.Text) <> '' then
        qVisaoResumo.SQL.Add(' AND A.NOME LIKE ' + QuotedStr(Trim(edtCliente.Text)));

      if Trim(lcbFilial.Text) <> '' then
        qVisaoResumo.SQL.Add(' AND A.CODFILIAL = ' + lcbFilial.KeyValue);

      qVisaoResumo.SQL.Add(' GROUP BY A.CODCFO, A.CODFILIAL, A.CODCOLCFO, A.NOME ');

      qVisaoResumo.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      qVisaoResumo.ParamByName('CODFILIAL').Value := lcbFilial.KeyValue;
      qVisaoResumo.ParamByName('DATAINICIAL').Value := dtInicio.Date;
      qVisaoResumo.ParamByName('DATAFINAL').Value := dtFim.Date;
  end;

   if flag = 1 then
   begin
      dmGerencial.qVisaoResumo.SQL.Add( ' ORDER BY ' + cOrdem );
      flag := 0;
   end
   else
   if flag = 0 then
   begin
     dmGerencial.qVisaoResumo.SQL.Add( ' ORDER BY ' + cOrdem + ' DESC');
     flag := 1;
   end;

   dmGerencial.qVisaoResumo.Open;

   For i := 0 to dbgGerencial.Columns.Count -1 do
     dbgGerencial.Columns[i].Title.Font.Color := clNavy;

   dbgGerencial.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj ( dbgGerencial, True, flag );
end;

end.
