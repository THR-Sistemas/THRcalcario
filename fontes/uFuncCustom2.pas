unit uFuncCustom2;
//SQL.SaveToFile( ExtractFilePath(Application.ExeName) + fMain.usuario + 'MC.sql');

interface

Uses
  Forms,SysUtils,DB,dbtables,dialogs,buttons,Graphics, Windows, Messages, Classes, Controls,
  StdCtrls, DBCtrls, Mask, ExtCtrls, Registry, ComCtrls, RXSlider, DBGrids, DateUtils, Printers,
  MapiControl, DbgridEh, ppClass, daDataView, daQueryDataView, daDBBDE, ppModule,
  daDataModule, ppBands, ppCtrls, ppReport, ppStrtch, ppSubRpt, ppPrnabl, RXDBCtrl,
  ppCache, ppComm, ppRelatv, ppProd, daSQl, ppEndUsr, ppVar,  DBCtrlsEh, RxLookup,
  raCodMod, ppRegion, PrViewEh,PrnDbgeh, DBGridEhImpExp, LbCipher, LbClass, DBLookupEh, JvDBRadioPanel,
  ShellAPI, CheckLst, SqlExpr, Variants, JvExControls, JvComponent, JvDBLookup, JvDBCombobox, JvDBControls,
  JvValidateEdit, JvExStdCtrls,

 
  ToolWin, ImgList, Grids,
  RXCtrls, ppDB, ppDBPipe, ppTxPipe, RXSplit, formula, ppDBBDE,  ppPDFDevice,
  ppParameter, JvSpeedButton, JvExMask, JvToolEdit,
  ppTypes, TXComp, DBSumLst, Menus, JvExExtCtrls, JvSplit, ToolEdit,
  GridsEh, JvEdit, JvExComCtrls, JvMonthCalendar, JvMemoryDataset, JvExtComponent,
  JvRichEdit;
  Const
    //constantes de referÍncia ao HELP
    HelpFiltro          : String = 'VisaoFiltro';
    HelpBemVindo        : String = 'Welcome';
    HelpConfigColunas   : String = 'ConfigColunas';
    HelpGeradora        : String = 'Geradoras';
    HelpCaminhoes       : String = 'Caminhıes';
    HelpContrato        : String = 'Contratos';
    HelpNoticia         : String = 'Noticia';
    HelpEnquete         : String = 'Enquete';
    HelpCEP             : String = 'CEP';
    HelpAcesso          : String = 'Acesso';
    HelpPerfil          : String = 'Perfil';
    HelpUsuario         : String = 'Usu·rios';
    HelpMov             : String = 'MovContrato';
    HelpModoServer      : String = 'ModoServer';
    HelpPortaria        : String = 'ControlePortaria';
    HelpBalanca         : String = 'ControleBalanca';
    HelpPesagem         : String = 'Pesagem';
    HelpArquivo         : String = 'ImpRetorno';
    HelpEstorno         : String = 'Estorna';
    HelpIntegracao      : String = 'RMNucleus';
    HelpVerificaMov     : String = 'VerificaMov';
    HelpJuncaoContrato  : String = 'JuncaoContrato';
    HelpGerador         : String = 'Gerador';
    HelpCadEnderecoCli  : String = 'CadEnderecoCli';
    HelpTransportadora  : String = 'Trasportadora';
    HelpValorFrete      : String = 'VlFrete';

  function FormAtivo( pForm : TForm ) : Boolean;
  function Dia( dData : TDate ) : String;
  function Ano( dData : TDate ) : String;
  function MesExt( dData : TDate ) : String;
  function EspacosDir( S:String;tam:Integer ) : String;
  function EspacosEsq( S:String;tam:Integer ) : String;
  function ZerosEsq( S:String;tam:Integer ) : String;
  function DiadaSemana( Data : TDateTime ; lReduzido : Boolean ) : String;
  function StrZero( nNum, nTam : Integer ) : String;
  function StrTran( cStr, cProc, cMuda : String ) : String;
  function TxtFindKey( Texto : TStrings; cProcura : String; nColI, nTamanho : Integer ) : Integer;
  function FloatToStrF2( nValor : Real; nTam, nDec : Integer ): String;
  function FloatToStrF3( nValor : Real; nTam, nDec : Integer ): String;
  function StrPict( cStr, cPict : String ) : String;
  function replicate ( cStr : String; nNum : Integer ) : String;
  function InverteData( cStr : String ) : String;
  function DateAdd( cTip : String ; nAdd : Integer; dData : TDate ) : TDate;
  function DataDiff( cTip : String ; dDataIni, dDataFim : TDate ) : Integer;
  function ifs(Expressao: Boolean; CasoVerdadeiro, CasoFalso: String): String;
  function MiniExtenso (trio: string): string;
  function extenso (valor: real): string;
  function iif( lExp : Boolean; vTrue, vFalse : Variant ) : Variant;
  function right( cStr : String; nPos : Integer ) : String;
  function EditaQuery(pQuery:TQuery):Boolean;
  function cpf(num: string): boolean;
  function Cnpj(xCNPJ: String):Boolean;
  function tbFormataCPF(const cpf: string): string;
  function tbFormataCNPJ(const cpf: string): string;
  procedure GeraExtrato( nId : Integer ; dComp : TDateTime );
  procedure GeraExtratoCheque( nId : Integer ; dComp : TDateTime; ccaixa : string );
  procedure CarregaGrid ( dbGrid : TDbGridEh );
  procedure CarregaGridj ( dbGrid : TDBGrid );
  procedure CarregaGridNormal ( dbGrid : TDbGrid );
  procedure SalvaGrid ( dbGrid : TDbGridEh; lSomenteTamColuna : Boolean; flag : integer );
  procedure SalvaGridj ( dbGrid : TDbGrid; lSomenteTamColuna : Boolean; flag : integer );
  function GetDataField( qTab : TQuery ; TypeData : Integer ) : TStrings;
  function RTrim( S: String ) : String;
  function LTrim( S: String ) : String;
  function AllTrim( S: String ) : String;
  function IsTaskbarAutoHideOn : boolean;
  function VerificaAponta(codcustom, cnpj : string): integer;
  function getcomputer : string;
  function VerificaControle(codempresa : integer; computername, codsistema, username : string): integer;
  function VerificaEmpresa(codempresa : integer): integer;
  procedure GeraCompl( cTabela, cChave, cVlrChave : String) ;
  function ColigadaCliente(const codcof: string): string;
  function valorAutomatico(codautoinc, aplicacao : string) : integer;
  function NomeCampo(Nome, tabela: string): string;
  Procedure NomeCampoForm(NomeForm : TForm; query : TQuery; aux, hint : string);
  procedure Imprimir(Orientacao: integer ; dbgrid : TDBGridEh ; print : TPrintDBGridEh );
  function IsInteger(TestaString: String) : boolean;
  function RecortaCampoAntesBarra(Nome: string): string;
  function RetiraCaracter(texto : string) : string;
  procedure InsertMov(Tabela : string; sCampos : String; sValores : Variant );
//  function CheckCode39(sinpara:string) : boolean;
//  procedure Mail(remetentenome: string; remetentemail : string; destinatario : String; assunto : string; Corpo: string);
  function GetSQLObject(aReport: TppCustomReport; var aSQL: TdaSQL): Boolean;
  function DataExtenso( dData : TDate ) : String;
  function extensoNaoMonetario (valor: real): string;
  procedure VerificaLocal (idprd : integer);
  procedure FaturaMovimento (idmov : integer; codtmv : string; qTmovCompl, qTmov, qTributoMovVisao, qTributoMov : TQuery);
  procedure AumentaEstoque (idmov : integer; codloc : string; qVisaoMovimento : TQuery);
  procedure BaixaEstoque (idmov : integer; codloc : string; qVisaoMovimento : TQuery);
  procedure GeraLancamento(idmovimento, filial, pagrec : integer; codpag, codcfo, numedoroc, codtdo, codcxa, codcusto : string; valorliq, valorbruto, valortributo : real; dataemissao : TDateTime);
  Function DifDias(DataVenc:TDateTime; DataAtual:TDateTime): String;
  Function AddDay(Data : TDateTime; Dias : Extended) : TDateTime;
  function EspacoDireito( S:String;tam:Integer ) : String;
  procedure VerificaSQLRel(SQL : String);
  procedure VerificaLancamentos(Tipo : Integer);
  Function CMC7Ok(CMC7 : String) : boolean;
  function FormatSecsToHMS(Secs: LongInt): string;
  Function DecimalHoras( cValor : real): real;
  procedure Ajustatela(Form : TForm);
  procedure AjustatelaMain;
  Function RemoveAcento(Str:String): String;
  procedure AchaComponente (Form : TForm);
  function OrdemGrid ( dbGrid : TDbGridEh ) : String;
  function iifi (lExp : Boolean; vTrue, vFalse : Variant ) : Integer;
  Function DifHora(Inicio,Fim : String):String;
  procedure ColocaFooterValores(Grid : TDbGridEh; sCampos : String );
  function valorAutomaticoEmpresa(codautoinc, aux : string; empresa : integer) : integer;
  function VerificaHorario(usuario: String):Boolean;
  function Decimal( valor: real ): string;
  procedure MovimentaEstoque(idmov : integer);
  procedure verificaCliente( cpf: string );
  procedure InsertMovIB(Tabela : string; sCampos : String; sValores : Variant );
  procedure geraImposto( idmov :integer );
  procedure geraTRbNucleus( idmov: integer );
  function ValorInter( codautoinc: String ): integer;
  procedure verificaPedido( idmov: integer );
  procedure verificaNotaFiscal( idmov, IDMOVNUCLEUS: integer );
  function Dias_N_Uteis(DataI, DataF:TDateTime):Integer;
  procedure geraFinanceiro( idmov : integer; codtmv: string );
  function PegaCodidoTransportadora(Codigo: String): String;
  function enviabasefora( usuario: string; dataenvio: TDatetime ):String;

type
  TFieldDesc = record
    FName, FValue : String;
  end;
  TAccessLevel = (alBasic, alAdvanced, alAdministrator);
  TActionForm = (afNovo, afAbrir);
  TPostRecordType = (prPostCancel, prPostClose, prPostNew, prPostEdit);
  TChkFiltro  = (FLT_CHECKED = 1, FLT_UNCHECKED = -1, FLT_ALL = 0);
  TShowMode = (smInsert,smEdit);

implementation

Uses uMain, uDM, udmEmbracal, Math;

const
  { Captions }
  mbcWarning                                   = 'Aviso!';
  mbcInformation                               = 'InformaÁ„o';
  mbcError                                     = 'Erro!';
  mbcConfirmation                              = 'ConfirmaÁ„o';

 Unidades: array[1..9] of string = ('Um', 'Dois', 'Tres', 'Quatro', 'Cinco',
                                    'Seis', 'Sete', 'Oito', 'Nove');
 Dez: array[1..9] of string = ('Onze', 'Doze', 'Treze', 'Quatorze', 'Quinze',
                               'Dezesseis', 'Dezessete', 'Dezoito', 'Dezenove');
 Dezenas: array[1..9] of string = ('Dez', 'Vinte', 'Trinta', 'Quarenta',
                                   'Cinquenta', 'Sessenta', 'Setenta',
                                   'Oitenta', 'Noventa');
 Centenas: array[1..9] of string = ('Cento', 'Duzentos', 'Trezentos',
                                    'Quatrocentos', 'Quinhentos', 'Seiscentos',
                                    'Setecentos', 'Oitocentos', 'Novecentos');

 Meses : array[1..12] of String = ( 'Janeiro', 'Fevereiro', 'MarÁo', 'Abril', 'Maio', 'Junho',
                                    'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro' );

 diasemana: array[1..7] of String = ('Domingo', 'Segunda-Feira', 'TerÁa-Feira', 'Quarta-Feira', 'Quinta-Feira',
                                     'Sexta-Feira', 'S·bado');

//*******************************
//Rotina que verifica se determinado form j· foi criado ou n„o.
function valorAutomaticoEmpresa(codautoinc, aux : string; empresa : integer) : integer;
var qUpdate, qUltReg : TQuery;
begin

    qUpdate := TQuery.Create( nil );
    qUpdate.DatabaseName := DM.CRM.DatabaseName;

    qUltReg := TQuery.Create( nil );
    qUltReg.DatabaseName := DM.CRM.DatabaseName;

    qUltReg.Close;
    qUltReg.SQL.Clear;
    qUltReg.SQL.Add( ' SELECT VALAUTOINC FROM GAUTOINC WHERE CODCOLIGADA = ' );
    qUltReg.SQL.Add( IntToStr ( empresa ) + ' AND CODAUTOINC = ' + QuotedStr( codautoinc ) );
    qUltReg.Open;

    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' UPDATE GAUTOINC SET VALAUTOINC = ' + IntToStr ( qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1 ) + ' WHERE ' );
    qUpdate.SQL.Add( ' CODAUTOINC = ' + QuotedStr ( codautoinc ) + ' AND CODCOLIGADA = ' + IntToStr (  Empresa ) );
    qUpdate.ExecSQL;

    Result := qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1;
end;

function FormAtivo( pForm : TForm ) : Boolean;
var Ativo: Boolean;
    X    : Integer;
begin
  Ativo := False;
  for X := 0 to Screen.FormCount -1 do
      begin
      if Screen.Forms[X] = pForm then
        Ativo := True;
      end;
  if Ativo then
     begin
     Result := True
     end
  else
     begin
     Result := False;
     end;
end;

function Decimal( valor: real ): string;
begin
  result:= StringReplace( StringReplace( FloatToStr( valor ), '.','',[rfReplaceAll,rfIgnoreCase] ), ',','.', [rfReplaceAll,rfIgnoreCase] );
end;

function EditaQuery(pQuery:TQuery):Boolean;
var i: integer;
begin
  Result := false;
  With pQuery do
  begin
     Repeat
     I:=0;
     Try
     begin
        Edit;
     end;
     Except
     on EDataBaseError do
     Begin
       Result := true;
       i:=1;
       if MessageDlg('[00008] - Aviso: Registro em Uso, Aguardar Assistente ?', mtWarning, [mbOK,mbCancel], 0) = mrCancel then
       //if Application.MessageBox('Registro em Uso, Aguardar','Assistente',MB_YESNO) = IdNo then
            Begin
                Break;
            End;
            Sleep(500);
     End;
     end;
     Until i = 0;
  end;
end;

//Validando o CPF
//Implementation
//uses SysUtils;
function cpf(num: string): boolean;
var
    n1,n2,n3,n4,n5,n6,n7,n8,n9: integer;
   d1,d2: integer;
   digitado, calculado: string;
begin
   n1:=StrToInt(num[1]);
   n2:=StrToInt(num[2]);
   n3:=StrToInt(num[3]);
   n4:=StrToInt(num[4]);
   n5:=StrToInt(num[5]);
   n6:=StrToInt(num[6]);
   n7:=StrToInt(num[7]);
   n8:=StrToInt(num[8]);
   n9:=StrToInt(num[9]);
   d1:=n9*2+n8*3+n7*4+n6*5+n5*6+n4*7+n3*8+n2*9+n1*10;
   d1:=11-(d1 mod 11);
   if d1>=10 then
      d1:=0;
      d2:=d1*2+n9*3+n8*4+n7*5+n6*6+n5*7+n4*8+n3*9+n2*10+n1*11;
      d2:=11-(d2 mod 11);
      if d2>=10 then
         d2:=0;
         calculado:=inttostr(d1)+inttostr(d2);
         digitado:=num[10]+num[11];
         if calculado=digitado then
                  cpf:=true
            else
                  cpf:=false;
end;


//Verificando se um CNPJ È v·lido.
//Passe o valor do CNPJ em quest„o para a funÁ„o abaixo (em forma de string), caso seja retornado o valor de FALSE o CNPJ n„o È v·lido.

function VerificaHorario(usuario: String):Boolean;
VAR AGORA : TTime;
begin
  AGORA := Now;

  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add( ' SELECT * FROM CRMUSUARIO ' );
  dm.QAux.SQL.Add( ' WHERE CODUSUARIO = ' + QuotedStr( usuario ) );
  dm.QAux.SQL.Add( ' AND ' + QuotedStr( TimeToStr( AGORA ) ) + ' BETWEEN HORAINI AND HORAFIM ' );
  DM.QAux.Open;

  IF ( DM.QAux.IsEmpty ) and ( LowerCase( usuario ) <> 'mestre' ) THEN
     Result := False
  ELSE
     Result := True;


end;
function Cnpj(xCNPJ: String):Boolean;
Var
  d1,d4,xx,nCount,fator,resto,digito1,digito2 : Integer;
   Check : String;
begin
d1 := 0;
d4 := 0;
xx := 1;
for nCount := 1 to Length( xCNPJ )-2 do
    begin
    if Pos( Copy( xCNPJ, nCount, 1 ), '/-.' ) = 0 then
    begin
    if xx < 5 then
    begin
    fator := 6 - xx;
    end
    else
   begin
   fator := 14 - xx;
   end;
   d1 := d1 + StrToInt( Copy( xCNPJ, nCount, 1 ) ) * fator;
   if xx < 6 then
    begin
    fator := 7 - xx;
   end
   else
   begin
   fator := 15 - xx;    end;
   d4 := d4 + StrToInt( Copy( xCNPJ, nCount, 1 ) ) * fator;
   xx := xx+1;
   end;
   end;
   resto := (d1 mod 11);
   if resto < 2 then
   begin
   digito1 := 0;
   end
   else
   begin
   digito1 := 11 - resto;
   end;
   d4 := d4 + 2 * digito1;
   resto := (d4 mod 11);
   if resto < 2 then
    begin
    digito2 := 0;
   end
   else
    begin
    digito2 := 11 - resto;
   end;
    Check := IntToStr(Digito1) + IntToStr(Digito2);
   if Check <> copy(xCNPJ,succ(length(xCNPJ)-2),2) then
    begin
    Result := False;
   end
   else
    begin
    Result := True;
   end;
 end;

function Dia( dData : TDate ) : String;
var cRet : String;
    Year, Month, Day : Word;
begin
   DecodeDate( dData, Year, Month, Day);
   cRet := StrZero( Day, 2 );
   Dia := cRet;
end;

function Ano( dData : TDate ) : String;
var cRet : String;
    Year, Month, Day : Word;
begin
   DecodeDate( dData, Year, Month, Day);
   cRet := StrZero( Year, 4 );
   Ano := cRet;
end;



function MesExt( dData : TDate ) : String;   
var cRet : String;
    Year, Month, Day : Word;
begin
   DecodeDate( dData, Year, Month, Day);
   cRet := Meses[Month];
   MesExt := cRet;
end;

function EspacosDir;
var i:integer;
begin
  if tam>length(S)
  then  for i:=1 to tam-length(S)
        do S:=S+' '
  else delete(S,tam,length(S)-tam);
  result:= S
end;

function EspacosEsq;
var i:integer;
begin
  if tam>length(S)
  then  for i:=1 to tam-length(S)
        do S:=' '+S
  else delete(S,tam,length(S)-tam);
  result:= S
end;

function ZerosEsq;
var i:integer;
begin
  if tam>length(S)
  then  for i:=1 to tam-length(S)
        do S:='0'+S
  else delete(S,tam,length(S)-tam);
  result:= S
end;

function DiadaSemana( Data : TDateTime ; lReduzido : Boolean ) : String;
var
  days: array[1..7] of string;
begin

  if lReduzido then
  begin
      days[1] := 'Dom';
      days[2] := 'Seg';
      days[3] := 'Ter';
      days[4] := 'Qua';
      days[5] := 'Qui';
      days[6] := 'Sex';
      days[7] := 'S·b';
  end
  else
  begin
      days[1] := 'Domingo';
      days[2] := 'Segunda';
      days[3] := 'TerÁa';
      days[4] := 'Quarta';
      days[5] := 'Quinta';
      days[6] := 'Sexta';
      days[7] := 'S·bado';
  end;

  DiadaSemana := days[ DayOfWeek(Data) ];

end;

function RTrim( S: String ) : String;
var i : integer; cRet : String;
begin
   cRet := '';
   for i := 1 to Length( s ) do
       if Copy( s, i, 1 ) <> ' ' then break;
   cRet := Copy( s, i, ( Length( s ) - ( i - 1 ) ) );
   RTrim := cRet;
end;

function LTrim( S: String ) : String;
var i : integer; cRet : String;
begin
   cRet := '';
   for i := Length( s ) downto 1 do
       if Copy( s, i, 1 ) <> ' ' then break;
   cRet := Copy( s, 1, i );
   LTrim := cRet;
end;

function AllTrim( S: String ) : String;
begin
    AllTrim := LTrim( RTrim( s ) );
end;

function StrZero( nNum, nTam : Integer ) : String;
var i : Integer; cNum,cRet : String;
begin
  cNum := IntToStr( nNum );
  cRet := cNum;
  for i := Length( cNum ) to nTam - 1 do
      cRet := '0'+cRet;
  StrZero := cRet;
end;

function StrTran( cStr, cProc, cMuda : String ) : String;
var i : Integer; cRet : String;
begin
   for i := 1 to Length( cStr ) do
       if Copy( cStr, i, 1 ) <> cProc then
          cRet := cRet + Copy( cStr, i, 1 );
   StrTran := cRet;
end;

{procedure CarregacxGrid ( dbGrid : TcxGridDBTableView );
var qSql, qQuery : TQuery;
    i : Integer;
    lVisivel, lTag : Boolean;
    cColOrd : String;
    mArq : TStringList;
    cTagOK : String;
    ColFixa : integer;
begin
  dbGrid.DataController.BeginFullUpdate;

  qSql   := TQuery.Create( nil );
  qQuery := TQuery.Create( nil );
  qSql.DataBasename   := DM.CRM.DatabaseName;
  qQuery.DataBasename := DM.CRM.DatabaseName;

  qSQL.SQL.Clear;
  qSQL.SQL.Add( ' SELECT * FROM CRMCONFIGCOL' );
  qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.usuario ) );
  qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
  qSQL.SQL.Add( ' AND CODCOLIGADA = '+IntToStr( fMain.Empresa ) );
  qSQL.SQL.Add( ' ORDER BY SEQ' );
  qSQL.Open;

  if qSQL.Eof then
  begin
     For i := 0 to dbGrid.ColumnCount - 1 do
     begin
         try
           lTag := dbGrid.DataController.DataSet.FieldByName(dbGrid.Columns[i].DataBinding.FieldName).Tag <> 0;
         except
           lTag := True;
         end;

         if lTag then
         begin
             if dbGrid.Columns[i].Visible then
             begin

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, VISIBLE ) VALUES (' );
                 qSQL.SQL.Add( IntToStr ( fMain.Empresa ) + ', ' );
                 qSQL.SQL.Add( quotedstr( fMain.usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].DataBinding.FieldName )+', ' );
                 qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
                 qSQL.SQL.Add( IntToStr( i )+ ' , ' );
                 qSQL.SQL.Add( IntToStr( 1 )+ ' ) ' );
                 qSQL.ExecSQL;

             end
             else
             begin
                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, VISIBLE ) VALUES (' );
                 qSQL.SQL.Add( IntToStr ( fMain.Empresa ) + ', ' );
                 qSQL.SQL.Add( quotedstr( fMain.usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].DataBinding.FieldName )+', ' );
                 qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
                 qSQL.SQL.Add( IntToStr( i )+ ' , ' );
                 qSQL.SQL.Add( IntToStr( 0 )+ ' ) ' );
                 qSQL.ExecSQL;
             end;
         end
         else
         begin
             qSQL.SQL.Clear;
             qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, VISIBLE ) VALUES (' );
             qSQL.SQL.Add( IntToStr ( fMain.Empresa ) + ', ' );
             qSQL.SQL.Add( quotedstr( fMain.usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
             qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].DataBinding.FieldName )+', ' );
             qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
             qSQL.SQL.Add( IntToStr( i )+ ' , ' );
             qSQL.SQL.Add( IntToStr( 0 )+ ' ) ' );
             qSQL.ExecSQL;

             dbGrid.Columns[i].Visible := False;
         end;


     end;

  end
  else
  begin

     dbGrid.ClearItems;

     qSQL.First;
     while not qSQL.Eof do
     begin

       dbGrid.CreateColumn;
       dbGrid.Columns[dbGrid.ColumnCount - 1].DataBinding.FieldName := qSql.FieldByName( 'COLUNA' ).AsString;
       dbGrid.Columns[dbGrid.ColumnCount - 1].Width := qSql.FieldByName( 'TAMANHO' ).AsInteger;

       if qSql.FieldByName( 'VISIBLE' ).AsInteger = 0 then
          dbGrid.Columns[dbGrid.ColumnCount - 1].Visible := FALSE
       ELSE
          dbGrid.Columns[dbGrid.ColumnCount - 1].Visible := TRUE;

       qSQL.Next;

     end;

  end;
  dbGrid.DataController.EndFullUpdate;
end; }


function TxtFindKey( Texto : TStrings; cProcura : String; nColI, nTamanho : Integer ) : Integer;
var i, nRet : Integer;
begin
   nRet := 0;
   for i := 0 to Texto.Count - 1 do
   begin
       if Copy( Texto[i], nColI, nTamanho ) = cProcura then
       begin
          nRet := i;
          break;
       end;
   end;
   TxtFindKey := nRet;
end;

function FloatToStrF2( nValor : Real; nTam, nDec : Integer ): String;
var cAux, cAuxInt, cAuxDec : String;
begin

   DecimalSeparator := '.';
   cAux := EspacosEsq( FloatToStrF( nValor, ffNumber, nTam, nDec ), nTam );
   cAuxInt := Copy( cAux, 1, nTam-nDec-1 );
   cAuxDec := Copy( cAux, nTam-nDec+1, nDec );
   cAuxInt := StrTran( cAuxInt, '.', '' );
   cAux := ZerosEsq( AllTrim( cAuxInt+'.'+cAuxDec ), nTam );

   FloatToStrF2 := cAux;
end;

function FloatToStrF3( nValor : Real; nTam, nDec : Integer ): String;
var cAux, cAuxInt, cAuxDec : String;
begin

   DecimalSeparator := '.';
   cAux := EspacosEsq( FloatToStrF( nValor, ffNumber, nTam, nDec ), nTam );
   cAuxInt := Copy( cAux, 1, nTam-nDec-1 );
   cAuxDec := Copy( cAux, nTam-nDec+1, nDec );
   cAuxInt := StrTran( cAuxInt, '.', '' );
   cAux := EspacosEsq( AllTrim( cAuxInt+'.'+cAuxDec ), nTam );

   FloatToStrF3 := cAux;
end;

function StrPict( cStr, cPict : String ) : String;
var cRet, cRest : String; i : Integer;
begin

   cRet := '';
   cRest := cStr;

   for i := 1 to Length( cPict ) do
   begin

      if Pos( Copy( cPict, i, 1 ), '#9' ) > 0 then
      begin

         if cRest <> '' then
         begin
             cRet := cRet + Copy( cRest, 1, 1 );
             cRest := Copy( cRest, 2, Length( cRest ) );
         end
         else cRet := cRet + ' ';

      end
      else cRet := cRet + Copy( cPict, i, 1 );

   end;

   StrPict := cRet;

end;

function replicate ( cStr : String; nNum : Integer ) : String;
var cRet : String; i : Integer;
begin

   cRet := '';
   for i := 1 to nNum do
   begin
       cRet := cRet + cStr;
   end;

   replicate := cRet;

end;



function InverteData( cStr : String ) : String;
var cRet : String;
begin

   cRet := Copy( cStr, 4, 3 )+Copy( cStr, 1, 3 )+Copy( cStr, 7, 4 );
   InverteData := cRet;

end;

function DateAdd( cTip : String ; nAdd : Integer; dData : TDate ) : TDate;
var dRet : TDate; Ano, Mes, Dia : Word;
begin

   dRet := 0;
   DecodeDate(dData, Ano, Mes, Dia );

   if UpperCase( cTip ) = 'A' then
   begin

      Ano := Ano + 1;
      dRet := StrToDate( StrZero( Dia, 2 )+'/'+StrZero( Mes, 2)+'/'+StrZero( Ano, 4 ) );

   end;

   DateAdd := dRet;
   
end;

function DataDiff( cTip : String ; dDataIni, dDataFim : TDate ) : Integer;
var
  dAux : TDate;
  Ano1, Ano2, Mes1, Mes2, Dia1, Dia2 : Word;
  nRet : Integer;
begin

  nRet := 0;

  DecodeDate(dDataIni, Ano1, Mes1, Dia1);
  DecodeDate(dDataFim, Ano2, Mes2, Dia2);

  if dDataFim < dDataIni then nRet := 0
  else if UpperCase( cTip ) = 'A' then
  begin

     if Ano2 > Ano1 then
     begin

        if Mes2 >= Mes1 then
        begin
           if Dia2 >= Dia1 then nRet := Ano2 - Ano1
           else nRet := Ano2 - Ano1 - 1;
        end
        else nRet := Ano2 - Ano1 - 1;

     end
     else nRet := 0;

     //nAnos := nRet;

  end
  else if UpperCase( cTip ) = 'M' then
  begin

     dAux := dDataIni; nRet := 0;
     while dAux <= dDataFim do
     begin
        nRet := nRet + 1;
        dAux := IncMonth( dAux, 1);
     end;

  end;

  DataDiff := nRet;

end;

function ifs(Expressao: Boolean; CasoVerdadeiro, CasoFalso: String): String;
begin
 if Expressao
  then Result:=CasoVerdadeiro
  else Result:=CasoFalso;
end;

function MiniExtenso (trio: string): string;
var
Unidade, Dezena, Centena: string;
begin
Unidade:='';
Dezena:='';
Centena:='';
if (trio[2]='1') and (trio[3]<>'0') then
 begin
  Unidade:=Dez[strtoint(trio[3])];
  Dezena:='';
 end
else
 begin
  if trio[2]<>'0' then Dezena:=Dezenas[strtoint(trio[2])];
  if trio[3]<>'0' then Unidade:=Unidades[strtoint(trio[3])];
 end;
if (trio[1]='1') and (Unidade='') and (Dezena='')
 then Centena:='cem'
