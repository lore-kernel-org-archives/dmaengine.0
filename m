Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797268491;
	b=Toy1W7gHoModqpQ93JBTwS0M5cr2x5/6RpjhSAGqpxFuHSHI/9CQKte4HJLxWTo0T6R6
	 LXBnPLl60JPoPCtQuyMWOeeou1zlDYSg1mdbXYorAFQMGFY4XjCs3zTs+3/YQWBg5jhvb
	 6kMNzAUkV0hnhqERNGTJG+gk5J1yMJ8fVC3nOctcz2tOyl8lAmRB5+IuNAWnxTYv5vw3L
	 TdkufWPunx3ZZv2mfrjbnsXeKX8zPMENECIZnB4BSS6w5GeV9LL5FV1wcUleYFrk1hyx1
	 Z11vaWQh1xALz0KPZ+dcrXGluhJ5rWvCQrAB8pYWNI0MV/15gcINN4ShK2YlT9DWl4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268491;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ZGHigICO3/gMZc8iNtHLM0PCToEFmJ2lflbwof3TNxQ=;
	b=4gjGGPXM7SKhWjcJpZ0d7X7XYkS0lw0qqwtX+QOG5pSqcrHIR8iDjQGegXGqZZiGuyKE
	 ntPy0RMj1yzFy68aOrbMFaz7zQqVX4Dqw+AohXT8iJa7pWjjQH2X4PlgDDLLntR3xWpCV
	 tO1hLxEyhUiBCsJ7I3GGY8O31Vvm3+JwE2+qKyRnKCUMtCQZu5ScYoObRL3lbzEbzc0Br
	 9izTtjyUm7A9d+vABgfW5SjKjAyTuhndteX9Cye+83dTbfi4o2lDcl+IRUBgNUT1Gn4AD
	 yPC6+SV28JXlChu1KIUKvD8WfCwT6AlRLCkwS0wjKeO3hyT2/7kPSc3+MWhp2ab419Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=l5CIUg3M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.56
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013056.outbound.protection.outlook.com [40.107.162.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1AE606A32D
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 17:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1AE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=l5CIUg3M
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JmdiGTRG0/OB7yZ2l5ejTBVTEJBHFs51Ki+SiBmYOPbcXLWQG0eAGunOg+gommiXsrX05kv0LwqsuXgiJHCGnBeH96BTGkwXD7jFq0npiOI2alZHD7y/ACeb7wG4n9tlAjuUYz7119CeuOzyJNWanbtPO5rjZxcBMwdBVZpBaHt0br1HPK/ZXW6HYxigXspI+nNFWNAsqErz1V025lYVlz05r6lF80Ckh5WtGcsnA5dDiysWYqQ1CW1hL/eDsW3x5RpULp6FKYtXXOw6el7kSv+D/IWqf6XoZhQ31hQPowrU4vsLGPI9R4eKpsdBRYbjIoz6y3UTDx2v3ACGYGiBQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZGHigICO3/gMZc8iNtHLM0PCToEFmJ2lflbwof3TNxQ=;
 b=pcHME4db11ytegixKkc5bSXwbvthsiMcoZ3QXEq712iL4/1igm5KvoyEOKRDUhBTIBgFdX5TXjzVtgZMssxbMLaTccxLdlYooETJGo0igVZqoDfYY04AkYgZJ92AoFDQxN3nM/CGppAhjqMfZplElKVNQ8O/RrNBEHKx86yhKYRUcl0QFdqWe8Obr3jFkPED/pNX3WL1Or6ZdDIDLlQ5oDrS8jbcAmLK4oZH8VBywBOIroopKhhqYHEfwfTNw3S3n3HuU513R+4WD1kH60aiXmaHKZsZLbnANOz7qrMD/KCIvuf9jLHN/x0fJC7FCxpZl0a3c4Jm8vSQR0rZQjwP3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZGHigICO3/gMZc8iNtHLM0PCToEFmJ2lflbwof3TNxQ=;
 b=l5CIUg3MAuk6KmWpdogvbEFcl3jKZQqE8JrZob4J7JOFGQXJEx1q3aFu6TfxSmQFVx+ZbmZar1991H0++FVcB6UMKyNze7lyIEo3Fhe1d9hZue7u8qGaX+B2Am/NEqWL4CRuRIX6LnlHFDcpaHxpwhb2Ap8hQSMGqzD0Bg2l27RAfvz7+2wwB1J8vUR76Df29kr1E2Porv3dadop416p8+5Mnd71k/MBQ4QrTD7BciF1feQ9gKaLU1UBHW4c9fnu+De1KvGl7u7e/vYcYny6L9nBYQmteYwZ/PPvpGSIuJsGesN5gBtIv3Q5b+qjuW6HOUw7nn3p9/w9Ajy0r5vu5g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AMZPR04MB148515.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 17:14:48 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:14:48 +0000
Date: Mon, 14 Dec 2026 11:14:40 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Thomas Zhang <zht_304@163.com>
Cc: vigneshr@ti.com, vkoul@kernel.org, Frank.Li@kernel.org,
	tony@atomide.com, rmk+kernel@arm.linux.org.uk,
	dmaengine@vger.kernel.org
Subject: Re: [PATCH] dmaengine: ti: omap-dma: Bring back errata i378
 workaround
Message-ID: <ayAkAI-xbPABDWuW@SMW015318>
References: <20261214053147.372439-1-zht_304@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214053147.372439-1-zht_304@163.com>
X-ClientProxiedBy: PH8PR07CA0046.namprd07.prod.outlook.com
 (2603:10b6:510:2cf::24) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AMZPR04MB148515:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5371ca27-d597-49ca-b894-b0c93064e8a6
request-id: aecb8b3b-fd74-4eb7-1f58-08df5a05c1e1
X-MS-Office365-Filtering-Correlation-Id: aecb8b3b-fd74-4eb7-1f58-08df5a05c1e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|23010399003|366016|11063799006|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261022113327099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	kyNAvgsblnBumz1OheO+HLKM5MdHujOjzXLrdrnZpS9TFmIUEn0js2du61A/cubjIuexMl9chGwiwETWk/Fk5MpXWLPnjYBtOxRnWdE2hyloZn+sdYM8LGf7fiZFEBtDMOU4t5Edq0rwb68VuN8a7HgRlU6+vRX84DVI6YfHaDgZne8DETxb/ZAGNZhKsN3pp4UTSZoofe0m6sZq2QebsM50YPGgatv5RO+/DXecKnuhO8hKuiR0T3pf8VBk0uD//y7hPRln6vS6xTgOAyzK8ee0njpfmpKtSu+WCZ9ECSFvaVtdzhWDJE0KFI9TdQiNLjw4K88v92MtZ+ioCqqJpoPZLSTWQtMVLNSHykTe/d1fdxPwhMBuQykmf9nRkb1zyZYLUAALxRip67RYyiAhFHahx+3gJ0n0ct1G56k9p1s8z43HOxz0fYaNTGs8F3pPQ1hE/8peuAw5KpQY3eIDWPXK5RjYB5mhyzNgZbtoTeWQ/F6UnKbByXtW17oiWQNmtFE39zwWeQPi+wtQwmHYjpXjAsQfhaPG0mtB8kInSOK37Tv1mqQUCx4RZ3dewuMghosdPCw6Tq27yKSd5/TIqJBNKJdsLkJXZN04ODfrehtlKXdTV6FxMPpoK0AI9/gWi6UYNkJ9RqeAnZix+OGQNpJpxNzp3gfbgZfKPMxZJa8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261022113327099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0OS4ObdOEYOTgG3Ti4gjXobsfL+x7FRMA1YH0UupAEA1prBTusHsW80q2Pq/?=
 =?us-ascii?Q?HXLVHQlzJJv80Td+/Im4iiIWX3N6JXpxi8/UqkiEFwJPRQlNyp3PhfXLtGtj?=
 =?us-ascii?Q?ic1dOxa4T5SS/b4AnIBd14GhbqFPCgMkJfVZ28ncD/Fk0OCnz2/pCX2/WJJw?=
 =?us-ascii?Q?XSOMbGfqKA88sNOL65ER648/PlaA5randXUY1efpnQRgVJHYIeIT73tRrYO2?=
 =?us-ascii?Q?DbOBtJujNYLqT8BEUS6ufYXlIUGiGsKULTZwvfu1elxC8q0YtCMI4P2rd5Nn?=
 =?us-ascii?Q?IMCj6GT9rxNVsKDuT2MsL9ulZRaVkWAI6OpHFXea9ksu17tbPUfBh004lAcZ?=
 =?us-ascii?Q?uw75IAl9SsK+vGPIQsesOfTrxBUZNXsiAfmtCz898BHK/6WPJW9QWw1Gjvhq?=
 =?us-ascii?Q?BKEAUSJOqMW5jQzgKwSA7leJC6nk32o67XTgJVgpj2Tb7wlR+H+LvMhN2hm1?=
 =?us-ascii?Q?UuEpQ2BJwzFZ+MBn3yLDGDBLD3hdMxEuMZA/0xVQXjCFrX4AMlGvvakOiW/N?=
 =?us-ascii?Q?RLmC3Q2hQQgmH3tGM8Rp3j1nDKbWry6Yzyn+mG7JXTmKblAsgiZEHvbqldwR?=
 =?us-ascii?Q?rTW1iwuc1CnDtC+9Wkz7O8/ydaOw0UQSpP6b+vC1jYvqtufUKD4RS6AQSo8p?=
 =?us-ascii?Q?LXvbagFwhWfzOAcZicuXHz5WBoy8dARE15rjUpp1EZ3aDNA5pXEJ4fOMgHq9?=
 =?us-ascii?Q?Bihu58LJUkzQoh33xuiKkKng4qXewmnEG01gqgg6P2T3OHD/ahDrZDz0tpDn?=
 =?us-ascii?Q?HGhWnjXJynxes/cN1WkMFNUBi5rN+Xdj8cHK2pnBqofuX1KNGZAua6hvV+2B?=
 =?us-ascii?Q?rJJbbwcd+DmVcLIkUk34uBYjckGlmkEjF115HGRT2g2+987oLEU8RZIW2VRU?=
 =?us-ascii?Q?zlYN2Rk6fPSFeiWOjqm6NV4qYiS41gfUgBtnGKUgeSFhTsKrelOci9gZ/bXf?=
 =?us-ascii?Q?FZiXDvwFaEG/lCQ1kSuN5Rwr6RZRWJ/IBQJLtxvnIOWsZI49hyWDm3xMQ332?=
 =?us-ascii?Q?Sdai67fbMby9dVr1lGk5nXdn4jLnMGvOmX4Rw7NWM20tlFm6Ka4oDKab3VoY?=
 =?us-ascii?Q?nJcyd+bhUsHKxANil+vZI20UCzrfXWCLgpDLeIMN80gV0ZtyP4NtS54A1P7V?=
 =?us-ascii?Q?10nVBlOJ1SWpO8pLIUPIIl7kLjcG5idKTfoeoncVm5P2jYWGjQRJQI7xPyzN?=
 =?us-ascii?Q?hX+H4b9HNbpzprPBoM1CALnH5naxrQ82kIaTR3vLb1R4/65xcpQiidtueGf4?=
 =?us-ascii?Q?f9mNvUQTzevNfraUwJ4R6YzivizJ2j5QAPmz5yKnYYVFvh3ZRCuyQFPnnYPy?=
 =?us-ascii?Q?lKAXF7Jw0gnBP1G3pAbDqmK8Z27JRo9vsz9arRSrJnoMTZX++wAesPVE8DEu?=
 =?us-ascii?Q?y/LD7d2QoZoMVxb/vmxyFR4KcBaZ1/ia5co/ClPLknZqp4Bp1n5tyz4jQaLO?=
 =?us-ascii?Q?0uGnklfMAj2pLd+a5xyt7kOD2Jcvkjc0B7yvQzE0nJxIqZYFiuddMI3voh07?=
 =?us-ascii?Q?ndj4ocpd4GwLtI9dV7xf5kRvve9axvsR0C5HEMfUCpY1ZHbYGp6SOr5uKp3J?=
 =?us-ascii?Q?fS36BsSkwc62HiQvTi5N0KoQi2DJydlfc4H9jAsMXwecTJRSfaAGtvYH6pXm?=
 =?us-ascii?Q?oje3HvRyBLX0dwKwg5ZyAbBCPE8l+MDW1g0RO84hFb/bEH2h8HrJ8KpAinwR?=
 =?us-ascii?Q?Qezf18mUVS7k+tBZ+wfYrZMbudzfsqXmjKE6gQwOJTil/AiM0C4Hu0Ug6C+A?=
 =?us-ascii?Q?N6UOueI2osEOJnz1sZdf6BFBXJhTUmCA4AffN/GN15tOH71a0Afc?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aecb8b3b-fd74-4eb7-1f58-08df5a05c1e1
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:14:48.6277
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GHnnRvuem/n0pCOq5WFlqpR0HWLyYyPiU88XQaNMOfr5FLFL5AhiHejuxsbMfOC4I/2OTNrDa6ftotJSGV/aLKc6qboS9o//lM7nhghd2psRBLLJymz1PClSyv1Msyqn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMZPR04MB148515

On Mon, Dec 14, 2026 at 01:31:47PM +0800, Thomas Zhang wrote:
> [You don't often get email from zht_304@163.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> Errata i378 requires software to explicitly disable the channel
> after a transaction error. That workaround was lost when the IRQ
> handling moved into the dmaengine driver; DMA_ERRATA_i378 is still set
> up in arch/arm/mach-omap2/dma.c but has no consumer left.
> So bring it back.
>
> Fixes: 6ddeb6d84459 ("dmaengine: omap-dma: move IRQ handling to omap-dma")
>
> Signed-off-by: Thomas Zhang <zht_304@163.com>
> ---
>  drivers/dma/ti/omap-dma.c | 43 +++++++++++++++++++++++++++++++++++----
>  1 file changed, 39 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/dma/ti/omap-dma.c b/drivers/dma/ti/omap-dma.c
> index 93b6a4682085..bfec6997d811 100644
> --- a/drivers/dma/ti/omap-dma.c
> +++ b/drivers/dma/ti/omap-dma.c
> @@ -536,6 +536,18 @@ static int omap_dma_stop(struct omap_chan *c)
>         return 0;
>  }
>
> +static void omap_dma_abort(struct omap_chan *c)
> +{
> +       uint32_t val;
> +
> +       val = omap_dma_chan_read(c, CCR);
> +       val &= ~CCR_ENABLE;
> +       omap_dma_chan_write(c, CCR, val);
> +
> +       omap_dma_chan_write(c, CICR, 0);
> +       c->running = false;
> +}
> +
>  static void omap_dma_start_sg(struct omap_chan *c, struct omap_desc *d)
>  {
>         struct omap_sg *sg = d->sg + c->sgidx;
> @@ -612,19 +624,42 @@ static void omap_dma_callback(int ch, u16 status, void *data)
>         struct omap_chan *c = data;
>         struct omap_desc *d;
>         unsigned long flags;
> +       struct omap_dmadev *od = to_omap_dma_dev(c->vc.chan.device);
>
>         spin_lock_irqsave(&c->vc.lock, flags);
>         d = c->desc;
> -       if (d) {
> -               if (c->cyclic) {
> -                       vchan_cyclic_callback(&d->vd);
> -               } else if (d->using_ll || c->sgidx == d->sglen) {
> +
> +       if (!d)
> +               goto out;
> +
> +       if (c->cyclic) {
> +               vchan_cyclic_callback(&d->vd);

why cyclic needn't such fix?

Frank

> +       } else {
> +               if (unlikely(status & OMAP2_DMA_TRANS_ERR_IRQ)) {
> +                       dev_warn_ratelimited(c->vc.chan.device->dev,
> +                                    "DMA error (csr 0x%04x) on channel %d\n",
> +                                    status, ch);
> +                       /*
> +                        * Errata i378: the channel is not disabled by the hardware after a
> +                        * transaction error, so make sure it is stopped before a new transfer
> +                        * gets programmed.
> +                        */
> +                       if (od->plat->errata & DMA_ERRATA_i378) {
> +                               omap_dma_abort(c);
> +                               d->vd.tx_result.result = DMA_TRANS_ABORTED;
> +                               omap_dma_start_desc(c);
> +                               vchan_cookie_complete(&d->vd);
> +                               goto out;
> +                       }
> +               }
> +               if (d->using_ll || c->sgidx == d->sglen) {
>                         omap_dma_start_desc(c);
>                         vchan_cookie_complete(&d->vd);
>                 } else {
>                         omap_dma_start_sg(c, d);
>                 }
>         }
> +out:
>         spin_unlock_irqrestore(&c->vc.lock, flags);
>  }
>
>
> base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
> --
> 2.53.0
>
