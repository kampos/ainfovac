CREATE TABLE parcelas ( catastro VARCHAR(50) NOT NULL , nome TEXT, provincia TEXT, municipio TEXT, localizacion TEXT, clase TEXT, participacion TEXT, intensidad TEXT, uso TEXT, superficiem FLOAT8, superficiehas FLOAT8, subparcelas TEXT, clasecultivo TEXT, PRIMARY KEY (catastro));

CREATE TABLE fertilizacion ( id INT4 NOT NULL , cultivo TEXT, data DATETIME, produto TEXT, unidades FLOAT8, coste FLOAT8, totalcoste FLOAT8, estado TEXT, tipo TEXT, superficie TEXT, kg FLOAT8, n FLOAT8, po FLOAT8, ko FLOAT8, mg FLOAT8, ca FLOAT8, outros FLOAT8, PRIMARY KEY (id) );

CREATE TABLE fitosanitarios ( id INT4 NOT NULL , cultivo TEXT, data DATETIME, produto TEXT, unidades FLOAT8, prezo FLOAT8, totalcoste FLOAT8, estado TEXT, praga TEXT, tratamento TEXT, superficie FLOAT8, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE maquinariacultivos ( id INT4 NOT NULL , cultivo TEXT, data DATETIME, maquinaria TEXT, uds FLOAT8, prezo FLOAT8, coste FLOAT8, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE personal ( id INT4 NOT NULL , cultivo TEXT, data DATETIME, traballador TEXT, uds FLOAT8, prezo FLOAT8, coste FLOAT8, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE outros ( id INT4 NOT NULL , cultivo TEXT, data DATETIME, producto TEXT, uds FLOAT8, prezo FLOAT8, coste FLOAT8, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE tipocultivo ( id INT4 NOT NULL , tipo TEXT, PRIMARY KEY (id) );

CREATE TABLE semillas ( id INT4 NOT NULL , cultivo TEXT, data DATETIME, producto TEXT, uds FLOAT8, prezo FLOAT8, coste FLOAT8, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE cultivos ( id INT4 NOT NULL , tipo TEXT, descricion TEXT, datainicio DATETIME, datafin DATETIME, superficie FLOAT8, regadio FLOAT8, producion FLOAT8, costehectarea FLOAT8, productividad FLOAT8, costeporunidad FLOAT8, cerrado BOOL, codproduto TEXT, PRIMARY KEY (id) );

CREATE TABLE cultivoparcela ( id INT4 NOT NULL , codcultivo INT4, parcela TEXT, PRIMARY KEY (id) );


CREATE TABLE celo ( id INT4 NOT NULL , data DATETIME, codigo TEXT, causa TEXT, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE embrions ( id INT4 NOT NULL , data DATETIME, codigo TEXT, toro TEXT, tecnico TEXT, mai TEXT, donante INT4, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE parto ( id INT4 NOT NULL , data DATETIME, codigo TEXT, estado TEXT, sexo TEXT, numerocrias TEXT, futuro TEXT, futuroventa TEXT, problemas TEXT, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE secado ( id INT4 NOT NULL , data DATETIME, codigo TEXT, causa TEXT, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE inseminacion ( id INT4 NOT NULL , data DATETIME, codigo TEXT, toro TEXT, tecnico TEXT, dosis TEXT, observacions TEXT, data_parto DATETIME, PRIMARY KEY (id) );

CREATE TABLE aborto ( id INT4 NOT NULL , data DATETIME, codigo TEXT, parto BOOL, novociclo BOOL, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE diagnostico ( id INT4 NOT NULL , data DATETIME, codigo TEXT, resultado TEXT, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE lactacion ( id INT4 NOT NULL , crotal TEXT, fnacimiento TEXT, fparto TEXT, np FLOAT8, ano FLOAT8, mes FLOAT8, nc FLOAT8, leite FLOAT8, g FLOAT8, p FLOAT8, l FLOAT8, rcs FLOAT8, dias FLOAT8, leac FLOAT8, gac FLOAT8, pac FLOAT8, lac FLOAT8, nome TEXT, PRIMARY KEY (id) );

CREATE TABLE amortizacions ( id INT4 NOT NULL , codigo TEXT, ano INT4, amortizacion FLOAT8, PRIMARY KEY (id) );

CREATE TABLE baixas ( id INT4 NOT NULL , data DATETIME, codigo TEXT, tipobaixa TEXT, causabaixa TEXT, peso INT4, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE gando ( codigo VARCHAR(50) NOT NULL , nome TEXT, rexistro TEXT, data_nacemento DATETIME, comentarios TEXT, morfoloxia INT4, num_partos INT4, data_baixa DATETIME, causa_baixa TEXT, foto TEXT, foto2 TEXT, pai TEXT, nai TEXT, paiabo TEXT, paiaboa TEXT, naiabo TEXT, naiaboa TEXT, valor_actual FLOAT8, anos_amortizacion INT4, conafe TEXT, PRIMARY KEY (codigo));

CREATE TABLE amortizaanimais ( id INT4 NOT NULL , codigo TEXT, ano INT4, amortizacion FLOAT8, PRIMARY KEY (id) );

CREATE TABLE tratamento ( id INT4 NOT NULL , data DATETIME, codigo TEXT, causa TEXT, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE supresion ( id INT4 NOT NULL , codigo TEXT, data DATETIME, tipo TEXT, dias INT4, PRIMARY KEY (id) );

CREATE TABLE racionamento ( id VARCHAR(50) NOT NULL , nomeracionamento TEXT, codigo INT4, descripcion TEXT, costeunitario FLOAT8, porcentaxe FLOAT8, kg FLOAT8, kgmatseca FLOAT8, coste FLOAT8,  PRIMARY KEY (id) );


CREATE TABLE gastosfinanceiros ( id INT4 NOT NULL , data DATETIME, descripcion TEXT, importe FLOAT8, observacions TEXT, capital Float, PRIMARY KEY (id) );

CREATE TABLE instalacions ( id INT4 NOT NULL , descripcion TEXT, anocompra INT4, valoractual FLOAT8, vidautil INT4, valorresidual FLOAT8, periodoamortizacion INT4, amortizacionanual FLOAT8, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE maquinaria ( id INT4 NOT NULL , clasificacion TEXT, descripcion TEXT, identificador TEXT, ano_compra INT4, valor_adquisicion FLOAT8, vida_util FLOAT8, anchura_traballo FLOAT8, superficie_traballo_ano FLOAT8, hora_uso_anual FLOAT8, potencia_nominal FLOAT8, prezo_combustible FLOAT8, prezo_lubricante FLOAT8, tipo_interes FLOAT8, traballador TEXT, traccion TEXT, coste_total_hora FLOAT8, coste_total_ha FLOAT8, coste_total_anual FLOAT8, amortizacionanual FLOAT8, PRIMARY KEY (id) );

CREATE TABLE nominas ( id INT4 NOT NULL , dni TEXT, ano INT4, mes INT4, base FLOAT8, ss FLOAT8, total FLOAT8, PRIMARY KEY (id) );

CREATE TABLE seguros ( id INT4 NOT NULL , data DATETIME, descripcion TEXT, importe FLOAT8, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE tributos ( id INT4 NOT NULL , data DATETIME, descripcion TEXT, organismo TEXT, importe FLOAT8, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE persoal ( id VARCHAR(50) NOT NULL , nome TEXT, apelidos TEXT, datanacemento DATETIME, nacionalidade TEXT, direccion TEXT, tlf TEXT, dataalta DATETIME, databaixa DATETIME, salario FLOAT8, ss FLOAT8, total FLOAT8, xornada FLOAT8, costehora FLOAT8, PRIMARY KEY (id) );

CREATE TABLE arrendamentos ( id INT4 NOT NULL , tipo TEXT, descripcion TEXT, data_inicio DATETIME, data_fin DATETIME, uds FLOAT8, costeunitario FLOAT8, total FLOAT8, PRIMARY KEY (id) );


CREATE TABLE outrosingresos ( id INT4 NOT NULL , data DATETIME, descripcion TEXT, importe FLOAT8, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE cobros ( cod_factura VARCHAR(50) NOT NULL , data_emision DATETIME, data_cobro DATETIME, cobrado BOOL, data_cobrado DATETIME, cantidad FLOAT8,PRIMARY KEY (cod_factura) );

CREATE TABLE pagos ( cod_factura VARCHAR(50) NOT NULL , data_emision DATETIME, data_pago DATETIME, pagado BOOL, data_pagado DATETIME, cantidad FLOAT8, PRIMARY KEY (cod_factura) );

CREATE TABLE proovedor ( dni VARCHAR(50) NOT NULL , razon_social TEXT, nome TEXT, apelidos TEXT, rua TEXT, numero TEXT, cp TEXT, poboacion TEXT, provincia TEXT, tlf TEXT, tlf2 TEXT, web TEXT, email TEXT, contacto TEXT, PRIMARY KEY (dni));


CREATE TABLE cuentas ( id VARCHAR(50) NOT NULL , nome TEXT, raiz TEXT );

CREATE TABLE lineafactura ( id VARCHAR(50) NOT NULL , pedido TEXT, codigo TEXT, descripcion TEXT, uds FLOAT8, prezo FLOAT8, total FLOAT8, conta TEXT, PRIMARY KEY (id) );

CREATE TABLE lineapedido ( id VARCHAR(50) NOT NULL , pedido TEXT, codigo TEXT, descripcion TEXT, uds FLOAT8, prezo FLOAT8, total FLOAT8, conta TEXT , PRIMARY KEY (id));

CREATE TABLE lineaventas ( id VARCHAR(50) NOT NULL , factura TEXT, codigo TEXT, descripcion TEXT, uds FLOAT8, prezo FLOAT8, total FLOAT8, conta TEXT, PRIMARY KEY (id) );

CREATE TABLE subvencions ( id INT4 NOT NULL , data DATETIME, descripcion TEXT, importe FLOAT8, observacions TEXT, PRIMARY KEY (id) );

CREATE TABLE facturas ( pedido VARCHAR(50) NOT NULL , pedido_proovedor TEXT, data DATETIME, proovedor TEXT, ive FLOAT8, subtotal FLOAT8, total FLOAT8, retencion FLOAT8,PRIMARY KEY (pedido) );

CREATE TABLE pedidos ( pedido VARCHAR(50) NOT NULL , pedido_proovedor TEXT, data DATETIME, proovedor TEXT, ive FLOAT8, subtotal FLOAT8, total FLOAT8, facturado BOOL, retencion FLOAT8, PRIMARY KEY (pedido) );

CREATE TABLE cliente ( dni VARCHAR(50) NOT NULL , razon_social TEXT, nome TEXT, apelidos TEXT, rua TEXT, numero TEXT, cp TEXT, poboacion TEXT, provincia TEXT, tlf TEXT, tlf2 TEXT, web TEXT, email TEXT, contacto TEXT,  PRIMARY KEY (dni));

CREATE TABLE ventas ( factura VARCHAR(50) NOT NULL , data DATETIME, cliente TEXT, ive FLOAT8, subtotal FLOAT8, total FLOAT8, cobrado BOOL, retencion FLOAT8,  PRIMARY KEY (factura) );

CREATE TABLE productos ( id VARCHAR(50) NOT NULL , nome TEXT, prezo FLOAT8, stock FLOAT8, ive FLOAT8, conta TEXT, observacions TEXT, stockminimo FLOAT8,  PRIMARY KEY (id) );

CREATE TABLE asignacions ( codigo VARCHAR(50) NOT NULL , grupo TEXT,  PRIMARY KEY (codigo));

CREATE TABLE grupos ( id INT4 NOT NULL , nome TEXT, PRIMARY KEY (id) );


CREATE TABLE tratamentos ( id INT4 NOT NULL , codigo TEXT, data DATETIME, descripcion TEXT, hora TEXT, coste FLOAT8, PRIMARY KEY (id) );


CREATE TABLE crotais ( codigo VARCHAR(50) NOT NULL , sl1 INT4, sl2 INT4, sl3 INT4, sl4 INT4, sl5 INT4, sl6 INT4, sl7 INT4, sl8 INT4, sl9 INT4, sl10 INT4, sl11 INT4, sl12 INT4, sl13 INT4, sl14 INT4, sl15 INT4, sl16 INT4, sl17 INT4, sl18 INT4, sl19 INT4, sl20 INT4, sl21 INT4, sl22 INT4, estructura FLOAT8, grupa FLOAT8, estructuraleiteira FLOAT8, sistemamamario FLOAT8, patapes FLOAT8, calificacionfinal FLOAT8, defectos TEXT, calificador TEXT, PRIMARY KEY (codigo) );

CREATE TABLE paso ( texto VARCHAR(50) NOT NULL , dato FLOAT8, PRIMARY KEY (texto) );

CREATE TABLE toros ( codigo VARCHAR(50) NOT NULL , nome TEXT, descripcion TEXT, numero_fillas INT4, numero_fillos INT4, lpi FLOAT8, leite FLOAT8, grasa FLOAT8, proteina FLOAT8, facilidade_parto FLOAT8, velocidade_ordeno FLOAT8, fertilidade FLOAT8, celulas_somaticas FLOAT8, vida_no_rebano FLOAT8, conformacion FLOAT8, fortaleza_leiteira FLOAT8, sistema_mamario FLOAT8, membros_aplomos FLOAT8, grupa FLOAT8, estatura FLOAT8, pai TEXT, nai TEXT, campo1 TEXT, campo2 TEXT, PRIMARY KEY (codigo) );

CREATE TABLE valor_residual ( ano INT4 NOT NULL , grupo1 FLOAT8, grupo2 FLOAT8, grupo3 FLOAT8, grupo4 FLOAT8, PRIMARY KEY (ano) );

CREATE TABLE coef_carga ( maquina VARCHAR(50) NOT NULL , valor FLOAT8, PRIMARY KEY (maquina) );

CREATE TABLE maquinariacoeficientes ( id INT4 NOT NULL , maquina TEXT, gvr FLOAT8, rf1 FLOAT8, rf2 FLOAT8, vu FLOAT8, vl FLOAT8, re FLOAT8, cm INT4, PRIMARY KEY (id) );

CREATE TABLE parcelasabono ( id INT4 NOT NULL , parcela TEXT, data TEXT, fosforo FLOAT8, potasio FLOAT8, potasio_cmol FLOAT8, calcio_cmol FLOAT8, magnesio_cmol FLOAT8, sodio_cmol FLOAT8, aluminio_cmol FLOAT8, textura TEXT, tipoabonon FLOAT8, tipoabonop FLOAT8, tipoabonok FLOAT8, PRIMARY KEY (id) );

CREATE TABLE incidencias ( id INT4 NOT NULL , codigo TEXT, data DATETIME, incidencia TEXT, idreal TEXT, PRIMARY KEY (id) );