else
 if trio[1]<>'0'
  then Centena:=Centenas[strtoint(trio[1])]
  else Centena:='';
 Result:= Centena + ifs((Centena<>'') and ((Dezena<>'') or (Unidade<>'')), ' e ', '')
          + Dezena + ifs((Dezena<>'') and (Unidade<>''),' e ', '') + Unidade;
end;


function extenso (valor: real): string;
var
 Centavos, Centena, Milhar, Texto : string;
begin
if (valor>999999.99) or (valor<0) then
 begin
  {
  msg:='O valor est· fora do intervalo permitido.';
  msg:=msg+'O n˙mero deve ser maior ou igual a zero e menor que 999.999,99.';
  msg:=msg+' Se n„o for corrigido o n˙mero n„o ser· escrito por extenso.';
  showmessage(msg);
  }
  Result:='';
  exit;
 end;
if valor=0 then
 begin
  Result:='';
  Exit;
 end;
Texto:=formatfloat('000000.00',valor);
Milhar:=MiniExtenso(Copy(Texto,1,3));
Centena:=MiniExtenso(Copy(Texto,4,3));
Centavos:=MiniExtenso('0'+Copy(Texto,8,2));
Result:=Milhar;
if Milhar<>'' then
  if copy(texto,4,3)='000' then
   Result:=Result+' Mil Reais'
  else
   Result:=Result+' Mil, ';
if (((copy(texto,4,2)='00') and (Milhar<>'')
    and (copy(texto,6,1)<>'0')) and (centavos=''))
    and (Centena<>'') then Result:=Result+' e ';
if (Milhar+Centena <>'') then Result:=Result+Centena;
if (Milhar='') and (copy(texto,4,3)='001') then
  Result:=Result+' Real'
 else
  if (copy(texto,4,3)<>'000') then Result:=Result+' Reais';
if Centavos='' then
 begin
  Result:=Result+'.';
  Exit;
 end
else
 begin
  if Milhar+Centena='' then
    Result:=Centavos
   else
    Result:=Result+', e '+Centavos;
if (copy(texto,8,2)='01') and (Centavos<>'') then
  Result:=Result+' Centavo.'
 else
  Result:=Result+' Centavos.';
end;
end;

function iifi (lExp : Boolean; vTrue, vFalse : Variant ) : Integer;
var vRet : Variant;
begin
  if lExp then vRet := vTrue
  else vRet := vFalse;
  iifi := vRet;
end;

function iif( lExp : Boolean; vTrue, vFalse : Variant ) : Variant;
var vRet : Variant;
begin
  if lExp then vRet := vTrue
  else vRet := vFalse;
  iif := vRet;
end;

function right( cStr : String; nPos : Integer ) : String;
var cRet : String;
begin

   cRet := Copy( cStr, Length( cStr ) - nPos + 1, nPos );

   right := cRet;

end;

function tbFormataCPF(const cpf: string): string;
var
I: integer;
begin
  Result := '';
  for I := 1 to Length(cpf) do
  if cpf[I] in ['0'..'9'] then
     Result := Result + cpf[I]
  else if cpf[I] in [' '] then
     Result := Result + '0';
  if Length(Result) <> 11 then
  raise Exception.Create('CPF inv·lido.')
  else

end;

function tbFormataCNPJ(const cpf: string): string;
var
I: integer;
begin
  Result := '';
  for I := 1 to Length(cpf) do
  if cpf[I] in ['0'..'9'] then
     Result := Result + cpf[I]
  else if cpf[I] in [' '] then
     Result := Result + '0';
  if Length(Result) <> 14 then
  raise Exception.Create('CNPJ inv·lido.')
  else

end;

procedure GeraExtrato( nId : Integer ; dComp : TDateTime );
var qCon, qUlt, qSql, qUpdateIDX : TQuery;
    nIdEx, status : Integer;
    cDec : Char;
begin

   if ( dComp = 0 )  then
      status := 0
   else
    status := 1;

   cDec := DecimalSeparator;
   DecimalSeparator := '.';

   qSql := TQuery.Create( nil );
   qCon := TQuery.Create( nil );
   qUlt := TQuery.Create( nil );
   qUpdateIDX := TQuery.Create( nil );

   qSql.DataBaseName := 'BD';
   qCon.DataBaseName := 'BD';
   qUlt.DataBaseName := 'BD';
   qUpdateIDX.DataBaseName := 'BD';

   qSql.SQL.Clear;
   qCon.SQL.Clear;
   qUlt.SQL.Clear;
   qUpdateIDX.SQL.Clear;

   qUlt.SQL.Add( 'SELECT MAX ( ISNULL ( IDXCX,0 ) ) ULT FROM FXCX ' );
   qUlt.Open;

   nIdEx := qUlt.FieldByName( 'ULT' ).AsInteger + 1;
   qUlt.Close;

   qUpdateIDX.SQL.Add( 'UPDATE FLAN SET IDXCX = ' + IntToStr ( nIdEx ) + ' WHERE IDLAN = ' + IntToStr ( nId ) );
   qUpdateIDX.ExecSQL;


   qCon.SQL.Add( 'SELECT * FROM FLAN ' );
   qCon.SQL.Add( ' WHERE IDLAN = ' + IntToStr( nId ) );
   qCon.Open;



   qSql.SQL.Add( ' INSERT INTO FXCX ( CODEMPRESA, IDXCX, PAGREC, STATUSFXCX, CODCXA, DATA, DATACOMPENSACAO, NUMERODOCUMENTO, VALORLIQUIDO, HIST ) ' );
   qSql.SQL.Add( ' VALUES ( ' + IntToStr ( fMain.Empresa ) + ' , ' );
   qSql.SQL.Add( IntToStr( nIdEx ) + ' , ' );
   qSql.SQL.Add( qCon.FieldByName( 'PAGREC' ).AsString + ', ' );
   qSql.SQL.Add( IntToStr ( status ) + ', ' );
   qSql.SQL.Add( QuotedStr( qCon.FieldByName( 'CODCXA' ).AsString ) + ' , ' );
   qSql.SQL.Add( QuotedStr( FormatDateTime( 'mm/dd/yyyy', Trunc(Now) ) ) + ' , ' );
   if Trunc( dComp ) > 0 then qSql.SQL.Add( QuotedStr( FormatDateTime( 'mm/dd/yyyy', dComp ) ) + ' , ' )
   else qSql.SQL.Add( 'null , ' );
   qSql.SQL.Add( QuotedStr( qCon.FieldByName( 'NUMERODOCUMENTO' ).AsString ) + ' , ' );
   qSql.SQL.Add( FloatToStrF( qCon.FieldByName( 'VALORBAIXADO' ).AsFloat, ffGeneral, 15, 2) + ' , ' );
   qSql.SQL.Add( 'null ) ' );
   qSql.ExecSql;
   qCon.Close;

   DecimalSeparator := cDec;

end;

procedure GeraExtratoCheque( nId : Integer ; dComp : TDateTime; ccaixa : string );
var qCon, qUlt, qSql, qUpdateIDX : TQuery;
    nIdEx, status : Integer;
    cDec : Char;
begin

   if ( dComp = 0 )  then
      status := 0
   else
    status := 1;

   cDec := DecimalSeparator;
   DecimalSeparator := '.';

   qSql := TQuery.Create( nil );
   qCon := TQuery.Create( nil );
   qUlt := TQuery.Create( nil );
   qUpdateIDX := TQuery.Create( nil );

   qSql.DataBaseName := DM.CRM.DatabaseName;
   qCon.DataBaseName := DM.CRM.DatabaseName;
   qUlt.DataBaseName := DM.CRM.DatabaseName;
   qUpdateIDX.DataBaseName := DM.CRM.DatabaseName;

   qSql.SQL.Clear;
   qCon.SQL.Clear;
   qUlt.SQL.Clear;
   qUpdateIDX.SQL.Clear;

   qUlt.SQL.Add( 'SELECT MAX ( ISNULL ( IDXCX,0 ) ) ULT FROM FXCX ' );
   qUlt.Open;

   nIdEx := qUlt.FieldByName( 'ULT' ).AsInteger + 1;
   qUlt.Close;

   qUpdateIDX.SQL.Add( 'UPDATE FLAN SET IDXCX = ' + IntToStr ( nIdEx ) + ' WHERE IDLAN = ' + IntToStr ( nId ) );
   qUpdateIDX.ExecSQL;


   qCon.SQL.Add( 'SELECT * FROM FLAN ' );
   qCon.SQL.Add( ' WHERE IDLAN = ' + IntToStr( nId ) );
   qCon.Open;



   qSql.SQL.Add( ' INSERT INTO FXCX ( CODEMPRESA, IDXCX, PAGREC, STATUSFXCX, CODCXA, DATA, DATACOMPENSACAO, NUMERODOCUMENTO, VALORLIQUIDO, HIST) ' );
   qSql.SQL.Add( ' VALUES ( ' + IntToStr ( fMain.Empresa ) + ', ' );
   qSql.SQL.Add( IntToStr( nIdEx ) + ' , ' );
   qSql.SQL.Add( qCon.FieldByName( 'PAGREC' ).AsString + ', ' );
   qSql.SQL.Add( IntToStr ( status ) + ', ' );
   qSql.SQL.Add( QuotedStr( qCon.FieldByName( 'CODCXA' ).AsString ) + ' , ' );
   qSql.SQL.Add( QuotedStr( FormatDateTime( 'mm/dd/yyyy', date ) ) + ' , ' );
   if dComp > 0 then qSql.SQL.Add( QuotedStr( FormatDateTime( 'mm/dd/yyyy', dComp ) ) + ' , ' )
   else qSql.SQL.Add( 'null , ' );
   qSql.SQL.Add( QuotedStr( qCon.FieldByName( 'NUMERODOCUMENTO' ).AsString ) + ' , ' );
   qSql.SQL.Add( FloatToStrF( qCon.FieldByName( 'VALORBAIXADO' ).AsFloat, ffGeneral, 15, 2) + ' , ' );
   qSql.SQL.Add( 'null ) ' );
   qSql.ExecSql;
   qCon.Close;

   DecimalSeparator := cDec;

end;


procedure CarregaGrid ( dbGrid : TDbGridEh );
var qSql, qQuery : TQuery;
    i : Integer;
    lVisivel, lTag : Boolean;
    cColOrd : String;
    mArq : TStringList;
    cTagOK : String;
    ColFixa : integer;
