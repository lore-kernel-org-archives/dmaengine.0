Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797349383;
	b=jI+8u6xn5o7LgBrkU/AjOGmLh9fzKWFJEPKhQRXx8eHDdEpXAOGxvInHeVUJPPGyb1WW
	 SMIvdHgaojHxY2sla0KexmrFuTD56nrYW1OzWU8jH2zdYg64vTcvjsplDa7+HDyjLRNNM
	 PvPvSqKla4r8KfCu6u8NgZ6TEO0+f5FzyRQ9NoqYdQaL5HbQT8u1v8WzLM/lYmLaq/RQ2
	 mpNUo8UvqVbIZXApmj9sqbi9yvkF8w5hZyTYklc5ZLtDmwZ7yi1X07Srao/77xa8yap7O
	 iILlo8+3jC21fTA4i5yMJvCZxDllFPnT4GeAiHsphEoMKQRUyTJfnQwQmAlyrq66Lfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349383;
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
	bh=Le0w1g1OCnAZ/iUms9lsprFQlitX1hZzUNEBtsYBiBQ=;
	b=TLx8nXljPt29R9NmbUPRgftsmcAP2DjfTNfI+3UCe4zxkCFGZcxmQXy5kuxUO0pYF8QS
	 Hnc5rvHfxmuEUGECoabFsJ8ywLGd7Q2UvOOhYbFcVlRRXWGPROzQz7i892YtPSK1WsO1f
	 /uFk04eAin0PE468EB28PMFWo89yfhyqpR0Qq5QR+3D7xASyDVgRkrI/omDDOdUvmf+B7
	 8ZCNoETHrAMUT4UOX+YoDtgAGj8jF9qfka0om22pUxvaty7oj1YZmKQ5SUuUT75IH+eTi
	 qvK0+IE/koh3WtiN6uPtBZUPOjAQxurKiTI6lznGlVwSkfVaRZyUiZrppBRbWpAD6pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XKy2p0zg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.34
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013034.outbound.protection.outlook.com [52.101.72.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9F7606A32E
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 15:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F9F7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XKy2p0zg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Anmh+aEt7NGbv93nir1aIGN59WqDKakwiBusisBP31lmuqtgwHm0nbBJnWDBfuI3xQkUTQeQX9HJLd0fVUPE4XvXUQ+FeMt0JmP3MEOrFyqROsP1eS7b8URdAIZZ7uKuvCdstlhkOSna4F4S/VDaEo1T1QXVR8Ow3spYLbmuw3vcSoBNFZJ2jjXcZ8cyEwh4CsOmBi8m0AHRaNd/64AFeI66UuYyatSpn4HOhdU6Ra/6IkRpcZQMyWANf0ynfRU5H4dgiKvCjX4SV1pFyOsbDTGLE4X1Bw/G3ZBGAoeg9EmyRUHHgWjyY8V4jpIFdHQU1AwiAD1vXOovFfOJGQsbvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Le0w1g1OCnAZ/iUms9lsprFQlitX1hZzUNEBtsYBiBQ=;
 b=TsBqvojWKvPWwM5KP1SlhOk0j8auDzCPatBHX530laN87E11SJYVmuIW3YgHIhVFb8Kkm5gNYJvaicQZsh30EV8Iy/VhnF74WSQdVPjiWZcT6qKvPEgSHXdRi5R5MF/KcAtMSHkUIXWlUkhM/UtKpRO8dXUkHk0sSCaPhPPqingOLWur3zVrP/gxZX0Vx9OM4WbsKRa2q6TBER7qOV5IjGXISLC306wMPETRk20HgyDVHDvU+O9lqO+wL9e324LwXc+gve8EFZq9hrtUMYvUQQWw2+X/OmzqBew9mmHrs49yl1mGoBaPCupPPHhHVkSXvlldrQ3goVCtOor3CcPwSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Le0w1g1OCnAZ/iUms9lsprFQlitX1hZzUNEBtsYBiBQ=;
 b=XKy2p0zgrYMV8j6uXespKrM4NX08F3Y3smR75YBBAIx3G76C6lY2xzbLMbp2jELQ7IK1hlOe6CthwjF9cATVekUIbiuIy0SxS2qeYx8KrSOa5xhwnUjtToqQfObx9Bs7psFgfXfyoa5JmFda69Ma/9vY/53aNJI2PWy6RqnBZOg/pvXBAzwOkPmdIc/vMxb8YvaUsJPKZy+3cxWSys08nrM9hB8mFQsUuj0ApPGsFalfn0gwETVkc7oiEY8EngpnCI/Sm8sFxxf7NP/66xTPfa7Qb71dvc9rKJNGjDa+H2fTAkgATxq/2onnmDZrRlNA5raHsaxb2utxn7moIDQyWQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DUZPR04MB9784.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 15:42:52 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 15:42:52 +0000
Date: Tue, 15 Dec 2026 09:42:44 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Thomas Zhang <zht_304@163.com>
Cc: vigneshr@ti.com, vkoul@kernel.org, Frank.Li@kernel.org,
	tony@atomide.com, dmaengine@vger.kernel.org
Subject: Re: [PATCH v2 2/2] dmaengine: ti: omap-dma: Bring back errata i378
 workaround
Message-ID: <ayFf9PoNmg54vVc_@SMW015318>
References: <20261214053147.372439-1-zht_304@163.com>
 <20261215080558.479620-1-zht_304@163.com>
 <20261215080558.479620-3-zht_304@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215080558.479620-3-zht_304@163.com>
X-ClientProxiedBy: PH8PR02CA0020.namprd02.prod.outlook.com
 (2603:10b6:510:2d0::9) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DUZPR04MB9784:EE_
X-MS-PublicTrafficType: Email
client-request-id: b1cc3a69-7c04-4f1a-a8eb-fa50c75301ee
request-id: 6f32c82a-a843-4317-7276-08df5ac2149a
X-MS-Office365-Filtering-Correlation-Id: 6f32c82a-a843-4317-7276-08df5ac2149a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|19092799006|18002099003|22082099003|10067099003|261022113327099003|261021121427099003|261022075727099003|261026121527099003|261021123027099003|261102123227099003|261009223027099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	ARJHBaywkKaPHe5jvKlkSqbVFwQuzgVD7oJ9FjvUR8TwOCq92UgiOKZV3fIlu9VFJWMoN04F/UuDVaLS4VtzKnJ2ZUj+mmB6skz8Gg8ry/sihxwLCwKVUaK83HZTr80W4xJ0EWC3C9rsCZ40lB2Tex8Zl6Pjqb0dFsyTZOn8paZuPg94d2u9y9vQmWZ8ou04+je2iTZOahTVhDYIOMRVrhy+xwtvncjYypdRrf5/gMeMEhp07vRaPNT2P7Xdaq7d1GSCDVSKAOb8PsExMOUmaw3BxJfmhWUG4/wdWSlPvZXsKg81yoxMcCJh/TZOoFqDB/kTbgH7keA75Iu3aO1Ggk/sXTgio/sFG0Q6Ab5cihxaLY8g53ne3Iw8zqhsWnvjm9We4XYqhqVBiyV+8A7VhPqWu5zw3/Skm+d0P6hDVcy/J77ZcGHGaAVDfDNpWcsucuIrjmEpW6YDhkp3cCGvetFeKZ8zETqtFIBAEaudZL5FeweT1cpTjtIg0ELPJRPkpNGEJRUe8NYTenXfPPI3P9lQnGbilZ+SY5GyMsc/VEp4WM2ejbqJ5XUPM25ux1Pl/NgLAvMfWF2QBFZbglg8ITSdPpqzMoEb/clDckVEvYU5w+2M27sVaE1vMO7Nm3nVgTjvp9stZ4rynuSWtpCFsYpjYBZowJRKe9CLzAJo6LQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(261022113327099003)(261021121427099003)(261022075727099003)(261026121527099003)(261021123027099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6sfLYjXOi1YdJxoanpZA/dzzbs39MgE6TVZSozjClxYz5aHdHrv0c3vNNO/V?=
 =?us-ascii?Q?DD6BQIw1Jj1QwH+yaIcDT46K8L2j1mo8fDH8wxR4nukWt5OEgbhgaVAaivBP?=
 =?us-ascii?Q?29eS3vTd2vglVHJrPXRgzkjaPpgljdi8Zn0jihbCiL75sztBO7wLhsbQ19Qa?=
 =?us-ascii?Q?Oq7dVdUFDF+CFISf4gS9i/wbNVabgsb+Hb9qJ7Y4KV2PQ/klnEQoDT0CuB47?=
 =?us-ascii?Q?PGzyc8E/mjsAga1I5wuBe81lC0+kuaxTrgAXqU5sVnGZy8lEGMgwb1bRv1ex?=
 =?us-ascii?Q?bEKLOnDVluYean92gznjgWWtmBL+KD2dg3rSSKvC4EEjWSUixS0Y8fX6UcBY?=
 =?us-ascii?Q?HuH/EjPTTQDxY8xsEDRGDM+dqpLDcVzgiriRYj0WaL5z9VIb7nzsU8+vh1IO?=
 =?us-ascii?Q?Q4CRDhbkUXccDj9gAwjMt6ZlrahRQ5cTWwIfOb7NKaavbgLrRUo2t2H8A9ln?=
 =?us-ascii?Q?gkuCJiDqzEi4uH0aoOgc094VVJOlu0mBLWhTVVL0an5IwrrJMDTiowDQMHJa?=
 =?us-ascii?Q?3aFfZRCl4/yJD8O9qHcnNTgXAKS/eymS5DFBx7Tp+bfdCxyHIE0BrNd5n61Z?=
 =?us-ascii?Q?QS2JVbxLp4nvJ8e+F5li5j6toI3cQRUXge6y0hLrkIqZsOf48VRxTx6VVuKU?=
 =?us-ascii?Q?isdnXwPwWq8tYHmia2PVjiCU6nugNlJxrfGXq9YaMfHmqi8NJK8uM8c8Jy+1?=
 =?us-ascii?Q?54sS0b8fSFNs0Nbd5Exjh7g5WR6fZkXbDoVKGoyOBnfG7omuIneINxsy6F1J?=
 =?us-ascii?Q?CHm8NI7t3MLPZf0AIbxPdlA+NM0Qzv8rqcE8CkOo0455zCZ6Q4b3cfp0DtJK?=
 =?us-ascii?Q?bMW2nKqI5QyyWjyqNybze0y7Ygu6iKtwr9R0R3FbRzdJ/N7o6IBLZ0ZqoSUs?=
 =?us-ascii?Q?PnPk48vMFttnqc2mQhgf/+yUpT90zO4hD2trd/suQDppR3RyEcFATKS/+5zw?=
 =?us-ascii?Q?3l2aRP34CmhlZ9To8l6US4t05s+BAucyJKwIyG0Es70dtG60HFizxRrwBfbr?=
 =?us-ascii?Q?+GvRjHv2CuuxiQJvG8Wtzv1AsK/66EPDh5K0TLnDgVZgsuU0wGtmEDCCjgZ8?=
 =?us-ascii?Q?gnI+aWhYRy+HfuWlbJ4RpoL2BBNPbdL1H69MfF2ieGwusmYRX0QRyXKrM2UV?=
 =?us-ascii?Q?gAqn1ERRxm9tV/JpcHZkbk8RPP6aDWmXb9wnGAsV4r2HvGINsRCejF2ry32y?=
 =?us-ascii?Q?BvX7mTmfuiJF0YuWblXqIs/aMiTdY9jM3GWqxj2/y9F1ctk82lR+iCjK7mRW?=
 =?us-ascii?Q?BJouyP8C4lKvWCc8ohMkrTCsyHpOge3uVfhV9r5YAXqk2y9/MVxI0+Dk67T3?=
 =?us-ascii?Q?vL60hvNh9sU/vZT7hpyTtOCpNJB4j+5ppTi3/Kvl/oce5ubc2nTyvrCPc1zW?=
 =?us-ascii?Q?oVwwCCkAbUwPx/T9bM5QJx0ijkkbjINbga8yS6qszGpALSTmAPew+L4YtUlW?=
 =?us-ascii?Q?7+ioRT2Npp8JWoTgU2yNkxBOyJP6EbOQKrrhK1LdIVpw3C3b2oLi87xFMXL4?=
 =?us-ascii?Q?WhSOkAFK6ie+lx4fa8GnPW553KiFta5AcQJffzWWfPVtCMricTGJ4CJcon8s?=
 =?us-ascii?Q?EFsaBNFqxD3QAgk/menkWolKDPPSxWKn/TRhAXWvzxwpf2rP7O1PkoRm2fwl?=
 =?us-ascii?Q?EkLZnL+5XQIcJmFBA++bjTWkdrdCPYwVUWBBg4WUaqGvVMVZl4YGk570dZ39?=
 =?us-ascii?Q?3yIgJWlBYW/M7Cw7PDnE41kWK8uDJ5Q9ib8iRhSR5AEj3RYhN9WUocLADYS8?=
 =?us-ascii?Q?sdT2pO87lUUFAEsJBtgPakUokYv/KuhLkhYB11poltq9hSeqxSgr?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f32c82a-a843-4317-7276-08df5ac2149a
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:42:52.7936
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oi3y0zrMoL1ZuyS+678MAUpa+DrRl3GSZ8BQUMK/aL8kTdso02btadBtJzTnQC0CsSygcdiEP87FuX+nJ/ijqB2Vg5VDuwsWZ22I4beuvEIAaF5mlIVyPbfv/ok/VxMA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR04MB9784

On Tue, Dec 15, 2026 at 04:05:58PM +0800, Thomas Zhang wrote:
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
>  drivers/dma/ti/omap-dma.c | 54 +++++++++++++++++++++++++++++++++------
>  1 file changed, 46 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/dma/ti/omap-dma.c b/drivers/dma/ti/omap-dma.c
> index 26103bde6a21..9a24c8ef97f3 100644
> --- a/drivers/dma/ti/omap-dma.c
> +++ b/drivers/dma/ti/omap-dma.c
> @@ -538,6 +538,18 @@ static int omap_dma_stop(struct omap_chan *c)
>  	return 0;
>  }
>
> +static void omap_dma_abort(struct omap_chan *c)
> +{
> +	uint32_t val;
> +
> +	val = omap_dma_chan_read(c, CCR);
> +	val &= ~CCR_ENABLE;
> +	omap_dma_chan_write(c, CCR, val);
> +
> +	omap_dma_chan_write(c, CICR, 0);
> +	c->running = false;
> +}
> +
>  static void omap_dma_start_sg(struct omap_chan *c, struct omap_desc *d)
>  {
>  	struct omap_sg *sg = d->sg + c->sgidx;
> @@ -614,19 +626,45 @@ static void omap_dma_callback(int ch, u16 status, void *data)
>  	struct omap_chan *c = data;
>  	struct omap_desc *d;
>  	unsigned long flags;
> +	struct omap_dmadev *od = to_omap_dma_dev(c->vc.chan.device);
>
>  	spin_lock_irqsave(&c->vc.lock, flags);
>  	d = c->desc;
> -	if (d) {
> -		if (c->cyclic) {
> -			vchan_cyclic_callback(&d->vd);
> -		} else if (d->using_ll || c->sgidx == d->sglen) {
> -			omap_dma_start_desc(c);
> -			vchan_cookie_complete(&d->vd);
> -		} else {
> -			omap_dma_start_sg(c, d);
> +
> +	if (!d)
> +		goto out;
> +
> +	if (unlikely(status & OMAP2_DMA_TRANS_ERR_IRQ)) {
> +		dev_warn_ratelimited(c->vc.chan.device->dev,
> +			     "DMA error (csr 0x%04x) on channel %d\n",
> +			     status, ch);
> +		/*
> +		 * Errata i378: the channel is not disabled by the hardware after a
> +		 * transaction error, so make sure it is stopped before a new transfer
> +		 * gets programmed.
> +		 */
> +		if (od->plat->errata & DMA_ERRATA_i378) {
> +			omap_dma_abort(c);
> +			/* don't complete the cyclic descriptor */
> +			if (!c->cyclic) {
> +				d->vd.tx_result.result = DMA_TRANS_ABORTED;
> +				d->vd.tx_result.residue = omap_dma_get_residue(c, d);
> +				omap_dma_start_desc(c);
> +				vchan_cookie_complete(&d->vd);
> +			}
> +			goto out;

Not call vchan_cyclic_callback() and restart DMA, if err happen at cyclic,
does cyclic silence stopped, or hardware can continue?

Frank

>  		}
>  	}
> +
> +	if (c->cyclic) {
> +		vchan_cyclic_callback(&d->vd);
> +	} else if (d->using_ll || c->sgidx == d->sglen) {
> +		omap_dma_start_desc(c);
> +		vchan_cookie_complete(&d->vd);
> +	} else {
> +		omap_dma_start_sg(c, d);
> +	}
> +out:
>  	spin_unlock_irqrestore(&c->vc.lock, flags);
>  }
>
> --
> 2.53.0
>
