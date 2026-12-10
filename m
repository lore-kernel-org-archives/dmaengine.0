Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898155;
	b=sIAD8sE1BaHRfoIs5zhvk0zVSWN0LmkdlL6u8BL52Zl1GRHFPiQd2xyAc4/3deT++erj
	 x5fOudhVLiCC5Rsouh/LQA1yJ1oGgg4fCGuJyWJSYNaNSbxinu+ck3Zhrfm9cqRrBOMSM
	 uuSsWveIfUmZY57gWu/QOqD/p80rvPfh/KX4xcUUtge/+eqtgHQ45GaQOgowMB7FBNqJs
	 w55htUTNTOQDp4rlqYSVcl3nUiCdzF/5rgHH7KMHTcX3Ytfw3uwz0Y2CMfNvdYOM180Wy
	 8hWuu13/29uQH3VQ/H/5jj4XKh+JK5q27CFeGek0+qLUGIBIZuhem9NWG56QPJo3QGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898155;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=HYKvHsQlXdfgCvghUZ9Y7GvY8SO9Qr3D+og5P0IY01U=;
	b=QSuo+W9+UKWevbt+/iP2l6D7V5OK3V5g90mgzYxS3JSl5+HYTqUs/U3FrHJ5koyZX8Tf
	 fBiLmxyTJLnexQNq6eAYT6BNTtnbVXVR81lnG+qddmLgTSWGlaXQFU/Vz6ePF6bsQdeTA
	 BHRguF23qhiGuHEcEuQQmqcbe4bxfvtTH9+lzIfN/opcoSEVJaeQ7O+SwS83JGdIAs9P7
	 Vuwqv4ZLQIEDwHYVFa9aEjNZxzBd/QZIe7qCPA3krK6uwoL6Qp9fGq4DoHe4Kp6JJb32y
	 Aw1/3Y0VW+lcik41CXNNzdmIfZTcmEYIosdXlVvbfCf34Hvf3dIXepFkm4ubg3OZsWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fKRg1ArL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.21
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010021.outbound.protection.outlook.com [52.101.228.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EFC606A31A;
	Thu, 10 Dec 2026 10:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93EFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fKRg1ArL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L6tqWY0AFMsqvw2JLMwCEhT9us31xSEgGFT8o7jTKufn/UA8DybpOWAkVu3pEy9AJ+t7e7UwSfw9Q8vbArcFWV2KxoH3/n9U9R3278Ues+xtxg+JAh3XoXb9ieiU1MH61TGF7WMsBZFlZ+A4pj9N0Y8xEldFhW/fpqqpc/aEu0j7uWoLKLf0IC5DWDk5ITroptK+HYWbrHAzAaMZZe45QzkyjD1gJwxQlFDjRkookRNWwWSmsc5xqRIknjvZBC+wpyi+Fsve8fz6Iav11SsAD8o5hI2lW+6t/k2MERXykHUid8tjPckWmC+cnjthj6D+0LyLJS5sws7nXB+h3PiLAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HYKvHsQlXdfgCvghUZ9Y7GvY8SO9Qr3D+og5P0IY01U=;
 b=mlnpSZGg4ppr53WlRY8/zBETu5TFWJ1WiA1XUcV9NBOee1OnNQCCbmWPFgFmXyf8zZmbxSyzSHG3Ofae6KPb8FxJVxrn4cuJCjqDNZkpNqAMRhbLTkDnC+95ODMiRoIGGJZzmvY0e0OsqC5i+GQHGCLF3WeKBAUii/azZBT1sCupjQJSHkL++yh+y0UUq4vI3TMSxtMgpuvM0IIzLmYNfFhEzWzIKaFhYZsOR3MIpT938qFht8KRl8nWm0qXF9krXK4a/DqlDZlQND0H2uhN4bcEYupbkvfLPOtBh8aEs5HDryGYUofWg/Ro7KkmKl+4cs2Sh+4U8zmDkjZKd28dBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HYKvHsQlXdfgCvghUZ9Y7GvY8SO9Qr3D+og5P0IY01U=;
 b=fKRg1ArLlfNOdEdKicqD5+7QVIeLbo/IJJtbf/WtdMvYMWETAVU9I7amRofhZ2aX2cmZIEaaoA6MjCX4bqFesUNxZk7Iw/shGCVow9OfEZfvy+mWvvtVw3uwtoQTnouGWqciyCkOngI6X+RJQYV/2AHOiH84LnTrjKuWxYP+Z7c=
Received: from OS3PR01MB8667.jpnprd01.prod.outlook.com (2603:1096:604:19b::10)
 by TY4PR01MB15890.jpnprd01.prod.outlook.com (2603:1096:405:2af::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:22:31 +0000
Received: from OS3PR01MB8667.jpnprd01.prod.outlook.com
 ([fe80::a7ca:1a29:beab:1921]) by OS3PR01MB8667.jpnprd01.prod.outlook.com
 ([fe80::a7ca:1a29:beab:1921%7]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 10:22:24 +0000
From: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, Vinod
 Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, Seraj Alijan
	<seraj.alijan@sondrel.com>
CC: "dmaengine@vger.kernel.org" <dmaengine@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2] dmaengine: dmatest: fix race between wait for thread
 and thread start
Thread-Topic: [PATCH v2] dmaengine: dmatest: fix race between wait for thread
 and thread start
Thread-Index: AQHdNv+AlAzA2kiNnEmXKwkBJl1MfLdWsjMQ
Date: Thu, 10 Dec 2026 10:22:24 +0000
Message-ID:
 <OS3PR01MB86673CC93381736A27FDF8C985542@OS3PR01MB8667.jpnprd01.prod.outlook.com>
References: <20260828151024.2081478-1-cosmin-gabriel.tanislav.xa@renesas.com>
In-Reply-To: <20260828151024.2081478-1-cosmin-gabriel.tanislav.xa@renesas.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS3PR01MB8667:EE_|TY4PR01MB15890:EE_
x-ms-office365-filtering-correlation-id: 430097bc-ff67-4f0c-3f1e-08df56a77bf2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|38070700021|10067099003|261022075727099003|261009223027099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|18002099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 gYx4ObK+nAalZo3iIxvm40Yhnz8tpFYrtqTO5wOAmbbONeselnQIsdG4XgU/qyJiW7gTqRXWmamx/BLZKfRRm+0xqM20Z69f8dx26ypnkPOMs1qId+2oHaDYrgGLDB+AdunSKyprUdsMCwfUQFFxua0MPOcKeTAo6znJl0sXW9juiiP307V9jdMrimtsAgqCABD3r/vSxGV6CgomX++0Y4XIWc4PIWDP8lK7N404UeAahJT3vbLP8Gn5EVRG27JAAOqqPAcLSn0rq82OLvLQauuXpH/+nyGFT8Ci93fmmm3n55MzLVJWDKlJp1Oi1xTs6zBCtzfseIHw33xPbZ/wzf29iLX3CQC5BXcCioix665BxV8TyZY3SH4vq38G3R4BCcyhfzFV6PFqsNWU94sar/nK689kW+CnE0yVijXxM7C0spxZQq0Cxh4AHUo9eMcgvcsf4EcPuN53pIKDAGQN90n59fZmTaRTaKzJdNuz9J8s6p2KK2LNZOSOC9lnGBmKNHsOb/q9MqhF+RbHZrziNc5A/RxyFf2l2nw0cAoPTRQj/MdxZHFsv/UBM12oBG1sl7G6dsDO1+D4F3iZd8GIPxOD324+IwdWxDlFkxuaj0S3y83Sq98Tg5CCTTWthmuxJyAfj7zIPYPd86zvmubcLimLygivfUpQk37qqOgmpXotJuErDxHu938wEWyDnh9hVo3f6xVaW2STwSi+VEab++NC2Ya2l2kSaJhzz4Pm1VY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS3PR01MB8667.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(38070700021)(10067099003)(261022075727099003)(261009223027099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(18002099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?IdBggmzMGWIXYbWs3ORyq81zk3jQPEt5s+SiIfcjdW6txsaL51YIV0oLIaSy?=
 =?us-ascii?Q?1KZdKYg3s3OyG9kKTZbhFj3oOJCMF1NMaJHiaPMWPVYerODh4fTJv/0G0Vyo?=
 =?us-ascii?Q?oroNWtJRLpH3KRIaZhrQq22kp97CvByNi06RzOYxECoSqBak32vWfhhJPGAO?=
 =?us-ascii?Q?OsM90I+q5Z6nIVQEXvQvx3kXAjjpaS0XWkU9awnC51BGvzsCyFnX5ff1TJvZ?=
 =?us-ascii?Q?g+ohu5/5sNncNd5LztUXz3NUQRUPDO9eO4rtuWTrCnunHt82e8sVyeCss6FP?=
 =?us-ascii?Q?R8Y2yK3D1gZBaDygLoAMvxOwZ4x1+YYJ2ReynGmzaVmPwUqAyyohYaTokyht?=
 =?us-ascii?Q?o1dKurDCYw3M+r5GMCpaTRBTpnRrGp5Z1GnVU0Be8qUIRZKO3ajqZZPp00MA?=
 =?us-ascii?Q?Z83jSYDota/8wCFZwlDhRNqz2wY22oMi7gK9/5OI4FIVzkOt20uacSMpOz4w?=
 =?us-ascii?Q?2UZeU2NR7wvoTrOnD+ceotXLhfOix2EKVVz/a9ozGf8ksOxahRHFm+DMZYPA?=
 =?us-ascii?Q?wTxO+Q/XTIBwbG+tRoxl4zB/rg1ZU0B+redTrFRoCBTLQcJvqBAu+qI5AtSN?=
 =?us-ascii?Q?CTU2q8jysrpGk+g4wqwraqNCJXnmougnq5kA9Cj4KJZbD5pn0JN386+LpTcQ?=
 =?us-ascii?Q?Hhi8MRdd7OK8KMajgP2yyZjBnI4nQhpIzzxUa3Z8BHk2cQM9JqrfgZyI0K0o?=
 =?us-ascii?Q?W1SJn4TGNjgSpbRk6tcv9cbbhNc6eB1JTdOuL0PWHPmykPtMOFZrpRFFMs6x?=
 =?us-ascii?Q?O2/G70YARyMmji6dFvmFK5REMpSPTClTEJ0UgMUrsAgAXyHxUsXv8vyg6DLT?=
 =?us-ascii?Q?Wn+1Y3nFt2ZCn4P8mUXglCyh3U5khjL0dvvIaBudCWX9j7YjVXNGSebqNYr4?=
 =?us-ascii?Q?Xi60ea3AE8hemWHty7xDuC8XQ3LOLb8vkhkXs/nyt3gETLblPg8gV8fIli4r?=
 =?us-ascii?Q?uwzUDhgSWXZ3h0WWEf2rn8M6UAqDnQAoqhMnEUf1iIl24mMMwvXKKQYrqXwg?=
 =?us-ascii?Q?6x2/M/1nKjAmoq4kwfU9U0LnBxx/wOt69XxchJuDSyi5jRS63oC+T+wl0+rW?=
 =?us-ascii?Q?MYMRK4Fgf7oBGEFFSa6P34OrfDe96kqSS2wcAF8ep+YlV4SI2tusqnvbw2Tq?=
 =?us-ascii?Q?2ZYQlzOiRR5kwuPme4suUZNho6KWfHqvDDUlZQzsmdIpfyDs7uvGxbm6Y1Gm?=
 =?us-ascii?Q?4S2J6YcTGoJVTDzODzS9kQKugV9E1XJKU+lNneY4NsD45sNxOcPO0/bn3flj?=
 =?us-ascii?Q?Mougj0tjfzMej0RRmd+o235x84zsv9wSrLaRDoChNX/sbjhC0OBrycSF8vM4?=
 =?us-ascii?Q?0dVXHhPK2PRlcwt6bHrscR/s/iU8VDoY/mtSPHH73BsLeRDRr8D3jIhNw1zu?=
 =?us-ascii?Q?DBQF5Rka7f2Rywfyqi1NjdaomEK+vkiKJ5Sn9r4o3GD4lTlpAXpeQnUAWhQo?=
 =?us-ascii?Q?Hh/OU/OcXaT3iUIKK5EuFI69I2gEIwyC0cC9k6ABOyZmecw4WvanbSurtY7/?=
 =?us-ascii?Q?wAcp47i62foTHElYhhVN13LugSxtzFPGaKmi58E+DBBZvOZu39h2AG2sGf6e?=
 =?us-ascii?Q?fAdqR5l5wcVZQwjRAhKe79BepaVsS5I5+1pUdQQpjQ6EWl0MZZRElBTEVLPf?=
 =?us-ascii?Q?wJ8cPA82UvhiRswsIIQ4abWDKH/nAQBUPuQs6ASoZLR0YLcLzO/xli3DKTK1?=
 =?us-ascii?Q?T6AmNNwM3QtDgSvr+B22e6kEzRq42FPwWOYRO/FhnG+aIXFulyph5ZV9UH3E?=
 =?us-ascii?Q?25s7v0zsA1KMvq1dRkXW/jwYJAJf9f6em8fUQrLpxbDg3dP9kc1j?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB8667.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 430097bc-ff67-4f0c-3f1e-08df56a77bf2
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 10:22:24.8738
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8R+glfc5QBF6g6yzcEt6CRngxBWCacmc2wRp8dPj+Dh0K1s11xh8kNRz+Zly1EmQnZ61GrHjsOHVDLfh2ePl8ZZFAtjSSz/s8+hYGtD2Nh4vuTNq6gnMVBrYdoOq93nF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB15890

> From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: Friday, August 28, 2026 6:10 PM
>=20
> Each dmatest worker thread has a pending and a done flag which describe
> the thread's lifecycle.
>=20
> pending is initialized to true when the thread is added to the threads
> list. pending is set to false once the thread is actually running. done
> is set to true once the thread has finished its testing.
>=20
> When the wait module parameter is set to true, dmatest_init() waits for
> the !is_threaded_test_run() condition to become true.
>=20
> If the worker thread is not started and running by the time
> dmatest_init() waits, the !is_threaded_test_run() condition will be true
> and the wait will stop early, before the worker thread is even started.
> dmatest_init() exits, defeating the whole purpose of the wait.
>=20
> If then we try to remove the module, kthread_stop() will try to cleanup
> the worker threads, interrupting wait_event_freezable_timeout(), which
> will return -ERESTARTSYS, causing the "test timed out" message to be
> printed.
>=20
> Clear the pending flag once we wake up the worker thread to avoid this
> race.
>=20
> Fixes: d53513d5dc28 ("dmaengine: dmatest: Add support for multi channel t=
esting")
> Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> ---
>=20

Hi Vinod.

Any chance you'd want to take this patch, or do you want me to
change anything about it?