begin
  ColFixa           := dbgrid.FrozenCols;
  dbGrid.FrozenCols := 0;

  qSql   := TQuery.Create( nil );
  qQuery := TQuery.Create( nil );
  qSql.DataBasename   := DM.CRM.DatabaseName;
  qQuery.DataBasename := DM.CRM.DatabaseName;

  qSQL.SQL.Clear;
  qSQL.SQL.Add( ' SELECT * FROM CRMCONFIGCOL' );
  qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.usuario ) );
  qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
  qSQL.SQL.Add( ' AND CODCOLIGADA = '+IntToStr( fMain.Empresa ) );
  qSQL.SQL.Add( ' ORDER BY SEQ' );
  qSQL.Open;

  if qSQL.Eof then
  begin
     For i := 0 to dbGrid.Columns.Count - 1 do
     begin
         try
           lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
         except
           lTag := True;
         end;

         if lTag then
         begin
             if dbGrid.Columns[i].Visible then
             begin

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, ORDINDICE ) VALUES (' );
                 qSQL.SQL.Add( IntToStr ( fMain.Empresa ) + ', ' );
                 qSQL.SQL.Add( quotedstr( fMain.usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].FieldName )+', ' );
                 qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
                 qSQL.SQL.Add( IntToStr( i )+ ' , ' );

                 // caso for o indice corrente
                 if dbGrid.Columns[i].Title.Font.Color = clRed then
                    qSQL.SQL.Add( '1' )
                 else qSQL.SQL.Add( '0' );

                 qSQL.SQL.Add( ' ) ' );

                 qSQL.ExecSQL;

             end;
         end
         else
         begin
             dbGrid.Columns[i].Visible := False;
         end;


     end;

  end
  else
  begin

     mArq := TStringList.Create;
     mArq.Clear;
     cTagOK := '';

     
     for i := 0 to dbGrid.Columns.Count - 1 do
     begin

         if dbGrid.Columns[i].Title.Font.Color = clRed then
            cColOrd := dbGrid.Columns[i].FieldName;

         lVisivel := False;
         lTag := False;
         qSQL.First;
         while not qSQL.Eof do
         begin

             if qSQL.FieldByName( 'COLUNA' ).AsString =
                dbGrid.Columns[i].FieldName then
             begin

               try
                  lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
               except
                  lTag := True;
               end;
               if lTag then
               begin
                  lVisivel := True;
                  cTagOK := cTagOK + '.'+dbGrid.Columns[i].FieldName;
               end;
               break;

             end;
             qSQL.Next;

         end;

         if ( not lVisivel ) and ( not lTag ) then
            mArq.Add( EspacosDir( dbGrid.Columns[i].FieldName, 50 )+IntToStr( dbGrid.Columns[i].Width )  );

     end;

     dbGrid.Columns.Clear;

     qSQL.First;
     while not qSQL.Eof do
     begin

         if Pos( qSql.FieldByName( 'COLUNA' ).AsString, cTagOK ) > 0 then
         begin
             dbGrid.Columns.Add;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                    qSql.FieldByName( 'COLUNA' ).AsString;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                    qSql.FieldByName( 'TAMANHO' ).AsInteger;

             if cColOrd = qSql.FieldByName( 'COLUNA' ).AsString then
                dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Title.Font.Color := clRed;
         end;

         qSQL.Next;

     end;

     // colunas que v„o ficar invisivel
     For i := 0 to mArq.Count - 1 do
     begin

         dbGrid.Columns.Add;
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                    AllTrim( Copy( mArq[i],1,50 ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                StrToInt( AllTrim( Copy( mArq[i],51,5 ) ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Visible := False;

     end;


  end;

  dbGrid.FrozenCols := ColFixa;
end;

procedure CarregaGridj ( dbGrid : TDbGrid );
var qSql, qQuery : TQuery;
    i : Integer;
    lVisivel, lTag : Boolean;
    cColOrd : String;
    mArq : TStringList;
    cTagOK : String;
    ColFixa : integer;
begin
//  ColFixa           := dbgrid.FrozenCols;
//  dbGrid.FrozenCols := 0;

  qSql   := TQuery.Create( nil );
  qQuery := TQuery.Create( nil );
  qSql.DataBasename   := DM.CRM.DatabaseName;
  qQuery.DataBasename := DM.CRM.DatabaseName;

  qSQL.SQL.Clear;
  qSQL.SQL.Add( ' SELECT * FROM CRMCONFIGCOL' );
  qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.usuario ) );
  qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
  qSQL.SQL.Add( ' AND CODCOLIGADA = '+IntToStr( fMain.Empresa ) );
  qSQL.SQL.Add( ' ORDER BY SEQ' );
  qSQL.Open;

  if qSQL.Eof then
  begin
     For i := 0 to dbGrid.Columns.Count - 1 do
     begin
         try
           lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
         except
           lTag := True;
         end;

         if lTag then
         begin
             if dbGrid.Columns[i].Visible then
             begin

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, ORDINDICE ) VALUES (' );
                 qSQL.SQL.Add( IntToStr ( fMain.Empresa ) + ', ' );
                 qSQL.SQL.Add( quotedstr( fMain.usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].FieldName )+', ' );
                 qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
                 qSQL.SQL.Add( IntToStr( i )+ ' , ' );

                 // caso for o indice corrente
                 if dbGrid.Columns[i].Title.Font.Color = clRed then
                    qSQL.SQL.Add( '1' )
                 else qSQL.SQL.Add( '0' );

                 qSQL.SQL.Add( ' ) ' );

                 qSQL.ExecSQL;

             end;
         end
         else
         begin
             dbGrid.Columns[i].Visible := False;
         end;


     end;

  end
  else
  begin

     mArq := TStringList.Create;
     mArq.Clear;
     cTagOK := '';

     
     for i := 0 to dbGrid.Columns.Count - 1 do
     begin

         if dbGrid.Columns[i].Title.Font.Color = clRed then
            cColOrd := dbGrid.Columns[i].FieldName;

         lVisivel := False;
         lTag := False;
         qSQL.First;
         while not qSQL.Eof do
         begin

             if qSQL.FieldByName( 'COLUNA' ).AsString =
                dbGrid.Columns[i].FieldName then
             begin

               try
                  lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
               except
                  lTag := True;
               end;
               if lTag then
               begin
                  lVisivel := True;
                  cTagOK := cTagOK + '.'+dbGrid.Columns[i].FieldName;
               end;
               break;

             end;
             qSQL.Next;

         end;

         if ( not lVisivel ) and ( not lTag ) then
            mArq.Add( EspacosDir( dbGrid.Columns[i].FieldName, 50 )+IntToStr( dbGrid.Columns[i].Width )  );

     end;

     dbGrid.Columns.Clear;

     qSQL.First;
     while not qSQL.Eof do
     begin

         if Pos( qSql.FieldByName( 'COLUNA' ).AsString, cTagOK ) > 0 then
         begin
             dbGrid.Columns.Add;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                    qSql.FieldByName( 'COLUNA' ).AsString;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                    qSql.FieldByName( 'TAMANHO' ).AsInteger;

             if cColOrd = qSql.FieldByName( 'COLUNA' ).AsString then
                dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Title.Font.Color := clRed;
         end;

         qSQL.Next;

     end;

     // colunas que v„o ficar invisivel
     For i := 0 to mArq.Count - 1 do
     begin

         dbGrid.Columns.Add;
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                    AllTrim( Copy( mArq[i],1,50 ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                StrToInt( AllTrim( Copy( mArq[i],51,5 ) ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Visible := False;

     end;


  end;

//  dbGrid.FrozenCols := ColFixa;
end;


procedure CarregaGridNormal ( dbGrid : TDbGrid );
var qSql, qQuery : TQuery;
    i : Integer;
    lVisivel, lTag : Boolean;
    cColOrd : String;
    mArq : TStringList;
    cTagOK : String;
begin


  qSql   := TQuery.Create( nil );
  qQuery := TQuery.Create( nil );
  qSql.DataBasename   := DM.CRM.DatabaseName;
  qQuery.DataBasename := DM.CRM.DatabaseName;

  qSQL.SQL.Clear;
  qSQL.SQL.Add( ' SELECT * FROM MCCONFIGCOL' );
  qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
  qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
  qSQL.SQL.Add( ' AND CODCOLIGADA = '+IntToStr( fMain.Empresa ) );
  qSQL.SQL.Add( ' ORDER BY SEQ' );
  qSQL.Open;

  if qSQL.Eof then
  begin
     For i := 0 to dbGrid.Columns.Count - 1 do
     begin
         try
           lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
         except
           lTag := True;
         end;

         if lTag then
         begin
             if dbGrid.Columns[i].Visible then
             begin

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO MCCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, ORDINDICE ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa ) + ', ' + quotedstr( fMain.Usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].FieldName )+', ' );
                 qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
                 qSQL.SQL.Add( IntToStr( i )+ ' , ' );

                 // caso for o indice corrente
                 if dbGrid.Columns[i].Title.Font.Color = clRed then
                    qSQL.SQL.Add( '1' )
                 else qSQL.SQL.Add( '0' );

                 qSQL.SQL.Add( ' ) ' );

                 qSQL.ExecSQL;

             end;
         end
         else
         begin
             dbGrid.Columns[i].Visible := False;
         end;


     end;

  end
  else
  begin

     mArq := TStringList.Create;
     mArq.Clear;
     cTagOK := '';


     for i := 0 to dbGrid.Columns.Count - 1 do
     begin

         if dbGrid.Columns[i].Title.Font.Color = clRed then
            cColOrd := dbGrid.Columns[i].FieldName;

         lVisivel := False;
         lTag := False;
         qSQL.First;
         while not qSQL.Eof do
         begin

             if qSQL.FieldByName( 'COLUNA' ).AsString =
                dbGrid.Columns[i].FieldName then
             begin

               try
                  lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
               except
                  lTag := True;
               end;
               if lTag then
               begin
                  lVisivel := True;
                  cTagOK := cTagOK + '.'+dbGrid.Columns[i].FieldName;
               end;
               break;

             end;
             qSQL.Next;

         end;

         if ( not lVisivel ) and ( not lTag ) then
            mArq.Add( EspacosDir( dbGrid.Columns[i].FieldName, 50 )+IntToStr( dbGrid.Columns[i].Width )  );

     end;

     dbGrid.Columns.Clear;

     qSQL.First;
     while not qSQL.Eof do
     begin

         if Pos( qSql.FieldByName( 'COLUNA' ).AsString, cTagOK ) > 0 then
         begin
             dbGrid.Columns.Add;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                    qSql.FieldByName( 'COLUNA' ).AsString;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                    qSql.FieldByName( 'TAMANHO' ).AsInteger;

             if cColOrd = qSql.FieldByName( 'COLUNA' ).AsString then
                dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Title.Font.Color := clRed;
         end;

         qSQL.Next;

     end;

     // colunas que v„o ficar invisivel
     For i := 0 to mArq.Count - 1 do
     begin

         dbGrid.Columns.Add;
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                AllTrim( Copy( mArq[i],1,50 ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                StrToInt( AllTrim( Copy( mArq[i],51,5 ) ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Visible := False;

     end;


  end;


end;

function GetDataField( qTab : TQuery ; TypeData : Integer ) : TStrings;
var cCampos : TStrings; i : Integer;
begin

  cCampos := TStringList.create;

  for i := 0 to QTab.Fields.Count - 1 do
  begin

     If QTab.Fields[i].Tag = 1 then
     Begin

        if TypeData = 1 then cCampos.Add( QTab.Fields[i].FieldName )
        else if TypeData = 2 then cCampos.Add( QTab.Fields[i].DisplayLabel )
        else
        begin
           if ( QTab.Fields[i].DataType = ftDate ) or ( QTab.Fields[i].DataType = ftDateTime ) then
              cCampos.Add( 'DATA' )
           else cCampos.Add( 'OUTROS' );
        end;

     end;

  end;
  GetDataField := cCampos;

end;


procedure SalvaGrid ( dbGrid : TDbGridEh; lSomenteTamColuna : Boolean; flag : integer );
var qSql : TQuery;
    i, nSeq : Integer;
begin

  nSeq := 0;
  qSql := TQuery.Create( nil );
  qSql.DataBasename := DM.CRM.DatabaseName;

  if not lSomenteTamColuna then
  begin

      qSQL.SQL.Clear;
      qSQL.SQL.Add( ' DELETE FROM CRMCONFIGCOL' );
      qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
      qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
      qSQL.SQL.Add( ' AND CODCOLIGADA = '+IntToStr( fMain.Empresa ) );
      qSQL.ExecSql;

       nSeq := 0;

       For i := 0 to dbGrid.Columns.Count - 1 do
       begin

           if dbGrid.Columns[i].Visible then
           begin
               nSeq := nSeq + 1;
               qSQL.SQL.Clear;
               qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, ORDINDICE ) VALUES (' );
               qSQL.SQL.Add( IntToStr( fMain.Empresa ) + ', ' + quotedstr( fMain.Usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
               qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].FieldName )+', ' );
               qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
               qSQL.SQL.Add( IntToStr( nSeq )+ ' , ' );

               // caso for o indice corrente
               if dbGrid.Columns[i].Title.Font.Color = clRed then
               begin
                 if flag = 0 then
                    qSQL.SQL.Add( '2' )
                 else
                    qSQL.SQL.Add( '1' )
               end
               else
                 qSQL.SQL.Add( '0' );

               qSQL.SQL.Add( ' ) ' );
               qSQL.ExecSQL;

           end;

       end;

  end
  else
  begin

       For i := 0 to dbGrid.Columns.Count - 1 do
       begin

           if dbGrid.Columns[i].Visible then
           begin
               nSeq := nSeq + 1;
               qSQL.SQL.Clear;
               qSQL.SQL.Add( 'UPDATE CRMCONFIGCOL SET TAMANHO = '+IntToStr( dbGrid.Columns[i].Width ) );

               // caso for o indice corrente
               if dbGrid.Columns[i].Title.Font.Color = clRed then
               begin
                 if flag = 0 then
                    qSQL.SQL.Add( ', ORDINDICE = 2' )
                 else
                    qSQL.SQL.Add( ', ORDINDICE = 1' );
               end
               else
                  qSQL.SQL.Add( ', ORDINDICE = 0' );

               qSQL.SQL.Add( ', SEQ = ' + IntToStr (nSeq) + ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
               qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
               qSQL.SQL.Add( 'AND COLUNA = '+quotedstr( dbGrid.Columns[i].FieldName ) );
               qSQL.SQL.Add( 'AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
               qSQL.ExecSQL;

           end;

       end;

  end;
end;

procedure SalvaGridj ( dbGrid : TDbGrid; lSomenteTamColuna : Boolean; flag : integer );
var qSql : TQuery;
    i, nSeq : Integer;
begin

  nSeq := 0;
  qSql := TQuery.Create( nil );
  qSql.DataBasename := DM.CRM.DatabaseName;

  if not lSomenteTamColuna then
  begin

      qSQL.SQL.Clear;
      qSQL.SQL.Add( ' DELETE FROM CRMCONFIGCOL' );
      qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
      qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
      qSQL.SQL.Add( ' AND CODCOLIGADA = '+IntToStr( fMain.Empresa ) );
      qSQL.ExecSql;

       nSeq := 0;

       For i := 0 to dbGrid.Columns.Count - 1 do
       begin

           if dbGrid.Columns[i].Visible then
           begin
               nSeq := nSeq + 1;
               qSQL.SQL.Clear;
               qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, ORDINDICE ) VALUES (' );
               qSQL.SQL.Add( IntToStr( fMain.Empresa ) + ', ' + quotedstr( fMain.Usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
               qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].FieldName )+', ' );
               qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
               qSQL.SQL.Add( IntToStr( nSeq )+ ' , ' );

               // caso for o indice corrente
               if dbGrid.Columns[i].Title.Font.Color = clRed then
               begin
                 if flag = 0 then
                    qSQL.SQL.Add( '2' )
                 else
                    qSQL.SQL.Add( '1' )
               end
               else
                 qSQL.SQL.Add( '0' );

               qSQL.SQL.Add( ' ) ' );
               qSQL.ExecSQL;

           end;

       end;

  end
  else
  begin

       For i := 0 to dbGrid.Columns.Count - 1 do
       begin

           if dbGrid.Columns[i].Visible then
           begin
               nSeq := nSeq + 1;
               qSQL.SQL.Clear;
               qSQL.SQL.Add( 'UPDATE CRMCONFIGCOL SET TAMANHO = '+IntToStr( dbGrid.Columns[i].Width ) );

               // caso for o indice corrente
               if dbGrid.Columns[i].Title.Font.Color = clRed then
               begin
                 if flag = 0 then
                    qSQL.SQL.Add( ', ORDINDICE = 2' )
                 else
                    qSQL.SQL.Add( ', ORDINDICE = 1' );
               end
               else
                  qSQL.SQL.Add( ', ORDINDICE = 0' );

               qSQL.SQL.Add( ', SEQ = ' + IntToStr (nSeq) + ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
               qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
               qSQL.SQL.Add( 'AND COLUNA = '+quotedstr( dbGrid.Columns[i].FieldName ) );
               qSQL.SQL.Add( 'AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
               qSQL.ExecSQL;

           end;

       end;

  end;
end;


function VerificaAponta(codcustom, cnpj : string): integer;
var senha : TLbBlowfish;
    qVerifica, qUpdate : TQuery;
begin

  result := 0;

  senha := TLbBlowfish.Create( nil );
  senha.GenerateKey('Three can keep a secret, if two are dead.CUSTOM');

  qVerifica := TQuery.Create( nil );
  qVerifica.Close;
  qVerifica.SQL.Clear;
  qVerifica.SQL.Add( 'SELECT * FROM SYSDATAFILE2 WHERE CODCUSTOM = ''' + senha.EncryptString ( codcustom ) + '''' );
  try
  begin
    qVerifica.Open;
    if ( senha.DecryptString ( qVerifica.FieldByName( 'ATIVO' ).AsString ) = '2' )then
    begin
     Result := 2;
    end
    else if ( senha.DecryptString ( qVerifica.FieldByName( 'ATIVO' ).AsString ) = '1' )then
    begin
      if ( senha.DecryptString ( qVerifica.FieldByName('CNPJ').AsString )= CNPJ ) and
         ( senha.DecryptString ( qVerifica.FieldByName('CODCUSTOM').AsString )= codcustom )  then
      begin
        Result := 1;
      end
      else
      begin
        MessageDlg('[00009] - Aviso: CustomizaÁ„o n„o autorizada para esta empresa !!!'+#13+#10+'Favor entrar em contato com a RM Limeira !!!', mtWarning, [mbOK], 0);
      end;
    end
    else
    begin
//      ShowMessage('Data Controle: '+ DateTimetoStr( CorporeRM.DataSistema ));
//      ShowMessage('Data Inicial: '+ ( senha.DecryptString ( qVerifica.FieldByName( 'DATAINICIAL' ).AsString ) ));

      if DateTimeToStr( TRUNC(NOW) ) < ( senha.DecryptString ( qVerifica.FieldByName( 'DATAINICIAL' ).AsString ) ) then
      begin
        MessageDlg('[00010] - Aviso: CustomizaÁ„o n„o autorizada para esta empresa !!!'+#13+#10+'Favor entrar em contato com a RM Limeira !!!', mtWarning, [mbOK], 0);
        Result := 2;
      end
      else
      begin
        // Atualiza a Data de Controle
        qUpdate := TQuery.Create( nil );
        qUpdate.Close;
        qUpdate.SQL.Clear;
        qUpdate.SQL.Add('UPDATE SYSDATAFILE2 SET DATACONTROLE='+ QuotedStr( senha.EncryptString ( DateTimetoStr( Trunc(Now) )))+'');
        qUpdate.ExecSQL;

         if ( senha.DecryptString ( qVerifica.FieldByName( 'DATACONTROLE' ).AsString ) ) <= ( senha.DecryptString ( qVerifica.FieldByName( 'DATAEXPIRA' ).AsString ) ) then
         begin
           if ( senha.DecryptString ( qVerifica.FieldByName( 'DATACONTROLE' ).AsString ) ) >= ( senha.DecryptString ( qVerifica.FieldByName( 'DATAINICIAL' ).AsString ) ) then
           begin
              Result := 0;
           end;
         end
         else
         begin
           MessageDlg('[00011] - Aviso: Expirou a data de validade para DemonstraÁ„o !!!'+#13+#10+'Favor entrar em contato com a RM Limeira !!!', mtWarning, [mbOK], 0);
           Result := 2;
         end;
      end;
    end;
  end;
  except
   begin
    ShowMessage('[00003] - Erro: Aponta N„o Importado !!' + #13 + 'Favor Entrar em Contato com o Departamento de CustomizaÁ„o !!');
    result := 3;
   end;
 end;

end;


function getcomputer : string;
var
registro : tregistry;
// see windows.pas and WIN32 Help for details
VersionInfo : TOSVersionInfo;

begin
  //  we _must_ set size field, or it won't work
  VersionInfo.dwOSVersionInfoSize := SizeOf(VersionInfo);
  if  GetVersionEx( VersionInfo ) then
  with VersionInfo do
  begin
    case dwPlatformID of
     //Windows 98 ou 95
     //------------------------
     VER_PLATFORM_WIN32_WINDOWS:
        begin
          registro:=tregistry.create;
          registro.RootKey:=HKEY_LOCAL_MACHINE;
          registro.openkey('System\CurrentControlSet\Services\VXD\VNETSUP',false);
          result:=registro.readstring('ComputerName');
        end;
     //Windows 2000
     //-------------------
     VER_PLATFORM_WIN32_NT     :
        begin
          registro:=tregistry.create;
          registro.RootKey:=HKEY_LOCAL_MACHINE;
          registro.openkey('System\CurrentControlSet\Control\ComputerName\ComputerName',false);
          result:=registro.readstring('ComputerName');
        end;
    end;
  end;
end;


function VerificaControle(codempresa : integer; computername, codsistema, username : string): integer;
var senha : TLbBlowfish;
    qVerifica, qLogin, qMaxLogin, qInsereLogin, qNroLogin : TQuery;
    vcontrole1, vcontrole2, vcontrole3, vcontrolecgc : integer;
begin

  senha := TLbBlowfish.Create( nil );
  senha.GenerateKey('Three can keep a secret, if two are dead.CUSTOM');

  qVerifica := TQuery.Create( nil );
  qVerifica.DatabaseName := DM.CRM.DatabaseName;
  qVerifica.Close;
  qVerifica.SQL.Clear;
  qVerifica.SQL.Add( 'SELECT * FROM GEMPRESAS' );
  qVerifica.SQL.Add( 'WHERE CODEMPRESA = 1 ');
//  qVerifica.SQL.SaveToFile('c:\empresa.sql');
  try
  begin
    qVerifica.Open;

    if qVerifica.FieldByName('TIPOEMPRESA').AsInteger = 1 then
      begin
        vcontrole1   := ( ( ( qVerifica.Fieldbyname('MAXACESSOS').AsInteger * 560 ) + ( ( 1200 - 240 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-89) );
        vcontrole2   := ( ( ( qVerifica.Fieldbyname('CODEMPRESA').AsInteger * 890 ) + ( ( 1200 - 640 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (98) );
        vcontrole3   := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,17,2 ) ) * 60 ) + ( ( 1500 - 233 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-75) );
        vcontrolecgc := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,8,3 ) ) * 45 ) + ( ( 1400 - 322 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (23) );
      end
     else
      begin
        vcontrole1   := ( ( ( qVerifica.Fieldbyname('MAXACESSOS').AsInteger * 560 ) + ( ( 1200 - 240 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-89) );
        vcontrole2   := ( ( ( qVerifica.Fieldbyname('CODEMPRESA').AsInteger * 890 ) + ( ( 1200 - 640 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (98) );
        vcontrole3   := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,13,2 ) ) * 60 ) + ( ( 1500 - 233 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-75) );
        vcontrolecgc := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,5,3 ) ) * 45 ) + ( ( 1400 - 322 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (23) );
      end;

    if (( qVerifica.FieldByName( 'CONTROLE1' ).AsInteger = vcontrole1 ) and
        ( qVerifica.FieldByName( 'CONTROLE2' ).AsInteger = vcontrole2 ) and
        ( qVerifica.FieldByName( 'CONTROLE3' ).AsInteger = vcontrole3 ) and
        ( qVerifica.FieldByName( 'CONTROLACGC' ).AsInteger = vcontrolecgc )) then
      begin

        qMaxLogin := TQuery.Create( nil );
        qMaxLogin.DatabaseName := DM.CRM.DatabaseName;
        qMaxLogin.Close;
        qMaxLogin.SQL.Clear;
        qMaxLogin.SQL.Add( 'SELECT COUNT(*) MAXACESSOS FROM SYSLOGIN' );
        qMaxLogin.Open;

        if qMaxLogin.Fieldbyname('MAXACESSOS').AsInteger < qVerifica.Fieldbyname('MAXACESSOS').AsInteger then
          begin
            qLogin := TQuery.Create( nil );
            qLogin.DatabaseName := DM.CRM.DatabaseName;
            qLogin.Close;
            qLogin.SQL.Clear;
            qLogin.SQL.Add( 'SELECT * FROM SYSLOGIN' );
            qLogin.SQL.Add( 'WHERE COMPUTERNAME = ' + quotedstr(computername) );
            qLogin.SQL.Add( 'AND CODSISTEMA = ' + quotedstr(codsistema) );
            qLogin.Open;

            if qLogin.RecordCount > 0 then
              begin
               ShowMessage('[00004] - Aviso: Este Computador ja Esta com Uma EstaÁ„o' + #13 + ' Deste Aplicativo em Uso !!');
               Result := 2;
              end
             else
              begin
                qNroLogin := TQuery.Create( nil );
                qNroLogin.DatabaseName := DM.CRM.DatabaseName;
                qNroLogin.Close;
                qNroLogin.SQL.Clear;
                qNroLogin.SQL.Add( 'SELECT (ISNULL(MAX(LOGINID),0) + 1) AS IDLOGIN FROM SYSLOGIN' );
                qNroLogin.Open;

                qInsereLogin := TQuery.Create( nil );
                qInsereLogin.DatabaseName := DM.CRM.DatabaseName;
                qInsereLogin.Close;
                qInsereLogin.SQL.Clear;
                qInsereLogin.SQL.Add( 'INSERT INTO SYSLOGIN (LOGINID,USERNAME,COMPUTERNAME,CODSISTEMA,LOGINTIME)' );
                qInsereLogin.SQL.Add( 'VALUES (' + qNroLogin.Fieldbyname('IDLOGIN').AsString + ',' + quotedstr(username) + ',' + quotedstr(getcomputer) + ',' + QuotedStr ( codsistema ) + ',' + 'getdate()' + ')' );
                qInsereLogin.SQL.SaveToFile( 'C:\tgeste.sql' );
                qInsereLogin.ExecSQL;

                Result := 1;
              end;
          end
         else
          begin
            ShowMessage('[00005] - Erro: Exedeu o N˙mero de Acessos Simultaneos !!');
            Result := 2;
          end;
      end
     else
      begin
        MessageDlg('[00012] - Erro: Parametros Globais Inv·lidos !!', mtError, [mbOK], 0);
        Result := 2;
      end;
   end;
  except
   begin
    ShowMessage('[00006] - Erro: Aponta N„o Importado !!' + #13 + 'Favor Entrar em Contato com o Departamento de Inform·tica !!');
    Result := 2;
   end;
 end;

end;


function VerificaEmpresa(codempresa : integer): integer;
var qVerifica : TQuery;
    vcontrole1, vcontrole2, vcontrole3, vcontrolecgc : integer;
begin

  qVerifica := TQuery.Create( nil );
  qVerifica.DatabaseName := DM.CRM.DatabaseName;
  qVerifica.Close;
  qVerifica.SQL.Clear;
  qVerifica.SQL.Add( 'SELECT * FROM GEMPRESAS' );
  qVerifica.SQL.Add( 'WHERE CODEMPRESA = ' + inttostr(codempresa) );
  try
  begin
    qVerifica.Open;

    if qVerifica.FieldByName('TIPOEMPRESA').AsInteger = 1 then
      begin
        vcontrole1   := ( ( ( qVerifica.Fieldbyname('MAXACESSOS').AsInteger * 560 ) + ( ( 1200 - 240 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-89) );
        vcontrole2   := ( ( ( qVerifica.Fieldbyname('CODEMPRESA').AsInteger * 890 ) + ( ( 1200 - 640 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (98) );
        vcontrole3   := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,17,2 ) ) * 60 ) + ( ( 1500 - 233 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-75) );
        vcontrolecgc := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,8,3 ) ) * 45 ) + ( ( 1400 - 322 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (23) );
      end
     else
      begin
        vcontrole1   := ( ( ( qVerifica.Fieldbyname('MAXACESSOS').AsInteger * 560 ) + ( ( 1200 - 240 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-89) );
        vcontrole2   := ( ( ( qVerifica.Fieldbyname('CODEMPRESA').AsInteger * 890 ) + ( ( 1200 - 640 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (98) );
        vcontrole3   := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,13,2 ) ) * 60 ) + ( ( 1500 - 233 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-75) );
        vcontrolecgc := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,5,3 ) ) * 45 ) + ( ( 1400 - 322 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (23) );
      end;

    if (( qVerifica.FieldByName( 'CONTROLE1' ).AsInteger = vcontrole1 ) and
        ( qVerifica.FieldByName( 'CONTROLE2' ).AsInteger = vcontrole2 ) and
        ( qVerifica.FieldByName( 'CONTROLE3' ).AsInteger = vcontrole3 ) and
        ( qVerifica.FieldByName( 'CONTROLACGC' ).AsInteger = vcontrolecgc )) then
      begin
        Result := 1;
      end
     else
      begin
        MessageDlg('[00013] - Erro: Parametros Globais Inv·lidos !!', mtError, [mbOK], 0);
        Result := 2;
      end;
   end;
  except
   begin
    ShowMessage('[00007] - Erro: Aponta N„o Importado !!' + #13 + 'Favor Entrar em Contato com o Departamento de Inform·tica !!');
    Result := 2;
   end;
 end;

end;

procedure GeraCompl( cTabela, cChave, cVlrChave : String) ;
var qDados, qAux, qAux2 : TQuery; cDec : Char;
begin
   //try
   begin
     cDec := DecimalSeparator;
     DecimalSeparator := '.';

     qAux   := Tquery.Create( nil );
     qAux2  := Tquery.Create( nil );
     qDados := Tquery.Create( nil );

     qAux.DataBaseName   := dm.CRM.DataBaseName;
     qAux2.DataBaseName  := dm.CRM.DataBaseName;
     qDados.DataBaseName := dm.CRM.DataBaseName;

     qAux2.Close;
     qAux2.SQL.Clear;
     qAux2.SQL.Add( 'INSERT INTO '+cTabela+' ( ' + cChave );
     qAux2.SQL.Add( ' ) VALUES ( '+cVlrChave );
     qAux2.SQL.Add( ' ) ' );
     //qAux2.SQL.SaveToFile( 'c:\teste.sql');
     qAux2.ExecSql;

     DecimalSeparator := cDec;


     qAux := nil;
     qAux.Free;

     qAux2 := nil;
     qAux2.Free;

     qDados.Close;
     qDados := nil;
     qDados.Free;
   end
//   Except
//   begin

//   end
//   end;
end;

function ColigadaCliente(const codcof: string): string;
var qSelect : TQuery;
begin

  Result := '';

  qSelect := TQuery.Create( nil );
  qSelect.DatabaseName := DM.CRM.DatabaseName;
  qSelect.Close;
  qSelect.SQL.Clear;
  qSelect.SQL.Add( ' SELECT CODCOLIGADA FROM FCFO WHERE CODCFO = ' + QuotedStr ( codcof ) );
  qSelect.Open;

  Result := qSelect.FieldByName ( 'CODCOLIGADA' ).AsString;

end;

function valorAutomatico(codautoinc, aplicacao : string) : integer;
var qUpdate, qUltReg : TQuery;
begin

    qUpdate := TQuery.Create( nil );
    qUpdate.DatabaseName := DM.CRM.DatabaseName;

    qUltReg := TQuery.Create( nil );
    qUltReg.DatabaseName := DM.CRM.DatabaseName;

    qUltReg.Close;
    qUltReg.SQL.Clear;
    qUltReg.SQL.Add( ' SELECT VALAUTOINC, CODCOLIGADA FROM GAUTOINC WHERE CODSISTEMA = ' + QuotedStr ( aplicacao ) );
    qUltReg.SQL.Add( ' AND CODAUTOINC = ' + QuotedStr( codautoinc ) + ' AND CODCOLIGADA = 0' );
    qUltReg.Open;

    if qUltReg.RecordCount > 0 then
    begin
      qUpdate.Close;
      qUpdate.SQL.Clear;
      qUpdate.SQL.Add( ' UPDATE GAUTOINC SET VALAUTOINC = ' + IntToStr ( qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1 ) + ' WHERE ' );
      qUpdate.SQL.Add( ' CODAUTOINC = ' + QuotedStr ( codautoinc ) + ' AND CODCOLIGADA = 0' );
      qUpdate.SQL.Add( ' AND CODSISTEMA = ' + QuotedStr(aplicacao) );
      qUpdate.ExecSQL;
      Result := qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1;
    end
    else
    begin
      qUltReg.Close;
      qUltReg.SQL.Clear;
      qUltReg.SQL.Add( ' SELECT VALAUTOINC FROM GAUTOINC WHERE CODSISTEMA = ' + QuotedStr ( aplicacao ) );
      qUltReg.SQL.Add( ' AND CODAUTOINC = ' + QuotedStr( codautoinc ) + ' AND CODCOLIGADA = ' + IntToStr (fmain.Empresa) );
      qUltReg.Open;

      qUpdate.Close;
      qUpdate.SQL.Clear;
      qUpdate.SQL.Add( ' UPDATE GAUTOINC SET VALAUTOINC = ' + IntToStr ( qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1 ) + ' WHERE ' );
      qUpdate.SQL.Add( ' CODAUTOINC = ' + QuotedStr ( codautoinc ) + ' AND CODCOLIGADA = ' + IntToStr ( fMain.Empresa ) );
      qUpdate.SQL.Add( ' AND CODSISTEMA = ' + QuotedStr(aplicacao) );
      qUpdate.ExecSQL;
      Result := qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1;
    end;

end;

function NomeCampo(Nome, tabela: string): string;
var aux, NomeTabela : string;
    Aux1 : integer;
begin

    aux1 := Pos ('FROM', UpperCase ( Tabela ) );

    NomeTabela := Copy( Tabela, aux1 + 5, 30 );

    aux1 := Pos ('WHERE', UpperCase ( NomeTabela ) );

    if aux1 > 0 then
       NomeTabela := Copy( NomeTabela, 0, Aux1 - 1 );

    aux1 := Pos (#13, UpperCase ( NomeTabela ) );

    if aux1 > 0 then
       NomeTabela := Copy( NomeTabela, 0, Aux1 - 1 );

    aux := UpperCase ( AllTrim ( NomeTabela ) ) + '.' + Nome;

    result := aux;
end;

Procedure NomeCampoForm(NomeForm : TForm; query : TQuery; aux, hint : string);
var i : integer;

begin
  for i := 0 to NomeForm.ComponentCount -1 do
  begin
    if NomeForm.Components[i] is TDBEdit then
    begin
       if aux = NomeForm.Components[i].Name then
          fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBEdit(NomeForm.Components[i]).DataField, query.Text ) ) );
    end
    else if NomeForm.Components[i] is TDBText then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBText(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBImage then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBImage(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBDateEdit then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBDateEdit(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBComboBoxEh then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBComboBoxEh(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBMemo then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBMemo(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBCheckBox then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBCheckBox(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TRxDBLookupCombo then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TRxDBLookupCombo(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TJvDBLookupCombo then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TJvDBLookupCombo(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBRichEdit then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBRichEdit(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TJvDBComboBox then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TJvDBComboBox(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TJvDBDateEdit then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TJvDBDateEdit(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBLookupComboboxEh then
    begin
       if aux = NomeForm.Components[i].Name then
          fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBLookupComboboxEh(NomeForm.Components[i]).DataField, query.Text ) ) );
    end;
  end;
end;

procedure Imprimir(Orientacao: integer ; dbgrid : TDBGridEh ; print : TPrintDBGridEh );
var qColigada : TQuery;
begin

    qColigada := TQuery.Create( nil );

    with qColigada do
    begin
      Close;
      DatabaseName := DM.CRM.DatabaseName;
      SQL.Clear;
      SQL.Text := 'Select * from GCOLIGADA WHERE CODCOLIGADA = ' + '''' + IntToStr(fMain.Empresa) + '''';
      Open;

      With Print.PageHeader.LeftText do
      begin
        Clear;
        Add(FieldByName('NOMEFANTASIA').AsString + ' - C.N.P.J.:' + FieldByName('CGC').AsString + ' - I.E.:' + FieldByName('INSCRICAOESTADUAL').AsString);
        Add(FieldByName('RUA').AsString + ', ' + FieldByName('NUMERO').AsString + ' - ' + FieldByName('COMPLEMENTO').AsString + '  ' + FieldByName('BAIRRO').AsString + ' - CEP ' + FieldByName('CEP').AsString);
        Add(FieldByName('CIDADE').AsString + ' / ' + FieldByName('ESTADO').AsString + ' - ' + 'FONE/FAX ' + FieldByName('TELEFONE').AsString + ' / ' + FieldByName('FAX').AsString);
        Add('');
    end;
  end;

  If Orientacao = 0 then
     PrinterPreview.Orientation := poLandscape
  Else
     PrinterPreview.Orientation := poPortrait;

  Print.Preview;
end;

function IsInteger(TestaString: String) : boolean;
begin
  try
    result := true;
    StrToInt(TestaString);
  except
    On EConvertError do
       result := False;
    else
       result := True;
    end;
end;

function RecortaCampoAntesBarra(Nome: string): string;
var Campo : string;
    Aux1 : integer;
begin

    aux1 := Pos ('/', UpperCase ( nome ) );

    Campo := Copy( nome, 1, aux1 - 1 );

    result := Campo;
end;

//retira caracteres especÌficos de uma string...
function RetiraCaracter(texto : string) : string;
var i: integer;
    s: string;
begin
  s := '';
  for i := 1 To Length(texto) Do
  begin
    if not (texto[I] in ['-', '.', '/']) then
    begin
      S := S + Copy(texto, I, 1);
    end;
  end;
  result := S;
end;

procedure geraImposto( idmov:integer );
var qConsultaTTMV, qConsultaMOV, qConsultaITMMOV, qConsultaPrd, qConsultaTrb: TQuery;
    FATORREDUCAO : DOUBLE;
    tributo, MODALIDADE: string;
begin
  FATORREDUCAO := 0;

  tributo := '';

  qConsultaMOV := TQuery.Create(nil);
  qConsultaMOV.DatabaseName := DM.CRM.DatabaseName;

  qConsultaTrb:= TQuery.Create(nil);
  qConsultaTrb.DatabaseName := DM.CRM.DatabaseName;

  qConsultaITMMOV := TQuery.Create(nil);
  qConsultaITMMOV.DatabaseName := DM.CRM.DatabaseName;

  qConsultaPrd := TQuery.Create(nil);
  qConsultaPrd.DatabaseName := DM.CRM.DatabaseName;

  qConsultaTTMV := TQuery.Create(nil);
  qConsultaTTMV.DatabaseName := DM.CRM.DatabaseName;

  qConsultaMOV.Close;
  qConsultaMOV.SQL.Clear;

  qConsultaMOV.SQL.Add( ' SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsultaMOV.SQL.Add( ' AND IDMOV =  ' + IntToStr( idmov ) );
  qConsultaMOV.Open;

  qConsultaITMMOV.Close;
  qConsultaITMMOV.SQL.Clear;

  qConsultaITMMOV.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsultaITMMOV.SQL.Add( ' AND IDMOV =  ' + IntToStr( idmov ) );
  qConsultaITMMOV.Open;


  while not qConsultaITMMOV.Eof do
  begin

    qConsultaTTMV.Close;
    qConsultaTTMV.SQL.Clear;
    qConsultaTTMV.SQL.Add( ' SELECT * FROM TTRBTMV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qConsultaTTMV.SQL.Add( ' AND CODTMV = ' + QuotedStr( DM.qParTotal.FieldByName( 'CODTMVMAE' ).AsString ) );
    qConsultaTTMV.Open;

    while not qConsultaTTMV.Eof do
    begin
      if tributo <> '' then tributo := tributo + ',';

      tributo := tributo + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString );

      if qConsultaTTMV.FieldByName( 'ACHARALIQUOTA' ).AsString = 'P' then
      begin

        qConsultaPrd.Close;

        qConsultaPrd.SQL.Clear;
        qConsultaPrd.SQL.Add( ' SELECT * FROM TTRBPRD WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        qConsultaPrd.SQL.Add( ' AND IDPRD = ' + IntToStr( qConsultaITMMOV.FieldByName( 'IDPRD' ).AsInteger ) );
        qConsultaPrd.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString ) );
        qConsultaPrd.Open;

        if not qConsultaPrd.IsEmpty then
        begin
          qConsultaTrb.Close;
          qConsultaTrb.SQL.Clear;
          qConsultaTrb.SQL.Add( ' SELECT * FROM CRMTTRBMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
          qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
          qConsultaTrb.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString ) );
          qConsultaTrb.Open;

          IF qConsultaTrb.IsEmpty THEN
          BEGIN

            InsertMov( 'CRMTTRBMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;CODTRB;BASEDECALCULO;ALIQUOTA;VALOR;BASEDECALCULOCALCULADA;EDITADO;VLRISENTO;CODRETENCAO;TIPORECOLHIMENTO;' +
                                     'CODTRBBASE;SITTRIBUTARIA;RECMODIFIEDBY;RECMODIFIEDON',
                                   VarArrayOf( [ fMain.Empresa, idmov, qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger, qConsultaTTMV.FieldByName( 'CODTRB' ).AsString,
                                                 Decimal( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) ,
                                                 Decimal( qConsultaPrd.FieldByName( 'ALIQUOTA' ).AsFloat ),
                                                 Decimal( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat  ) * ( qConsultaPrd.FieldByName( 'ALIQUOTA' ).AsFloat /100 ) ),
                                                 Decimal( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) ,
                                                 0, 0, qConsultaTTMV.FieldByName( 'CODRETENCAO' ).AsString, qConsultaTTMV.FieldByName( 'TIPORECOLHIMENTO' ).AsString,
                                                 qConsultaTTMV.FieldByName( 'CODTRBBASE' ).AsString, qConsultaTTMV.FieldByName( 'SITTRIBUTARIA' ).AsString,
                                                 fMain.Usuario, FormatDateTime( 'MM/DD/YYYY', TRUNC( NOW ) )

                                   ] )
            );
          END
          ELSE
          BEGIN
            qConsultaTrb.Close;
            qConsultaTrb.SQL.Clear;
            qConsultaTrb.SQL.Add( ' UPDATE CRMTTRBMOV SET BASEDECALCULO = ' + Decimal( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , ALIQUOTA = ' +  Decimal( qConsultaPrd.FieldByName( 'ALIQUOTA' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , VALOR = ' + Decimal( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat  ) * ( qConsultaPrd.FieldByName( 'ALIQUOTA' ).AsFloat /100 ) ) );
            qConsultaTrb.SQL.Add( ' , BASEDECALCULOCALCULADA = ' + Decimal( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , EDITADO = 0 ,  CODRETENCAO = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODRETENCAO' ).AsString ) );
            qConsultaTrb.SQL.Add( ' , TIPORECOLHIMENTO = ' + QuotedStr( qConsultaTTMV.FieldByName( 'TIPORECOLHIMENTO' ).AsString ) );
//            qConsultaTrb.SQL.Add( ' , CODTRBBASE = ' +  QuotedStr(qConsultaTTMV.FieldByName( 'CODTRBBASE' ).AsString) );
            qConsultaTrb.SQL.Add( ' , SITTRIBUTARIA = ' +  QuotedStr( qConsultaTTMV.FieldByName( 'SITTRIBUTARIA' ).AsString ) );
            qConsultaTrb.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
            qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
            qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
            qConsultaTrb.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString ) );
            qConsultaTrb.ExecSQL;
          END;

        end;
      end;

      if qConsultaTTMV.FieldByName( 'ACHARALIQUOTA' ).AsString = 'N' then
      begin

        IF qConsultaTTMV.FieldByName( 'CODTRB' ).AsString = 'ICMS' THEN
           MODALIDADE := '3'
        ELSE
           MODALIDADE := '';


        qConsultaPrd.Close;
        qConsultaPrd.SQL.Clear;
        qConsultaPrd.SQL.Add( ' SELECT * FROM DNATUREZA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        qConsultaPrd.SQL.Add( ' AND IDNAT = ' + IntToStr( qConsultaITMMOV.FieldByName( 'IDNAT' ).AsInteger ) );
        qConsultaPrd.Open;

        if ( qConsultaPrd.FieldByName( 'FATORICMS' ).AsFloat > 0 ) then
            FATORREDUCAO := qConsultaPrd.FieldByName( 'FATORICMS' ).AsFloat /100
        else
            FATORREDUCAO := 1;        

        if not qConsultaPrd.IsEmpty then
        begin
          qConsultaTrb.Close;
          qConsultaTrb.SQL.Clear;
          qConsultaTrb.SQL.Add( ' SELECT * FROM CRMTTRBMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
          qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
          qConsultaTrb.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString ) );
          qConsultaTrb.Open;

          IF qConsultaTrb.IsEmpty THEN
          BEGIN
            InsertMov( 'CRMTTRBMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;CODTRB;BASEDECALCULO;ALIQUOTA;VALOR;BASEDECALCULOCALCULADA;EDITADO;VLRISENTO;CODRETENCAO;TIPORECOLHIMENTO;' +
                                     'CODTRBBASE;SITTRIBUTARIA;RECMODIFIEDBY;RECMODIFIEDON;MODALIDADEBC',
                                   VarArrayOf( [ fMain.Empresa, idmov, qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger, qConsultaTTMV.FieldByName( 'CODTRB' ).AsString,
                                                 Decimal( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) * ( 1 - FATORREDUCAO ) ) ,
                                                 Decimal( qConsultaPrd.FieldByName( 'ALIQICMS' ).AsFloat ),
                                                 Decimal( ( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat  ) * ( 1 - FATORREDUCAO ) )* ( qConsultaPrd.FieldByName( 'ALIQICMS' ).AsFloat /100 ) ),
                                                 Decimal( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) * ( 1 - FATORREDUCAO ) ),
                                                 0, 0, qConsultaTTMV.FieldByName( 'CODRETENCAO' ).AsString, qConsultaTTMV.FieldByName( 'TIPORECOLHIMENTO' ).AsString,
                                                 qConsultaTTMV.FieldByName( 'CODTRBBASE' ).AsString, qConsultaTTMV.FieldByName( 'SITTRIBUTARIA' ).AsString,
                                                 fMain.Usuario, FormatDateTime( 'MM/DD/YYYY', TRUNC( NOW ) ), MODALIDADE

                                   ] )
             );
          END
          ELSE
          BEGIN
            qConsultaTrb.Close;
            qConsultaTrb.SQL.Clear;
            qConsultaTrb.SQL.Add( ' UPDATE CRMTTRBMOV SET BASEDECALCULO = ' + Decimal( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) * ( 1 - FATORREDUCAO ) ) );
            qConsultaTrb.SQL.Add( ' , ALIQUOTA = ' +  Decimal( qConsultaPrd.FieldByName( 'ALIQICMS' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , VALOR = ' + Decimal( ( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat  ) * ( 1 - FATORREDUCAO ) ) * ( qConsultaPrd.FieldByName( 'ALIQICMS' ).AsFloat /100 ) ) );
            qConsultaTrb.SQL.Add( ' , BASEDECALCULOCALCULADA = ' + Decimal( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat )* ( 1 - FATORREDUCAO ) ) );
            qConsultaTrb.SQL.Add( ' , EDITADO = 0 ,  CODRETENCAO = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODRETENCAO' ).AsString ) );
            qConsultaTrb.SQL.Add( ' , TIPORECOLHIMENTO = ' + QuotedStr( qConsultaTTMV.FieldByName( 'TIPORECOLHIMENTO' ).AsString ) );
//            qConsultaTrb.SQL.Add( ' , CODTRBBASE = ' +  QuotedStr(qConsultaTTMV.FieldByName( 'CODTRBBASE' ).AsString) );
            qConsultaTrb.SQL.Add( ' , SITTRIBUTARIA = ' +  QuotedStr( qConsultaTTMV.FieldByName( 'SITTRIBUTARIA' ).AsString ) );
            qConsultaTrb.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
            qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
            qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
            qConsultaTrb.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString ) );
            qConsultaTrb.ExecSQL;
          END;

        end;
      end;

      qConsultaTTMV.Next;

    end;
    qConsultaTrb.Close;
    qConsultaTrb.SQL.Clear;
    qConsultaTrb.SQL.Add( ' DELETE TTRBMOV ' );
    qConsultaTrb.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
    qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
    qConsultaTrb.SQL.Add( ' AND CODTRB NOT IN ( ' + tributo + ' ) ' );
    qConsultaTrb.ExecSQL;    


    qConsultaITMMOV.Next;

  end;

  qConsultaMOV.Close;
  qConsultaMOV.Free;

  qConsultaTrb.Close;
  qConsultaTrb.Free;

  qConsultaTTMV.Close;
  qConsultaTTMV.Free;

  qConsultaITMMOV.Close;
  qConsultaITMMOV.Free;

  qConsultaPrd.Close;
  qConsultaPrd.Free;

end;

procedure InsertMov(Tabela : string; sCampos : String; sValores : Variant );
var qInsere : TQuery;
    aux : string;
    i, j, maxTam : Integer;
    FDesc : Array[0..1000] of TFieldDesc;
begin

    DecimalSeparator  := '.';
    ThousandSeparator := ',';

    //FDesc := Nil;
    if sCampos <> '' then maxTam := 1 else maxTam := 0;
    for i := 1 to Length(sCampos) do if sCampos[i] = ';' then inc(maxTam);

    for i := 0  to maxTam - 1 do begin
      if pos(';',sCampos) > 0 then
        j := pos(';',sCampos) - 1
      else
        j := Length(sCampos);

      FDesc[i].FName := Copy(sCampos,1,j);
      Delete(sCampos,1,j+1);
      if VarIsArray(sValores) then FDesc[i].FValue := QuotedStr(sValores[i]);
    end;

    qInsere := TQuery.Create( nil );
    qInsere.DatabaseName := DM.crm.DatabaseName;
    qInsere.SQL.Text := 'INSERT INTO ' + Tabela +' ( ';

    for i:=0 to maxTam - 1 do
    begin
      if i = 0 then
         qInsere.SQL.Text := qInsere.SQL.Text + FDesc[i].FName
      else
         qInsere.SQL.Text := qInsere.SQL.Text + ', ' + FDesc[i].FName;
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ') VALUES ( ';

    for i:=0 to maxTam - 1 do
    begin
     if i = 0 then
     begin
        aux := iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue));
        if (pos('TO_CHAR', aux) > 0 ) or (pos('TO_DATE', aux) > 0) then
           qInsere.SQL.Text := qInsere.SQL.Text + StringReplace ( copy (aux, 2, length(aux) -2), '''''', '''', [rfReplaceAll, rfIgnoreCase] )
        else
           qInsere.SQL.Text := qInsere.SQL.Text + aux;
            //qInsere.SQL.Text := qInsere.SQL.Text + iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue))
     end
     else
     begin
        aux := iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue));
        if (pos('TO_CHAR', aux) > 0 ) or (pos('TO_DATE', aux) > 0) then
           qInsere.SQL.Text := qInsere.SQL.Text + ', ' + StringReplace ( copy (aux, 2, length(aux) -2), '''''', '''', [rfReplaceAll, rfIgnoreCase] )
        else
           qInsere.SQL.Text := qInsere.SQL.Text + ', ' + aux;
     //      qInsere.SQL.Text := qInsere.SQL.Text + ', ' + iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue))
      end;
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ')';
    qInsere.SQL.SaveToFile( ExtractFilePath(Application.ExeName) + fMain.usuario + 'CRMi.sql');
    qInsere.ExecSQL;

    DecimalSeparator  := ',';
    ThousandSeparator := '.';

{    //FDesc := Nil;
    if sCampos <> '' then maxTam := 1 else maxTam := 0;
    for i := 1 to Length(sCampos) do if sCampos[i] = ';' then inc(maxTam);

    for i := 0  to maxTam - 1 do begin
      if pos(';',sCampos) > 0 then
        j := pos(';',sCampos) - 1
      else
        j := Length(sCampos);

      FDesc[i].FName := Copy(sCampos,1,j);
      Delete(sCampos,1,j+1);
      if VarIsArray(sValores) then FDesc[i].FValue := QuotedStr(sValores[i]);
    end;

    qInsere := TQuery.Create( nil );
    qInsere.DatabaseName := DM.virux.DatabaseName;
    qInsere.SQL.Text := 'INSERT INTO ' + Tabela +' ( ';

    for i:=0 to maxTam - 1 do
    begin
      if i = 0 then
         qInsere.SQL.Text := qInsere.SQL.Text + FDesc[i].FName
      else
         qInsere.SQL.Text := qInsere.SQL.Text + ', ' + FDesc[i].FName;
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ') VALUES ( ';

    for i:=0 to maxTam - 1 do
    begin
     if i = 0 then
        qInsere.SQL.Text := qInsere.SQL.Text + FDesc[i].FValue
     else
        qInsere.SQL.Text := qInsere.SQL.Text + ', ' + FDesc[i].FValue
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ')';

    qInsere.ExecSQL;
}
end;

procedure AjustatelaMain;
var BarraIniciar, Janela: HWND; {Barra Iniciar}
    tmAltura, tmFixo: Integer;
    tmRect: TRect;
begin
  //localiza o Handle da janela iniciar
  BarraIniciar := FindWindow('Shell_TrayWnd', nil);
  //Pega o "ret‚ngulo" que envolve a barra e sua altura
  GetWindowRect(BarraIniciar, tmRect);

  tmAltura := tmRect.Bottom - tmRect.Top;

  fmain.Height := fmain.Height - tmAltura;

  fmain.Label11.Top := ( fmain.stb.Top - 24 );
  fmain.Label11.Width := fmain.stb.Width;

end;


Function RemoveAcento(Str:String): String;
Const
  ComAcento = '‡‚ÍÙ˚„ı·ÈÌÛ˙Á¸¿¬ ‘€√’¡…Õ”⁄«‹';
  SemAcento = 'aaeouaoaeioucuAAEOUAOAEIOUCU';
Var x : Integer;
Begin
  For x := 1 to Length(Str) do
  begin
    if Pos(Str[x],ComAcento)<>0 Then
       Str[x] := SemAcento[Pos(Str[x],ComAcento)];
  end;
Result := Str;
end;

procedure AchaComponente (Form : TForm);
var i : integer;
    Comp : TJvDBLookupCombo;
begin
 for i := 0 to Form.ComponentCount -1 do
    if Form.Components[i] is TJvDBLookupCombo then
    begin
      if (TJvDBLookupCombo(Form.Components[i]).Focused) and (TJvDBLookupCombo(Form.Components[i]).IsDropDown) then
      begin
         Fmain.flag_comp_Enter := true;
         fMain.flag_comp       := true;
         exit;
      end
      else
      if (TJvDBLookupCombo(Form.Components[i]).Focused) and (TJvDBLookupCombo(Form.Components[i]).Text = '') then
      begin
         Fmain.flag_comp := false;
         exit;
      end
      else
      if (TJvDBLookupCombo(Form.Components[i]).Focused) or (TJvDBLookupCombo(Form.Components[i]).IsDropDown) then
      begin
         Fmain.flag_comp := true;
         exit;
      end;
    end
    else
    if Form.Components[i] is TJvDBDateEdit then
    begin
      if (TJvDBDateEdit(Form.Components[i]).Focused) and (TJvDBDateEdit(Form.Components[i]).PopupVisible) then
      begin
         Fmain.flag_comp_Enter := true;
         fMain.flag_comp       := true;
         exit;
      end;
    end
    else
    if Form.Components[i] is TJvDateEdit then
    begin
      if (TJvDBDateEdit(Form.Components[i]).Focused) and (TJvDBDateEdit(Form.Components[i]).PopupVisible) then
      begin
         Fmain.flag_comp_Enter := true;
         fMain.flag_comp       := true;
         exit;
      end;
    end;
end;

function OrdemGrid ( dbGrid : TDbGridEh ) : String;
var qSql: TQuery;
    cOrdem : String;
    aux : integer;
begin

  qSql := TQuery.Create( nil );
  qSql.DataBasename := DM.CRM.DatabaseName;

  qSQL.SQL.Clear;
  qSQL.SQL.Add( ' SELECT * FROM CRMCONFIGCOL ' );
  qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
  qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
  qSQL.SQL.Add( ' AND ORDINDICE > 0' );
  qSQL.SQL.Add( ' ORDER BY ORDINDICE' );
  qSQL.Open;

  cOrdem := '';
  while not qSQL.Eof do
  begin

     if cOrdem <> '' then cOrdem := cOrdem + ',';
     cOrdem := cOrdem + qSQL.FieldByName( 'COLUNA' ).AsString;

     qSQL.Next;

  end;


  for aux := 0 to TQuery(dbGrid.DataSource.DataSet).FieldCount - 1 do
  begin
     if cOrdem = TQuery(dbGrid.DataSource.DataSet).Fields[aux].FieldName then
        fMain.indice_campo := aux;
  end;

  if qSql.FieldByName('ORDINDICE').AsInteger = 1 then
     OrdemGrid := cOrdem + ' DESC '
  else
     OrdemGrid := cOrdem;

  qSQL.Close;
  qSQL.Free;
end;

function GetSQLObject(aReport: TppCustomReport; var aSQL: TdaSQL): Boolean;
var
  liIndex: Integer;
  lDataModule: TdaDataModule;
  lDataView: TdaDataView;
  
begin

  aSQL := nil;

  {get the datamodule}
  lDataModule := daGetDataModule(aReport.MainReport);

  if (lDataModule <> nil) then
    begin

      liIndex := 0;

      while (liIndex < lDatamodule.DataViewCount) and (aSQL = nil) do
        begin

          lDataView := lDataModule.DataViews[liIndex];

          if (lDataView <> nil) and (lDataView is TdaQueryDataView) and (aReport.Datapipeline <> nil) and (aReport.DataPipeline.Dataview = lDataview) then
            aSQL := TdaQueryDataView(lDataView).SQL;

          Inc(liIndex);

        end;

    end;

  Result := ( aSQL <> nil);

end;

function DataExtenso( dData : TDate ) : String;
var dia, mes, ano : Word;
    semana : integer;
begin
   DecodeDate( dData, ano, mes, dia);
   semana := DayOfWeek(dData);
   DataExtenso := diasemana[semana] + ', ' + FloatToStr(dia) + ' de ' + meses[mes] + ' de ' + FloatToStr(ano);
end;

function extensoNaoMonetario (valor: real): string;
var
 Centavos, Centena, Milhar, Texto : string;
begin
if (valor>999999.99) or (valor<0) then
 begin
  {
  msg:='O valor est· fora do intervalo permitido.';
  msg:=msg+'O n˙mero deve ser maior ou igual a zero e menor que 999.999,99.';
  msg:=msg+' Se n„o for corrigido o n˙mero n„o ser· escrito por extenso.';
  showmessage(msg);
  }
  Result:='';
  exit;
 end;
if valor=0 then
 begin
  Result:='';
  Exit;
 end;
Texto:=formatfloat('000000.00',valor);
Milhar:=MiniExtenso(Copy(Texto,1,3));
Centena:=MiniExtenso(Copy(Texto,4,3));
Centavos:=MiniExtenso('0'+Copy(Texto,8,2));
Result:=Milhar;
if Milhar<>'' then
  if copy(texto,4,3)='000' then
   Result:=Result+' Mil '
  else
   Result:=Result+' Mil, ';
if (((copy(texto,4,2)='00') and (Milhar<>'')
    and (copy(texto,6,1)<>'0')) and (centavos=''))
    and (Centena<>'') then Result:=Result+' e ';
if (Milhar+Centena <>'') then Result:=Result+Centena;
if (Milhar='') and (copy(texto,4,3)='001') then
  Result:=Result
 else
  if (copy(texto,4,3)<>'000') then Result:=Result;
if Centavos='' then
 begin
  Result:=Result+'.';
  Exit;
 end
else
 begin
  if Milhar+Centena='' then
    Result:=Centavos
   else
    Result:=Result+', e '+Centavos;
if (copy(texto,8,2)='01') and (Centavos<>'') then
  Result:=Result
 else
  Result:=Result;
end;
end;

procedure VerificaLocal (idprd : integer);
var qLocal, qSelect, qUpdate : TQuery;
begin

   qLocal  := TQuery.Create( nil );
   qSelect := TQuery.Create( nil );
   qUpdate := TQuery.Create( nil );

   qLocal.DatabaseName  := DM.CRM.DatabaseName;
   qSelect.DatabaseName := DM.CRM.DatabaseName;
   qUpdate.DatabaseName := DM.CRM.DatabaseName;

   qLocal.Close;
   qLocal.SQL.Add( ' SELECT CODLOC FROM TLOCALESTOQUE WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) );
   qLocal.Open;

   while not qLocal.Eof do
   begin

     qSelect.Close;
     qSelect.SQL.Clear;
     qSelect.SQL.Add( ' SELECT * FROM TPRDLOC WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) );
     qSelect.SQL.Add( ' AND IDPRD = ' + IntToStr(idprd) );
     qSelect.SQL.Add( ' AND CODLOC = ' + QuotedStr( qLocal.FieldByName('CODLOC').AsString) );
     qSelect.Open;

     if qSelect.IsEmpty then
     begin
        InsertMov('TPRDLOC', 'CODEMPRESA;IDPRD;CODLOC;SALDOFISICO',
                  VarArrayOf( [fMain.Empresa, idprd, qLocal.FieldByName('CODLOC').AsString, 0 ]) );
     end;

     qLocal.Next;
   end;
end;

procedure FaturaMovimento (idmov : integer; codtmv : string; qTmovCompl, qTmov, qTributoMovVisao, qTributoMov : TQuery );
var qUltReg, qUpdate, qInsertMov, qInsertItmMov, qInsert, qItens, qTMovRelac, qMovimentoDestino, qStatus, qSelectCompl, qSelCompl, qMovimento : TQuery;
    status, campos : string;
    idmovdestino : integer;
begin

    DecimalSeparator := '.';

    qUltReg           := TQuery.Create( nil );
    qUpdate           := TQuery.Create( nil );
    qInsertMov        := TQuery.Create( nil );
    qInsertItmMov     := TQuery.Create( nil );
    qInsert           := TQuery.Create( nil );
    qItens            := TQuery.Create( nil );
    qTMovRelac        := TQuery.Create( nil );
    qMovimentoDestino := TQuery.Create( nil );
    qStatus           := TQuery.Create( nil );
    qSelectCompl      := TQuery.Create( nil );
    qSelCompl         := TQuery.Create( nil );
    qMovimento        := TQuery.Create( nil );

    qUltReg.close;
    qUpdate.close;
    qInsertMov.close;
    qInsertItmMov.Close;
    qInsert.Close;
    qItens.Close;
    qTMovRelac.Close;
    qMovimentoDestino.close;
    qStatus.Close;
    qSelectCompl.Close;
    qSelCompl.Close;
    qMovimento.Close;

    qUltReg.DatabaseName           := dm.CRM.DatabaseName;
    qUpdate.DatabaseName           := dm.CRM.DatabaseName;
    qInsertMov.DatabaseName        := DM.CRM.DatabaseName;
    qInsertItmMov.DatabaseName     := DM.CRM.DatabaseName;
    qInsert.DatabaseName           := DM.CRM.DatabaseName;
    qItens.DatabaseName            := DM.CRM.DatabaseName;
    qTMovRelac.DatabaseName        := DM.CRM.DatabaseName;
    qMovimentoDestino.DatabaseName := DM.CRM.DatabaseName;
    qStatus.DatabaseName           := DM.CRM.DatabaseName;
    qSelectCompl.DatabaseName      := DM.CRM.DatabaseName;
    qSelCompl.DatabaseName         := DM.CRM.DatabaseName;
    qMovimento.DatabaseName        := DM.CRM.DatabaseName;

    qMovimento.SQL.Clear;
    qMovimento.SQL.Add( ' SELECT * FROM TMOV WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) + ' AND IDMOV = ' + IntToStr(idmov) );
    qMovimento.Open;

    qMovimentoDestino.SQL.Clear;
    qMovimentoDestino.SQL.Add( ' SELECT * FROM TTMV WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) + ' AND CODTMV = ' + QuotedStr (codtmv) );
    qMovimentoDestino.Open;

    qStatus.SQL.Clear;
    qStatus.SQL.Add( ' SELECT ISNULL(FATURAMENTO, 0) FAT FROM TTMV WHERE CODEMPRESA = ' + IntToStr (fMain.Empresa) );
    qStatus.SQL.Add( ' AND CODTMV = ' + QuotedStr ( qMovimentoDestino.FieldByName('MOVIMENTODESTINO').AsString ) );
    qStatus.Open;

    if qStatus.FieldByName('FAT').AsInteger = 0 then
       status := 'N'
    else
       status := 'A';

    qItens.SQL.Clear;
    qItens.SQL.Add( 'SELECT * FROM TITMMOV WHERE CODEMPRESA = ' + IntToStr ( fMain.Empresa ) + ' AND IDMOV = ' + IntToStr ( idmov ) );
    qItens.Open;

    qSelectCompl.SQL.Clear;
    qSelectCompl.SQL.Add( 'SELECT * FROM TMOVCOMPL WHERE CODEMPRESA = ' + IntToStr ( fMain.Empresa ) + ' AND IDMOV = ' + IntToStr ( idmov ) );
    qSelectCompl.Open;

    idmovdestino := valorAutomatico( 'IDMOV', '');

    fmain.idmovdest := idmovdestino;

    InsertMov( 'TMOV', 'CODEMPRESA;CODFILIAL;IDMOV;CODCFO;NUMEROMOV;CODTMV;STATUS;NOTAFISCAL;DATAEMISSAO;CODRPR;CODCPG;VALORFRETE;' +
               'PERCENTUALFRETE;PERCENTUALDESC;VALORDESC;DATAMOVIMENTO;CODLOC;OBSERVACAO;VALORBRUTO;VALORLIQUIDO',
               VarArrayOf( [fMain.Empresa, fMain.Filial, idmovdestino, qMovimento.FieldByName('CODCFO').AsString,
                            qMovimento.FieldByName('NUMEROMOV').AsString, qMovimentoDestino.FieldByName('MOVIMENTODESTINO').AsString,
                            status, qMovimento.FieldByName('NOTAFISCAL').AsString, FormatDateTime('MM/DD/YYYY', trunc(date)),
                            qMovimento.FieldByName('CODRPR').AsString, qMovimento.FieldByName('CODCPG').AsString,
                            qMovimento.FieldByName('VALORFRETE').AsFloat,
                            qMovimento.FieldByName('PERCENTUALFRETE').AsFloat, qMovimento.FieldByName('PERCENTUALDESC').AsFloat,
                            qMovimento.FieldByName('VALORDESC').AsFloat,
                            FormatDateTime('MM/DD/YYYY', trunc(date)), qMovimento.FieldByName('CODLOC').AsString,
                            qMovimento.FieldByName('OBSERVACAO').AsString, qMovimento.FieldByName('VALORBRUTO').AsString,
                            qMovimento.FieldByName('VALORLIQUIDO').AsString ] ));

    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( 'UPDATE TMOV SET STATUS = ''F'' WHERE CODEMPRESA = ' + IntToStr ( fMain.Empresa ) + 'AND IDMOV = ' + IntToStr ( idmov ) );
    qUpdate.ExecSQL;

    InsertMov( 'TMOVRELAC', 'CODEMPRESA;IDMOVORIGEM;IDMOVDESTINO;TIPO',
               VarArrayOf( [fMain.Empresa, idmov, idmovdestino, 'P'] ) );


    if  qSelectCompl.RecordCount > 0 then
    begin
      qTmovCompl.Close;
      qTmovCompl.Open;

      while not qTmovCompl.Eof do
      begin
         qSelCompl.SQL.Clear;
         qSelCompl.SQL.Add( ' SELECT ' + qTmovCompl.FieldByName('NOMECOLUNA').AsString + ' FROM TMOVCOMPL ');
         qSelCompl.SQL.Add( ' WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) );
         qSelCompl.SQL.Add( ' AND IDMOV = ' + IntToStr(qTmov.FieldByName('IDMOV').AsInteger) );
         //qSelCompl.SQL.SaveToFile( 'c:\teste.sql' );
         qSelCompl.Open;

         if campos <> '' then campos := campos + ' , ';

         if UpperCase (qTmovCompl.FieldByName('NAME').AsString) = 'DATETIME' then
          campos := campos + QuotedStr (FormatDateTime('MM/DD/YYYY', qSelCompl.FieldByName(qTmovCompl.FieldByName('NOMECOLUNA').AsString).AsDateTime) )
         else campos := campos + QuotedStr (qSelCompl.FieldByName(qTmovCompl.FieldByName('NOMECOLUNA').AsString).AsString);

         qTmovCompl.Next;
      end;

      qInsertMov.SQL.Clear;
      qInsertMov.SQL.Add( ' INSERT INTO TMOVCOMPL VALUES( ');
      qInsertMov.SQL.Add( IntToStr (fMain.Empresa) + ', ' );
      qInsertMov.SQL.Add( IntToStr (idmovdestino) + ', ' );
      qInsertMov.SQL.Add( campos + ')' );
//      qInsertMov.SQL.SaveToFile( 'C:\test1.sql' );
      qInsertMov.ExecSQL;
    end;

    qItens.First;
    while not qItens.Eof do
    begin

      InsertMov( 'TITMMOV', 'CODEMPRESA;IDMOV;NSEQITMMOV;IDPRD;QUANTIDADE;PRECOUNITARIO;PERCENTUALDESC;VALORDESC;DATAEMISSAO;CODUND',
                 VarArrayOf( [fMain.Empresa, idmovdestino, qItens.FieldByName ( 'NSEQITMMOV' ).AsInteger,
                 qItens.FieldByName ( 'IDPRD' ).AsInteger, qItens.FieldByName ( 'QUANTIDADE' ).AsFloat,
                 qItens.FieldByName ( 'PRECOUNITARIO' ).AsFloat, qItens.FieldByName ( 'PERCENTUALDESC' ).AsFloat,
                 qItens.FieldByName ( 'VALORDESC' ).AsFloat, FormatDateTime ('MM/DD/YYYY', TRUNC(Date)),
                 qItens.FieldByName ( 'CODUND' ).AsString] ));

      qItens.Next;
    end;

  qTributoMovVisao.Close;
  qTributoMovVisao.Params[0].Value := qMovimentoDestino.FieldByName('MOVIMENTODESTINO').AsString;
  qTributoMovVisao.Params[1].Value := fMain.Empresa;
  qTributoMovVisao.Open;

  if qTributoMovVisao.RecordCount > 0 then
  begin
      //fCadastroMovimento.Trubutos.TabVisible := true;
      DecimalSeparator := '.';
      qTributoMovVisao.First;
      while not qTributoMovVisao.Eof do
      begin
        InsertMov ('TTRBMOV', 'CODEMPRESA;IDMOV;CODTRB;ALIQUOTA',
                   VarArrayOf ( [fmain.Empresa, idmovdestino, qTributoMovVisao.FieldByName('CODTRB').AsString, qTributoMovVisao.FieldByName('PORCENTAGEM').AsFloat] ) );
        qTributoMovVisao.Next;
      end;
    end;

    qTributoMov.Close;
    qTributoMov.Open;

    fmain.TipoMov := qMovimentoDestino.FieldByName('MOVIMENTODESTINO').AsString;
end;

procedure AumentaEstoque (idmov : integer; codloc : string; qVisaoMovimento : TQuery);
var qUpdate, qSelect : TQuery;
begin

  DecimalSeparator := '.';

  qUpdate := TQuery.Create( nil );
  qUpdate.DatabaseName := DM.CRM.DatabaseName;

  qSelect := TQuery.Create( nil );
  qSelect.DatabaseName := DM.CRM.DatabaseName;
  qSelect.SQL.Clear;
  qSelect.SQL.Add( ' SELECT * FROM TITMMOV WHERE CODEMPRESA  = ' + IntToStr(fMain.Empresa) );
  qSelect.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
  qSelect.Open;

  while not qSelect.Eof do
  begin
     qUpdate.SQL.Clear;
     qUpdate.SQL.Add( ' UPDATE TPRDLOC SET SALDOFISICO = SALDOFISICO + ' + FloatToStr(qSelect.FieldByName('QUANTIDADE').AsFloat) );
     qUpdate.SQL.Add( ' WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa));
     qUpdate.SQL.Add( ' AND IDPRD = ' + IntToStr(qSelect.FieldByName('IDPRD').AsInteger) );
     qUpdate.SQL.Add( ' AND CODLOC = ' + QuotedStr(qVisaoMovimento.FieldByName('CODLOC').AsString) );
     //qUpdate.SQL.SaveToFile( 'c:\update.sql' );
     qUpdate.ExecSQL;

     qSelect.Next;
  end;

  DecimalSeparator := ',';
end;

procedure BaixaEstoque (idmov : integer; codloc : string; qVisaoMovimento: TQuery);
var qUpdate, qSelect : TQuery;
begin
  DecimalSeparator := '.';

  qUpdate := TQuery.Create( nil );
  qUpdate.DatabaseName := DM.CRM.DatabaseName;

  qSelect := TQuery.Create( nil );
  qSelect.DatabaseName := DM.CRM.DatabaseName;
  qSelect.SQL.Clear;
  qSelect.SQL.Add( ' SELECT * FROM TITMMOV WHERE CODEMPRESA  = ' + IntToStr(fMain.Empresa) );
  qSelect.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
  qSelect.Open;

  while not qSelect.Eof do
  begin
     qUpdate.SQL.Clear;
     qUpdate.SQL.Add( ' UPDATE TPRDLOC SET SALDOFISICO = SALDOFISICO - ' + FloatToStr(qSelect.FieldByName('QUANTIDADE').AsFloat) );
     qUpdate.SQL.Add( ' WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa));
     qUpdate.SQL.Add( ' AND IDPRD = ' + IntToStr(qSelect.FieldByName('IDPRD').AsInteger) );
     qUpdate.SQL.Add( ' AND CODLOC = ' + QuotedStr(qVisaoMovimento.FieldByName('CODLOC').AsString) );
     //qUpdate.SQL.SaveToFile( 'c:\update.sql' );
     qUpdate.ExecSQL;

     qSelect.Next;
  end;

  DecimalSeparator := ',';
end;

procedure MovimentaEstoque(idmov : integer);
var qSelMov, qSelTtmv, qselItens, qUpdate, qSelLoc : Tquery;
    flag : boolean;
    total, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10 : real;
begin
  qSelMov := TQuery.Create( nil );
  qSelMov.DatabaseName := dm.CRM.DatabaseName;

  qSelTtmv := TQuery.Create( nil );
  qSelTtmv.DatabaseName := dm.CRM.DatabaseName;

  qselItens := TQuery.Create( nil );
  qselItens.DatabaseName := dm.CRM.DatabaseName;

  qUpdate := TQuery.Create( nil );
  qUpdate.DatabaseName := dm.CRM.DatabaseName;

  qSelLoc := TQuery.Create( nil );
  qSelLoc.DatabaseName := dm.CRM.DatabaseName;

  flag := false;

  qSelMov.Close;
  qSelMov.SQL.Clear;
  qSelMov.SQL.Add( ' SELECT * FROM TMOV WHERE CODCOLIGADA = ' + IntToStr(fmain.Empresa) );
  qSelMov.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
  qSelMov.Open;

  qSelTtmv.Close;
  qSelTtmv.SQL.Clear;
  qSelTtmv.SQL.Add( ' SELECT TTMV.*, A.EFEITOSALDOA1, A.EFEITOSALDOA2, A.EFEITOSALDOA3, A.EFEITOSALDOA4, A.EFEITOSALDOA5, A.EFEITOSALDOA6, A.EFEITOSALDOA7, A.EFEITOSALDOA8, A.EFEITOSALDOA9, A.EFEITOSALDOA10, A.EFEITOSALDOB2 ');
  qSelTtmv.SQL.Add( ' FROM TTMV LEFT OUTER JOIN TITMTMV A ON (TTMV.CODCOLIGADA = A.CODCOLIGADA AND TTMV.CODTMV = A.CODTMV) WHERE TTMV.CODCOLIGADA = '  + IntToStr(fmain.Empresa) );
  qSelTtmv.SQL.Add( ' AND TTMV.CODTMV = ' + QuotedStr(qSelMov.FieldByName('CODTMV').AsString) );
  qSelTtmv.Open;

  qselItens.Close;
  qselItens.SQL.Clear;
  qselItens.SQL.Add( ' SELECT * ');
  qselItens.SQL.Add( ' FROM TITMMOV WHERE CODCOLIGADA = '  + IntToStr(fmain.Empresa) );
  qselItens.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
  qselItens.Open;


  while not qselItens.Eof do
  begin

    s1 := 0;
    s2 := 0;
    s3 := 0;
    s4 := 0;
    s5 := 0;
    s6 := 0;
    s7 := 0;
    s8 := 0;
    s9 := 0;
    s10 := 0;

    qSelLoc.SQL.Clear;
    qSelLoc.SQL.Add( ' SELECT * FROM TPRDLOC WHERE CODCOLIGADA = ' + IntToStr(fmain.Empresa) );
    qSelLoc.SQL.Add( ' AND IDPRD = ' + IntToStr(qselItens.FieldByName('IDPRD').AsInteger) );
    qSelLoc.SQL.Add( ' AND CODFILIAL = ' + IntToStr(qSelMov.FieldByName('CODFILIAL').AsInteger) );
    qSelLoc.SQL.Add( ' AND CODLOC = ' +  QuotedStr(qSelMov.FieldByName('CODLOC').AsString) );
    qSelLoc.Open;

    IF not qSelLoc.IsEmpty then
    begin

      qUpdate.Close;
      qUpdate.SQL.Clear;
      qUpdate.SQL.Add( ' UPDATE TPRDLOC SET ');

      //Saldo 1
      if qSelTtmv.FieldByName('EFEITOSALDOA1').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO1 = SALDOFISICO1 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO1 = SALDOFISICO1 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA1').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO1 = SALDOFISICO1 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO1 = SALDOFISICO1 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 2
      if qSelTtmv.FieldByName('EFEITOSALDOA2').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO2 = SALDOFISICO2 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO2 = SALDOFISICO2 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA2').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO2 = SALDOFISICO2 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO2 = SALDOFISICO2 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 3
      if qSelTtmv.FieldByName('EFEITOSALDOA3').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO3 = SALDOFISICO3 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO3 = SALDOFISICO3 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA3').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO3 = SALDOFISICO3 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO3 = SALDOFISICO3 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 4
      if qSelTtmv.FieldByName('EFEITOSALDOA4').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO4 = SALDOFISICO4 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO4 = SALDOFISICO4 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA4').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO4 = SALDOFISICO4 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO4 = SALDOFISICO4 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 5
      if qSelTtmv.FieldByName('EFEITOSALDOA5').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO5 = SALDOFISICO5 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO5 = SALDOFISICO5 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA5').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO5 = SALDOFISICO5 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO5 = SALDOFISICO5 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 6
      if qSelTtmv.FieldByName('EFEITOSALDOA6').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO6 = SALDOFISICO6 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO6 = SALDOFISICO6 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA6').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO6 = SALDOFISICO6 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO6 = SALDOFISICO6 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 7
      if qSelTtmv.FieldByName('EFEITOSALDOA7').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO7 = SALDOFISICO7 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO7 = SALDOFISICO7 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA7').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO7 = SALDOFISICO7 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO7 = SALDOFISICO7 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 8
      if qSelTtmv.FieldByName('EFEITOSALDOA8').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO8 = SALDOFISICO8 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO8 = SALDOFISICO8 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA8').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO8 = SALDOFISICO8 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO8 = SALDOFISICO8 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 9
      if qSelTtmv.FieldByName('EFEITOSALDOA9').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO9 = SALDOFISICO9 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO9 = SALDOFISICO9 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA9').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO9 = SALDOFISICO9 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO9 = SALDOFISICO9 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      //Saldo 10
      if qSelTtmv.FieldByName('EFEITOSALDOA10').AsString = 'D' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO10 = SALDOFISICO10 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO10 = SALDOFISICO10 - ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA10').AsString = 'A' then
      begin
         if not flag then
         begin
            qUpdate.SQL.Add( ' SALDOFISICO10 = SALDOFISICO10 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
            flag := true;
         end
         ELSE
            qUpdate.SQL.Add( ' , SALDOFISICO10 = SALDOFISICO10 + ' + StringReplace(StringReplace(FloatToStr(qselItens.FieldByName('QUANTIDADE').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

      end;

      qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr(fmain.Empresa));
      qUpdate.SQL.Add( ' AND IDPRD = ' + IntToStr(qselItens.FieldByName('IDPRD').AsInteger) );
      qUpdate.SQL.Add( ' AND CODFILIAL = ' + IntToStr(qSelMov.FieldByName('CODFILIAL').AsInteger) );
      qUpdate.SQL.Add( ' AND CODLOC = ' +  QuotedStr(qSelMov.FieldByName('CODLOC').AsString) );
//      qUpdate.SQL.SaveToFile('c:\teste.sql');
      qUpdate.ExecSQL;
    end
    else
    begin
      //Saldo 1
      if qSelTtmv.FieldByName('EFEITOSALDOA1').AsString = 'D' then
         s1 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA1').AsString = 'A' then
         s1 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 2
      if qSelTtmv.FieldByName('EFEITOSALDOA2').AsString = 'D' then
         s2 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA2').AsString = 'A' then
         s2 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 3
      if qSelTtmv.FieldByName('EFEITOSALDOA3').AsString = 'D' then
         s3 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA3').AsString = 'A' then
         s3 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 4
      if qSelTtmv.FieldByName('EFEITOSALDOA4').AsString = 'D' then
         s4 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA4').AsString = 'A' then
         s4 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 5
      if qSelTtmv.FieldByName('EFEITOSALDOA5').AsString = 'D' then
         s5 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA5').AsString = 'A' then
         s5 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 6
      if qSelTtmv.FieldByName('EFEITOSALDOA6').AsString = 'D' then
         s6 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA6').AsString = 'A' then
         s6 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 7
      if qSelTtmv.FieldByName('EFEITOSALDOA7').AsString = 'D' then
         s7 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA7').AsString = 'A' then
         s7 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 8
      if qSelTtmv.FieldByName('EFEITOSALDOA8').AsString = 'D' then
         s8 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA8').AsString = 'A' then
         s8 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 9
      if qSelTtmv.FieldByName('EFEITOSALDOA9').AsString = 'D' then
         s9 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA9').AsString = 'A' then
         s9 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      //Saldo 10
      if qSelTtmv.FieldByName('EFEITOSALDOA10').AsString = 'D' then
         s10 := qselItens.FieldByName('QUANTIDADE').AsFloat * (-1)
      else
      if qSelTtmv.FieldByName('EFEITOSALDOA10').AsString = 'A' then
         s10 := qselItens.FieldByName('QUANTIDADE').AsFloat;

      InsertMov('TPRDLOC', 'CODCOLIGADA;CODFILIAL;CODLOC;IDPRD;SALDOFISICO1;SALDOFISICO2;SALDOFISICO3;SALDOFISICO4;' +
                           'SALDOFISICO5;SALDOFISICO6;SALDOFISICO7;SALDOFISICO8;SALDOFISICO9;SALDOFISICO10',
                           VarArrayOf( [ fmain.Empresa, qSelMov.FieldByName('CODFILIAL').AsInteger,
                                         qSelMov.FieldByName('CODLOC').AsString, qselItens.FieldByName('IDPRD').AsInteger,
                                         StringReplace(StringReplace(FloatToStr(s1), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s2), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s3), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s4), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s5), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s6), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s7), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s8), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s9), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                         StringReplace(StringReplace(FloatToStr(s10), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase])
                                         ] ));

    end;

    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' SELECT SUM(SALDOFISICO2) TOTAL FROM TPRDLOC WHERE CODCOLIGADA = ' + IntToStr(fmain.Empresa));
    qUpdate.SQL.Add( ' AND IDPRD = ' + IntToStr(qselItens.FieldByName('IDPRD').AsInteger) );
    qUpdate.SQL.Add( ' AND CODLOC = ' +  QuotedStr(qSelMov.FieldByName('CODLOC').AsString) );
    qUpdate.Open;

    total := qUpdate.FieldByName('TOTAL').AsFloat;

    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' UPDATE TPRD SET SALDOGERALFISICO = ' + StringReplace(StringReplace(FloatToStr(Total), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
    qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr(fmain.Empresa));
    qUpdate.SQL.Add( ' AND IDPRD = ' + IntToStr(qselItens.FieldByName('IDPRD').AsInteger) );
    qUpdate.ExecSQL;

    qselItens.Next;

    flag := false;
  end;
end;


procedure GeraLancamento(idmovimento, filial, pagrec : integer; codpag, codcfo, numedoroc, codtdo, codcxa, codcusto : string; valorliq, valorbruto, valortributo : real; dataemissao : TDateTime);
var qSelcpg, qUpdate : TQuery;
    idlan, i : integer;
    dataaux : TDateTime;
begin

  qSelcpg := TQuery.Create( nil );
  qSelcpg.DatabaseName := DM.CRM.DatabaseName;
  qSelcpg.SQL.Clear;
  qSelcpg.SQL.Add( ' SELECT DIASPARCELA1, QUANTASVEZES, PERIODOEMDIAS FROM TCPG WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) );
  qSelcpg.SQL.Add( ' AND CODCPG = ' + QuotedStr(codpag) );
  qSelcpg.Open;

  idlan := valorAutomatico('IDLAN', 'F' );

  if qSelcpg.FieldByName('QUANTASVEZES').AsInteger = 1 then
  begin

     dataaux := AddDay(dataemissao, qSelcpg.FieldByName('DIASPARCELA1').AsVariant);

     InsertMov('FLAN', 'CODEMPRESA;CODFILIAL;IDLAN;PAGREC;STATUSLAN;CODCFO;NUMERODOCUMENTO;CODTDO;DATAEMISSAO;DATAVENCIMENTO;VALORLIQUIDO;VALORORIGINAL;VALORTRIBUTOS;IDMOV;CODCXA;CODCUSTO',
               VarArrayOf( [ fMain.Empresa, filial, idlan, pagrec, 0, codcfo, numedoroc, codtdo,
                             FormatDateTime('MM/DD/YYYY', dataaux), FormatDateTime('MM/DD/YYYY', dataaux), valorbruto, valorbruto, valortributo, idmovimento, codcxa, codcusto ] ));
  end
  else
  if qSelcpg.FieldByName('QUANTASVEZES').AsInteger > 1 then
  begin
     for i := 0 to qSelcpg.FieldByName('QUANTASVEZES').AsInteger - 2 do
     begin

       dataaux := AddDay(dataemissao, qSelcpg.FieldByName('DIASPARCELA1').AsVariant);

       InsertMov('FLAN', 'CODEMPRESA;CODFILIAL;IDLAN;PAGREC;STATUSLAN;CODCFO;NUMERODOCUMENTO;CODTDO;DATAEMISSAO;DATAVENCIMENTO;VALORLIQUIDO;VALORORIGINAL;VALORTRIBUTOS;IDMOV;CODCXA;CODCUSTO',
                 VarArrayOf( [ fMain.Empresa, filial, idlan, pagrec, 0, codcfo, numedoroc, codtdo,
                               FormatDateTime('MM/DD/YYYY', dataaux), FormatDateTime('MM/DD/YYYY', dataaux), valorbruto, valorbruto, valortributo, idmovimento, codcxa, codcusto ] ));
    end;
  end;
  qUpdate := TQuery.Create( nil );
  qUpdate.DatabaseName := DM.CRM.DatabaseName;
  qUpdate.SQL.Clear;
  qUpdate.SQL.Add( ' UPDATE TMOV SET FINANCEIROGERADO = 1 WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) );
  qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(idmovimento) );
  qUpdate.ExecSQL;

end;

Function DifDias(DataVenc:TDateTime; DataAtual:TDateTime): String;
Var Data: TDateTime;
dia, mes, ano: Word;
begin
  if DataAtual < DataVenc then
  begin
    Result := '[00024] - Erro: A data data atual n„o pode ser menor que a data inicial';
  end
  else
  begin
    Data := DataAtual - DataVenc;
    DecodeDate( Data, ano, mes, dia);
    Result := FloatToStr(Data);
 end;
end;

Function AddDay(Data : TDateTime; Dias : Extended) : TDateTime;
begin
   Result := Data + Dias;
end;

function EspacoDireito;
var i:integer;
begin
  if tam>length(S)
  then  for i:=1 to tam-length(S)
        do S:=S + ' '
  else delete(S,tam,length(S)-tam);
  result:= S
end;

procedure VerificaSQLRel(SQL : String);
begin
   while pos('SET ', SQL) > 0 do
   begin
      fMain.flag_verRel := true;
      exit;
   end;
end;

procedure VerificaLancamentos(Tipo : Integer);
var qDelete : TQuery;
begin

  qDelete := TQuery.Create( nil );
  qDelete.Close;
  qDelete.DatabaseName := DM.CRM.DatabaseName;

  if tipo = 0 then
  begin
   qDelete.SQL.Clear;
   qDelete.SQL.Add( ' DELETE FROM MCRECEBIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ' );
   qDelete.SQL.Add( ' IDLAN IN (SELECT IDLAN FROM FLAN WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND PAGREC = 1) ' );
   qDelete.ExecSQL;
  end
  else
  begin
   qDelete.SQL.Clear;
   qDelete.SQL.Add( ' DELETE FROM MCPAGAMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ' );
   qDelete.SQL.Add( ' IDLAN IN (SELECT IDLAN FROM FLAN WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND PAGREC = 2) ' );
   qDelete.ExecSQL;
  end;

  qDelete.Close;
  qDelete.Free;
end;

Function CMC7Ok(CMC7 : String) : boolean;
var I: Integer;
    vVal1, vVal2, vVal3, vVal4, vSoma, vPeso :Real;
    vCampo, vDv1, vDv2, vDv3 : string;
    vExt1 : extended;
    vRetorno : boolean;
begin

// contador: 1234 5678 9. 123 456789 . 1 2 3456789.12 3 4
// conteudo: <745 0030 2< 018 000379 5 > 7 0030079144 9 :
// --- ---- - --- ------ - - ---------- -
// | | | | | | | | |
// | | | | | | | | -> digito verificador 3
// | ; | | | | | | -------> conta corrente
// | | | | | | --------------> digito verificador 1
// | | | | | ------------------> TipificaÁ„o ( 5 padrao/normal, 8 ch tribut·rio, 9 administrativo )
// | | | | ----------------------> cheque
// | | | ----------------------------> compe ( camara de comp ensaÁ„o )
// | | --------------------------------> digito verificador 2
// | -----------------------------------> agÍncia
// ----------------------------------------> banco

// calculo do digito (2)

  vRetorno:=False;
  vcampo:=copy(CMC7,11,3)+copy(CMC7,14,6)+copy(CMC7,20,1);
  vSoma:=0;
  for I:=1 to Length(vcampo) do
  begin
    if (i div 2 = i/2) then
      vPeso:=2
    else
      vPeso:=1;

    if vcampo[I] in ['0'..'9'] then
    begin
      vVal1:=StrToFloat(vcampo[I])*vPeso;
      if (vVal1>9) then
          vVal2:=StrToFloat(copy(formatFloat('0',vVal1),1,1))+ StrToFloat(copy(formatFloat('0',vVal1),length(formatFloat('0',vVal1)),1))
      else
          vVal2:=vVal1;

      vSoma:=vSoma+vVal2;
    end;
  end;

  vVal3:=round((10-(vSoma/10))*100)/100;
  vExt1:=vVal3;
  vVal4:=Int(vExt1);

  if frac(vVal3)<>0 then
     vDv2:=copy(formatFloat('0.0',frac(vVal3)),3,1)
  else
     vDv2:=copy(formatFloat('0',vVal4),length(formatFloat('0',vVal4)),1);

  if vDv2=copy(CMC7,9,1) then
     vRetorno:= true;

  // calculo do digito (1)
  if vRetorno then
  begin
    vRetorno:=False;
    vcampo:=copy(CMC7,2,7);
    vSoma:=0;
    for I:=1 to Length(vcampo) do
    begin
      if (i div 2 = i/2) then
         vPeso:=1
      else
         vPeso:=2;

    if vcampo[I] in ['0'..'9'] then
    begin
      vVal1:=StrToFloat(vcampo[I])*vPeso;
      if (vVal1>9) then
        vVal2:=StrToFloat(copy(formatFloat('0',vVal1),1,1))+ StrToFloat(copy(formatFloat('0',vVal1),length(formatFloat('0',vVal1)),1))
     else
       vVal2:=vVal1;

     vSoma:=vSoma+vVal2;
    end;
  end;

  vVal3:=round((10-(vSoma/10))*100)/100;
  vExt1:=vVal3;
  vVal4:=Int(vExt1);

  if frac(vVal3)<>0 then
     vDv1:=copy(formatFloat('0.0',frac(vVal3)),3,1)
  else
     vDv1:=copy(formatFloat('0',vVal4),length(formatFloat('0',vVal4)),1);

  if vDv1=copy(CMC7,22,1) then
     vRetorno:= true;
  end;

  // calculo do digito (3)
  if vRetorno then
  begin
    vRetorno:=False;
    vcampo:=copy(CMC7,23,10);
    vSoma:=0;
    for I:=1 to Length(vcampo) do
    begin
    if (i div 2 = i/2) then
      vPeso:=2
    else
      vPeso:=1;

    if vcampo[I] in ['0'..'9'] then
    begin
      vVal1:=StrToFloat(vcampo[I])*vPeso;
      if (vVal1>9) then
        vVal2:=StrToFloat(copy(formatFloat('0',vVal1),1,1))+ StrToFloat(copy(formatFloat('0',vVal1),length(formatFloat('0',vVal1)),1))
      else
        vVal2:=vVal1;

    vSoma:=vSoma+vVal2;
    end;
  end;
  vVal3:=round((10-(vSoma/10))*100)/100;
  vExt1:=vVal3;
  vVal4:=Int(vExt1);

  if frac(vVal3)<>0 then
    vDv3:=copy(formatFloat('0.0',frac(vVal3)),3,1)
  else
    vDv3:=copy(formatFloat('0',vVal4),length(formatFloat('0',vVal4)),1);

  if vDv3=copy(CMC7,33,1) then
     vRetorno:= true;
  end;

  result := vRetorno;

end;

function FormatSecsToHMS(Secs: LongInt): string;
var Hrs, Min: Word;
begin

  Hrs := Secs div 3600;

  Secs := Secs mod 3600;

  Min := Secs div 60;

  Secs := Secs mod 60;

  Result := Format('%d:%d:%d', [Hrs, Min, Secs]);

end;

Function DecimalHoras( cValor : real): real;
begin
ShowMessage(FormatDateTime('HH:MM', FloatToDateTime((1000 + (cValor/1.666666)))));
result := (1000 + (cValor/1.666666));
end;

function IsTaskbarAutoHideOn : boolean;
var ABData : TAppBarData;
begin
  ABData.cbSize := sizeof(ABData);
  Result := (SHAppBarMessage(ABM_GETSTATE, ABData) and ABS_AUTOHIDE) > 0;
end;

procedure Ajustatela(Form : TForm);
var BarraIniciar, Janela: HWND; {Barra Iniciar}
    tmAltura, tmFixo: Integer;
    tmRect: TRect;
begin
  fmain.nomeForm := Form;
  //localiza o Handle da janela iniciar
  BarraIniciar := FindWindow('Shell_TrayWnd', nil);
  //Pega o "ret‚ngulo" que envolve a barra e sua altura
  GetWindowRect(BarraIniciar, tmRect);

  IF IsTaskbarAutoHideOn THEN
     tmAltura := 0
  ELSE
     tmAltura := tmRect.Bottom - tmRect.Top;

  tmFixo := fMain.AdvToolBarPager1.Height + fMain.stb.Height + fMain.AdvToolBarPager1.Caption.Height - 16;

  Form.Top := 0;
  Form.Left := 0;

  Form.Height := Screen.Height - (tmAltura + tmFixo);
  Form.Width  := Screen.Width - 4;

{
  If (Screen.Width = 1280) and (Screen.Height = 800) then
  begin
    Form.Height := 672;
    Form.Width  := 1276;
  end
  else
  If (Screen.Width = 1600) and (Screen.Height = 900) then
  begin
    //Form.Height := 776;
    //Form.Width  := 1596;

    Form.Height := Screen.Height - (tmAltura + tmFixo);
    Form.Width  := Screen.Width - 4;

  end
  else
  If (Screen.Width = 1280) and (Screen.Height = 768) then
  begin
    Form.Height := 640;
    Form.Width  := 1276;
  end
  else
  If (Screen.Width = 1280) and (Screen.Height = 720) then
  begin
    Form.Height := 595;
    Form.Width  := 1276;
  end
  else If (Screen.Width = 1024) and (Screen.Height = 768) then
  begin
    Form.Height := 640;
    Form.Width  := 1020;
  end
  else If (Screen.Width = 1440) and (Screen.Height = 900) then
  begin
    Form.Height := 772;
    Form.Width  := 1436;
  end
  Else If (Screen.Width = 1152) and (Screen.Height = 864) then
  begin
    Form.Height := 736;
    Form.Width  := 1148;
  end
  else
  begin
    Form.Height := 472;
    Form.Width  := 796;
  end;
}
end;



Function DifHora(Inicio,Fim : String):String;
{Retorna a diferenÁa entre duas horas}
var
  FIni,FFim : TDateTime;
begin
  Fini := StrTotime(Inicio);
  FFim := StrToTime(Fim);
  If (Inicio > Fim) then
    begin
    Result := TimeToStr((StrTotime('23:59:59')-Fini)+FFim)
    end
  else
  begin
    Result := TimeToStr(FFim-Fini);
  end;
end;

procedure ColocaFooterValores(Grid : TDbGridEh; sCampos : String );
var qInsere : TQuery;
    aux : string;
    i, j, maxTam : Integer;
begin
  Grid.FooterRowCount := 1;
  Grid.FooterColor := clBtnFace;

  For i := 0 to Grid.Columns.Count - 1 do
  begin

     Grid.Columns[i].Footer.Font.Style := [fsBold];
     Grid.Columns[i].Footer.Font.Color := clBlack;
     Grid.Columns[i].Footer.Font.Name := 'Arial';
     Grid.Columns[i].Footer.Color := clBtnFace;

     if Pos(Grid.Columns[i].FieldName, sCampos) > 0 then
        Grid.Columns[i].Footer.ValueType := fvtSum
     else
        Grid.Columns[i].Footer.ValueType := fvtNon;
  end;
end;

procedure InsertMovIB(Tabela : string; sCampos : String; sValores : Variant );
var qInsere : TQuery;
    aux : string;
    i, j, maxTam : Integer;
    FDesc : Array[0..1000] of TFieldDesc;
begin

    DecimalSeparator  := '.';
    ThousandSeparator := ',';

    //FDesc := Nil;
    if sCampos <> '' then maxTam := 1 else maxTam := 0;
    for i := 1 to Length(sCampos) do if sCampos[i] = ';' then inc(maxTam);

    for i := 0  to maxTam - 1 do begin
      if pos(';',sCampos) > 0 then
        j := pos(';',sCampos) - 1
      else
        j := Length(sCampos);

      FDesc[i].FName := Copy(sCampos,1,j);
      Delete(sCampos,1,j+1);
      if VarIsArray(sValores) then FDesc[i].FValue := QuotedStr(sValores[i]);
    end;

    qInsere := TQuery.Create( nil );
    qInsere.DatabaseName := dmEmbracal.dbIB.DatabaseName;

    qInsere.SQL.Text := 'INSERT INTO ' + Tabela +' ( ';

    for i:=0 to maxTam - 1 do
    begin
      if i = 0 then
         qInsere.SQL.Text := qInsere.SQL.Text + FDesc[i].FName
      else
         qInsere.SQL.Text := qInsere.SQL.Text + ', ' + FDesc[i].FName;
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ') VALUES ( ';

    for i:=0 to maxTam - 1 do
    begin
     if i = 0 then
     begin
        aux := iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue));
        if (pos('TO_CHAR', aux) > 0 ) or (pos('TO_DATE', aux)> 0) or (pos('CAST', aux) > 0) then
           qInsere.SQL.Text := qInsere.SQL.Text + StringReplace ( copy (aux, 2, length(aux) -2), '''''', '''', [rfReplaceAll, rfIgnoreCase] )
        else
           qInsere.SQL.Text := qInsere.SQL.Text + aux;
            //qInsere.SQL.Text := qInsere.SQL.Text + iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue))
     end
     else
     begin
        aux := iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue));
        if (pos('TO_CHAR', aux) > 0 ) or (pos('TO_DATE', aux)> 0) or (pos('CAST', aux) > 0) then
           qInsere.SQL.Text := qInsere.SQL.Text + ', ' + StringReplace ( copy (aux, 2, length(aux) -2), '''''', '''', [rfReplaceAll, rfIgnoreCase] )
        else
           qInsere.SQL.Text := qInsere.SQL.Text + ', ' + aux;
     //      qInsere.SQL.Text := qInsere.SQL.Text + ', ' + iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue))
      end;
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ')';
    qInsere.SQL.SaveToFile( ExtractFilePath(Application.ExeName) + fMain.usuario + 'CRM.sql');
    qInsere.ExecSQL;

    DecimalSeparator  := ',';
    ThousandSeparator := '.';

{    //FDesc := Nil;
    if sCampos <> '' then maxTam := 1 else maxTam := 0;
    for i := 1 to Length(sCampos) do if sCampos[i] = ';' then inc(maxTam);

    for i := 0  to maxTam - 1 do begin
      if pos(';',sCampos) > 0 then
        j := pos(';',sCampos) - 1
      else
        j := Length(sCampos);

      FDesc[i].FName := Copy(sCampos,1,j);
      Delete(sCampos,1,j+1);
      if VarIsArray(sValores) then FDesc[i].FValue := QuotedStr(sValores[i]);
    end;

    qInsere := TQuery.Create( nil );
    qInsere.DatabaseName := DM.CRM.DatabaseName;
    qInsere.SQL.Text := 'INSERT INTO ' + Tabela +' ( ';

    for i:=0 to maxTam - 1 do
    begin
      if i = 0 then
         qInsere.SQL.Text := qInsere.SQL.Text + FDesc[i].FName
      else
         qInsere.SQL.Text := qInsere.SQL.Text + ', ' + FDesc[i].FName;
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ') VALUES ( ';

    for i:=0 to maxTam - 1 do
    begin
     if i = 0 then
        qInsere.SQL.Text := qInsere.SQL.Text + FDesc[i].FValue
     else
        qInsere.SQL.Text := qInsere.SQL.Text + ', ' + FDesc[i].FValue
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ')';

    qInsere.ExecSQL;
}
end;

function ValorInter( codautoinc: String ): integer;
var qUltimo: Tquery;
begin
    qUltimo := TQuery.Create(nil);
    qUltimo.DatabaseName := dmEmbracal.dbIB.DatabaseName;

    qUltimo.SQL.Clear;
    qUltimo.SQL.Add( ' SELECT CHAVE FROM PROXIMACHAVE( ' + QuotedStr( codautoinc ) + ' )'  );
    qUltimo.Open;

    Result := qUltimo.FIELDBYNAME( 'CHAVE' ).AsInteger;

    qUltimo.Free;

end;


procedure verificaCliente( cpf: string );
var qverifica, qConsulta, qUltimo, qryConsultaIb: Tquery;
    idcliente, idcleintend, CIDADE: integer;
begin
  qverifica := TQuery.Create(nil);
  qverifica.DatabaseName := dmEmbracal.dbIB.DatabaseName;

  qryConsultaIb := TQuery.Create(nil);
  qryConsultaIb.DatabaseName := dmEmbracal.dbIB.DatabaseName;

  qverifica.SQL.Clear;
  qverifica.SQL.Add( ' SELECT * FROM CLIENTE WHERE CLICNPJCPF = ' + QuotedStr( cpf ) );
  qverifica.Open;

  if qverifica.IsEmpty then
  begin
    qConsulta := TQuery.Create(nil);
    qConsulta.DatabaseName := DM.CRM.DatabaseName;

    qConsulta.SQL.Clear;
    qConsulta.SQL.Add( ' SELECT * FROM FCFO WHERE CGCCFO = ' + QuotedStr( cpf ) );
    qConsulta.Open;

    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( ' SELECT * FROM CIDADE WHERE UPPER( CIDNOME ) = UPPER( ' + QuotedStr( qConsulta.FieldByName( 'CIDADE' ).AsString ) + ' ) ' );
    qryConsultaIb.Open;


    idcliente := ValorInter( 'CLICOD' );

    InsertMovIB( 'CLIENTE', 'CLICOD;CLICEP;CLICIDADE;CLICOBENDERECO;'+   //4
                            'CLICOBBAIRRO;CLICOBCEP;CLICOBCIDADE;CLICNPJCPF;'+    //4
                            'CLIIEPR;CLITELEFONE;CLIFAX;CLIPGTOTIPO;'+   //4
                            'CLIBLOQVENDA;CLIBLOQTOTAL;CLIPGTONPARC;CLICOBBANCO;CLICLC;CLICOBTIPO;CLILIMCRED;CLICOBINST;CLICOBPRAZOINST;CLISALDO;CLICODCONT;'+ //11
                            'CLICODCONTFOR;CLIREP;CLISEGC;CLICLICONT;CLIULTCONSFUNRESP;CLIULTCONSVALID;CLICLCA;CLICOMISSAOPERC;CLIPGTOFOBCIF;CLIPORTOORIG;CLIPORTODEST;'+   //11
                            'CLIENDERECONUM;CLIFUNRESP;CLICENTCHAVE;CLICENTSTATUS;'+   //4
                            'CLINOME;CLINOMEFANT;CLIENDERECO;'+   //3
                            'CLIBAIRRO;CLIFECFATURAMENTO;'+  //2
                            'CLICOMISSAOFLAG;CLIQUANTMEDIA;CLIFRCOBTIPO;CLIFRCOBBANCO;CLIFRPGTONPARC;CLIFRPGTOPRAZOST;CLIFRPGTOTIPO;CLIOUTCOBTIPO;CLIOUTCOBBANCO;'+  //9
                            'CLIOUTPGTONPARC;CLIOUTPGTOTIPO;CLICOBIMPPROP;CLIEMAILNFE;'+  //4
                            'CLITITULO;CLIIUS;CLIEMAILNFETIPO;CLIEMAIL',
                            VarArrayOf( [ idcliente, StringReplace(qConsulta.FieldByName( 'CEP' ).AsString, '-', '', [rfReplaceAll]), qryConsultaIb.FieldByName( 'CIDCOD' ).AsInteger, qConsulta.FieldByName( 'RUA' ).AsString,    //4
                                          qConsulta.FieldByName('BAIRRO').AsString, StringReplace(qConsulta.FieldByName( 'CEP' ).AsString, '-', '', [rfReplaceAll]), qryConsultaIb.FieldByName( 'CIDCOD' ).AsInteger, cpf,  //4
                                          qConsulta.FieldByName( 'INSCRESTADUAL' ).AsString, qConsulta.FieldByName( 'TELEFONE' ).AsString, qConsulta.FieldByName( 'FAXPGTO' ).AsString, 0, //4
                                          'N', 'N', 0, 0, 0, 2, 0, 0, 0, 0, 0, //11
                                          0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0,//11
                                          0, 0, 0, 2,   //4
                                          qConsulta.FieldByName('NOME').AsString, qConsulta.FieldByName('NOMEFANTASIA').AsString, qConsulta.FieldByName('RUA').AsString,//3
                                          qConsulta.FieldByName('BAIRRO').AsString, 0, //2
                                          'N', 0, 0, 0, 0, 0, 0, 0, 0,  //9
                                          0, 0, 0, qConsulta.FieldByName('EMAIL').AsString,   //4
                                          qConsulta.FieldByName('NOME').AsString, 0, 0, qConsulta.FieldByName('EMAIL').AsString    //4
                            ] )
                             );

    idcleintend := ValorInter( 'ECLICOD' );

    InsertMovIB( 'ENDERECOCLIENTE','ECLICOD;ECLICLI;ECLIENDERECO;ECLIENDERECONUM;ECLIBAIRRO;ECLICEP;ECLICIDADE;ECLITELEFONE;'+
                                   'ECLISEQ;ECLICENTCHAVE;ECLICENTSTATUS',
                            VarArrayOf( [ idcleintend, idcliente, qConsulta.FieldByName( 'RUA' ).AsString, 0,
                                          qConsulta.FieldByName('BAIRRO').AsString, StringReplace(qConsulta.FieldByName( 'CEP' ).AsString, '-', '', [rfReplaceAll]), qryConsultaIb.FieldByName( 'CIDCOD' ).AsInteger,
                                          qConsulta.FieldByName( 'TELEFONE' ).AsString,
                                          1, 0, 2
                            ] )
                             );

  end;

end;

procedure geraTRbNucleus( idmov: integer );
var qConsultaTTMV, qConsultaMOV, qConsultaITMMOV, qConsultaPrd, qConsultaTrb: TQuery;
    FATORREDUCAO : DOUBLE;
    tributo, MODALIDADE: string;
begin
  FATORREDUCAO := 0;

  tributo := '';

  qConsultaMOV := TQuery.Create(nil);
  qConsultaMOV.DatabaseName := DM.CRM.DatabaseName;

  qConsultaTrb:= TQuery.Create(nil);
  qConsultaTrb.DatabaseName := DM.CRM.DatabaseName;

  qConsultaITMMOV := TQuery.Create(nil);
  qConsultaITMMOV.DatabaseName := DM.CRM.DatabaseName;

  qConsultaPrd := TQuery.Create(nil);
  qConsultaPrd.DatabaseName := DM.CRM.DatabaseName;

  qConsultaTTMV := TQuery.Create(nil);
  qConsultaTTMV.DatabaseName := DM.CRM.DatabaseName;

  qConsultaMOV.Close;
  qConsultaMOV.SQL.Clear;
  qConsultaMOV.SQL.Add( ' SELECT * FROM TMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsultaMOV.SQL.Add( ' AND IDMOV =  ' + IntToStr( idmov ) );
  qConsultaMOV.Open;

  qConsultaITMMOV.Close;
  qConsultaITMMOV.SQL.Clear;
  qConsultaITMMOV.SQL.Add( ' SELECT * FROM TITMMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsultaITMMOV.SQL.Add( ' AND IDMOV =  ' + IntToStr( idmov ) );
  qConsultaITMMOV.Open;


  while not qConsultaITMMOV.Eof do
  begin

    qConsultaTTMV.Close;
    qConsultaTTMV.SQL.Clear;
    qConsultaTTMV.SQL.Add( ' SELECT * FROM TTRBTMV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qConsultaTTMV.SQL.Add( ' AND CODTMV = ' + QuotedStr( DM.qParTotal.FieldByName( 'CODTMVMAE' ).AsString ) );
    qConsultaTTMV.Open;

    while not qConsultaTTMV.Eof do
    begin
      if tributo <> '' then tributo := tributo + ',';

      tributo := tributo + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString );

      if qConsultaTTMV.FieldByName( 'ACHARALIQUOTA' ).AsString = 'P' then
      begin

        qConsultaPrd.Close;

        qConsultaPrd.SQL.Clear;
        qConsultaPrd.SQL.Add( ' SELECT * FROM TTRBPRD WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        qConsultaPrd.SQL.Add( ' AND IDPRD = ' + IntToStr( qConsultaITMMOV.FieldByName( 'IDPRD' ).AsInteger ) );
        qConsultaPrd.SQL.add( ' AND CODTRB = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString ) );
        qConsultaPrd.Open;

        if not qConsultaPrd.IsEmpty then
        begin
          qConsultaTrb.Close;
          qConsultaTrb.SQL.Clear;
          qConsultaTrb.SQL.Add( ' SELECT * FROM TTRBMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
          qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
          qConsultaTrb.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaPrd.FieldByName( 'CODTRB' ).AsString ) );
          qConsultaTrb.Open;

          IF qConsultaTrb.IsEmpty THEN
          BEGIN

            InsertMov( 'TTRBMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;CODTRB;BASEDECALCULO;ALIQUOTA;VALOR;BASEDECALCULOCALCULADA;EDITADO;VLRISENTO;CODRETENCAO;TIPORECOLHIMENTO;' +
                                     'CODTRBBASE;SITTRIBUTARIA;RECMODIFIEDBY;RECMODIFIEDON',
                                   VarArrayOf( [ fMain.Empresa, idmov, qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger, qConsultaTTMV.FieldByName( 'CODTRB' ).AsString,
                                                 Decimal( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) ,
                                                 Decimal( qConsultaPrd.FieldByName( 'ALIQUOTA' ).AsFloat ),
                                                 Decimal( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat  ) * ( qConsultaPrd.FieldByName( 'ALIQUOTA' ).AsFloat /100 ) ),
                                                 Decimal( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) ,
                                                 0, 0, qConsultaTTMV.FieldByName( 'CODRETENCAO' ).AsString, qConsultaTTMV.FieldByName( 'TIPORECOLHIMENTO' ).AsString,
                                                 qConsultaTTMV.FieldByName( 'CODTRBBASE' ).AsString, qConsultaTTMV.FieldByName( 'SITTRIBUTARIA' ).AsString,
                                                 fMain.Usuario, FormatDateTime( 'MM/DD/YYYY', TRUNC( NOW ) )

                                   ] )
            );
          END
          ELSE
          BEGIN
            qConsultaTrb.Close;
            qConsultaTrb.SQL.Clear;
            qConsultaTrb.SQL.Add( ' UPDATE TTRBMOV SET BASEDECALCULO = ' + Decimal( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , ALIQUOTA = ' +  Decimal( qConsultaPrd.FieldByName( 'ALIQUOTA' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , VALOR = ' + Decimal( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat  ) * ( qConsultaPrd.FieldByName( 'ALIQUOTA' ).AsFloat /100 ) ) );
            qConsultaTrb.SQL.Add( ' , BASEDECALCULOCALCULADA = ' + Decimal( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , EDITADO = 0 ,  CODRETENCAO = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODRETENCAO' ).AsString ) );
            qConsultaTrb.SQL.Add( ' , TIPORECOLHIMENTO = ' + QuotedStr( qConsultaTTMV.FieldByName( 'TIPORECOLHIMENTO' ).AsString ) );
//            qConsultaTrb.SQL.Add( ' , CODTRBBASE = ' +  QuotedStr(qConsultaTTMV.FieldByName( 'CODTRBBASE' ).AsString) );
            qConsultaTrb.SQL.Add( ' , SITTRIBUTARIA = ' +  QuotedStr( qConsultaTTMV.FieldByName( 'SITTRIBUTARIA' ).AsString ) );
            qConsultaTrb.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
            qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
            qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
            qConsultaTrb.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaPrd.FieldByName( 'CODTRB' ).AsString ) );
            qConsultaTrb.ExecSQL;
          END;

        end;
      end;

      if qConsultaTTMV.FieldByName( 'ACHARALIQUOTA' ).AsString = 'N' then
      begin
        IF qConsultaTTMV.FieldByName( 'CODTRB' ).AsString = 'ICMS' THEN
           MODALIDADE := '3'
        ELSE
           MODALIDADE := '';

        qConsultaPrd.Close;
        qConsultaPrd.SQL.Clear;
        qConsultaPrd.SQL.Add( ' SELECT * FROM DNATUREZA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        qConsultaPrd.SQL.Add( ' AND IDNAT = ' + IntToStr( qConsultaITMMOV.FieldByName( 'IDNAT' ).AsInteger ) );
        qConsultaPrd.Open;

        if ( qConsultaPrd.FieldByName( 'FATORICMS' ).AsFloat > 0 ) then
            FATORREDUCAO := 1- ( qConsultaPrd.FieldByName( 'FATORICMS' ).AsFloat /100 )
        else
            FATORREDUCAO := 1;

        if not qConsultaPrd.IsEmpty then
        begin
          qConsultaTrb.Close;
          qConsultaTrb.SQL.Clear;
          qConsultaTrb.SQL.Add( ' SELECT * FROM TTRBMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
          qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
          qConsultaTrb.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString ) );
          qConsultaTrb.Open;

          IF qConsultaTrb.IsEmpty THEN
          BEGIN
            InsertMov( 'TTRBMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;CODTRB;BASEDECALCULO;ALIQUOTA;VALOR;BASEDECALCULOCALCULADA;EDITADO;VLRISENTO;CODRETENCAO;TIPORECOLHIMENTO;' +
                                     'CODTRBBASE;SITTRIBUTARIA;RECMODIFIEDBY;RECMODIFIEDON;MODALIDADEBC',
                                   VarArrayOf( [ fMain.Empresa, idmov, qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger, qConsultaTTMV.FieldByName( 'CODTRB' ).AsString,
                                                 Decimal( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) * ( FATORREDUCAO ) ),
                                                 Decimal( qConsultaPrd.FieldByName( 'ALIQICMS' ).AsFloat ),
                                                 Decimal( ( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) * ( FATORREDUCAO ) ) * ( qConsultaPrd.FieldByName( 'ALIQICMS' ).AsFloat /100 ) ),
                                                 Decimal( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat  ) * ( FATORREDUCAO ) ),
                                                 0, 0, qConsultaTTMV.FieldByName( 'CODRETENCAO' ).AsString, qConsultaTTMV.FieldByName( 'TIPORECOLHIMENTO' ).AsString,
                                                 qConsultaTTMV.FieldByName( 'CODTRBBASE' ).AsString, qConsultaTTMV.FieldByName( 'SITTRIBUTARIA' ).AsString,
                                                 fMain.Usuario, FormatDateTime( 'MM/DD/YYYY', TRUNC( NOW ) ), MODALIDADE

                                   ] )
             );
          END
          ELSE
          BEGIN
            qConsultaTrb.Close;
            qConsultaTrb.SQL.Clear;
            qConsultaTrb.SQL.Add( ' UPDATE TTRBMOV SET BASEDECALCULO = ' + Decimal( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) * ( FATORREDUCAO ) ) );
            qConsultaTrb.SQL.Add( ' , ALIQUOTA = ' +  Decimal( qConsultaPrd.FieldByName( 'ALIQICMS' ).AsFloat ) );
            qConsultaTrb.SQL.Add( ' , VALOR = ' + Decimal( ( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) * ( FATORREDUCAO ) ) * ( qConsultaPrd.FieldByName( 'ALIQICMS' ).AsFloat /100 ) ) );
            qConsultaTrb.SQL.Add( ' , BASEDECALCULOCALCULADA = ' + Decimal( ( qConsultaITMMOV.FieldByName( 'PRECOUNITARIO' ).AsFloat * qConsultaITMMOV.FieldByName( 'QUANTIDADE' ).AsFloat ) * ( FATORREDUCAO ) ) );
            qConsultaTrb.SQL.Add( ' , EDITADO = 0 ,  CODRETENCAO = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODRETENCAO' ).AsString ) );
            qConsultaTrb.SQL.Add( ' , TIPORECOLHIMENTO = ' + QuotedStr( qConsultaTTMV.FieldByName( 'TIPORECOLHIMENTO' ).AsString ) );
//            qConsultaTrb.SQL.Add( ' , CODTRBBASE = ' +  QuotedStr(qConsultaTTMV.FieldByName( 'CODTRBBASE' ).AsString) );
            qConsultaTrb.SQL.Add( ' , SITTRIBUTARIA = ' +  QuotedStr( qConsultaTTMV.FieldByName( 'SITTRIBUTARIA' ).AsString ) );
            qConsultaTrb.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
            qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
            qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
            qConsultaTrb.SQL.Add( ' AND CODTRB = ' + QuotedStr( qConsultaTTMV.FieldByName( 'CODTRB' ).AsString ) );
            qConsultaTrb.ExecSQL;
          END;

        end;
      end;

      qConsultaTTMV.Next;

    end;

    qConsultaTrb.Close;
    qConsultaTrb.SQL.Clear;
    qConsultaTrb.SQL.Add( ' DELETE TTRBMOV ' );
    qConsultaTrb.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qConsultaTrb.SQL.Add( ' AND IDMOV =  '+ IntToStr( idmov ) );
    qConsultaTrb.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qConsultaITMMOV.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
    qConsultaTrb.SQL.Add( ' AND CODTRB NOT IN ( ' + tributo + ' ) ' );
    qConsultaTrb.ExecSQL;


    qConsultaITMMOV.Next;

  end;

  qConsultaMOV.Close;
  qConsultaMOV.Free;

  qConsultaTrb.Close;
  qConsultaTrb.Free;

  qConsultaITMMOV.Close;
  qConsultaITMMOV.Free;

  qConsultaPrd.Close;
  qConsultaPrd.Free;

  qConsultaTTMV.Close;
  qConsultaTTMV.Free;
end;

procedure verificaPedido( idmov: integer );
var qryConsultaIb, qryConsulta, qryUpdate, qryItmPedido: TQuery;
    ID, ENDERECO, idCliente, nPedido, idRepresentante, seqPedCliente, idPrd, IDPEDIDO: integer;
    valorfrete : Real;
begin

  qryConsulta := TQuery.Create(nil);
  qryConsulta.DatabaseName :=  DM.CRM.DatabaseName;

  qryUpdate := TQuery.Create(nil);
  qryUpdate.DatabaseName := DM.CRM.DatabaseName;

  qryConsultaIb := TQuery.Create(nil);
  qryConsultaIb.DatabaseName := dmEmbracal.dbIB.DatabaseName;

  qryItmPedido := TQuery.Create(nil);
  qryItmPedido.DatabaseName := DM.CRM.DatabaseName;

  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add( 'SELECT * FROM CRMRELMOVIMENTODELPHI WHERE CODCOLIGADA = ' +IntToStr( fMain.Empresa )  );
  qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( fMain.Empresa ) );
  qryConsulta.SQL.Add( ' AND NOTAFISCAL IS NULL ' );  
  qryConsulta.Open;

  IF NOT qryConsulta.IsEmpty THEN
  BEGIN

    qryConsulta.Close;
    qryConsulta.Free;

    qryUpdate.Close;
    qryUpdate.Free;

    qryConsultaIb.Close;
    qryConsultaIb.Free;

    qryItmPedido.Close;
    qryItmPedido.Free;

    Exit;

  END;

  qryConsultaIb.SQL.Clear;
  qryConsultaIb.SQL.Add( ' SELECT MAX( PEDNUM ) ULTIMO FROM PEDIDO WHERE PEDNUM LIKE ''%14'' '  );
  qryConsultaIb.Open;

  nPedido := StrToInt( Copy( qryConsultaIb.FieldByName( 'ULTIMO' ).AsString, 1, Length( qryConsultaIb.FieldByName( 'ULTIMO' ).AsString ) - 2 ) ) + 1;

  valorfrete := 0;

  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add( ' SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
  qryConsulta.Open;

  valorfrete := qryConsulta.FieldByName('VALORFRETE2').AsFloat;

  qryConsultaIb.Close;
  qryConsultaIb.SQL.Clear;
  qryConsultaIb.SQL.Add( ' SELECT * FROM PEDIDO WHERE PEDNUMFORM = ' +  qryConsulta.FieldByName( 'NUMPROCESSO' ).AsString  );
  qryConsultaIb.Open;

  IF NOT qryConsultaIb.IsEmpty THEN
     EXIT;

  qryItmPedido.Close;
  qryItmPedido.SQL.Clear;
  qryItmPedido.SQL.Add( ' SELECT B.CODIGOPRD, A.* FROM CRMITMMOVIMENTO A, TPRD B WHERE A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryItmPedido.SQL.Add( ' AND A.IDMOV = ' + IntToStr( qryConsulta.FieldByName( 'IDMOV' ).AsInteger ) );
  qryItmPedido.SQL.Add( ' AND A.IDPRD = B.IDPRD AND A.CODCOLIGADA = B.CODCOLIGADA ' );
  qryItmPedido.SQL.Add( ' AND A.SERIE = ''6'' ' );
  qryItmPedido.Open;

  IF qryItmPedido.IsEmpty THEN
     Exit;

  qryUpdate.SQL.Clear;

  qryUpdate.SQL.Add( ' SELECT CGCCFO FROM FCFO WHERE ( CODCOLIGADA = 0 OR CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryUpdate.SQL.Add( ' ) AND CODCFO = ' + QuotedStr( qryConsulta.FieldByName( 'CODCFO' ).AsString ) );
  qryUpdate.Open;

  verificaCliente( qryUpdate.FieldByName( 'CGCCFO' ).AsString );

  qryConsultaIb.Close;
  qryConsultaIb.SQL.Clear;
  qryConsultaIb.SQL.Add( ' SELECT CLICOD FROM CLIENTE WHERE CLICNPJCPF = ' + QuotedStr( qryUpdate.FieldByName( 'CGCCFO' ).AsString ) );
  qryConsultaIb.Open;

  idCliente := qryConsultaIb.FieldByName( 'CLICOD' ).AsInteger;

  qryConsultaIb.Close;
  qryConsultaIb.SQL.Clear;
  qryConsultaIb.SQL.Add( ' SELECT MAX( PEDCLISEC ) + 1 ULTIMO FROM PEDIDO WHERE PEDCLI = ' + IntToStr( idCliente ) );
  qryConsultaIb.Open;

  seqPedCliente := qryConsultaIb.FieldByName( 'ULTIMO' ).AsInteger;

  idRepresentante:= StrToInt( qryConsulta.FieldByName( 'NORDEM' ).AsString );

//  - Campos que devem conter o cÛd. 14 no final apÛs numero sequencial (NFCOD, INFNFCOD, INFNUM, NFPED, INFPED, PEDNUM, IPEDNUM, IPEDPED).

{- Campos com valores iguais:
  * INFNFCOD = NFCOD
  * INFPED = NFPED = PEDNUM    INFEMP, PEDEMP
  * IPEDPED = PEDNUM
  * NFDATAORDEM = NFDATA
 }


  InsertMovIB( 'PEDIDO', 'PEDNUM;PEDCLI;PEDREP;PEDDATA;PEDCLICONV;'+
                         'PEDNUMFORM;'+
                         'PEDNOP;PEDNFREF;'+
                         'PEDCOMISSAOTIPO;PEDCOMISSAOPERC;'+
                         'PEDFATCOOP;'+
                         'PEDPGTOTIPO;PEDPGTONPARC;PEDPGTOVENC;PEDCOBTIPO;PEDCOBBANCO;' +
                         'PEDTOTAL;PEDFRETETN;PEDIMPINFONF;PEDSIT;PEDCOMISSAOABATTN;PEDCIDADE;PEDFRETEDATN;PEDOUTRASDATN;'+
                         'PEDPGTOPRAZOST;PEDRESPFRETE;PEDSNFREF;PEDADIANTVALOR;PEDADIANTDESP;PEDFRETEPG;'+
                         'PEDFRETEPGTN;PEDCLCA;PEDMOE;PEDPRAZOENT;PEDPGTOFOBCIF;'+
                         'PEDEMP;PEDFIL;PEDDATABASE;' +
                         'PEDFINANCDATN;PEDFINANCDATIT;PEDCENTEMP;PEDCENTFIL;PEDCENTCHAVE;' +
                         'PEDCENTSTATUS;PEDECLI;PEDECLICOB;PEDQUANTTIT;PEDCULT;PEDAGFRETEOPCAO;PEDAGFRETEVALOR;'+
                         'PEDAGFRETEPEND;PEDAGFRETECOMPERC;' +
                         'PEDREP2_OLD;PEDCOMISSAOPERC2_OLD;PEDCOMISSAOAUTO;PEDCOMISSAOPERCREC;'+
                         'PEDFRCOBTIPO;PEDFRCOBBANCO;PEDFRPGTOTIPO;'+
                         'PEDFRPGTONPARC;PEDOUTCOBTIPO;'+
                         'PEDOUTCOBBANCO;PEDOUTPGTOTIPO;PEDOUTPGTONPARC;PEDTIPO;'+
                         'PEDCLISEC;PEDTOTALFR;' +
                         'PEDREQFRETE;PEDREQFRETEVALOR;PEDTOTALBRUTO;PEDFRETEPGEXP;'+
                         'PEDIUS;PEDBLOQ;PEDTIPOFRETE_OLD;'+
                         'PEDUFPLACA_OLD;PEDMOT_OLD;PEDCERT;PEDTRANOUTROS;PEDPEDFRETE;' +
                         'PEDOBS;PEDCOMENTARIO;PEDOBSFINAL;PEDIDENT',
                         VarArrayOf( [ IntToStr( nPedido ) + '14' , idCliente, idRepresentante, 'CAST( ' + QuotedStr( FormatDateTime( 'DD.MM.YYYY' , qryConsulta.FieldByName( 'DATAEMISSAO' ).AsDateTime ) ) + ' AS DATE )  ', 0,
                                        //NUMFORM
                                        qryConsulta.FieldByName( 'NUMPROCESSO' ).AsString,
                                        //NOP
                                        5001, 0,
                                        //COMISSAO
                                        1, 0,
                                        //FATCOOP
                                        'N',
                                        //PAGTO
                                        2, 1, 'CAST( ' + QuotedStr( FormatDateTime( 'DD.MM.YYYY', TRUNC( NOW ) ) ) + ' AS DATE )  ', 3, 0,
                                        //PEDTOTAL
                                        Decimal( qryConsulta.FieldByName( 'VALORBRUTO' ).AsFloat ), 0, 'N', 0, 0, 0, 0, 0,
                                        //PEDPGTOPRAZOST
                                        30, 1, 0, 0, 0, 'N', 0,
                                        //PEDCLCA
                                        0, 0, 0, 0,
                                        //PEDEMP
                                        14, 0, 'CAST( ' + QuotedStr( FormatDateTime( 'DD.MM.YYYY' , qryConsulta.FieldByName( 'DATAEMISSAO' ).AsDateTime ) ) + ' AS DATE )  ',
                                        //PEDFINANCDATN
                                        0, 0, 14, 0, 0,
                                        //PEDCENTSTATUS
                                        2,
                                        //PEDECLI
                                        0, 0, 0, qryConsulta.FieldByName( 'CULTURA' ).AsString, 'N', 0,
                                        //PEDAGFRETEPEND
                                        0,0,
                                        //PEDREP2_OLD
                                        0, 0, 'S', 0,
                                        //PEDFRCOBTIPO
                                        0, 0, 0,
                                        0, 0,
                                        //PEDOUTCOBBANCO
                                        0, 0, 0, 0,
                                        //PEDCLISEQ
                                        seqPedCliente, 0,
                                        //PEDREQFRETE
                                        'N', 0, Decimal( qryConsulta.FieldByName( 'VALORBRUTO' ).AsFloat ), 'N',
                                        //PEDIUS
                                        0, 'N', 0,
                                        // PEDUFPLACA_OLD
                                        0, 0, 0, 'N', 0,
                                        '', '', '', ''

                                    ] )

                         );

  qryItmPedido.Close;
  qryItmPedido.SQL.Clear;
  qryItmPedido.SQL.Add( ' SELECT B.CODIGOPRD, A.* FROM CRMITMMOVIMENTO A, TPRD B WHERE A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryItmPedido.SQL.Add( ' AND A.IDMOV = ' + IntToStr( qryConsulta.FieldByName( 'IDMOV' ).AsInteger ) );
  qryItmPedido.SQL.Add( ' AND A.IDPRD = B.IDPRD AND A.CODCOLIGADA = B.CODCOLIGADA ' );
  qryItmPedido.Open;

  while not qryItmPedido.Eof do
  begin
    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( 'SELECT MAX( IPEDNUM ) ULTIMO FROM ITEMPEDIDO WHERE IPEDNUM LIKE ''%14'' '  );
    qryConsultaIb.Open;

    IDPEDIDO := StrToInt( Copy( qryConsultaIb.FieldByName( 'ULTIMO' ).AsString, 1, Length( qryConsultaIb.FieldByName( 'ULTIMO' ).AsString ) - 2 ) ) + 1;

    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( ' SELECT ESTQCOD FROM ESTOQUE WHERE ESTQCODCONT = 1 ' );
    qryConsultaIb.Open;

    qryConsulta.Close;
    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Add( ' SELECT * FROM CRMTTRBMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
    qryConsulta.SQL.Add( ' AND CODTRB = ''ICMS'' ' );
    qryConsulta.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qryItmPedido.FieldByName( 'NSEQITMMOV' ).AsInteger ) );     
    qryConsulta.Open;

    InsertMovIB( 'ITEMPEDIDO', 'IPEDPED;IPEDNUM;IPEDEMB;IPEDQUANT;'+ //4 -- ok
                               'IPEDUNIT;IPEDTOTAL;'+   //2    --  ok
                               'IPEDQUANTDESP;IPEDQUANTEXCESSO;IPEDQUANTDESPCF;IPEDFRETEDATN;IPEDOUTRASDATN;IPEDNCRITPMIN;' +  //6  --    ok
                               'IPEDLOC;IPEDUNITCOMP;IPEDQUANTITENS;IPEDPERCPESO;IPEDFINANCDATN;IPEDCUSTOUNIT;IPEDCUSTOTOTAL;IPEDUNITORDEM;IPEDUNITFRETE;' +  //9  --  ok
                               'IPEDESTQ;IPEDUNITOUTROS;IPEDNAOAMPQUANT;'+   //3 -- ok
                               'IPEDICMSBASE;IPEDICMSALIQRED;'+   //2 -- ok
                               'IPEDICMSALIQ;IPEDICMSVALOR;'+    //2 --   ok
                               'IPEDICMSFRBASE;IPEDICMSFRALIQRED;'+          //2  -- ok
                               'IPEDICMSFRALIQ;IPEDICMSFRVALOR;IPEDICMSSTBASE;IPEDICMSSTALIQRED;IPEDICMSSTALIQ;IPEDICMSSTLUCRO;IPEDICMSSTVALOR;'+  //7 -- ok
                               'IPEDIPIBASE;IPEDIPIALIQRED;'+   //2  --  ok
                               'IPEDIPIALIQ;IPEDIPIVALOR;'+    //2 --  ok
                               'IPEDICMSSTBASEBR;IPEDQUANTFAT;IPEDQUANTBAIXA;IPEDQUANTDESP;IPEDUNITFR;IPEDTOTALFR;IPEDDESCPISCOFINS;IPEDUNITBASE;IPEDDESCPERC;IPEDDESCUNIT;'+ //10 --  ok
                               'IPEDIDENT;IPEDNOP', //2 --  ok
                               VarArrayOf( [  IntToStr( nPedido ) + '14', IntToStr( IDPEDIDO ) + '14', 0 , Decimal( qryItmPedido.FieldByName( 'QUANTIDADE' ).AsFloat ),   //4  --  ok
                                              //IPEDUNIT
                                              Decimal( qryItmPedido.FieldByName( 'PRECOUNITARIO' ).AsFloat ), Decimal( qryItmPedido.FieldByName( 'QUANTIDADE' ).AsFloat ),     //2  --   ok
                                              Decimal( qryItmPedido.FieldByName( 'PRECOUNITARIO' ).AsFloat * qryItmPedido.FieldByName( 'QUANTIDADE' ).AsFloat ), 0, 0, 0, 0, 'N',      //6 --  ok
                                              //IPEDLOC
                                              0, 0, 0, 0, 0, 0, 0, 0, valorfrete,  //9  --  ok
                                              //IPEDESTQ
                                              QryConsultaIb.FieldByName( 'ESTQCOD' ).AsInteger, 0, 'N', //3 -- ok
                                              //IPEDICMSBASE
                                              Decimal( qryConsulta.FieldByName( 'BASEDECALCULO' ).AsFloat ), Decimal( qryConsulta.FieldByName( 'ALIQUOTA' ).AsFloat ),   //2 --   ok
                                              Decimal( qryConsulta.FieldByName( 'ALIQUOTA' ).AsFloat ), Decimal( qryConsulta.FieldByName( 'BASEDECALCULO' ).AsFloat * ( qryConsulta.FieldByName( 'ALIQUOTA' ).AsFloat / 100 ) ),//2 -- ok
                                              0, 0, //  2 ok
                                              0, 0, 0, 0, 0, 0, 0,  //7 -- ok
                                              //IPEDIPIBASE
                                              0, 0,   //2 --  ok
                                              //IPEDIPIALIQ
                                              0, 0, //2 --  ok
                                              //IPEDICMSSTBASEBR

                                              0, 0, 0, 0, 0, 0, 'N', 0, 0, 0,//10 --   ok
                                              //IPEDIDENT
                                              '', 0 //2 --  ok
                               ] )

    );


    qryItmPedido.Next;

  end;

  InsertMov( 'CRMRELMOVIMENTODELPHI', 'CODCOLIGADA;IDRELACIONAMENTO;IDMOV;NPEDIDO', VarArrayOf( [ fMain.Empresa, valorAutomatico( 'IDRELACIONAMENTO', 'Z' ), idmov, nPedido ] ) );


  qryConsulta.Close;
  qryConsulta.Free;

  qryUpdate.Close;
  qryUpdate.Free;

  qryConsultaIb.Close;
  qryConsultaIb.Free;

  qryItmPedido.Close;
  qryItmPedido.Free;
end;

procedure verificaNotaFiscal( idmov, IDMOVNUCLEUS: integer );
var qryConsultaIb, qryConsulta, qryUpdate, qryItmPedido, qryUpdateIB: TQuery;
    ID, ENDERECO, idCliente, nPedido, idRepresentante, seqPedCliente, idPrd, IDPEDIDO, nfcof, IDNAT, NOPCOD, idnfnumero: integer;
    sqlPlaca, Placa, estado, NFNOP, IDNF, CodTra: STRING;
    TARA, valorfrete : REAL;
    dataemissao: TDateTime;
begin
  idnfnumero := 0;
  CodTra := '0';

  qryConsulta := TQuery.Create(nil);
  qryConsulta.DatabaseName :=  DM.CRM.DatabaseName;

  qryUpdate := TQuery.Create(nil);
  qryUpdate.DatabaseName := DM.CRM.DatabaseName;

  qryConsultaIb := TQuery.Create(nil);
  qryConsultaIb.DatabaseName := dmEmbracal.dbIB.DatabaseName;

  qryUpdateIB := TQuery.Create(nil);
  qryUpdateIB.DatabaseName := dmEmbracal.dbIB.DatabaseName;

  qryItmPedido := TQuery.Create(nil);
  qryItmPedido.DatabaseName := DM.CRM.DatabaseName;

  IF NOT qryConsulta.IsEmpty THEN
  BEGIN

    qryConsulta.Close;
    qryConsulta.Free;

    qryUpdate.Close;
    qryUpdate.Free;

    qryConsultaIb.Close;
    qryConsultaIb.Free;

    qryItmPedido.Close;
    qryItmPedido.Free;

    Exit;

  END;

  DM.QAux2.Close;
  DM.QAux2.SQL.Clear;
  DM.QAux2.SQL.Add( ' SELECT IDMOV, NUMEROMOV, IDNAT, DATAEMISSAO, ISNULL(CODTRA, ''0'') CODTRA FROM TMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux2.SQL.Add( ' AND IDMOV =  ' + IntToStr( IDMOVNUCLEUS ) );
//  DM.QAux2.SQL.Add( ' AND IDMOV IN ( SELECT IDMOVDESTINO FROM CRMRELAC WHERE CODCOLORIGEM = ' + IntToStr( fMain.Empresa ) );
//  DM.QAux2.SQL.Add( ' AND IDMOVORIGEM = ' + IntToStr( idmov ) + ' ) ' );
//  DM.QAux2.SQL.Add( ' AND CODTMV IN ( ''2.2.12'' , ''2.2.10'' ) ' );
  DM.QAux2.Open;

  CodTra := DM.QAux2.FieldByName('CODTRA').AsString;

  valorfrete := 0;
  
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add( ' SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryConsulta.SQL.Add( ' AND IDMOV = ( SELECT IDMOVORIGEM FROM CRMRELAC WHERE IDMOVDESTINO = ' + IntToStr( DM.QAux2.FieldByName( 'IDMOV' ).ASINTEGER ) + ' AND CODCOLORIGEM = ' + IntToStr( fMain.Empresa ) + ' ) ' );
  qryConsulta.Open;

  valorfrete := qryConsulta.FieldByName('VALORFRETE2').AsFloat;

  qryItmPedido.Close;
  qryItmPedido.SQL.Clear;
  qryItmPedido.SQL.Add( ' SELECT B.CODIGOPRD, A.* FROM CRMITMMOVIMENTO A, TPRD B WHERE A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryItmPedido.SQL.Add( ' AND A.IDMOV = ' + IntToStr( qryConsulta.FieldByName( 'IDMOV' ).AsInteger ) );
  qryItmPedido.SQL.Add( ' AND A.IDPRD = B.IDPRD AND A.CODCOLIGADA = B.CODCOLIGADA ' );
  qryItmPedido.SQL.Add( ' AND A.SERIE = ''6'' ' );
  qryItmPedido.Open;

//  IF qryItmPedido.IsEmpty THEN
//     Exit;

  try
    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( 'SELECT PEDNUM PEDNUM FROM PEDIDO WHERE PEDNUMFORM = ' + QuotedStr( qryConsulta.FieldByName( 'NUMPROCESSO' ).AsString ) );
    qryConsultaIb.Open;

    nPedido := qryConsultaIb.FieldByName( 'PEDNUM' ).Value ;
    IntToStr(nPedido);
  except
    nPedido := 0;
  end;

  qryUpdate.SQL.Clear;

  qryUpdate.SQL.Add( ' SELECT CGCCFO FROM FCFO WHERE ( CODCOLIGADA = 0 OR CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryUpdate.SQL.Add( ' ) AND CODCFO = ' + QuotedStr( qryConsulta.FieldByName( 'CODCFO' ).AsString ) );
  qryUpdate.Open;

  verificaCliente( qryUpdate.FieldByName( 'CGCCFO' ).AsString );

  qryConsultaIb.Close;
  qryConsultaIb.SQL.Clear;
  qryConsultaIb.SQL.Add( ' SELECT CLICOD FROM CLIENTE WHERE CLICNPJCPF = ' + QuotedStr( qryUpdate.FieldByName( 'CGCCFO' ).AsString ) );
  qryConsultaIb.Open;

  idCliente := qryConsultaIb.FieldByName( 'CLICOD' ).AsInteger;

  qryConsultaIb.Close;
  qryConsultaIb.SQL.Clear;
  qryConsultaIb.SQL.Add( ' SELECT MAX( PEDCLISEC ) + 1 ULTIMO FROM PEDIDO WHERE PEDCLI = ' + IntToStr( idCliente ) );
  qryConsultaIb.Open;

  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add( 'SELECT * FROM CRMRELMOVIMENTODELPHI WHERE CODCOLIGADA = ' +IntToStr( fMain.Empresa )  );
  qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( fMain.Empresa ) );
  qryConsulta.SQL.Add( ' AND NOTAFISCAL = 1 ' );
  qryConsulta.Open;

  if not qryConsulta.IsEmpty then
     Exit;

  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add( ' SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
  qryConsulta.Open;


  sqlPlaca := ' SELECT DISTINCT REPLACE( B.PLACA, ''-'', '''' ) PLACA, B.CODETD, B.TARA ';
  sqlPlaca := sqlPlaca + ' FROM CRMPESAGEM A, CRMVEICULO B, CRMITMMOVIMENTO C ';
  sqlPlaca := sqlPlaca + ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ';
  sqlPlaca := sqlPlaca + ' AND A.IDVEICULO = B.IDVEICULO ';
  sqlPlaca := sqlPlaca + ' AND A.IDPESAGEM = C.IDPESAGEM ';
  sqlPlaca := sqlPlaca + ' AND A.CODCOLIGADA = C.CODCOLIGADA ' ;
  sqlPlaca := sqlPlaca + ' AND C.IDMOV = ' + IntToStr( idmov ) ;

  DM.qAux3.Close;
  DM.QAux3.SQL.Clear;
  DM.QAux3.SQL.Add( sqlPlaca );
  DM.QAux3.Open;

  Placa := DM.QAux3.FieldByName( 'PLACA' ).AsString;

  ESTADO := DM.QAux3.FieldByName( 'CODETD' ).AsString;

  TARA :=  DM.QAux3.FieldByName( 'TARA' ).AsFloat;

  nfcof := ValorInter( 'NFCOD' ) ;

  seqPedCliente := qryConsultaIb.FieldByName( 'ULTIMO' ).AsInteger;

  try
    idRepresentante:= StrToInt( qryConsulta.FieldByName( 'NORDEM' ).AsString );
  except
    idRepresentante:= 201401;
  end;

  qryUpdate.Close;
  qryUpdate.SQL.Clear;
  qryUpdate.SQL.Add( ' SELECT SUM( QUANTIDADE )  BRUTO, SUM( ( QUANTIDADE ) * PRECOUNITARIO ) TOTAL FROM TITMMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr( IDMOVNUCLEUS ) );
  qryUpdate.Open;

  DM.QAux2.Close;
  DM.QAux2.SQL.Clear;
  DM.QAux2.SQL.Add( ' SELECT NUMEROMOV, IDNAT, DATACRIACAO FROM TMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux2.SQL.Add( ' AND IDMOV =  ' + IntToStr( IDMOVNUCLEUS ) );
//  DM.QAux2.SQL.Add( ' AND IDMOV IN ( SELECT IDMOVDESTINO FROM CRMRELAC WHERE CODCOLORIGEM = ' + IntToStr( fMain.Empresa ) );
//  DM.QAux2.SQL.Add( ' AND IDMOVORIGEM = ' + IntToStr( idmov ) + ' ) ' );
//  DM.QAux2.SQL.Add( ' AND CODTMV IN ( ''2.2.12'' , ''2.2.10'' ) ' );
  DM.QAux2.Open;

  IDNF  :=  DM.QAux2.FieldByName( 'NUMEROMOV' ).AsString ;
  IDNAT :=  DM.QAux2.FieldByName( 'IDNAT' ).AsInteger;
  dataemissao := DM.QAux2.FieldByName( 'DATACRIACAO' ).AsDateTime;

  qryConsultaIb.Close;
  qryConsultaIb.SQL.Clear;
  qryConsultaIb.SQL.Add( ' SELECT * FROM NOTAFISCAL WHERE NFNUM = ' + IDNF );
  qryConsultaIb.SQL.Add( ' AND NFSNF = 5 ' );
  qryConsultaIb.Open;

  IF not( qryConsultaIb.IsEmpty ) THEN
    Exit;

  DM.QAux2.Close;
  DM.QAux2.SQL.Clear;
  DM.QAux2.SQL.Add( ' SELECT NOPCOD FROM CRMCFOPDELPHI WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux2.SQL.Add( ' AND IDNAT = ' + IntToStr( IDNAT ) );
  DM.QAux2.Open;

  NFNOP := DM.QAux2.FieldByName( 'NOPCOD' ).AsString;

  qryConsultaIB.Close;
  qryConsultaIB.SQL.Clear;
  qryConsultaIB.SQL.Add( 'SELECT NOPNUM3 FROM NATUREZAOPERACAO WHERE NOPCOD = ' + IntToStr( DM.QAux2.FieldByName( 'NOPCOD' ).AsInteger ) );
  qryConsultaIB.Open;

  NOPCOD :=  DM.QAux2.FieldByName( 'NOPCOD' ).AsInteger;

  //  - Campos que devem conter o cÛd. 14 no final apÛs numero sequencial (NFCOD - OK, INFNFCOD, INFNUM, NFPED - OK, INFPED).

{- Campos com valores iguais:
  * INFNFCOD = NFCOD
  * INFPED = NFPED = PEDNUM     NFEMP,
  * IPEDPED = PEDNUM
  * NFDATAORDEM = NFDATA
 }


  InsertMovIB( 'NOTAFISCAL', 'NFDATA;NFCLI;NFNOP;NFNFREF;NFPED;NFPEDEXCESSO;NFCLICOOP;NFPEDCOOP;NFPGTOTIPO;NFPGTONPARC;'+ //10
                             'NFCOBTIPO;NFCOBBANCO;NFPGTOICMSFR;NFTIPOTRANSP;NFTIPOFRETE;NFRESPFRETE;NFTRAN;NFPLACA;NFUFPLACA;NFMOTOR;' + //10
                             'NFBALTARA;NFBALBRUTO;NFQUANT;NFTARA;NFBRUTO;NFPESOEMB;NFDAFRETE;NFDASEGURO;NFDAOUTRAS;NFFRETE;NFTOTPRO;' +  //11
                             'NFDESC;NFICMSBASE;NFICMSVALOR;NFICMSFRVALOR;NFICMSDCONV;NFIPIBASE;NFIPIVALOR;NFTOTAL;NFTOTALFIN;' +  //9
                             'NFIPIRED;NFSIT;NFTICKET;NFESTDEST;NFREP;NFDIASSAIDA;NFSELOIEF;'+   //7
                             'NFCIDADE;NFCERT;NFSITAA;NFICMSSTBASE;NFICMSSTRED;NFICMSSTVALOR;' +  //6
                             'NFSNF;NFNUM;NFCAR;NFDATAORDEM;NFFUNAUTOR;NFCLCA;NFMOE;NFCOTMOE;NFDAFRETEMOE;NFDASEGUROMOE;'+   //10
                             'NFDAOUTRASMOE;NFTOTALMOE;NFPGTOFOBCIF;NFEMP;NFFIL;NFCOD;NFDESCMOE;NFSNFREF;NFCUBAGEM1;NFCUBAGEM2;'+  //10
                             'NFCUBAGEM3;NFQUANTCONT;NFCFOP;NFDAFINANC;NFDAFINANCMOE;NFFORTERM;NFPISCOFINSBASE;NFPISVALOR;NFCOFINSVALOR;' + //9
                             'NFELETRONICA;NFEST;NFTOTALFRETE;NFINSSBASE;NFINSSVALOR;NFTOTALOUTROS;NFECLI;NFECLICOB;NFDIFTARA;' +  //9
                             'NFCENTSTATUS;NFICMSSTBASEBR;NFMOT;NFCLISEC;'+    //4
                             'NFTOLDIFPESO;NFPESOTOT;NFPISDESC;NFCOFINSDESC;NFICMSDESC;NFIPIDESC;'+     //6
                             'NFISSBASE;NFISSVALOR;NFISSDESC;NFIRRFBASE;NFIRRFVALOR;NFSESTSENATBASE;NFSESTSENATVALOR;'+ //7
                             'NFTOTSERV;NFICMSFRNOP;NFELETTIPOEMISSAO;NFELETCNE;NFCODMANUAL;NFIIBASE;NFIIVALOR;NFIOFBASE;' +  //8
                             'NFIOFVALOR;NFPGTOVENC',  //1
                         VarArrayOf( [  //NFDATA
                                        'CAST( ' + QuotedStr( FormatDateTime( 'DD.MM.YYYY HH:NN:SS',  dataemissao ) ) + ' AS TIMESTAMP )', idCliente, NFNOP, 0, nPedido, 0, 0, 0, 0, 0, //10
                                        //NFCOBTIPO
                                        0, 0, 0, 0, 2, 1, PegaCodidoTransportadora(CodTra),  Placa, 2, 0,    //10
                                        //NFBALTARA
                                        0, 0, 0, Decimal( TARA ), Decimal( qryUpdate.FieldByName( 'BRUTO' ).AsFloat ), Decimal( qryUpdate.FieldByName( 'BRUTO' ).AsFloat + TARA ), 0, 0 ,0 ,0 ,Decimal( qryUpdate.FieldByName( 'TOTAL' ).AsFloat ), //11
                                        //NFDESC
                                        0, 0, 0, 0, 0, 0, 0, Decimal( qryUpdate.FieldByName( 'TOTAL' ).AsFloat ), Decimal( qryUpdate.FieldByName( 'TOTAL' ).AsFloat ),  //9
                                        //NFIPIRED
                                        0, 1, 0, 0, idRepresentante, 0, 0,  //7
                                        //NFCIDADE
                                        0, 0, 0, 0, 0, 0,  //6
                                        //NFSNF
                                        5, IDNF, 0,  'CAST( ' + QuotedStr( FormatDateTime( 'DD.MM.YYYY', TRUNC( dataemissao ) ) )+ ' AS DATE )', 0, 0, 0, 0, 0, 0, //10
                                        //NFDAOUTRASMOE
                                        0, 0, 0, 14, 0, IntToStr( nfcof ) + '14', 0, 0, 0, 0,     //10
                                        //NFCUBAGEM3
                                        0, 0, NOPCOD, 0, 0, 0,  Decimal( qryUpdate.FieldByName( 'TOTAL' ).AsFloat ), Decimal( qryUpdate.FieldByName( 'TOTAL' ).AsFloat *( 0.65 / 100 ) ), Decimal( qryUpdate.FieldByName( 'TOTAL' ).AsFloat *( 3 /100 ) ),   //9
                                        //NFELETRONICA
                                        'S', 2, 0, 0, 0, 0, 0, 0, 0, //9
                                        //NFCENTSTATUS
                                        2, 0, 0, seqPedCliente,   //4
                                        //NFTOLDIFPESO
                                        0, Decimal( qryUpdate.FieldByName( 'BRUTO' ).AsFloat ), 0, 0, 0, 0,  //6
                                        //NFISSBASE
                                        0, 0, 0, 0, 0, 0, 0,   //7
                                        //NFTOTSERV
                                        0, 0, 1, 0, 0, 0, 0, 0, //8
                                        //NFIOFVALOR
                                        0, 'CAST( ' + QuotedStr( FormatDateTime( 'DD.MM.YYYY', dataemissao ) ) + ' AS DATE )'        //1
                                    ] )

                         );

  qryItmPedido.Close;
  qryItmPedido.SQL.Clear;
  qryItmPedido.SQL.Add( ' SELECT B.CODIGOPRD, A.* FROM TITMMOV A, TPRD B WHERE A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryItmPedido.SQL.Add( ' AND A.IDMOV = ' + IntToStr( IDMOVNUCLEUS ) );
  qryItmPedido.SQL.Add( ' AND A.IDPRD = B.IDPRD AND A.CODCOLIGADA = B.CODCOLIGADA ' );
  qryItmPedido.Open;

  while not qryItmPedido.Eof do
  begin
    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( 'SELECT MAX( IPEDNUM ) + 1 ULTIMO FROM ITEMPEDIDO'  );
    qryConsultaIb.Open;

    IDPEDIDO := qryConsultaIb.FieldByName( 'ULTIMO' ).AsInteger;

    qryUpdateIB.SQL.Clear;

    qryUpdateIB.SQL.Add( ' UPDATE ITEMPEDIDO SET  IPEDQUANTFAT = IPEDQUANTFAT + ' +  Decimal( qryUpdate.FieldByName( 'BRUTO' ).AsFloat ) );
    qryUpdateIB.SQL.Add( ' , IPEDQUANTBAIXA = IPEDQUANTBAIXA + ' + Decimal(qryUpdate.FieldByName( 'BRUTO' ).AsFloat ) );
    qryUpdateIB.SQL.Add( ' , IPEDQUANTDESP = IPEDQUANTDESP + ' + Decimal( qryUpdate.FieldByName( 'BRUTO' ).AsFloat ) );
    qryUpdateIB.SQL.Add( ' WHERE IPEDPED = ( SELECT PEDNUM FROM PEDIDO WHERE PEDNUMFORM = ' + QuotedStr( qryConsulta.FieldByName( 'NUMPROCESSO' ).AsString ) + ' ) ' );
    TRY
      qryUpdateIB.ExecSQL;
    EXCEPT
    END;
     qryUpdateIB.SQL.Clear;
    qryUpdateIB.SQL.Add( ' UPDATE PEDIDO SET  PEDCENTSTATUS = 2  '  );
    qryUpdateIB.SQL.Add( ' WHERE PEDNUMFORM = ' + QuotedStr( qryConsulta.FieldByName( 'NUMPROCESSO' ).AsString ) );
    TRY
      qryUpdateIB.ExecSQL;
    EXCEPT
    END;

    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( ' SELECT ESTQCOD FROM ESTOQUE WHERE ESTQCODCONT = 1 ' );
    qryConsultaIb.Open;

    qryConsulta.Close;
    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Add( ' SELECT * FROM TTRBMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
    qryConsulta.SQL.Add( ' AND CODTRB = ''ICMS'' ' );
    qryConsulta.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qryItmPedido.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
    qryConsulta.Open;

    qryUpdateIB.SQL.Clear;
    qryUpdateIB.SQL.Add( ' SELECT MAX( INFNUM ) ULTIMO FROM ITEMNOTAFISCAL WHERE INFNUM LIKE ''%14'' '  );
    qryUpdateIB.OPEN;

    idnfnumero := StrToInt( Copy( qryUpdateIB.FieldByName( 'ULTIMO' ).AsString, 1, Length( qryUpdateIB.FieldByName( 'ULTIMO' ).AsString ) - 2 ) ) + 1;

    InsertMovIB( 'ITEMNOTAFISCAL', 'INFNUM;INFTIPO;INFEMB;INFPESOEMB;INFQUANT;INFPESO;INFUNIT;INFTOTAL;'+ // 8
                                   'INFQUANTDESP;INFCLF;INFICMSBASE;'+  //3
                                   'INFICMSALIQRED;INFICMSALIQ;INFICMSVALOR;'+  //3
                                   'INFICMSDCONV;INFICMSFRBASE;INFICMSFRALIQRED;INFICMSFRRED;'+  //4
                                   'INFICMSFRALIQ;INFICMSFRVALOR;INFIPIBASE;INFIPIALIQRED;INFIPIRED;INFIPIALIQ;INFIPIVALOR;INFDESCUNIT;'+   //8
                                   'INFUNITORIG;INFLOC;INFICMSDISPTOTAL;INFICMSDISPALIQ;INFICMSDISPRED;INFICMSDISPBASE;INFICMSDISPVALOR;'+   //7
                                   'INFQUANTEMB;INFICMSSTBASE;INFICMSSTALIQRED;INFICMSSTRED;INFICMSSTALIQ;INFICMSSTVALOR;INFICMSSTLUCRO;INFIPISIT;INFSNF;'+ //9
                                   'INFNF;INFFRETEVALOR;INFFRETECLF;INFFRETEICMSALIQ;INFFRETEICMSALIQRED;INFFRETEICMSBASE;'+  //6
                                   'INFFRETEICMSVALOR;INFUNITMOE;INFDESCUNITMOE;INFTOTALMOE;INFEMP;INFFIL;INFNFCOD;INFUNITMOEBASE;'+  //8
                                   'INFQUANTITENS;INFPED;INFPISCOFINSBASE;INFPISALIQ;INFPISVALOR;INFCOFINSALIQ;INFCOFINSVALOR;'+   //7
                                   'INFUNITFRETE;INFTOTALFRETE;INFESTQ;INFPRO_OLD;INFINSSBASE;INFINSSALIQ;INFINSSVALOR;INFUNITOUTROS;'+  //8
                                   'INFTOTALOUTROS;INFICMSSTBASEBR;INFICMSSTPAUTA;INFICMSPRALIQ;INFICMSPRALIQRED;INFICMSPRRED;INFICMSPRBASE;INFICMSPRVALOR;' +  //8
                                   'INFNOP;INFCFOP;INFICMSSNBASE;INFICMSSNALIQRED;INFICMSSNRED;INFICMSSNALIQ;INFICMSSNVALOR;'+   //7
                                   'INFDESCPISCOFINS;INFICMSDESCOPCAO;INFIPIDESCOPCAO;INFDAFRETE;INFDAFRETEMOE;INFDASEGURO;INFDASEGUROMOE;'+  //7
                                   'INFDAOUTRAS;INFDAOUTRASMOE;INFDAFINANC;INFDAFINANCMOE;INFDESC;INFDESCMOE;INFICMSDESC;INFICMSDESCREF;'+ //8
                                   'INFISSBASE;INFISSALIQ;INFISSVALOR;INFISSDESCOPCAO;INFIRRFBASE;INFIRRFALIQ;INFIRRFVALOR;INFSESTSENATBASE;'+  //8
                                   'INFSESTSENATALIQ;INFSESTSENATVALOR;INFPISCST;INFCOFINSCST;INFICMSRED;INFFRETEICMSRED;INFSALDOATUAL;'+  //7
                                   'INFDESCPISCOFINSBASE;INFDESCPISALIQ;INFDESCPISVALOR;INFDESCCOFINSALIQ;INFDESCCOFINSVALOR',  //5
                               VarArrayOf( [  //IDNFNUM
                                              IntToStr( idnfnumero ) + '14', 0, 0 , 0,  Decimal( qryUpdate.FieldByName( 'BRUTO' ).AsFloat ), 1000, Decimal( qryItmPedido.FieldByName( 'PRECOUNITARIO' ).AsFloat ), Decimal( qryItmPedido.FieldByName( 'PRECOUNITARIO' ).AsFloat * ( qryUpdate.FieldByName( 'BRUTO' ).AsFloat ) ), //8
                                              //INFQUANTDESP
                                              0, 5, Decimal( qryConsulta.FieldByName( 'BASEDECALCULO' ).AsFloat ), //3
                                              //INFICMSALIQRED
                                              Decimal( qryConsulta.FieldByName( 'ALIQUOTA' ).AsFloat ), Decimal( qryConsulta.FieldByName( 'ALIQUOTA' ).AsFloat ), Decimal( qryConsulta.FieldByName( 'BASEDECALCULO' ).AsFloat * ( qryConsulta.FieldByName( 'ALIQUOTA' ).AsFloat / 100 ) ), //3
                                              //INFICMSDCONV
                                              0, 0, 0, 0, //4
                                              //INFICMSFRALIQ
                                              0, 0, 0, 0, 0, 0, 0, 0, //8
                                              //INFUNITORIG
                                              Decimal( qryItmPedido.FieldByName( 'PRECOUNITARIO' ).AsFloat ), 0, 0, 0, 0, 0, 0,   //7
                                              //INFQUANTEMB
                                              0, 0, 0, 0, 0, 0, 0, 0, 5,  //9
                                              //INFNF
                                              IDNF, 0, 0, 0, 0, 0,//6
                                              // INFFRETEICMSVALOR
                                              0, 0, 0, 0, 14, 0,  IntToStr(nfcof)+'14', 0,  //8
                                              //INFQUANTITENS
                                              0, nPedido, 0, 0.65 , 3, 0, 0, //7
                                              //INFUNITFRETE
                                              valorfrete, Decimal( qryUpdate.FieldByName( 'BRUTO' ).AsFloat * valorfrete), QryConsultaIb.FieldByName( 'ESTQCOD' ).AsInteger, 0, 0, 0, 0, 0, //8
                                              //INFTOTALOUTROS
                                              0, 0, 0, 0, 0, 0, 0, 0, //8
                                              //INFNOP
                                              NFNOP,  NOPCOD, 0, 0, 0, 0, 0, //7
                                              //INFDESCPISCOFINS
                                              'N', 'N', 'N', 0, 0, 0, 0,  //7
                                              //INFDAOUTRAS
                                              0, 0, 0, 0, 0, 0, 0, 'N', //8
                                              //INFISSBASE
                                              0, 0, 0, 'N', 0, 0, 0, 0,  //8
                                              //INFSESTSENATALIQ
                                              0, 0, 6, 6, 0, 0, 0, //7
                                              //INFDESCPISCOFINSBASE
                                              0, 0, 0, 0, 0  //5

                               ] )

    );


    qryItmPedido.Next;

  end;

  InsertMov( 'CRMRELMOVIMENTODELPHI', 'CODCOLIGADA;IDRELACIONAMENTO;IDMOV;NPEDIDO;NOTAFISCAL', VarArrayOf( [ fMain.Empresa, valorAutomatico( 'IDRELACIONAMENTO', 'Z' ), idmov, nPedido, 1 ] ) );


  qryConsulta.Close;
  qryConsulta.Free;

  qryUpdate.Close;
  qryUpdate.Free;

  qryConsultaIb.Close;
  qryConsultaIb.Free;

  qryItmPedido.Close;
  qryItmPedido.Free;

end;

function Dias_N_Uteis(DataI, DataF:TDateTime):Integer;
var contador:Integer;
begin
  if DataI > DataF then
  begin
    result  := 0;
    exit
  end;
  Contador := 0;
  while (DataI <= DataF) do
  begin
    if ((DayOfWeek(DataI) = 1) or (DayOfWeek(DataI) = 7)) then
       Inc(Contador);

    DataI := DataI + 1
  end;
  result := Contador;
end;

procedure geraFinanceiro( idmov : integer; codtmv: string );
var qryMov, qryCPG, qryCPGDF, qryTMV, qryConsulta, qUpdate: TQuery;
    vrDesta, vrParcela, vrArredondado, vrLancamento: Real;
    diasAdd: Double;
    I, diaSemana, dia, mes, ano, diasnuteis, idlan: integer;
    dataBase, dataVencimento: TDateTime;
    diacorreto: boolean;
begin
  diacorreto := False;

  qryMov := TQuery.Create(NIL);
  qryMov.DatabaseName := DM.CRM.DatabaseName;

  qryConsulta := TQuery.Create(NIL);
  qryConsulta.DatabaseName := DM.CRM.DatabaseName;

  qryCPG := TQuery.Create(NIL);
  qryCPG.DatabaseName := DM.CRM.DatabaseName;

  qryCPGDF := TQuery.Create(NIL);
  qryCPGDF.DatabaseName := DM.CRM.DatabaseName;

  qryTMV := TQuery.Create(NIL);
  qryTMV.DatabaseName := DM.CRM.DatabaseName;

  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add( ' DELETE CRMLANCAMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryConsulta.SQL.Add( ' AND IDMOV = '  + IntToStr( idmov )  );
  qryConsulta.ExecSQL;

  qryConsulta.Free;

  qryTMV.SQL.Clear;
  qryTMV.SQL.Add( ' SELECT * FROM TTMV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryTMV.SQL.Add( ' AND CODTMV = '  +QuotedStr( codtmv )  );
  qryTMV.Open;

  vrDesta := 0;
  vrParcela := 0;
  vrArredondado := 0;

  diaSemana := 0;

  diasAdd := 0;

  diasnuteis := 0;

  qryMov.SQL.Clear;
  qryMov.SQL.Add( ' SELECT * FROM TMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryMov.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
  qryMov.Open;

  dataBase := trunc( qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime );

  qryCPG.SQL.Clear;
  qryCPG.SQL.Add( ' SELECT * FROM TCPG WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryCPG.SQL.Add( ' AND CODCPG = ' + QuotedStr( qryMov.FIELDBYNAME( 'CODCPG' ).AsString ) );
  qryCPG.Open;
//  pagamento 1
  IF qryCPG.FieldByName( 'VALORPAGAMENTO1' ).AsFloat > 0 THEN
  BEGIN
    IF qryCPG.FieldByName( 'QUANTASVEZES1' ).AsInteger > 0 THEN
    BEGIN
    //arredondamento
      if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'D' THEN
         vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO1' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES1' ).AsInteger ), 0 )
      ELSE if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'C' THEN
         vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO1' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES1' ).AsInteger ), 2 )
      ELSE
         vrArredondado := 0;
      //arredondamento

      IF vrArredondado = 0 THEN
         vrParcela  := ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO1' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES1' ).AsInteger )
      ELSE
         vrParcela  := ( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO1' ).AsFloat / 100 ) ) - vrArredondado ) / ( qryCPG.FieldByName( 'QUANTASVEZES1' ).AsInteger -1 ) );
      //quantia de parcelas 1
      FOR I := 0 to qryCPG.FieldByName( 'QUANTASVEZES1' ).AsInteger -1 do
      begin

        if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
             ( I = 0 ) ) then
             vrLancamento := vrArredondado
        else
        if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
             ( I = qryCPG.FieldByName( 'QUANTASVEZES1' ).AsInteger -1 ) ) then
             vrLancamento := vrArredondado
        else
             vrLancamento := vrParcela;

        dia := StrToInt( FormatDateTime( 'DD' , dataBase ) );
        mes := StrToInt( FormatDateTime( 'MM' , dataBase ) );
        ano := StrToInt( FormatDateTime( 'YYYY' , dataBase ) );

        if mes = 12 then
          ano := ano + 1;
        //verifica tipo1  quinzena, ano, mes, dezena
        case qryCPG.FieldByName( 'TIPO1' ).AsInteger OF
        1: diasAdd := 7 - DayOfWeek( dataBase );
        2: diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
        3: begin
           if ( dia >= 1 ) and ( dia <= 15 ) then
           begin
              if mes = 12 THEN
                diasAdd :=  StrToDate( '16/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
              else
                diasAdd :=  StrToDate( '16/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end
           else
           begin
              diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end;

        end;
        4: begin
           if ( dia >= 1 ) and ( dia <= 10 ) then
           begin
              if mes = 12 THEN
                diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
              else
                diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end
           else
           if ( dia >= 11 ) and ( dia <= 20 ) then
           begin
              if mes = 12 THEN
                diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
              else
                diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end
           else
           begin
              diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end;

        end;
        5: begin
          if mes = 12 then
             diasAdd := StrToDate( '01/01/' + IntToStr( ano ) ) - dataBase
          else
             diasAdd := StrToDate( '01/01/' + IntToStr( ano +1 ) ) - dataBase;
        end;
        end;
        //tipo1
        //C - corridos U - ˙teis F - fixo P - Fixos com Prazo
        //acerta vencimentos
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS1' ).AsString = 'C' ) then
        begin
          if I = 0 then
             dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger )
          ELSE
             dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS1' ).AsInteger * ( I + 1 ) ) );

        end
        else
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS1' ).AsString = 'U' ) then
        begin
          if I = 0 then
          begin
             dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger );
             diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
             dataVencimento := dataVencimento + diasnuteis;
          end
          ELSE
          begin
             dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS1' ).AsInteger * ( I + 1 ) ) );
             diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
             dataVencimento := dataVencimento + diasnuteis;
          end;
        end
        else
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS1' ).AsString = 'F' ) then
        begin
          qryCPGDF.Close;
          qryCPGDF.SQL.Clear;
          qryCPGDF.SQL.Add( ' SELECT DIA FROM TCPG WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          qryCPGDF.SQL.Add( ' AND CODCPG = ' +  QuotedStr( qryCPG.FieldByName( 'CODCPG' ).AsString ) );
          qryCPGDF.Open;

          if I = 0 then
             dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger ) ) ) )
          ELSE
             dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS1' ).AsInteger * ( I + 1 ) ) ) ) ) );
        end
        else
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS1' ).AsString = 'P' ) then
        begin
          if I = 0 then
             dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger )
          ELSE
             dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO1' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS1' ).AsInteger * ( I + 1 ) ) );
        end;

        //CONTAGEMDIAS


        if ( qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger > 0 ) then
        BEGIN
          while not diacorreto do
          begin
            diaSemana := DayOfWeek( dataVencimento );

            if diaSemana = qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger then
               diacorreto := true
            else
               dataVencimento := dataVencimento + 1;
          end;

        END;
        //vencimentos

        idlan := valorAutomatico( 'IDLAN', 'Z' );

        InsertMov('CRMLANCAMENTO', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;CODCCUSTO;HISTORICO;DATACRIACAO;' +
                          'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                          'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                          'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                          'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                          'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDMOV',
                          VarArrayOf( [ fMain.Empresa, qryMov.FieldByName( 'CODFILIAL' ).AsInteger , idlan, qryMov.FieldByName( 'NUMEROMOV' ).AsString+'-'+INTTOSTR( I + 1 ),
                                        0, 0, 1, 0, qryMov.FieldByName( 'CODCCUSTO' ).AsString,
                                        'Parcela no. '+INTTOSTR(I+1) , FormatDateTime('MM/DD/YYYY', trunc(now)),
                                        FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                        FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime)), FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento ) ),
                                        StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        qryMov.FieldByName( 'CODCOLCFO' ).AsInteger, qryMov.FieldByName( 'CODCFO' ).AsString,
                                        qryTMV.FieldByName( 'CODCOLCXA' ).AsInteger, qryTMV.FieldByName( 'CODCXALAN' ).AsString,
                                        qryTMV.FieldByName( 'CODTDOLANDUP' ).AsString, '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                        1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                        0, 0, 0, idmov
                                       ] ) );

      end;
    END;
  END;
  //PAGAMENTO1

