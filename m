Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156792;
	b=yyWd7RIrsEU0BY3TDD4hfSAiIu1+nnhQ0bcd7QpwIFMj5FgplBuPR++DKo8TAK6yvZrq
	 891b5olFUE+T4cHvwPiPBYNpQc7uN0oPBlzieyEwUmW7zKh0y7pq0lIeajsU99dr6Opq4
	 V4lem/Xb2WHDZjZbMYtZrG4fOlCick0Pj+T012bp5SaiKkIXjrLFPx3l1aVlNjnP6bYEw
	 LlLZ35A2T9YFP4PoFLKrVbA+ptbYxidvLyIRsUz6IYaN6rIG2MmtymQy1XXCA3U1aQ/MB
	 XcIbYAXy8PrC2WvWchpiGwO+lprePUTcQG7gy3yNgVu7N2JBmgQfJtgSRxKzoYUVhRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156792;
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
	bh=GX1fDIK8dr5L9B0l+uYbwemJcPXWwxbQPwvTpP/XtM0=;
	b=gxuJi92F0ILBQ9Ii5mKRj83PSg+iNCHwZZTUtr616rZAobJX8d/H7lhDH+skTKebjgop
	 tG/5AqaVSPE3nIbMmFE9aRLt3HspDHMVexr1n1RjA5U/finh0NTr49pW6WdrlNm8UG5s0
	 1RSZ/ZDenZ06DjMv3vT0f+lnuPzH7Tq1U7WLfKOCjj7iwgBOxMNtEZLAid5YpfqIBVjDe
	 U6dj2pC02OpGTtNYa6PW4KFRZo0EDgiXtxbWSnqkxGLelTOTkeyV7wclDotoONQ2TSxHZ
	 KbYiQrs0QO0iKVLzkY7itC6qO+mnNzgSCg5hygkOlIdUo8sCrZIXrqpQ1pOzxgqpg6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=v1mcI7r1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.6
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013006.outbound.protection.outlook.com [52.101.72.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79915606A31A;
	Tue,  1 Dec 2026 20:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79915606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=v1mcI7r1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J42/7nYLBUa22O2qf/bvxUR+/pgG+RR404O8P1S8Uj2f5Z9KtHnPBB2evHoa9NsALVRuNVmDVnDrOsG5X5SsbacKekfeugtwK1GAcvXVIWxmWGnX6J6xUcgJ92Ps/qu2+lBr3uIaSOc212q/NSJnfUfGdKlW7zjPrQNI5Lwg1WO5AMNICoiRQwXBSACWxo4MU9m27s0LX8KLoHfV8iTOD1HwzfroBHD3jl9NR5Ol0rOEi88+P8Xn1MY2Vz9Ajnz5SB6yJFNaH6B27eQVgBI6pLWpX4WK6y0DBtmiizS0U4H0yNef0kG/P4HnJYfYqlulLOhc59xbsUvICSczvsUyYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GX1fDIK8dr5L9B0l+uYbwemJcPXWwxbQPwvTpP/XtM0=;
 b=CB2fV6xnjTZFIV6wrTEZnTMV2Ce5i4jY8Lbg8J/mncHbJfpEdzBx+B6bSYLsCqxw0nkeuVsmHriTU+8KdUKO8NRvjtj6/v4di5XWQXAJcMM7R0BevBglxRxwyb00DAMCD8IS5x+5i4B8PfmtkAJEBwlv6JlJJCnqTDnbLMLBPI5e++Vw3tkCujykYEMsdIsYDIj+kqXhPpzCcluz0wysMRGeYnB8hUybwbRm+cI9iQCpd9p46ozhpv0b5RL9AOPmQ+zb/fhQd+kdlnmSm7hDzw2zoSl4u6AIwAXrAZsPEEc1CS6naF7dBdXB4nwjWRI1N8/zCNS8UcwS6mnrX/lPcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GX1fDIK8dr5L9B0l+uYbwemJcPXWwxbQPwvTpP/XtM0=;
 b=v1mcI7r1iblBZLQa0S44rzHAHyBhyCdO5Iw44AEsSbz2yfhDobt2PSI/Co49rK7Sn4DIpNhFKYHQUIjl1OqhLDNzHnvCCnULnyboJryh4wyorDRHRaYK3PnAfBi38ISmf8QDeOGIuwGWuhPRBFEwQTtaUktSw21ZR0iV2t0YINb+Z37TdIPQuxx4+Rlj2jQvHrAC6tDWj5BdwhYlRMuqx7sHba4CO0CfHg7BBnUOL47uTq98N3b59qLJxxV9/PW7m2EzMFjDGQtcVi0IEsOT7o9b2jnUF2tBrxM7v/pg0CC8dUT2VIIwpyHuVILuQWBG+1m9ClFX95qajIET+kv71w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by WA4PR04MB509196.eurprd04.prod.outlook.com (2603:10a6:1d0:33::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 20:26:24 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 20:26:24 +0000
Date: Tue, 1 Dec 2026 14:26:16 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: tomasz.unger@yahoo.pl
Cc: Vinod Koul <vkoul@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Frank Li <Frank.Li@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	dmaengine@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] dmaengine: bcm2835-dma: Convert to managed
 resources
Message-ID: <aw8taNaJH-ECLWfe@SMW015318>
References: <20261129-bcm2835-dma-of-dma-free-v3-0-cdb1c9a32b55@yahoo.pl>
 <20261129-bcm2835-dma-of-dma-free-v3-2-cdb1c9a32b55@yahoo.pl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-bcm2835-dma-of-dma-free-v3-2-cdb1c9a32b55@yahoo.pl>
X-ClientProxiedBy: PH7P220CA0176.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:33b::29) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|WA4PR04MB509196:EE_
X-MS-Office365-Filtering-Correlation-Id: edf3d03f-b5a5-49f0-20d0-08df4fe95ec6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|19092799006|7416014|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	Z8aZa1cG3IwUiz3SysErl9rMwx4Xmk3xdIv7fKKgtkSoUvDbi9GLtRtgEO11HNYXL+tul/tktU/4DwKONeC8TmUtZ+JairbL06ODAjZEOWB/81jjWbiZB5xc1BefhVqdAdt2LxNh2jLixjEwMwGNQ/hdYLNeiLeYasgLJFKcx7RfNpJBqZ0dPFtDA2uOh/UcBAOhlDynCNFcJkK05276OWFeRA3/+m77da524yg/odJJ1GElInpCQvnpWMkC40yIv+IT7SvFGun8enwMreuI98kHY1PRbon7oJD2GXpWeNyMgbnz5eyg2e0tSdm199gNef6PvXK0sDedDJR7J6AAs2NRcMcSZ3gEiiKADDJdppMIzqgz/9Q9Rc5u7AT5DmiqFClK1w50a6GaOnkv/rr+1F1e85v/RE72ZhiKxutAO6JAv/yRDYJTwosqwnzUz/k0RZ1G/jzcZpbDMIXMtaBmtO69vV+ey2YQsLSgAsdUj9JaV8+sUleVM5Be6r4t8oI/gE7DuudAMBHcPp6WovqiLPpTliFRllO0QOmuKlNeHY4jPhc7AHxAkPA77+HKVE0WRoYC4TRmP1TGAKKyXjVrnpjKTHP+Jg1kYnndy98osvBlP16ozC3ULWs9ftlcaUpg/vSMvgAKX3X+rNQy6k92Oqp9mjmFuKq0ZIYzgxVnJ78=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(19092799006)(7416014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?68U0QviGRcjkmwPdqZYPqa+lGuaXgoaml7dqrH1QwAZB0DaLADdSfdamKJiP?=
 =?us-ascii?Q?xInTcQsrmDE3ccbs8cMiqcL9Q8ytLACSt8bdW0T890F8gDPM9xpfaEBiy4YD?=
 =?us-ascii?Q?2GlGyVo9MMghuXv9+w3YgUA4Be9FR/TFfeN68hcR+OUpRPn069Y4yEPai1W2?=
 =?us-ascii?Q?zZIabsMFTLRFF+XRKyBAE7ZSt85a1D0EKrC1CevvaJBh6w1nYlueKffouMUw?=
 =?us-ascii?Q?cAITXxGrbwF0VK4J75+vw0vXQh0rsSQYq+rZDbFjuzhIEzYwtiKCLWPsJkYD?=
 =?us-ascii?Q?WrTc+2k4H++PCJ2FiJPW1lJhDCpw8EHFOXM6bMYUzw+Y3SLs2PUS7Wr8XWoq?=
 =?us-ascii?Q?khP/Yf5t3nGu4QF4a3NBnm080MCdTdgRjurwdkGIBi+J3ZrmEIf6+z/TEkcn?=
 =?us-ascii?Q?RxVDGVHvqoh99rvMjV/3GPCBXKOrGREWFJvn1s0A/JZFlfxKbZONkVTfahLt?=
 =?us-ascii?Q?jzkkZB2hD5382b9FhHK9/iX5wvoMbH1onjLzdjIhd75WA4MPXaimf4MSiNOD?=
 =?us-ascii?Q?KeefjC2BgYM9FhrBCiX9lbI50cnqgNflbmIu25C48oFnZ2+0COpmhiiJmg73?=
 =?us-ascii?Q?HW8XE1/Vpy3WXxBMjx4zLqaT57u4zA44cwE3d/BH+qrUTGMLnlC9nqsbZoUf?=
 =?us-ascii?Q?bwYniRrET/IADdUFAUSUvxRog+x/rWr370F5xSvbbhpJOoHtEa2sP1rc8V2a?=
 =?us-ascii?Q?NpAwd6nsJn56lH4xSTCtyIHn6CKkidohTosolFUakJcY0yf/LqMrjjIIWIBp?=
 =?us-ascii?Q?TcGDDYbVsosEwufaEzXqCjhE3CdRchF0G0BmZZR5/bT+C9vQzVG0cq8D515f?=
 =?us-ascii?Q?TyWH6ezpVxUurKqwnevh8gArT2iwG34Iix2EbbpyTgLBpgD/QSWW4ZTpcNZX?=
 =?us-ascii?Q?KXWiG6IvqXyW+gjw097Z3V6K7Jim9TmcPORoJXtIflLyh/YmF27lXTx+JTd9?=
 =?us-ascii?Q?seLSsN+Hs+NMRtghzuFy5AwMPF5F8ILUkpjilYPjZ5S3uCZ46zLLkLA4lsiy?=
 =?us-ascii?Q?Gwp5FRKkIJfuVhxPhfpio2+1BzWA6269N4uV8joFwFW00K3ds68E+25ljMjK?=
 =?us-ascii?Q?yDqLomc/eKuYMWZx+Q3H2DyNIeCWmOOwbmaK4HUDgnkgyTBRz+KPnqdhipTn?=
 =?us-ascii?Q?C68nwEmZoqh7nlC6x242DLE/ZL63zUmEo2hMPkNslAG+j42afguj4i7rCoAi?=
 =?us-ascii?Q?0isgpp34lvHyoggQRBSkjOaIoybwaVARQBKn50jiUgBN4nNSqDaUiuUBb9oi?=
 =?us-ascii?Q?EcFsP4QB0PoUnClEKonM9VDWzJoggdcfZgdhEqgqRB0kHzcSFGg9VLujz0FG?=
 =?us-ascii?Q?vQlSmtmu1h9PPCOPnkHHa5za+qLA8ZfjoMWQtbeD1dMhaDvAVRXJZQSsPPFn?=
 =?us-ascii?Q?igZnHyPX4BsA3SICZ3Cbj86AnnW8btQvBBAW4yiLL6wJrBMACoNjcVKaj+gV?=
 =?us-ascii?Q?PKhN+64pfE/z1JjAHnB2I1Y06rilAO13PeeED1Gg8Cd+dSEDecan/71JrQy6?=
 =?us-ascii?Q?SAULL2Zl1S15n1dywBaRAhCJWpKd/7himghoY8DbbQvvAP5GO+vsSLFfb80N?=
 =?us-ascii?Q?8MTMuO4e5MVPAV35zzXozoe10CUSL5Y2PeqzSw0yEifqhOdxVhGVihHf8GJ1?=
 =?us-ascii?Q?b8jjb+uqJLexOPFc0UuB6w/gQkAAIvRv5YFvmV3UG2GK6upCVa7idv5RQI56?=
 =?us-ascii?Q?gZJgJWbV/u95PLnhGiVJpfrzpgQaoJuUiv+Co4hUMJ/xdhbJ7EtJkccSq+WS?=
 =?us-ascii?Q?uJhAZPp9hV/im2S0FrjP6mwbcmkp6sCQrxOCnimNNN3G4OjJyZSJ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: edf3d03f-b5a5-49f0-20d0-08df4fe95ec6
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:26:24.7941
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 37uVugJ8xyHPE7e2U2wPhzvT/BrIoVGCavtDB+rbZd+qPSbl5GpAmKnA0bfjfoLXPnqz1WpBJ6fP086PtQFPhSlDBOyMNbpxnZahrAqI7QzYJjpCkOXSGVhuLU7StzKl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR04MB509196

On Sun, Nov 29, 2026 at 09:01:45PM +0100, tomasz.unger@yahoo.pl wrote:
> From: Tomasz Unger <tomasz.unger@yahoo.pl>
>
> bcm2835_dma_probe() registers the OF DMA controller before the DMA
> device, so a client can request a channel from a device that is not
> registered yet.
>
> Convert the driver to managed resources and register the OF controller
> last, so that devres frees it first. This removes bcm2835_dma_remove()
> and the error labels. Use dev_err_probe() for the error messages in
> probe.
>
> Suggested-by: Frank Li <Frank.Li@kernel.org>
> Signed-off-by: Tomasz Unger <tomasz.unger@yahoo.pl>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/bcm2835-dma.c | 80 +++++++++++++++++++++--------------------------
>  1 file changed, 36 insertions(+), 44 deletions(-)
>
> diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> index cf29d897450e..b3870c444a14 100644
> --- a/drivers/dma/bcm2835-dma.c
> +++ b/drivers/dma/bcm2835-dma.c
> @@ -822,8 +822,9 @@ static int bcm2835_dma_chan_init(struct bcm2835_dmadev *d, int chan_id,
>  	return 0;
>  }
>
> -static void bcm2835_dma_free(struct bcm2835_dmadev *od)
> +static void bcm2835_dma_free(void *data)
>  {
> +	struct bcm2835_dmadev *od = data;
>  	struct bcm2835_chan *c, *next;
>
>  	list_for_each_entry_safe(c, next, &od->ddev.channels,
> @@ -831,6 +832,11 @@ static void bcm2835_dma_free(struct bcm2835_dmadev *od)
>  		list_del(&c->vc.chan.device_node);
>  		tasklet_kill(&c->vc.task);
>  	}
> +}
> +
> +static void bcm2835_dma_unmap_zero_page(void *data)
> +{
> +	struct bcm2835_dmadev *od = data;
>
>  	dma_unmap_page_attrs(od->ddev.dev, od->zero_page, PAGE_SIZE,
>  			     DMA_TO_DEVICE, DMA_ATTR_SKIP_CPU_SYNC);
> @@ -894,10 +900,9 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
>  		pdev->dev.dma_mask = &pdev->dev.coherent_dma_mask;
>
>  	rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
> -	if (rc) {
> -		dev_err(&pdev->dev, "Unable to set DMA mask\n");
> -		return rc;
> -	}
> +	if (rc)
> +		return dev_err_probe(&pdev->dev, rc,
> +				     "Unable to set DMA mask\n");
>
>  	od = devm_kzalloc(&pdev->dev, sizeof(*od), GFP_KERNEL);
>  	if (!od)
> @@ -939,19 +944,21 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
>  	od->zero_page = dma_map_page_attrs(od->ddev.dev, ZERO_PAGE(0), 0,
>  					   PAGE_SIZE, DMA_TO_DEVICE,
>  					   DMA_ATTR_SKIP_CPU_SYNC);
> -	if (dma_mapping_error(od->ddev.dev, od->zero_page)) {
> -		dev_err(&pdev->dev, "Failed to map zero page\n");
> -		return -ENOMEM;
> -	}
> +	if (dma_mapping_error(od->ddev.dev, od->zero_page))
> +		return dev_err_probe(&pdev->dev, -ENOMEM,
> +				     "Failed to map zero page\n");
> +
> +	rc = devm_add_action_or_reset(&pdev->dev, bcm2835_dma_unmap_zero_page,
> +				      od);
> +	if (rc)
> +		return rc;
>
>  	/* Request DMA channel mask from device tree */
>  	if (of_property_read_u32(pdev->dev.of_node,
>  			"brcm,dma-channel-mask",
> -			&chans_available)) {
> -		dev_err(&pdev->dev, "Failed to get channel mask\n");
> -		rc = -EINVAL;
> -		goto err_no_dma;
> -	}
> +			&chans_available))
> +		return dev_err_probe(&pdev->dev, -EINVAL,
> +				     "Failed to get channel mask\n");
>
>  	/* get irqs for each channel that we support */
>  	for (i = 0; i <= BCM2835_DMA_MAX_DMA_CHAN_SUPPORTED; i++) {
> @@ -994,49 +1001,34 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
>  		/* initialize the channel */
>  		rc = bcm2835_dma_chan_init(od, i, irq[i], irq_flags);
>  		if (rc)
> -			goto err_no_dma;
> +			return rc;
>  	}
>
>  	dev_dbg(&pdev->dev, "Initialized %i DMA channels\n", i);
>
> -	/* Device-tree DMA controller registration */
> -	rc = of_dma_controller_register(pdev->dev.of_node,
> -			bcm2835_dma_xlate, od);
> -	if (rc) {
> -		dev_err(&pdev->dev, "Failed to register DMA controller\n");
> -		goto err_no_dma;
> -	}
> +	rc = devm_add_action_or_reset(&pdev->dev, bcm2835_dma_free, od);
> +	if (rc)
> +		return rc;
>
> -	rc = dma_async_device_register(&od->ddev);
> -	if (rc) {
> -		dev_err(&pdev->dev,
> -			"Failed to register slave DMA engine device: %d\n", rc);
> -		goto err_of_dma;
> -	}
> +	rc = dmaenginem_async_device_register(&od->ddev);
> +	if (rc)
> +		return dev_err_probe(&pdev->dev, rc,
> +				     "Failed to register slave DMA engine device\n");
> +
> +	/* Device-tree DMA controller registration */
> +	rc = devm_of_dma_controller_register(&pdev->dev, pdev->dev.of_node,
> +					     bcm2835_dma_xlate, od);
> +	if (rc)
> +		return dev_err_probe(&pdev->dev, rc,
> +				     "Failed to register DMA controller\n");
>
>  	dev_dbg(&pdev->dev, "Load BCM2835 DMA engine driver\n");
>
>  	return 0;
> -
> -err_of_dma:
> -	of_dma_controller_free(pdev->dev.of_node);
> -err_no_dma:
> -	bcm2835_dma_free(od);
> -	return rc;
> -}
> -
> -static void bcm2835_dma_remove(struct platform_device *pdev)
> -{
> -	struct bcm2835_dmadev *od = platform_get_drvdata(pdev);
> -
> -	of_dma_controller_free(pdev->dev.of_node);
> -	dma_async_device_unregister(&od->ddev);
> -	bcm2835_dma_free(od);
>  }
>
>  static struct platform_driver bcm2835_dma_driver = {
>  	.probe	= bcm2835_dma_probe,
> -	.remove = bcm2835_dma_remove,
>  	.driver = {
>  		.name = "bcm2835-dma",
>  		.of_match_table = of_match_ptr(bcm2835_dma_of_match),
>
> --
> 2.56.1
>
