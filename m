Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797366341;
	b=TA/K4OWM+B9kcrxn1f9f8rD2jUYO+71yFQz2N/mURPbvQU3nwcNbM+GUDOfNPkVsoeh/
	 Q58CZh2NFnyJo2PzFxXqcpx7Tei4Df/z78VJdw+rg4pmbkBCTirBrFJsv7IHJpcppzIMR
	 IiTzxKEIrVSnfyza6HOdSHJ787EnsjB/mxBWbJWjPcfI87qznuLZoPs02/kV2y92Y2zD3
	 jsr2h2iKc/x0X/1fojlAi+/ONGVy5fAeE96AR88Z26eo79cEmj6KuK+G4PV/nK6CzmW6e
	 6+/9nONjilHTINjSXbU1eewIQsr9pk2eo63OPh94daYmKkdWmPyfPUPcqKK6SaePrQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366341;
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
	bh=fKDbOAZ4N5OQKnzaZvgY94T5Nz9GvbaJ3TSUp1qjfXM=;
	b=qul/N+26EPXIvp7E2lj9rSB6Bsl8nXMv3rIEfnaR74i9zU6hcIGMriDhWI6LDN5n50/8
	 6o8YbYwLkZrM3+GH36b0q/mMzGEp7Sfmze1aXTz/Q5KEGFWiKhIxsHGzF9nfEC196NtVT
	 EyB4Mj5gTioLqTFKXBPnzgEfe8o1tPuFr1gjGDs+CH/Gd/70ZZ3tjHKkn/kth1p3R27Ra
	 Ix527uke8A00TlU04HqPIbUyeBpwBMdEUGkCHLiUFINyeRUuK6mldkyhAXz1CHSBy8gv3
	 bHwsLSEbm5S3F7L7yCgDUchka+INQW8Fc/b0kn9TCuGb4lDv12mNVf1OZ45CyADhfaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lMAdN4DF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.64
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012064.outbound.protection.outlook.com [52.101.66.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F277D606A31D
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 20:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F277D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lMAdN4DF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QmCogf3/oK8xL2UOmnrEwSNPuHe4JPfif/s20gSQ7ak+LOhXR6Y4B7CMB+/EVpNkpGy6rxmhQge2SC6dTKH7U/HXtXvTlbfvUDOkgj1Wwno6Yme/JyI9E4M33fpw5PTPGKWRURcvzuNbpS43Y1z8JyKQBiUNPvIsHXg7WApbsk98/BwjjflpQg4T32u2aKTaMkTqsk2CDYusVzJ93khCgoF8+Pm+N+fRHsq6G4OOJl70nmKWNZAwGK1DsuVq2TLw5S+1W094AeHMzfGcuzZkCuwla1qGcZswOJ3zJ5Ixz/TounB8ZyCaru+vvKRA5jfU/zrhL/vtTw7VdgaBQM7wTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fKDbOAZ4N5OQKnzaZvgY94T5Nz9GvbaJ3TSUp1qjfXM=;
 b=LgQHRujXsER0cqdzUJjWq8RVDyztiyr92ZdO1B/S4TPzOoN9kD04o7RXc7oC13pa1Z4Pqc0poMjyVdwr+3NoQ+q/MtorXEWRH8dKrq7y+OV9zIfzi5H0EWSlgM9LkhinSyYenHuXNtxUK430ysdEeyaDxlQYE0M5pkbLcA1qfIAM2/gyFPl2MQPkDSPw6TJNe3XaaKVY66IUTDZehqrDW3F5aE/e/eFlSL0SWLZVcZtneoKbB21TCsm8FPcAy1Me3NKOpj19348gMA9yGRcuVI4mJZQMmEouEX5tFh0rBLDvwdzpTNVpMqiV0Y7YGbD1X9MRYHJ3Em9pnABhdI+Skg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fKDbOAZ4N5OQKnzaZvgY94T5Nz9GvbaJ3TSUp1qjfXM=;
 b=lMAdN4DFQO+Br8PXwd863SKDdz35gkamQAkp8dwOGjSinqsH0DKR34DIn7UkIw8z5IMHD7AGQ+ZeMYN90mbpzXjJBu4ANykig01Ni+Bx0TLfZkIJrXHRHaOOPMyre6sFREIwKZTvE2yczeus58F72qe1H+QrLqtiOpB30fA7ZAK4ZQiFL2T5PqWKufyC6+etiPpilDOZ//jznnt3mMUQEk4kck9tSiWgNGharjjHvjquZQXqIBGSS+DkTo2rQcYPQcxRE0AtBr2EyVlYV2bzKfu/j2yMzMQ7C3nOaL8dLBqUgIR12txN0B59f5fIBNM1mCH45b7y47kCJ6OIBuHqHQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by BR2PR04MB821733.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 20:25:37 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:25:37 +0000
Date: Tue, 15 Dec 2026 15:25:32 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vigneshr@ti.com, vkoul@kernel.org, peter.ujfalusi@ti.com,
	grygorii.strashko@ti.com, Frank.Li@kernel.org,
	dmaengine@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH 2/2] dmaengine: ti-dma-crossbar: Unregister the DMA
 router on removal