//  pagamento 2
  IF qryCPG.FieldByName( 'VALORPAGAMENTO2' ).AsFloat > 0 THEN
  BEGIN
    IF qryCPG.FieldByName( 'QUANTASVEZES2' ).AsInteger > 0 THEN
    BEGIN
    //arredondamento
      if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'D' THEN
         vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO2' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES2' ).AsInteger ), 0 )
      ELSE if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'C' THEN
         vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO2' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES2' ).AsInteger ), 2 )
      ELSE
         vrArredondado := 0;
      //arredondamento

      IF vrArredondado = 0 THEN
         vrParcela  := ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO2' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES2' ).AsInteger )
      ELSE
         vrParcela  := ( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO2' ).AsFloat / 100 ) ) - vrArredondado ) / ( qryCPG.FieldByName( 'QUANTASVEZES2' ).AsInteger -1 ) );
      //quantia de parcelas 1
      FOR I := 0 to qryCPG.FieldByName( 'QUANTASVEZES2' ).AsInteger -1 do
      begin

        if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
             ( I = 0 ) ) then
             vrLancamento := vrArredondado
        else
        if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
             ( I = qryCPG.FieldByName( 'QUANTASVEZES2' ).AsInteger -1 ) ) then
             vrLancamento := vrArredondado
        else
             vrLancamento := vrParcela;

        dia := StrToInt( FormatDateTime( 'DD' , dataBase ) );
        mes := StrToInt( FormatDateTime( 'MM' , dataBase ) );
        ano := StrToInt( FormatDateTime( 'YYYY' , dataBase ) );

        if mes = 12 then
          ano := ano + 1;
        //verifica tipo1  quinzena, ano, mes, dezena
        case qryCPG.FieldByName( 'TIPO2' ).AsInteger OF
        1: diasAdd := 7 - DayOfWeek( dataBase );
        2: diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
        3: begin
           if ( dia >= 1 ) and ( dia <= 15 ) then
           begin
              if mes = 12 THEN
                diasAdd :=  StrToDate( '16/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
              else
                diasAdd :=  StrToDate( '16/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end
           else
           begin
              diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end;

        end;
        4: begin
           if ( dia >= 1 ) and ( dia <= 10 ) then
           begin
              if mes = 12 THEN
                diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
              else
                diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end
           else
           if ( dia >= 11 ) and ( dia <= 20 ) then
           begin
              if mes = 12 THEN
                diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
              else
                diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end
           else
           begin
              diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end;

        end;
        5: begin
          if mes = 12 then
             diasAdd := StrToDate( '01/01/' + IntToStr( ano ) ) - dataBase
          else
             diasAdd := StrToDate( '01/01/' + IntToStr( ano +1 ) ) - dataBase;
        end;
        end;
        //tipo1
        //C - corridos U - ˙teis F - fixo P - Fixos com Prazo
        //acerta vencimentos
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS2' ).AsString = 'C' ) then
        begin
          if I = 0 then
             dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO2' ).AsInteger )
          ELSE
             dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO2' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS2' ).AsInteger * ( I + 1 ) ) );

        end
        else
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS2' ).AsString = 'U' ) then
        begin
          if I = 0 then
          begin
             dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO2' ).AsInteger );
             diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
             dataVencimento := dataVencimento + diasnuteis;
          end
          ELSE
          begin
             dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO2' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS2' ).AsInteger * ( I + 1 ) ) );
             diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
             dataVencimento := dataVencimento + diasnuteis;
          end;
        end
        else
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS2' ).AsString = 'F' ) then
        begin
          qryCPGDF.Close;
          qryCPGDF.SQL.Clear;
          qryCPGDF.SQL.Add( ' SELECT DIA FROM TCPG WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          qryCPGDF.SQL.Add( ' AND CODCPG = ' +  QuotedStr( qryCPG.FieldByName( 'CODCPG' ).AsString ) );
          qryCPGDF.Open;

          if I = 0 then
             dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO2' ).AsInteger ) ) ) )
          ELSE
             dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO2' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS2' ).AsInteger * ( I + 1 ) ) ) ) ) );
        end
        else
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS2' ).AsString = 'P' ) then
        begin
          if I = 0 then
             dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO2' ).AsInteger )
          ELSE
             dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO2' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS2' ).AsInteger * ( I + 1 ) ) );
        end;

        //CONTAGEMDIAS


        if ( qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger > 0 ) then
        BEGIN
          while not diacorreto do
          begin
            diaSemana := DayOfWeek( dataVencimento );

            if diaSemana = qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger then
               diacorreto := true
            else
               dataVencimento := dataVencimento + 1;
          end;

        END;
        //vencimentos

        idlan := valorAutomatico( 'IDLAN', 'Z' );

        InsertMov('CRMLANCAMENTO', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;CODCCUSTO;HISTORICO;DATACRIACAO;' +
                          'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                          'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                          'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                          'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                          'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDMOV',
                          VarArrayOf( [ fMain.Empresa, qryMov.FieldByName( 'CODFILIAL' ).AsInteger , idlan, qryMov.FieldByName( 'NUMEROMOV' ).AsString+'-'+INTTOSTR( I + 1 ),
                                        0, 0, 1, 0, qryMov.FieldByName( 'CODCCUSTO' ).AsString,
                                        'Parcela no. '+INTTOSTR(I+1) , FormatDateTime('MM/DD/YYYY', trunc(now)),
                                        FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                        FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime)), FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento ) ),
                                        StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        qryMov.FieldByName( 'CODCOLCFO' ).AsInteger, qryMov.FieldByName( 'CODCFO' ).AsString,
                                        qryTMV.FieldByName( 'CODCOLCXA' ).AsInteger, qryTMV.FieldByName( 'CODCXALAN' ).AsString,
                                        qryTMV.FieldByName( 'CODTDOLANDUP' ).AsString, '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                        1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                        0, 0, 0, idmov
                                       ] ) );

      end;
    END;
  END;
  //PAGAMENTO2

