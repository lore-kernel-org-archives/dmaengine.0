Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796407034;
	b=SZ3XIvJSoBm5ZmNt36yn2Y4F47p2a2Go1kXrYgJSeBLWKM0oh0Rmp5ERHzZfCIjbCzjC
	 jf90Gj2pRu99MhtXpSw/9hhoCW2S5p704LYQS4nYOaV4NWVnubOWIQxWuSzSJGv3GWChA
	 sU4q9U1KwwjixcrkD2TbXejUm7/KtkQKoaFkA2DWYn33gl2cuw4Fmi7WW1macouirNnFK
	 ecK+ddnXtraIYWMyK38AprKW+sDO4Qnw4xpsqEVp6VVwPjvQZslDnNJWZ5UpOzplGbmck
	 gh1qqYortGARECqKNg1QFHt2gKMPudpY4vlU2TgqOlhQmfXPYU5eM0h1RSGitstVm2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407034;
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
	bh=NJ65M+W5XsESxS+vZHsys85KHFdcx5Qs2dYbBLLIxPo=;
	b=RmXpU6UkGxOc9RobSy6SrnqIpG0Su/pVJaGTtXn/OuAeqq3QqC6nlds9vEj89ns5aTnY
	 +sKxDuXqNBbCDppdP8bl6dLkX329zwXFp0QfJ2NRd/ujYBzrti/+Emqgh92WHNOJeTrX+
	 iehlj/0u9jxyt7D++FbtbiGI4Wrjur1a7fdmsBW2MachkjL3UBXtzo0Ff3NcAZ3hIywOB
	 iS5sH43NCgj+ui9Fj1Rp3TpVCkTDvavX9OyVju37UDjvihab2zUjkdfK3EMJ8pAgiHN+E
	 FfzylMmnhWD/HQF3CnDwx856uGgIyQg9HM1eiGfpOp2Y5rx/ABd0vqbf3JtlCiDCyhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Rg3aeLKU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.57
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012057.outbound.protection.outlook.com [52.101.66.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B31D606A322
	for <dmaengine@vger.kernel.org>; Fri,  4 Dec 2026 17:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B31D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Rg3aeLKU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wnNXty/UENZZ/RDV6EsnGYhnOP/1LsjEpB6PDFGozJcAeQRVCLnNPktaqg4KLjNNGIFsfSQGYK4TrtBrs94SIP4FarRRyZS7JxJ/eDGYQOVbpVtSc0yE1Fjq2xrbN5J4t3I9UlFAd4fV/SOphZkzAyhT53loRrDyIDzj1E4AueAOACT7tPCbty4vnxjpoKo5LtDMX2TA3FxftuZ24sej8sVysqHFFPvyrJHwvnrRfpkBx/2IvNIqa2EXPNNIoMz9NVg8lN7GxEc85NybYrG4xyTe65rctx17CfqgYXhzfDAkbO54jUyL9PhqNHUniBBqLZZezjMnChbRxC9CYZKZtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NJ65M+W5XsESxS+vZHsys85KHFdcx5Qs2dYbBLLIxPo=;
 b=n0xgMooSncTuZVutUk8GH9TOstbTVyFLoxilZ6m/jWvFjWAFy+BR4Q6l1FO2TL1GSYU6wkkZEzoEgyUm+KOlANVcMIy1J72e6Vyu3L/OVLPUBGp1mNcEd8TMlev9193TTw/tc+EKmskqVEkJ7Osc7w6/oVdf2rNwqhXbpZ633NFJrTYzR93vqQdDV80ikf7ihjWc6+dyKBf51sZmmrmYXeaRL7+TydL+qDeXbVGNFuNkme8OusWcSmNXvqSQce0leL2wqVOlFTt4MplHY/MbYuOXeFhgkGBFwHeoXSREkCz3JXkbx+n+7Jp/CTUrPI7FE7H0jw7QvTP0xbobrzZI5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NJ65M+W5XsESxS+vZHsys85KHFdcx5Qs2dYbBLLIxPo=;
 b=Rg3aeLKUOmwHmtRVgmq5wnaUvy38ChBpaPtHQr95sM9WJBo5ICemgP8rQ2eW8NFPW+KA+L4iKJ3srpAaEOFvwFK67+uyEbgvfQACAxFMrJZOXDByZAst1goNCGy04pyo/BPLaOJEWcCuYtZ9ElGkAUlH1JfhrlB+i1Ckrbfc7UiF1QkQ24XhgPEMvDYf8ebKLhbUTVpiSpfjtmyBqBtc23FluuRrr+ThcWqgPpXu/2kav6hZGw2Oi+hvCJ4r+KjlEWxH+ot4GqJxkuO698twYtWdMPlG3caOBYu1iS34AjytDXjCCdNFP1XDtI4ZI9MAj6YSW2ekCPbLmOJZkjWt1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM8PR04MB8018.eurprd04.prod.outlook.com (2603:10a6:20b:236::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 17:57:11 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 17:57:11 +0000
Date: Fri, 4 Dec 2026 11:57:00 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, dmaengine@vger.kernel.org,
	amelie.delaunay@foss.st.com, mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com, cedric.madianga@gmail.com,
	pierre-yves.mordret@st.com,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 6/7] dmaengine: stm32-dmamux: Use managed DMA router
 registration
Message-ID: <axL-7CPQc9F8K9Dh@SMW015318>
References: <20261204121630.1720746-1-202300460064@mail.sdu.edu.cn>
 <20261204121630.1720746-7-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204121630.1720746-7-202300460064@mail.sdu.edu.cn>
X-ClientProxiedBy: PH0P220CA0010.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:d3::20) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM8PR04MB8018:EE_
X-MS-Office365-Filtering-Correlation-Id: 87458c22-0732-477c-70e3-08df52300561
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|7416014|19092799006|10067099003|56012099006|261021123027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261022075727099003|261021121427099003|261009223027099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	bhMSKkaudTJwj1OqaftAkrSvxq0EFgwW1osQ5n5UfPQXzjGHObYDMthmsuIWmj7jZioZm2APF6Vw95V7NUHeSccV7KT8ksGJipfjhkUj+2IEwwNrwLw8YnY4coxrIpN4mWVLXhRnEh8EElHhPh0moGjssDhVMCRGKMmS4mI1tIPHTsMMT9Fq1vgBuJExv5DDBdMBSJ2rY5ILX0RXPMPr/Y8+aH173724ws2cH33aPQEpA0lLLC0U0xvXJnUBl95msFPA/OoQH+1mph5VYV+28dWMOtnrUMzHotDrWMRazGIe3UnremdX+HZKKY88XZKfqh0WzVGTsocBSu6ep/mSnxrYy7Ay3EnCz2XveVph7lP16DNnt6YchigN1Sml+7MFozsF25OmTyNxBnd+pCtfRi9AkncJtf0aHJZpF0b6306BicxX7ky/eaMBeY0Ve9AKfSE059S6GtDJ5M0vMwlFkHRV/ZnjGFvcpQjBkfGAyYlXoLQDSYmc/LFZ556URMETOmda7RfwTRVJSyUVtESbZ/herNgfIxF1ZRCzAdy1/Xw2FgSa/+7iVTS9Gr/VqCHiA+PgZS+ZAOQP6FglrmORdN6joB5/HZ9hRNWY6ekV5zKRdb2K8hWSVgc7smdtCK6lNAdPSnktdERf2A69Krg56zeeJaDg065Wi6Xx8w9FJYk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(19092799006)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PDqDyjZ2+0tuwgcf9H39zbU2MQOBRyEZOWTh+eZBGjB2aRw3kh0KtevRMz3X?=
 =?us-ascii?Q?UT8u62qcbTIQUA1zIV/htlU6DHMSRA5Fsi3EfMooSw2SWwZLKf9QN7jZskmq?=
 =?us-ascii?Q?LezLxO1+BwFBxrid4F2c9gcrfhOAuOfB12E8kNZvLR/4h9SRj4l0d+zQ/xRI?=
 =?us-ascii?Q?gYiTjcAhajarwkld9RCEXWsuGuQVDEtyO2Ks2EfebO4IKZ80ujxKw40VGT/A?=
 =?us-ascii?Q?wHbQ8LurDw18be9A3pZR3yAZd/SNEEXQNnLKeiXumBooF7orgegPRk2BGmnd?=
 =?us-ascii?Q?d8qHzn1YgdUTaW2dzcKTwnGGCgyWnplk//Y95d0YdJkQNeVaRA4VvlWIC205?=
 =?us-ascii?Q?EyTFsFTJtY2R1/MHnfops09tdmK5v810BLbG0ZoL154fhw5f38frZcsI89/z?=
 =?us-ascii?Q?1bp4BBFnUkbW+b60rbTaRuQLWUrxseSsnRRPhTuHIhTnPo53mjmu8iI5y9yn?=
 =?us-ascii?Q?ya6quzdQ1cBb3yCKTwrWtaGwCgqQ4oDd20Cgi8r0D9Fxi7nDluKaW2v+KuJS?=
 =?us-ascii?Q?Oq5nBPeoasKZ+v3jyDXnU8hkFYAv5dJHs/4IGY3kD1/MIrl0hsKlD3p/udE9?=
 =?us-ascii?Q?SRDNUGXFEp2d5uHw9mXbdIFIzi9TIMHTzyRqI9mUkXt7OKNrUNpJsWbGfTtn?=
 =?us-ascii?Q?ldQI0+Pv6ScJYJ4ymq1zBzdH3zBWxLMJkOXJba5cxgVHiA6OEgQI9ToH/V/y?=
 =?us-ascii?Q?vwAfHffMA328mcbp3ygHV9kMMCncY4m+kn+LgqqQjI+8ryyRCVl8WuH2QCE0?=
 =?us-ascii?Q?cTey4KBoNg9LUc0TeHP0PNAWz3KsKXXQWOjv0JPAop2OQLsdu9iqv69P57nm?=
 =?us-ascii?Q?blVxwP65irbTRCIdKdOs1MWzRiU/ELnBHss0g9bY8G3UkCWFSUe/qiNqyotm?=
 =?us-ascii?Q?y2CGCAspNEOTrBADRVhS+CaerlzUBTAU22L25Xh6yF8QrJtGRhd2LANhM0iU?=
 =?us-ascii?Q?KIsV9acCpJ+MlsWdJu2+5RwGskEWt1Zu5IUPQbjmEzI9zgLuhZeafqcB6mOJ?=
 =?us-ascii?Q?crbeCyY0n4AW/IxlX7xJ8dGYd9tkOEpf/t/LOtI+04OejU3QK1ixhbqhVePO?=
 =?us-ascii?Q?Tl4hWVLKWV3kpVBnC2Ua1WaIIoSW3s+Am8sW1149xW6WueqDPL5+Z4aThJSw?=
 =?us-ascii?Q?hLnu/vqVJ3qhFt8N+48+X5llKjXH2ZRANCYrnwYy5e80Tx+9gqwjzlsCoRXM?=
 =?us-ascii?Q?OC3zYzT63ixDVtrLTkItTcYl7EB87jwJna1kPXWc8JsLrgPRXVmzhkp86gLR?=
 =?us-ascii?Q?0d/+3TIGE4xtLH5GDvKMsoZjRU07TVziUeziPQr401kryY3AchkA9UXXXI3d?=
 =?us-ascii?Q?i2cPryTZe50OY6PxJibo04El1IH3si215WAoZqbxhAIgmWPt9sgP1mnTUwTL?=
 =?us-ascii?Q?a3sfuUIQHg5MJAELStrV9FgSX130c5+6rmQ25qD6s1gBAGHeg2BPWrBZ5eZJ?=
 =?us-ascii?Q?qUJ0Xbga2xzFBtZyNjyS3YN4AsgsIsVQhadJJW3Iu5ENehCYZOMTQc05hG+c?=
 =?us-ascii?Q?zzWNiHK6wo2YqrouQUokdusebMXGYkwoS9ErN8tz/5v+nbgg64q6gsxop43f?=
 =?us-ascii?Q?whD/h9KXDB4hKVnXGO+ZoT4Zmfk0j8PHKOnNyQQEhyLeWBFApbhotnBeURj2?=
 =?us-ascii?Q?jd4YxsLS+k6u+5CgIlPYf9bK4LiWVmvxMzQyShqKl+jrleQ1rKROhGPyBuxC?=
 =?us-ascii?Q?j8g65qsdKEmhu2R5lEScSU2TwrkXJTSrF+50Oumn5SU94FTpi0wWrKn8XDGW?=
 =?us-ascii?Q?C4C8GfucDEVQds+dP1LFgRZZuh7lMLfe2fITo/3g5Y5MksDFs54S?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87458c22-0732-477c-70e3-08df52300561
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:57:11.4196
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G+peLyyNGmBOtSRfwed6LSTwG247lewCjA6vQCWtn4sJXRPjcxZyZZs1noezgReU4vOHfiQWwzVD15/dik19EZW6gZxhyEr98u+O//HpFzg9HSPjQEdmfYCod8zl/2M8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB8018