Message-ID: <ayGiPLF31IORTvXN@lizhi-Precision-Tower-5810>
References: <20261128110224.875369-1-202300460064@mail.sdu.edu.cn>
 <20261128110224.875369-3-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128110224.875369-3-202300460064@mail.sdu.edu.cn>
X-ClientProxiedBy: CPBP307CA0017.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|BR2PR04MB821733:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7a6ead9c-150d-47c8-9eb1-1312c2bdae91
request-id: caccc2ba-24f4-4b2d-42cb-08df5ae9949c
X-MS-Office365-Filtering-Correlation-Id: caccc2ba-24f4-4b2d-42cb-08df5ae9949c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|23010399003|366016|4143699003|56012099006|11063799006|22082099003|18002099003|261021121427099003|261026140227099003|261102123227099003|261022105027099003|261009221227099003|261009223027099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	CaxM69J6rUe7kSCSEdWiniiQiPwXE1mqEYBQxJP47hLN5LTS51a+/Ox+8nA8Uj6L67hFUgotn8dbu/iZuzo0t2h5ReqHtOEmxevWY9bPBL9g4WoSYqy0ZZcfV+x+E6xhIVdC/VnJcCNZ2gPDr6QcbuF05xiu4odnbcAAcOOgeeGGtsEWlo0z17riN2EE4beA6WVc1vvRY6Eu7Vci4940f1sb0OJEPNXmT8qnGRslwkrldikW9RgKjX31pBbCMZaKRM95YN11hzXBrlvn0dt4DWLr08YHJXouGbuVo9mKfom0dpSjzyNgZXwD7KIzZrKur4sRXRPJk4cMHL0ppNG3sLiyFms9ItYDrYVpjl7d8cWNnPC2IIoB6lPCTHrLnvCJH7DtIrLZZL+Pczbi7CsT4l4ulqC6nYhhdCX5ibUP0okVRioToWgYM4oLgrN+dkHzYBaJG33dxQcdXMqwHpfcLZSNCWRp7IEpxrLmUQ3uGMlwcQnWHVrMC/RfP9dsUpBtaJ4/6IF7EjhfLNMk76x/oOvEtqFJoOVbigUOl10wfVEaTEajZPAvM/piWNXGZP7Ps42q+8HiA38z0i90N9m+E2MhuA3iD46SjETMnYe5g6M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(4143699003)(56012099006)(11063799006)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261102123227099003)(261022105027099003)(261009221227099003)(261009223027099003)(261028144727099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gV9Ng3uRt8RqptRIXkGrTZZjJTdb51h7PauEtKCEo2RqifYE7tLmlG1epR4a?=
 =?us-ascii?Q?tIUmplLE6FEextfCPR1MENGHFxEPYnb77W4zEUgbVkgf2WmM6DDAF1014M8X?=
 =?us-ascii?Q?FqurIBY8gWj1FNZMi86gKnOhfHLBMxF0MFt5COV6/4z6xI3gdFK5NyTPh2h4?=
 =?us-ascii?Q?3SZKndBRHCSzXMvc5UTP+vxCvX8cBEhWEpCG5MmNJRVHzv1TbJzsS6Z21DKi?=
 =?us-ascii?Q?BwtQxA+2UUp/qLTpo8Sp9PZ1LPbeU9HDQ7WUOa+OFQgFgbkI9fla02WBNiqb?=
 =?us-ascii?Q?1LvgNM6QL3SIb3TMV40ezPd6ZAk4GRNs99hYdrtmyZDcrPzRvt2prvJ/hLaa?=
 =?us-ascii?Q?gnI6tYoBhlubuH6c2///HcDUM0pbKNdBf1gkJY8TFLz09wm9sc39mt4siUT2?=
 =?us-ascii?Q?QsEsEMBYNYcVaB8zsKmPYJGjjmG2L+7dJiIgsNokGVIVjEIjg3hjnAlLVD06?=
 =?us-ascii?Q?Z4ewFdBBKguCOHVArTR1JBGDSFPbA5xnhWTNh79CaAxt75Whk9lGk+kLXoYC?=
 =?us-ascii?Q?GJBp74RWKIrTvWrMzobIDlpJf62Bhn8RwkUjAYphAxg3m4K7ZBmCVfm4mIJU?=
 =?us-ascii?Q?5lzrA4nHJz2ZT+Znf4RG1hxiJBorO9hRvTYG28Fe6WVlIpH1IaP/+MJcZkjB?=
 =?us-ascii?Q?UhPSDcFcIBSW6bjAzPNBOLQiKCGbzZDOKxeN5J/ZqMYRYPc6tv3G4n9tkr7j?=
 =?us-ascii?Q?8upZ9NwyPbrrJdUCmc8vDvfGcMiMFy+yC5d11z6LAsNIWSdKcCC/nCDSx6uV?=
 =?us-ascii?Q?TiWy67OLwQ3K9XJz3vE1CAJHcZfhV7Ce3CmLQ6g4At2fa4zQHORQLFog3S/S?=
 =?us-ascii?Q?SsCDHDWQNGQGm66/3QApoMA/iXjpEs0qhoPNIuLtI1E1VeZFxDvkNndFI4mL?=
 =?us-ascii?Q?t0Xw1AATSI69XcWCX9hp5q+57d6YbX5EyRM0HiBPclY8Ce1cV2Jd/XyDrmqU?=
 =?us-ascii?Q?NDTuGSKbORYH+iNfYx2VQU5kDPDvFtdS4+Ih5UiOUCy3nJ4Npf7E7V2H0I9S?=
 =?us-ascii?Q?AqUI+pmwGM1cxrCmZojDSmc/M4snmbalJKDQHpzogRlcZwuR6TrHZjgQ1owN?=
 =?us-ascii?Q?ylZCk32GJySn0zBm4WjJbTvI7VSE+oeihRrh4CZQnICRuJQydkG7jQlA+kXl?=
 =?us-ascii?Q?TkW6lPFUlay7NG8XOWKvoLHf1AeIqMU+8aTqrcleL96QjXv1i1crFgsOzxlI?=
 =?us-ascii?Q?Z2Jw1uxIlW2QQwefcoM2Qkql1V/PxGHzxFRfDGoK7SgN0zRC2kNG4fuUlwrd?=
 =?us-ascii?Q?c6gEk4I/pbVqcnqjrxonkbetFiJ2/a0CFPouTFKyXukhDSE1MOebSK8ap5hw?=
 =?us-ascii?Q?MB03oqgcgTgZNF73r7EeqmoKTpRkXflnFpDoh57IQgP/HxHv60VWw0jDqku/?=
 =?us-ascii?Q?yRSd1O81xRCerEGZBfvGEfo/LZbmsrv8XYAZoXO/XHABzOEIFhlDcP14fvYx?=
 =?us-ascii?Q?XtYiwprq+ZjQOBtEcq0xmpN/e2cf3AP5ogIlQsIpOk+Vbue+5AJ0XSN+29zU?=
 =?us-ascii?Q?8WmYYhNZ4zcjHr7YebluEqOjmuXU5abIbcc1p3dUvJMauqAM/4+HMrl2L9xr?=
 =?us-ascii?Q?Rn+yVUAGsJO5YS7dt6IC79+p9MtgbE4AnvDse7A4s58MVbt075Aa5c9Dy5BT?=
 =?us-ascii?Q?+rY+vgu5JdAcUzPT1LlthaCDp5vkVKuY+doh2Ysvgj1q5nRb4L8vDzj7Ozkq?=
 =?us-ascii?Q?BZ0SxabDMLV71ndD5ZA6XdoCbRm5RcYDo5ighfu6WHBJst0YykewgRPfKnm7?=
 =?us-ascii?Q?syyv6JnK0k6VZuEXc23F1MYJTeg3zelTEnxU8o3VAw8Eut0PEWuf?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: caccc2ba-24f4-4b2d-42cb-08df5ae9949c
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:25:37.7845
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i9+OlaFhFd+EyCEyHQDIIllDDyHoGb4+nID/iGkTRuKUm3ZQLUlVxFP0MTG/oQB8an2emuo2/K8j8Yes3ZXswX/h4LFZMJdo+7sMK85Nna0MFiLx1pKXUogolQ2SaiNd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2PR04MB821733

On Sat, Nov 28, 2026 at 07:02:24PM +0800, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> The DMA router remains in the OF registry after its device-managed
> data is released. Remove the routing entry when the device is
> unbound.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: a074ae38f859 ("dmaengine: Add driver for TI DMA crossbar on DRA7x")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---

suppose this will be merge firstly
https://lore.kernel.org/all/46b5102a-4448-439c-b9c9-f6b17fbe4d43@mleia.com/

Then you can devm version registry

Frank
>  drivers/dma/ti/dma-crossbar.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/dma/ti/dma-crossbar.c b/drivers/dma/ti/dma-crossbar.c
> index b1e66792e7de..a35a8a60c300 100644
> --- a/drivers/dma/ti/dma-crossbar.c
> +++ b/drivers/dma/ti/dma-crossbar.c
> @@ -467,12 +467,18 @@ static int ti_dma_xbar_probe(struct platform_device *pdev)
>  	return ret;
>  }
>
> +static void ti_dma_xbar_remove(struct platform_device *pdev)
> +{
> +	of_dma_router_free(pdev->dev.of_node);
> +}
> +
>  static struct platform_driver ti_dma_xbar_driver = {
>  	.driver = {
>  		.name = "ti-dma-crossbar",
>  		.of_match_table = ti_dma_xbar_match,
>  	},
>  	.probe	= ti_dma_xbar_probe,
> +	.remove	= ti_dma_xbar_remove,
>  };
>
>  static int omap_dmaxbar_init(void)
>
> --
> 2.43.0
>
