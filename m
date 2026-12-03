Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796335153;
	b=wxNUbi5ip2ZwlyyF9qYJc4Af5uVGcg4/rnuEHTbuVUhhD51d+UM9EXmmpOZZVYgAc8z/
	 dh6v8g08oYwGAnL3LGIIDr3/n7t0c+skZgQT8VqXrEAN3PZ1cF4S3ObOo4rHRL976Xbo+
	 bAkrMvzRWYWcDvPli+NVLv/L66RPwN/TxzbEbStiWaLlPTdthtgGnMERrkXPaTuI58kXt
	 ujcBuY5epx2W9SQcD/nfULP0hhgApv2JO6iPFjyrJxl0SPgQks5ZQ0JeNjekFOOuEQGwL
	 DruCtJjfLQbNpJDJjVRF1MUKjGk66WHwj9YnD1Wk3TvMK1j8MmAjmxxOHFslrdXXvwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335153;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=d82dzQrcBq89ZwAqtWTOrTcdZAZlDV6D9ybFMqoOvu8=;
	b=Lc0D71D9XvLT0VoQ2iI1ECZ/orbn3SdzQvBSCODy4BYcRuPfPL9fPNCPG/j/m6fyclfL
	 IhdhybGapNuBFujtqbmxQBMwk8990Z+xdJti18hf0B/LA13+JR6btQ15Z8rJhgAMGIrqw
	 Wzx/q919dcH6n1gnFsLwYk3IWlEV16ICc6O3vcSOIu6occ/jZb2oc5ft4uLCGndmsuut+
	 Him5o8VKfNMLnowftqwRp3Afzcp7L60deEyThVCL3i3Gz4LiccC+HZmAJPulr4KSNu29W
	 ZeQsZRl2BArZz9lHyZRjjypd+lkuMHmI9Dc5wC/4Z+BMy4iphsj9DU8V5n6cAeH2jPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vCAa02z2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.53
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012053.outbound.protection.outlook.com [52.101.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A3A606A322;
	Thu,  3 Dec 2026 21:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44A3A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vCAa02z2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pvgKG2uAVB9p7lSkxLI77Qod4IepkOZ6YEG40yebnCxsQXH7lN4X6igaHFHU/hsiFAsj69RqEjXJRx9oUrZ+JZCkZPUUgMOfzauBEZCWR1T6DAAbh5pBWNm7ejLX55y6s0TTA1Y1jQx53huvfNDPj4zUmWQJND6nVGoEU6gFloRCi3IMTepBYcEEGagaKnhRPJLI88tcPKYtxMYX/Jq4jdIkI1iF+1msLz+QrbgfZ+lVoQHpqKnkush8pd+d7Kj+AerJesBfzUHsZJT73kEthqj9cDeBV2Vl59Tou0sFJV2mxnRBRf4iYp14kwXnZHrJZenmVSceBUwH/0g9gY13QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d82dzQrcBq89ZwAqtWTOrTcdZAZlDV6D9ybFMqoOvu8=;
 b=Pzy7BvctVo6WOkHf58GlHSrrF/NA83zsgRhE0cHbqtccpQQ20mJ9ZkAG+ARvo7T/1vx/S1OPehg4WaMKqfwSR9KWgjEOCJGzpz1uQTkSQJc0UZxaL4I4AZN0+oVF3wtWCzNjQDLoPAMt967vGpXZ3Vez5PefgPEfpcxXlV0zDubZVFJtF9NvQ+4bnriwFw/0Q5RidGhwfBffRESoBfohdwwxC/7yAfc1SVRFnmNEDTLGZzdoNpq8lPCEng3KXm0so8xcEt1gMrnO9fN+M1sxLqTVLJYrTUyTU+mmcrDL4wkgJsXwfqqlB+2y8H6Fr8fiZp2d8G7+QREWHNrol3/YBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d82dzQrcBq89ZwAqtWTOrTcdZAZlDV6D9ybFMqoOvu8=;
 b=vCAa02z2BquFpJm5szerbvq+JyAmYlpOGYafmK36dGajG79Cgj15k/AQt5MiqpV1EyvcI7nCLEQ2J4aH6/ike0OdlDEEVIHH7Is96plkJzhUrUn4S+A/7k09XNq/GrVufd2rHf/+gBEcR+NpfEGJDLqwDMMBMPpi2cdqgkAQPrnNBm9PwDDRovjmptCAX32Vspn421Ee+kDtKNZfKhV6RFsRygZuvB8WQgLqF/uidTNwJF5RTmscyM1uC+8/JhzhBRKD1UYPHEwTFthmRudpw9hqso1H0KUDbWAMoP/xvKixef7jOGjfV9uy5XwKyfMmXbdWII40NrmqWBYbpHx4hQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV1PR04MB9086.eurprd04.prod.outlook.com (2603:10a6:150:21::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 21:59:09 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 21:59:09 +0000
Date: Thu, 3 Dec 2026 15:59:01 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: s-adivi@ti.com
Cc: Vignesh Raghavendra <vigneshr@ti.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Peter Ujfalusi <peter.ujfalusi@ti.com>, Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org, sebin.francis@ti.com
Subject: Re: [PATCH v13 12/20] dmaengine: ti: k3-udma: pin owning module
 while glue clients hold a udma_dev
Message-ID: <axHmJVuQcDItCx6T@SMW015318>
References: <20261124-dma-upstream-v13-v13-0-bd4251fdc6d4@ti.com>
 <20261124-dma-upstream-v13-v13-12-bd4251fdc6d4@ti.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-dma-upstream-v13-v13-12-bd4251fdc6d4@ti.com>
X-ClientProxiedBy: CPBP307CA0003.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV1PR04MB9086:EE_
X-MS-Office365-Filtering-Correlation-Id: f2fd9605-6661-464a-1543-08df5188a83a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|23010399003|376014|7416014|366016|18002099003|22082099003|261021121427099003|261102123227099003|261102130727099003|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|56012099006|11063799006|4143699003|10067099003|6133799003|261009221227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	a5k2eiiIMklg+cdAQp73nc9iUYUkIqKUIvEOp6hZtasXov5HpQcXUZhqXH66FAvxgwxh3nMQxG2atJ2M3i1Z2ADpYGmL+NEu8sqvAZRJkeOHxl9kqU3cPmfLaz3OjdTQcI3DPgh8XAIovBzb3tN9bBb6xUne6wNNsQJIhRDecoMyEEG0WouWSNfztluPoRkuxUAPc0cxO47faPz25vNMDNvvhQAE+WrySA8W+tA5oUreZBPjbMoBvbIko2l/HVBQIP7/cWiMjbanCpVIa1FMie59FS062PnfnYx06kg8rqH9ZQPE3PzSsaIcsm0T5yAMJU6KzDOBHgZ4mukvGN2XfNTtrtMC13/o798O7BP3JN/bXk2CjfhZsrM6bjZ1qcwxrGdQobjWdY5wgAvoUw+4VzXyivkjYC+tPfgRjss0L5etmQ80ZrXsofOABioK4Z96PZoVQ4OGuKASgMCSzumG/G30pLWqVQ1ewJeZhCOtA6vupzTSZ0l6WBgkZyI21bZFrFIKFkL0mL+LMOOsPci85wmx2hPhoeHQDTrpeVnZiAbwO8hhm42faF63Xc+4VhyFg/tg4NI0Xq/sCnB5570GbsXanPZppMLp/GiNSSUoCG2nsL3tTtG4ovJsr6k+KKDGneFURDlzFU50IQkP+Xgax11m2t0b+ldjXgZdbeGqagQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(23010399003)(376014)(7416014)(366016)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261102130727099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006)(4143699003)(10067099003)(6133799003)(261009221227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Qa5/bXvYL6UNA5FMDAjUtlqUBNTqKcW2lt5X4hYMFquL8lgxmcYRbOCfKePc?=
 =?us-ascii?Q?mJFpGEmJG4ctNePPmpJd7CMjGrFR4xA1KmTsU1DeeTIie6V5kjenC+vwuhJk?=
 =?us-ascii?Q?5dtQsYSvvcp8CUkH2fKMzswH9ZmuxyrxuVnw8K8aiKNILahDeynmpQme3rvO?=
 =?us-ascii?Q?ISVJXqa/AxVD7DBiFLBGnAu8rf0OQ5hwjzp6JrkY8Mt+cmbGLc09dEErH8Pa?=
 =?us-ascii?Q?RMmOyxhf+2qUCQvoEFHeEfn42lUvttesy7uMyhEvQmxSGr3/sCqfqtNvTa/W?=
 =?us-ascii?Q?mKzqrd6Oq5bq17YKqXNBWwuirdWNN8kebRypEFmp1O2nan+F8zPT0jFeLIKw?=
 =?us-ascii?Q?zmOimJ4MQ+l40julmsR1c1iRNE1509y8S/hfNSVW+FSjScu7okSBbiFJ4ICy?=
 =?us-ascii?Q?AWLc2d8jSOSbyTr7fyAk2qhrh/QAkZidjaAMFG8wURD283wAV3Dcp18QXrX3?=
 =?us-ascii?Q?sCor5tSwgwDA1uF3Pfec91cdGE/N1iHwA4/h7E1802cEyVLQXYPrpupgVV+C?=
 =?us-ascii?Q?hR0xekPrTu21wXRL6CCdfIgLG1IbVThQ9Qf9cz1qbIS2tDWe3/kDqLZK3KEg?=
 =?us-ascii?Q?8t12hSuVWlzp8lV7mmLQcg30Omn+eUyd70AX5sIGzp/Lp7J5/zDoI+FWGIFv?=
 =?us-ascii?Q?od0T9b97W+qYwmbMJgEIYyfrt4/2RHsrh7sIHMbzsnHzZ8SVd8HaCFr/Q+/w?=
 =?us-ascii?Q?utx/fNORpjzOYFPIcOED6ZEeHCfN7X8eQ5Q8LLjjjkK9pN6lxVFKDQGILZC6?=
 =?us-ascii?Q?RGTnmHqzByoRd7VQtBh8b1jhAoQZBN3Wpq+cBTMK6zO6VG6Kjcg7dkuoKA4+?=
 =?us-ascii?Q?duAiC5JUOcKgonvsop6HQ1/QVwsbzf/CnDk1UhM7u0CElf1hFILsrf78UoMc?=
 =?us-ascii?Q?OGreN0p85fqwClziykk0a7p6zvK8wfn3RjU2GqPCHveZ7lupHkpQorw/E19P?=
 =?us-ascii?Q?y1qwDag/7NeMc9u93JJ0Nh3ELlIptYDxEvRK2nB2aHpNss8vTbsfteZ6959U?=
 =?us-ascii?Q?9TgGURS05b65cdVQ/e3YjPLQbYhuoIoRlWUxzokvyA26GY4ZngWoJaL1E4KR?=
 =?us-ascii?Q?kGw0Nfd09Hb7eArWO/OmXWt2jg3wfV9XSyf4WZdlg4kgkV4Ek8oOKObbaGXS?=
 =?us-ascii?Q?isKZKsu94bWuHZyHImUjImhUT4BtZelKqsaKOsLZg/qsE+r6vSqHoLdBOEx8?=
 =?us-ascii?Q?HnQW2OB4VUAjdG80AdS0Wa8i2R3PvXo2FWOG0quJHQc65YFygiQhZOTDV9PO?=
 =?us-ascii?Q?SmsIE7um4UdEFYRGvv/IYHfmAVKbmxHke72YvvwbshFg7/xTGrUpm09jUN/W?=
 =?us-ascii?Q?LDcmNnwWKlOc9azvERcUnx+cOFXMeYArhloD52Mg3cUfLQLhxmnH8TdzMvzN?=
 =?us-ascii?Q?xpE/a/64lrX/DCKY6yVq1baf+2smv46Gw4apuBvzs/y/LcEMthyd6ILY95ka?=
 =?us-ascii?Q?zNait7tlxrfi+JzgHz6P2AJl8ylxEPoxjRKUBVUVGSgbTT4fnxIkKwUEX6jG?=
 =?us-ascii?Q?oB4uZ1OxXFEJea0fEhK70y7Q9Y1hvtaKxWsh2vSrUSPDu6oWkK9zOegP+X6a?=
 =?us-ascii?Q?IPln4FPu+eihPmXQCD7MkFE2UeCfRTQli0D8UpIDAZizPwXAyHEGa5GXFQpD?=
 =?us-ascii?Q?7FRoZIaCaNvmVouC6jiPE8dnGWbY2jiUc9QqBFzW0bCOcETfviUBJ4dlIbUu?=
 =?us-ascii?Q?ysM+hmpeaJCnNY/+qtzNxpFNET4G15ebFiuLTYornRG+vjsWgFpL+sJ+/7rL?=
 =?us-ascii?Q?DO5kIAaUOWYLTV+lK/mc9z9uWVKcEuSZjIahWwqm+wvpHGIsSFGq?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2fd9605-6661-464a-1543-08df5188a83a
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:59:09.1988
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NyYDbFO6l0prA5JXeDDNtb11YSlVtDjhq1ON6cLMHuUZTIevxYBs6KBtrNU2HBxcwPNqHdIbvKXRPjLPYt3uEI0A6ObgXP9QJDMpaYkVjMainizppvpDaM1FBCvRFwRH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB9086

On Tue, Nov 24, 2026 at 05:15:14PM +0530, Sai Sree Kartheek Adivi via B4 Relay wrote:
> [You don't often get email from devnull+s-adivi.ti.com@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> From: Sai Sree Kartheek Adivi <s-adivi@ti.com>
>
> k3_udma_glue clients obtain a struct udma_dev pointer via
> of_xudma_dev_get() and keep using it afterwards (e.g. through function
> pointers like ud->psil_pair) well beyond the call that returned it.
> This bypasses the dmaengine core's own try_module_get() protection,
> leaving no guard against the k3-udma driver module being unloaded
> while a glue client still holds a live reference.
>
> Set ud->ddev.owner so the module can be identified, take a reference
> on it in of_xudma_dev_get() with try_module_get(), and add
> xudma_dev_put() to release it. Update k3_udma_glue_release_tx_chn()
> and k3_udma_glue_release_rx_chn() to call xudma_dev_put() when
> releasing their channels.
>
> Signed-off-by: Sai Sree Kartheek Adivi <s-adivi@ti.com>
> ---
>  drivers/dma/ti/k3-udma-glue.c    |  5 +++++
>  drivers/dma/ti/k3-udma-private.c | 16 ++++++++++++++++
>  drivers/dma/ti/k3-udma.c         |  1 +
>  drivers/dma/ti/k3-udma.h         |  1 +
>  4 files changed, 23 insertions(+)
>
> diff --git a/drivers/dma/ti/k3-udma-glue.c b/drivers/dma/ti/k3-udma-glue.c
> index f10f61a40f914..34b282d9a727a 100644
> --- a/drivers/dma/ti/k3-udma-glue.c
> +++ b/drivers/dma/ti/k3-udma-glue.c
> @@ -466,6 +466,9 @@ void k3_udma_glue_release_tx_chn(struct k3_udma_glue_tx_channel *tx_chn)
>                 device_unregister(&tx_chn->common.chan_dev);
>                 tx_chn->common.chan_dev.parent = NULL;
>         }
> +
> +       if (!IS_ERR_OR_NULL(tx_chn->common.udmax))
> +               xudma_dev_put(tx_chn->common.udmax);
>  }
>  EXPORT_SYMBOL_GPL(k3_udma_glue_release_tx_chn);
>
> @@ -1258,6 +1261,8 @@ void k3_udma_glue_release_rx_chn(struct k3_udma_glue_rx_channel *rx_chn)
>                 device_unregister(&rx_chn->common.chan_dev);
>                 rx_chn->common.chan_dev.parent = NULL;
>         }
> +
> +       xudma_dev_put(rx_chn->common.udmax);
>  }
>  EXPORT_SYMBOL_GPL(k3_udma_glue_release_rx_chn);
>
> diff --git a/drivers/dma/ti/k3-udma-private.c b/drivers/dma/ti/k3-udma-private.c
> index 44c097fff5ee6..d2501e074bcfb 100644
> --- a/drivers/dma/ti/k3-udma-private.c
> +++ b/drivers/dma/ti/k3-udma-private.c
> @@ -54,10 +54,26 @@ struct udma_dev *of_xudma_dev_get(struct device_node *np, const char *property)
>                 return ERR_PTR(-EPROBE_DEFER);
>         }
>
> +       /*
> +        * Callers keep using ud (via function pointers stored in it, e.g.
> +        * ud->psil_pair) after this call returns, bypassing the dmaengine
> +        * core's own try_module_get() protection. Pin the owning driver's
> +        * module here so it can't be unloaded out from under a live glue
> +        * client; xudma_dev_put() releases it.
> +        */
> +       if (!try_module_get(ud->ddev.owner))
> +               return ERR_PTR(-ENODEV);
> +
>         return ud;
>  }
>  EXPORT_SYMBOL(of_xudma_dev_get);
>
> +void xudma_dev_put(struct udma_dev *ud)
> +{
> +       module_put(ud->ddev.owner);
> +}
> +EXPORT_SYMBOL(xudma_dev_put);