//  pagamento 3
  IF qryCPG.FieldByName( 'VALORPAGAMENTO3' ).AsFloat > 0 THEN
  BEGIN
    IF qryCPG.FieldByName( 'QUANTASVEZES3' ).AsInteger > 0 THEN
    BEGIN
    //arredondamento
      if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'D' THEN
         vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO3' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES3' ).AsInteger ), 0 )
      ELSE if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'C' THEN
         vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO3' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES3' ).AsInteger ), 2 )
      ELSE
         vrArredondado := 0;
      //arredondamento

      IF vrArredondado = 0 THEN
         vrParcela  := ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO3' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES3' ).AsInteger )
      ELSE
         vrParcela  := ( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO3' ).AsFloat / 100 ) ) - vrArredondado ) / ( qryCPG.FieldByName( 'QUANTASVEZES3' ).AsInteger -1 ) );
      //quantia de parcelas 1
      FOR I := 0 to qryCPG.FieldByName( 'QUANTASVEZES3' ).AsInteger -1 do
      begin

        if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
             ( I = 0 ) ) then
             vrLancamento := vrArredondado
        else
        if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
             ( I = qryCPG.FieldByName( 'QUANTASVEZES3' ).AsInteger -1 ) ) then
             vrLancamento := vrArredondado
        else
             vrLancamento := vrParcela;

        dia := StrToInt( FormatDateTime( 'DD' , dataBase ) );
        mes := StrToInt( FormatDateTime( 'MM' , dataBase ) );
        ano := StrToInt( FormatDateTime( 'YYYY' , dataBase ) );

        if mes = 12 then
          ano := ano + 1;
        //verifica tipo1  quinzena, ano, mes, dezena
        case qryCPG.FieldByName( 'TIPO3' ).AsInteger OF
        1: diasAdd := 7 - DayOfWeek( dataBase );
        2: diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
        3: begin
           if ( dia >= 1 ) and ( dia <= 15 ) then
           begin
              if mes = 12 THEN
                diasAdd :=  StrToDate( '16/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
              else
                diasAdd :=  StrToDate( '16/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end
           else
           begin
              diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end;

        end;
        4: begin
           if ( dia >= 1 ) and ( dia <= 10 ) then
           begin
              if mes = 12 THEN
                diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
              else
                diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end
           else
           if ( dia >= 11 ) and ( dia <= 20 ) then
           begin
              if mes = 12 THEN
                diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
              else
                diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end
           else
           begin
              diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end;

        end;
        5: begin
          if mes = 12 then
             diasAdd := StrToDate( '01/01/' + IntToStr( ano ) ) - dataBase
          else
             diasAdd := StrToDate( '01/01/' + IntToStr( ano +1 ) ) - dataBase;
        end;
        end;
        //tipo1
        //C - corridos U - ˙teis F - fixo P - Fixos com Prazo
        //acerta vencimentos
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS3' ).AsString = 'C' ) then
        begin
          if I = 0 then
             dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO3' ).AsInteger )
          ELSE
             dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO3' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS3' ).AsInteger * ( I + 1 ) ) );

        end
        else
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS3' ).AsString = 'U' ) then
        begin
          if I = 0 then
          begin
             dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO3' ).AsInteger );
             diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
             dataVencimento := dataVencimento + diasnuteis;
          end
          ELSE
          begin
             dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO3' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS3' ).AsInteger * ( I + 1 ) ) );
             diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
             dataVencimento := dataVencimento + diasnuteis;
          end;
        end
        else
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS3' ).AsString = 'F' ) then
        begin
          qryCPGDF.Close;
          qryCPGDF.SQL.Clear;
          qryCPGDF.SQL.Add( ' SELECT DIA FROM TCPG WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          qryCPGDF.SQL.Add( ' AND CODCPG = ' +  QuotedStr( qryCPG.FieldByName( 'CODCPG' ).AsString ) );
          qryCPGDF.Open;

          if I = 0 then
             dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO3' ).AsInteger ) ) ) )
          ELSE
             dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO3' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS3' ).AsInteger * ( I + 1 ) ) ) ) ) );
        end
        else
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS3' ).AsString = 'P' ) then
        begin
          if I = 0 then
             dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO3' ).AsInteger )
          ELSE
             dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO3' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS3' ).AsInteger * ( I + 1 ) ) );
        end;

        //CONTAGEMDIAS


        if ( qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger > 0 ) then
        BEGIN
          while not diacorreto do
          begin
            diaSemana := DayOfWeek( dataVencimento );

            if diaSemana = qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger then
               diacorreto := true
            else
               dataVencimento := dataVencimento + 1;
          end;

        END;
        //vencimentos

        idlan := valorAutomatico( 'IDLAN', 'Z' );

        InsertMov('CRMLANCAMENTO', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;CODCCUSTO;HISTORICO;DATACRIACAO;' +
                          'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                          'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                          'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                          'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                          'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDMOV',
                          VarArrayOf( [ fMain.Empresa, qryMov.FieldByName( 'CODFILIAL' ).AsInteger , idlan, qryMov.FieldByName( 'NUMEROMOV' ).AsString+'-'+INTTOSTR( I + 1 ),
                                        0, 0, 1, 0, qryMov.FieldByName( 'CODCCUSTO' ).AsString,
                                        'Parcela no. '+INTTOSTR(I+1) , FormatDateTime('MM/DD/YYYY', trunc(now)),
                                        FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                        FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime)), FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento ) ),
                                        StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        qryMov.FieldByName( 'CODCOLCFO' ).AsInteger, qryMov.FieldByName( 'CODCFO' ).AsString,
                                        qryTMV.FieldByName( 'CODCOLCXA' ).AsInteger, qryTMV.FieldByName( 'CODCXALAN' ).AsString,
                                        qryTMV.FieldByName( 'CODTDOLANDUP' ).AsString, '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                        1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                        0, 0, 0, idmov
                                       ] ) );

      end;
    END;
  END;
  //PAGAMENTO3

