Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797348996;
	b=F0OckHq46t4K7cV6PhywRefL6ebdypJjPsg5cDnzTJ01XbUWcZkssmAAXIbk+k1j7DDL
	 zA10m13mNRO6XLWwFteluOEsYT/at8qQRGyHTIoforQwPuXdZIn4RGV67jeF4shjAiAtt
	 qDOh/Luns0Z2AmTFru04kIiyLprNxE6+Ywj5fPLGoV2+E8vokqk+lRbfBpQO6f83ZuuEb
	 1wcfDMjRuHz+7qWeIBdjTBS99CKd03C1hlYODLnXJlzv4CiwgDVgodmKZfroKHeWwhcnE
	 ppXfq4voO6n3ys0ALmoFjUVwMbiwIDOn6RPH0wYmkeSE6IgMrBskipfEIxyt8XSwABw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348996;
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
	bh=3KJPGe6lpndOmlmUoY+Ca5MrNhSW1zgDMpD99AeVvSY=;
	b=feLJj4WwCDYme74NbOgvE9pqYFTK7ICLbUMKkKFveQYN6poPqr2LTLwhDG5mgVNB33ju
	 ModEqMj1y7rNJVA8efy/RCYummUKxNjvTCCEvVbPk9lF430bfxh00y9pjOKQZPYBkS8ml
	 B8CQKeaSnayxEqelt+lpPlIN8g2ERdUamVloyZFbiia2LmtbItMGj4BnbWlpzERtDb542
	 Bfk9/E+ItJy14jvnO7JFraOwzeZUHSAfzJuUq4esMp7PeUYV7Od4YkhrJQQy+dl5Z65+V
	 m5R1HSDRNSHLFSOtDlsi2tT3l/aLPt3XFVYM4X5G9fv5VjYehfyiZGgIacJEl6MsLsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BlKz8H2B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.4
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013004.outbound.protection.outlook.com [40.107.159.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF37606A31F
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 15:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF37606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BlKz8H2B
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wNrlW7FhS5bVWqDQIXpSnuYmDMWiexql9qapdTjJF9vVzbIu1VUvdtPyAjUqLMldl7TDdpUsQ3NeObY4UitCTtu8vJPWzTeoqlVR0FalWZOkxJzRRwhARLUwYhQZvMA+kDN3uOUeYG6TH039TZczzNV/7l86Wli9BjK5abHoS1SUt0K0p+kHzgaT+lHN8jgiPu9xbnkHzGU+EFZhXXkTco8fMXZqYsAiHp5PIQrwYt0W6ayIStpP1brh2HTQdNrq/V5AovUZ8RLKfIg6MZZBMkzjCGJHKg9qvql52iGA6ettCjxjOosd8VH9VyQ6z0auVC3CaagMTfyu6ymSLVKs8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3KJPGe6lpndOmlmUoY+Ca5MrNhSW1zgDMpD99AeVvSY=;
 b=KOhqVPh5ONq71UvSN611JSMMlzXOQBvOGxqr1bE/wNy1lbbb/3LUCzIxT2nmi2fSNlPseHyU38KeVD1JTrvIYCb5K8Zxsg5Cvl9lN7N9DDPIrF0OJuKf6n+dHZ09ZSzDD93yzhishh19j1mlLNwnOZXSJu0R1yi9pSlwPvZko8k6hAYHjLxfIBq9bN+GYb9d9QRmUKGo+Xy+JrRV1hGD5gBDPHJa5lYr645mftyMCuOJW7/YkMXwbQa766T5QLLqmzsY4wdB48Hl3MK3g5KNyBjHWac/H/UysQYBXT/oiCh+07Qw0OhS1wpO3Px393rFAY/MNh6qDF29mEJjHXigSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3KJPGe6lpndOmlmUoY+Ca5MrNhSW1zgDMpD99AeVvSY=;
 b=BlKz8H2BPt1j560BRIKbhq5NGKiZ/gAJ2b7AXX2NDBjlLYlWQKD1V+HeYyj187FDR2GjtO8uZTb52JWvaAbDonMvpNQEcdpyxhWMgZ5lr5hnzxolrtf+ph/Ixk8x/fqzqE/STnBUGecQChuAs4uyBZJbNLtGBNq/yH+oxmtgrKCubU20gT7tu8CKUon8pKqB2dIqrxO0azoKej3iOMgqfrYEPm3kzFnJDdUHiAugBKFWh1buRokrB9jKi8pXZLEcvpaLw3VV+a5l82Giw6xFHYLuRc51j+lrn3D4sm0mTTVZBuSWktSTZ4YDWOqQg8O72xzZj0sNLa+ZzBIFSvZJjQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GVXPR04MB10852.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 15:36:31 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 15:36:29 +0000
Date: Tue, 15 Dec 2026 09:36:20 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Thomas Zhang <zht_304@163.com>
Cc: vigneshr@ti.com, vkoul@kernel.org, Frank.Li@kernel.org,
	tony@atomide.com, dmaengine@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dmaengine: ti: omap-dma: factor out residue
 calculation
Message-ID: <ayFedIvtzKlronwr@SMW015318>
References: <20261214053147.372439-1-zht_304@163.com>
 <20261215080558.479620-1-zht_304@163.com>
 <20261215080558.479620-2-zht_304@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215080558.479620-2-zht_304@163.com>
X-ClientProxiedBy: PH8P221CA0032.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:346::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GVXPR04MB10852:EE_
X-MS-PublicTrafficType: Email
client-request-id: 78be4956-ca34-4a38-a0d6-6e7e51951526
request-id: da0b596a-2be2-4579-f659-08df5ac12fdf
X-MS-Office365-Filtering-Correlation-Id: da0b596a-2be2-4579-f659-08df5ac12fdf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|19092799006|18002099003|22082099003|10067099003|261026140227099003|261021123027099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|261009223027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	L575WI7Fst4iz3ysFXOwoUVpOfd36/Xk+NNhqSVoKBPmOup/dGefzUeQEV58IZkGRfAtYqQ1r3xPXPsHMsCncQcNSlKOpI+m5zpDD2D4bmFPUCvuZyT1UHZVjawfmyHgJLln0W4Ucllq3azl/a2DoydscFpzJqt5FhhkMehH65RpnhpkntAFRltuPtJBs8jpibmtBMpcvvIWwHP74sZPRnfN4rOxMGQYVUoizPnl8SQe/3w8keY5AHBnbuboGXDeYROGIXWXtMfb/Bu/Du6Dfp2EB09QupTE/QKv728LpODHCU0vF4i5q4adTmWsT2NeC1VkbuSREonfyyM1xogWPcYy+TAbIBkoosJPeYZvPxwGuTPwunkZ2HBFHyK8QpWEiAoYuGEWmO5KJIx5UqpMk/KKy2KsnLd+El6rviaZOGBc+rn1Jw+4W5gndS06omnMqFksxWetsK0pLYboY1qmEuWspdv6M2WwTpfXI1lPuNunLrHyJNipcQaxPQNb4tQsWEaQx6T+n+qMQfcDkTWhGqsM2Urf373qbIvyR9K5d0OZKBQ44UdRzIrd2HBN0PxHro21riQ8+h+L1VNDjDqhpB/dhEkfZZxPbHEftzS0f+YXO+Oji/GXwZVjlmrvp3F9NUgBB0JGvaOC5Bn61WZAHLoE/7RY4XywUiH/Ejrh63Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(19092799006)(18002099003)(22082099003)(10067099003)(261026140227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(261009223027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ha3cpXtd0PMLLET9Xp1PNa0IfVDeA7ikqKj43k7xIUayAMjSJFz1e0a5Nu/s?=
 =?us-ascii?Q?crnobXFUwJnk44oFXrzUxFjaSPT4Uta3PN3d8w/2lGiiudHcWeLchyr8lnk5?=
 =?us-ascii?Q?MaI8wbCCy4nRdcY0zYuxWi+aK4r5rdIMxWclGXRaCpwuU2Yn3f7OjAGwpX3d?=
 =?us-ascii?Q?/fn1AwnURi27tp2qkGd9nUlfFaiJ6NdWCRiQVHuLICRyccnwO/NuLf1NLrq3?=
 =?us-ascii?Q?C1UQ3P9EoffnG83hFzksZwyFIONviWFlGCHAXWcK7GXJWS8o1Va8y2OMdFXW?=
 =?us-ascii?Q?Ax7KxfmHtgG768h7C7SbqjkMsM1TZ8nSZwh1Ftjy3it73LKdF9+sS5bVOV5d?=
 =?us-ascii?Q?8PwhWlNwn+WuA4xlFQoK1G136RfDR/53b4GmSxjBn9gWvwV9exmNcs+SBLdK?=
 =?us-ascii?Q?2pcfXGykuigiTB8zKyOz9UobAqS5vveoqxlGUBas9gv6AUrXx5sIk+GDNKVD?=
 =?us-ascii?Q?V7BaO8EisZepcuc0YBhOVb0nCKIzoni29QXQYDO1/WwU2xOU/x/37bzPrGVZ?=
 =?us-ascii?Q?x83UCv9aAT6bJEJgxp6BYhFGheuLxGdvGuSZAuZUmT67B2B8S7xmVsjFqNZp?=
 =?us-ascii?Q?tYjjG6xdZodT6DzTvMbodVsBY+P5BoDcPpCbFpkQRPexRpUGPx5fkSvj19G9?=
 =?us-ascii?Q?uQmJxan/GzbZMvmTjjdUtCSB/8AhllJrKlZ+bX0i+Zwa6edHURUfu8JT08sh?=
 =?us-ascii?Q?aKKsTmjk9nT1nbfQo5QQscOsK8+FsJHEz22Ym7yRIM1Zb8mMHWdxLftsBIiB?=
 =?us-ascii?Q?gPnBDKP6Cn153nHKt0gUkVZzy8b17aKJNEW2/veIpYthIgpl0XlFKDpOsqsw?=
 =?us-ascii?Q?cWWc7HwWje4EGJQ75jI6EvU45Grcz/ZUnmiNKjEXm4A4ZoYcLNdMH1QeVK2v?=
 =?us-ascii?Q?L/lNozC/Ig411nSJTUSHetBDteJ3YvcCAtJiug2P3yk/2Je+9Rxpuk9Dk2V+?=
 =?us-ascii?Q?P/hhfFma8qSH7HwHlbdQ91iUSis5gxfFyHaA+Y60Oq15ipxiA+I/JPNu29k8?=
 =?us-ascii?Q?etcONRsoorlqNmOqYz7MztktUj775bbiHAYGIOtS+KqtqXqxaBxgr6HNNAz3?=
 =?us-ascii?Q?y4LKdkBHlmV3h12HkQPMg2AdkR7jgb00ji1Pem4MyJRxxzCMJ3IXQAVe7+8u?=
 =?us-ascii?Q?xFmQUPpp6UPBBPp9m9IV5vDXMDY1FhAZA8zmntpD3N8Jmj7QisoHzGz5HpSs?=
 =?us-ascii?Q?l5KJp0IgzU8CiQR1i6xKFmrOc61LlrDvIzbCIKy0tEMi1F24Nd6mV2yMggP4?=
 =?us-ascii?Q?1JdCpmO9Pgz0dQEWAPE3xSPMNteyf465yasl0lUPhNMYMfOf2rDkQD3DvLdv?=
 =?us-ascii?Q?oIEifRUJDSywdnLyF/pWfZ5x2Xa06JaGsWj2ZPnO/7hR19y5sSDYd3gGdnHO?=
 =?us-ascii?Q?41yBQRYUo77lxkH4Wyz6VUopsQWdW4nowi9oPlC26qiU58ty4LUkQ5ceXSx+?=
 =?us-ascii?Q?TKnWiyu8/rQ7vO1skCVgLmMuGLo9OFm0glgvY4XuW/WSXbPp9l9uXlRMV7+z?=
 =?us-ascii?Q?M/CDYmsRWGwf+JnVTUzW5I79lpeiDYNZRZ+izAToNW4ego0qXQ43GpRlfmgz?=
 =?us-ascii?Q?Y6Rc3DtUnZ10fpoJNLBMxgMxuU7NiSN//0DVaoiU8nASX4aDLXOv9U5st+dp?=
 =?us-ascii?Q?8rThUn0gTbVLbwaZhXbQ7my0SjZ873wUJpIwtfWGNRsKfJYC023s+WpgzRoG?=
 =?us-ascii?Q?Kf+ND+wGq7Su6hxlkhMpwlqO9WbJL8/fNf4kgOyE/hqe12e7KSDY9Zkuc/6g?=
 =?us-ascii?Q?ZL14UKwAwLLDfEizkL87xblYXJGLEkYiGEhmmXDkJFpav3RxS1h7?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da0b596a-2be2-4579-f659-08df5ac12fdf
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:36:29.0424
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0vKywntGqpHnIdQ1wtgkEi4hHQ0IPsl1UqzKMyRR8EujZSfgS6+/jdkPR575h1pksgfw2m+S9v3+HCYV7zgPKOGR5RBIn9MbWG9TGWiEu5t96ZsWejULBautY7CNFGAf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10852

On Tue, Dec 15, 2026 at 04:05:57PM +0800, Thomas Zhang wrote:
> [You don't often get email from zht_304@163.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> The number of bytes left in the currently running descriptor is
> computed inline in omap_dma_tx_status(). Pull that logic out into a
> omap_dma_get_residue() helper so it can be reused to report the
> residue of a transfer that terminated with an error, in addition to
> tx_status().
>
> No functional change
>
> Signed-off-by: Thomas Zhang <zht_304@163.com>
> ---

Please don't post new version to old thread.

>  drivers/dma/ti/omap-dma.c | 27 +++++++++++++++++----------
>  1 file changed, 17 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/dma/ti/omap-dma.c b/drivers/dma/ti/omap-dma.c
> index 93b6a4682085..26103bde6a21 100644
> --- a/drivers/dma/ti/omap-dma.c
> +++ b/drivers/dma/ti/omap-dma.c
> @@ -230,6 +230,8 @@ static struct of_dma_filter_info omap_dma_info = {
>         .filter_fn = omap_dma_filter_fn,
>  };
>
> +static u32 omap_dma_get_residue(struct omap_chan *c, struct omap_desc *d);
> +

this is new added function, why need forward declear

Frank

>  static inline struct omap_dmadev *to_omap_dma_dev(struct dma_device *d)
>  {
>         return container_of(d, struct omap_dmadev, ddev);
> @@ -884,6 +886,20 @@ static dma_addr_t omap_dma_get_dst_pos(struct omap_chan *c)
>         return addr;
>  }
>
> +static u32 omap_dma_get_residue(struct omap_chan *c, struct omap_desc *d)
> +{
> +       dma_addr_t pos;
> +
> +       if (d->dir == DMA_MEM_TO_DEV)
> +               pos = omap_dma_get_src_pos(c);
> +       else if (d->dir == DMA_DEV_TO_MEM  || d->dir == DMA_MEM_TO_MEM)
> +               pos = omap_dma_get_dst_pos(c);
> +       else
> +               pos = 0;
> +
> +       return omap_dma_desc_size_pos(d, pos);
> +}
> +
>  static enum dma_status omap_dma_tx_status(struct dma_chan *chan,
>         dma_cookie_t cookie, struct dma_tx_state *txstate)
>  {
> @@ -904,16 +920,7 @@ static enum dma_status omap_dma_tx_status(struct dma_chan *chan,
>                 goto out;
>
>         if (d) {
> -               dma_addr_t pos;
> -
> -               if (d->dir == DMA_MEM_TO_DEV)
> -                       pos = omap_dma_get_src_pos(c);
> -               else if (d->dir == DMA_DEV_TO_MEM  || d->dir == DMA_MEM_TO_MEM)
> -                       pos = omap_dma_get_dst_pos(c);
> -               else
> -                       pos = 0;
> -
> -               txstate->residue = omap_dma_desc_size_pos(d, pos);
> +               txstate->residue = omap_dma_get_residue(c, d);
>         } else {
>                 struct virt_dma_desc *vd = vchan_find_desc(&c->vc, cookie);
>
> --
> 2.53.0
>