why need this simple wrapper?

Frank

> +
>  struct device *xudma_get_device(struct udma_dev *ud)
>  {
>         return ud->dev;
> diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
> index 8a8e2b5e0f473..1df869ecab2cb 100644
> --- a/drivers/dma/ti/k3-udma.c
> +++ b/drivers/dma/ti/k3-udma.c
> @@ -2693,6 +2693,7 @@ static int udma_probe(struct platform_device *pdev)
>         }
>
>         ud->ddev.dev = dev;
> +       ud->ddev.owner = THIS_MODULE;
>         ud->dev = dev;
>         ud->psil_base = ud->match_data->psil_base;
>
> diff --git a/drivers/dma/ti/k3-udma.h b/drivers/dma/ti/k3-udma.h
> index 4dd597ef435b8..65243c9ad1346 100644
> --- a/drivers/dma/ti/k3-udma.h
> +++ b/drivers/dma/ti/k3-udma.h
> @@ -656,6 +656,7 @@ int xudma_navss_psil_unpair(struct udma_dev *ud, u32 src_thread,
>                             u32 dst_thread);
>
>  struct udma_dev *of_xudma_dev_get(struct device_node *np, const char *property);
> +void xudma_dev_put(struct udma_dev *ud);
>  struct device *xudma_get_device(struct udma_dev *ud);
>  struct k3_ringacc *xudma_get_ringacc(struct udma_dev *ud);
>  u32 xudma_dev_get_psil_base(struct udma_dev *ud);
>
> --
> 2.55.0
>
>