//  pagamento 4
  IF qryCPG.FieldByName( 'VALORPAGAMENTO4' ).AsFloat > 0 THEN
  BEGIN
    IF qryCPG.FieldByName( 'QUANTASVEZES4' ).AsInteger > 0 THEN
    BEGIN
    //arredondamento
      if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'D' THEN
         vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO4' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES4' ).AsInteger ), 0 )
      ELSE if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'C' THEN
         vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO4' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES4' ).AsInteger ), 2 )
      ELSE
         vrArredondado := 0;
      //arredondamento

      IF vrArredondado = 0 THEN
         vrParcela  := ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO4' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES4' ).AsInteger )
      ELSE
         vrParcela  := ( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO4' ).AsFloat / 100 ) ) - vrArredondado ) / ( qryCPG.FieldByName( 'QUANTASVEZES4' ).AsInteger -1 ) );
      //quantia de parcelas 1
      FOR I := 0 to qryCPG.FieldByName( 'QUANTASVEZES4' ).AsInteger -1 do
      begin

        if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
             ( I = 0 ) ) then
             vrLancamento := vrArredondado
        else
        if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
             ( I = qryCPG.FieldByName( 'QUANTASVEZES4' ).AsInteger -1 ) ) then
             vrLancamento := vrArredondado
        else
             vrLancamento := vrParcela;

        dia := StrToInt( FormatDateTime( 'DD' , dataBase ) );
        mes := StrToInt( FormatDateTime( 'MM' , dataBase ) );
        ano := StrToInt( FormatDateTime( 'YYYY' , dataBase ) );

        if mes = 12 then
          ano := ano + 1;
        //verifica tipo1  quinzena, ano, mes, dezena
        case qryCPG.FieldByName( 'TIPO4' ).AsInteger OF
        1: diasAdd := 7 - DayOfWeek( dataBase );
        2: diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
        3: begin
           if ( dia >= 1 ) and ( dia <= 15 ) then
           begin
              if mes = 12 THEN
                diasAdd :=  StrToDate( '16/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
              else
                diasAdd :=  StrToDate( '16/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end
           else
           begin
              diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end;

        end;
        4: begin
           if ( dia >= 1 ) and ( dia <= 10 ) then
           begin
              if mes = 12 THEN
                diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
              else
                diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end
           else
           if ( dia >= 11 ) and ( dia <= 20 ) then
           begin
              if mes = 12 THEN
                diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
              else
                diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end
           else
           begin
              diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end;

        end;
        5: begin
          if mes = 12 then
             diasAdd := StrToDate( '01/01/' + IntToStr( ano ) ) - dataBase
          else
             diasAdd := StrToDate( '01/01/' + IntToStr( ano +1 ) ) - dataBase;
        end;
        end;
        //tipo1
        //C - corridos U - ˙teis F - fixo P - Fixos com Prazo
        //acerta vencimentos
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS4' ).AsString = 'C' ) then
        begin
          if I = 0 then
             dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO4' ).AsInteger )
          ELSE
             dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO4' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS4' ).AsInteger * ( I + 1 ) ) );

        end
        else
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS4' ).AsString = 'U' ) then
        begin
          if I = 0 then
          begin
             dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO4' ).AsInteger );
             diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
             dataVencimento := dataVencimento + diasnuteis;
          end
          ELSE
          begin
             dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO4' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS4' ).AsInteger * ( I + 1 ) ) );
             diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
             dataVencimento := dataVencimento + diasnuteis;
          end;
        end
        else
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS4' ).AsString = 'F' ) then
        begin
          qryCPGDF.Close;
          qryCPGDF.SQL.Clear;
          qryCPGDF.SQL.Add( ' SELECT DIA FROM TCPG WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          qryCPGDF.SQL.Add( ' AND CODCPG = ' +  QuotedStr( qryCPG.FieldByName( 'CODCPG' ).AsString ) );
          qryCPGDF.Open;

          if I = 0 then
             dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO4' ).AsInteger ) ) ) )
          ELSE
             dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO4' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS4' ).AsInteger * ( I + 1 ) ) ) ) ) );
        end
        else
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS4' ).AsString = 'P' ) then
        begin
          if I = 0 then
             dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO4' ).AsInteger )
          ELSE
             dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO4' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS4' ).AsInteger * ( I + 1 ) ) );
        end;

        //CONTAGEMDIAS


        if ( qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger > 0 ) then
        BEGIN
          while not diacorreto do
          begin
            diaSemana := DayOfWeek( dataVencimento );

            if diaSemana = qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger then
               diacorreto := true
            else
               dataVencimento := dataVencimento + 1;
          end;

        END;
        //vencimentos

        idlan := valorAutomatico( 'IDLAN', 'Z' );

        InsertMov('CRMLANCAMENTO', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;CODCCUSTO;HISTORICO;DATACRIACAO;' +
                          'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                          'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                          'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                          'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                          'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDMOV',
                          VarArrayOf( [ fMain.Empresa, qryMov.FieldByName( 'CODFILIAL' ).AsInteger , idlan, qryMov.FieldByName( 'NUMEROMOV' ).AsString+'-'+INTTOSTR( I + 1 ),
                                        0, 0, 1, 0, qryMov.FieldByName( 'CODCCUSTO' ).AsString,
                                        'Parcela no. '+INTTOSTR(I+1) , FormatDateTime('MM/DD/YYYY', trunc(now)),
                                        FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                        FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime)), FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento ) ),
                                        StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        qryMov.FieldByName( 'CODCOLCFO' ).AsInteger, qryMov.FieldByName( 'CODCFO' ).AsString,
                                        qryTMV.FieldByName( 'CODCOLCXA' ).AsInteger, qryTMV.FieldByName( 'CODCXALAN' ).AsString,
                                        qryTMV.FieldByName( 'CODTDOLANDUP' ).AsString, '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                        1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                        0, 0, 0, idmov
                                       ] ) );

      end;
    END;
  END;
  //PAGAMENTO4

  //  pagamento 5
  IF qryCPG.FieldByName( 'VALORPAGAMENTO5' ).AsFloat > 0 THEN
  BEGIN
    IF qryCPG.FieldByName( 'QUANTASVEZES5' ).AsInteger > 0 THEN
    BEGIN
    //arredondamento
      if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'D' THEN
         vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO5' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES5' ).AsInteger ), 0 )
      ELSE if qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString = 'C' THEN
         vrArredondado := RoundTo( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO5' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES5' ).AsInteger ), 2 )
      ELSE
         vrArredondado := 0;
      //arredondamento

      IF vrArredondado = 0 THEN
         vrParcela  := ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO5' ).AsFloat / 100 ) ) / qryCPG.FieldByName( 'QUANTASVEZES5' ).AsInteger )
      ELSE
         vrParcela  := ( ( ( qryMov.FieldByName( 'VALORLIQUIDO' ).AsFloat * ( qryCPG.FieldByName( 'VALORPAGAMENTO5' ).AsFloat / 100 ) ) - vrArredondado ) / ( qryCPG.FieldByName( 'QUANTASVEZES5' ).AsInteger -1 ) );
      //quantia de parcelas 1
      FOR I := 0 to qryCPG.FieldByName( 'QUANTASVEZES5' ).AsInteger -1 do
      begin

        if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
             ( I = 0 ) ) then
             vrLancamento := vrArredondado
        else
        if ( ( qryCPG.FieldByName( 'ARREDDEZOUCENT' ).AsString <> 'N' ) and ( qryCPG.FieldByName( 'ARREDPRIMOUULT' ).AsString = 'P' ) and
             ( I = qryCPG.FieldByName( 'QUANTASVEZES5' ).AsInteger -1 ) ) then
             vrLancamento := vrArredondado
        else
             vrLancamento := vrParcela;

        dia := StrToInt( FormatDateTime( 'DD' , dataBase ) );
        mes := StrToInt( FormatDateTime( 'MM' , dataBase ) );
        ano := StrToInt( FormatDateTime( 'YYYY' , dataBase ) );

        if mes = 12 then
          ano := ano + 1;
        //verifica tipo1  quinzena, ano, mes, dezena
        case qryCPG.FieldByName( 'TIPO5' ).AsInteger OF
        1: diasAdd := 7 - DayOfWeek( dataBase );
        2: diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
        3: begin
           if ( dia >= 1 ) and ( dia <= 15 ) then
           begin
              if mes = 12 THEN
                diasAdd :=  StrToDate( '16/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
              else
                diasAdd :=  StrToDate( '16/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end
           else
           begin
              diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end;

        end;
        4: begin
           if ( dia >= 1 ) and ( dia <= 10 ) then
           begin
              if mes = 12 THEN
                diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
              else
                diasAdd :=  StrToDate( '11/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end
           else
           if ( dia >= 11 ) and ( dia <= 20 ) then
           begin
              if mes = 12 THEN
                diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano - 1 ) ) - dataBase
              else
                diasAdd :=  StrToDate( '21/' + IntToStr( mes ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end
           else
           begin
              diasAdd :=  StrToDate( '01/' + IntToStr( mes + 1 ) +  '/' + IntToStr( ano ) ) - dataBase ;
           end;

        end;
        5: begin
          if mes = 12 then
             diasAdd := StrToDate( '01/01/' + IntToStr( ano ) ) - dataBase
          else
             diasAdd := StrToDate( '01/01/' + IntToStr( ano +1 ) ) - dataBase;
        end;
        end;
        //tipo1
        //C - corridos U - ˙teis F - fixo P - Fixos com Prazo
        //acerta vencimentos
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS5' ).AsString = 'C' ) then
        begin
          if I = 0 then
             dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO5' ).AsInteger )
          ELSE
             dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO5' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS5' ).AsInteger * ( I + 1 ) ) );

        end
        else
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS5' ).AsString = 'U' ) then
        begin
          if I = 0 then
          begin
             dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO5' ).AsInteger );
             diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
             dataVencimento := dataVencimento + diasnuteis;
          end
          ELSE
          begin
             dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO5' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS5' ).AsInteger * ( I + 1 ) ) );
             diasnuteis := Dias_N_Uteis( dataBase, dataVencimento );
             dataVencimento := dataVencimento + diasnuteis;
          end;
        end
        else
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS5' ).AsString = 'F' ) then
        begin
          qryCPGDF.Close;
          qryCPGDF.SQL.Clear;
          qryCPGDF.SQL.Add( ' SELECT DIA FROM TCPG WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          qryCPGDF.SQL.Add( ' AND CODCPG = ' +  QuotedStr( qryCPG.FieldByName( 'CODCPG' ).AsString ) );
          qryCPGDF.Open;

          if I = 0 then
             dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO5' ).AsInteger ) ) ) )
          ELSE
             dataVencimento := StrToDate( qryCPGDF.FieldByName( 'DIA' ).AsString + '/' + FormatDateTime( 'MM/YYYY' , TRUNC( ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO5' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS5' ).AsInteger * ( I + 1 ) ) ) ) ) );
        end
        else
        if ( qryCPG.FieldByName( 'CONTAGEMDIAS5' ).AsString = 'P' ) then
        begin
          if I = 0 then
             dataVencimento := ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO5' ).AsInteger )
          ELSE
             dataVencimento := ( ( ( dataBase + trunc( diasAdd ) ) + qryCPG.FieldByName( 'PRAZO5' ).AsInteger ) * ( qryCPG.FieldByName( 'PERIODOEMDIAS5' ).AsInteger * ( I + 1 ) ) );
        end;

        //CONTAGEMDIAS


        if ( qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger > 0 ) then
        BEGIN
          while not diacorreto do
          begin
            diaSemana := DayOfWeek( dataVencimento );

            if diaSemana = qryCPG.FieldByName( 'DIASVENCSEMANA' ).AsInteger then
               diacorreto := true
            else
               dataVencimento := dataVencimento + 1;
          end;

        END;
        //vencimentos

        idlan := valorAutomatico( 'IDLAN', 'Z' );

        InsertMov('CRMLANCAMENTO', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;CODCCUSTO;HISTORICO;DATACRIACAO;' +
                          'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                          'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                          'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                          'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                          'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDMOV',
                          VarArrayOf( [ fMain.Empresa, qryMov.FieldByName( 'CODFILIAL' ).AsInteger , idlan, qryMov.FieldByName( 'NUMEROMOV' ).AsString+'-'+INTTOSTR( I + 1 ),
                                        0, 0, 1, 0, qryMov.FieldByName( 'CODCCUSTO' ).AsString,
                                        'Parcela no. '+INTTOSTR(I+1) , FormatDateTime('MM/DD/YYYY', trunc(now)),
                                        FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento )  ),
                                        FormatDateTime('MM/DD/YYYY', trunc(qryMov.FieldByName( 'DATAEMISSAO' ).AsDateTime)), FormatDateTime('MM/DD/YYYY', TRUNC( dataVencimento ) ),
                                        StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        StringReplace(StringReplace(FloatToStr(vrLancamento), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        qryMov.FieldByName( 'CODCOLCFO' ).AsInteger, qryMov.FieldByName( 'CODCFO' ).AsString,
                                        qryTMV.FieldByName( 'CODCOLCXA' ).AsInteger, qryTMV.FieldByName( 'CODCXALAN' ).AsString,
                                        qryTMV.FieldByName( 'CODTDOLANDUP' ).AsString, '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                        1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                        0, 0, 0, idmov
                                       ] ) );

      end;
    END;
  END;
  //PAGAMENTO5