On Fri, Dec 04, 2026 at 08:16:29PM +0800, Tian Xuechen wrote:
> The STM32 DMAMUX registers an OF DMA router backed by managed driver
> data. The router entry can outlive that data when the device is
> detached.
>
> Use devm_of_dma_router_register() to remove the entry before devres
> releases the router data. Keep the probe error unwind for runtime PM
> and clocks when registration fails.
>
> Fixes: df7e762db5f6 ("dmaengine: Add STM32 DMAMUX driver")
> Cc: stable+noautosel@kernel.org # relies on new API
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/stm32/stm32-dmamux.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/dma/stm32/stm32-dmamux.c b/drivers/dma/stm32/stm32-dmamux.c
> index b3cacd57b..3cb9d4051 100644
> --- a/drivers/dma/stm32/stm32-dmamux.c
> +++ b/drivers/dma/stm32/stm32-dmamux.c
> @@ -290,8 +290,9 @@ static int stm32_dmamux_probe(struct platform_device *pdev)
>
>  	pm_runtime_put(&pdev->dev);
>
> -	ret = of_dma_router_register(node, stm32_dmamux_route_allocate,
> -				     &stm32_dmamux->dmarouter);
> +	ret = devm_of_dma_router_register(&pdev->dev, node,
> +					  stm32_dmamux_route_allocate,
> +					  &stm32_dmamux->dmarouter);
>  	if (ret)
>  		goto pm_disable;
>