end;

function PegaCodidoTransportadora(Codigo: String): String;
var qAuxiliar, qTransportadora : TQuery;
begin
  try
    qTransportadora := TQuery.Create(nil);
    qTransportadora.DatabaseName := dmEmbracal.dbIB.DatabaseName;

    qAuxiliar := TQuery.Create(nil);
    qAuxiliar.DatabaseName := DM.CRM.DatabaseName;

    with DM do
    begin
      Result := '0';

      qAuxiliar.Close;
      qAuxiliar.SQL.Clear;
      qAuxiliar.SQL.Add(' SELECT CGC FROM TTRA WHERE CODTRA = ' + QuotedStr(Codigo) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      qAuxiliar.Open;

      if not qAuxiliar.IsEmpty then
      begin
        qTransportadora.Close;
        qTransportadora.SQL.Clear;
        qTransportadora.SQL.Add(' SELECT TRANCOD FROM TRANSPORTADOR WHERE TRANCNPJ = ' + QuotedStr(qAuxiliar.FieldByName('CGC').AsString));
        qTransportadora.Open;

        if not qTransportadora.IsEmpty then
          Result := qTransportadora.FieldByName('TRANCOD').AsString
        else
          Result := '0';
      end
      else
        Result := '0';
    end;

    qTransportadora.Free;
    qAuxiliar.Free;
  except
    qTransportadora.Free;
    qAuxiliar.Free;
    Result := '0';
  end;
end;

function enviabasefora( usuario: string; dataenvio: TDatetime ):String;
var aux: string;
    qConsulta : TQuery;
begin
  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT * FROM FCFO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' AND CODCFO NOT IN ( SELECT CODCFO FROM FCFOCENTRALIZADO CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qConsulta.SQL.Add( ' ) ' );
  qConsulta.Open;

  while not qConsulta.Eof do
  begin
    aux := ' INSERT INTO FCFO ( '

    qConsulta.Next;
  end;
end;

end.





