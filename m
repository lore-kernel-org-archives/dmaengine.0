Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796154111;
	b=w1JXuPaV0oSxu6CJDTvOWAQXNhy1hhRTNHUg/Ft+Y3oG0kJ5mLzytVBra/4KJ2Brp07P
	 FNofw0otdPaK8/tqlymbry7V1WWuYKWtMiZjZr4g4vpQYPfedqstq4N8Qb4vsYFgUbC70
	 Cy6EL/1c900w2ASWDWrRI7c/EzMFIYZqj4WteBH5Qu1tUiuw+Y18c6TfRPCWxjvUE0j3+
	 iR/sOjCfYHjx04O72WPf65fr12HYNXH7yX9Nw5NhHeQtz5fhBEPPq2DdCC4GxwgrUhnTu
	 p6gfWZgF77dBu2Game3CuWI5HagV02Vkb8n6CBkwxhjCkgvJWbexJU5G3igyZPSfM2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154111;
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
	bh=L4eYDwUFTiPXYuYvNIrtA6iKv2KlpODguSgjyxHU1SU=;
	b=TVYe2tBNYOKBEzUEvQ04i8Bi/um72hYLGXde5MGssIW+aDgiDCHi3OrxPLDgu3X+GDZh
	 ui9DsaqKs9HAHEpL82s7vE/Gk/toQHpJr/sT0EPI8J7w7BjloI6+LL+hkid+K8T2IuvHS
	 Mc5WQIH84Zbvg5u1O04jX8gAqF/hrHBSSEYyzGIJ3EZKDHKpaBauElc8+s3hiIjXXOjQu
	 P5cH62RtJRuCdjvVMt5M4+v0CjcLVWhAlVzwVYr7cWJijXebSWneJAfdEHdolueOV+3BO
	 YNqVWPvtbFWRgQPCZV/PWvzGZ8ifcpNRbr2yZW4x4tGHCd9oTpKXpDWcBDt+mC2860Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="uf07jVz/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.43
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013043.outbound.protection.outlook.com [52.101.83.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D251606A327
	for <dmaengine@vger.kernel.org>; Tue,  1 Dec 2026 19:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D251606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uf07jVz/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EGtlhGuk5dHSQ7qcpAynuY8skeTt5YKKxdgSEBtAF++1qTP2j5aea6AUXvClc3Ts+KnD882jwliRfyjF32m92udkYqp3UbGPiyQ3HeIOy4vEcW1cNXY+bKb3yqLd/bGaEXvyzXkEG5mOZDY9QxdtneuZl0l6HP05MY9GjFP5ghpKCw4+c8Or5yqFJWI4H6xoECk0BO9vtKTJlhLu0I3Jky/VcjP1xQrMDNAKBbGs9Tpx2GMWhoS0KrEdUPZTpzDgmMsjaS6i9tdxp4sD3ohtAO67KtakFQDvEGxnXwYvVpkpam9q0nrG7cEHLxExOKUYhf9Nxjjka5n1YYyzhJf23Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L4eYDwUFTiPXYuYvNIrtA6iKv2KlpODguSgjyxHU1SU=;
 b=IB2KWDASn9qBcdTAEPp9GxqEXtQv3/8rcTmgweXFOtk102Ivjd04moJIyNknM3nx9my1jBD/8gCZ5eS871l5t6Z2RQDjCnqq/QpEepxNP4B1FZ8Npgr/1HwPJHk98xX0+2e92tRBzsR+s80UGig9015pMMwtSb85v75CzocW2TQCZAKrXJLrnWLW/aMb3VfxTmGNdizw1eas3KAhoNaNNDhSuSdHKBpPLp87AvLhckSOZgIpp9UVENaE7lI2GiRTEbTiBK84hodhqWs8QlL6sEbp0DjxZTAIgKQJRLwnznmiy1orPmCpgYGcdABYZxvJgMSYtJm37devsRQOnLw+NQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L4eYDwUFTiPXYuYvNIrtA6iKv2KlpODguSgjyxHU1SU=;
 b=uf07jVz/ogW6e/CdGtOxP4KHMV7QUGlaxFo/lYs+y5HnwRwbL4w7ExJ7RcS7fJ0GCFhxYTHAwngqC8K2rPcdtzw5W3soqBQ7f9PyrhcCSYvnBuzjTwVHiR0jAw1xW98RTkkDyRLXIb0bykQdmpDWoMyvFrUhujOuK5nkkfcyaRrQwYUJgqIZKOIlx5Sx72BLt2ZJ4hUaWo9K16s7K32ZTFR9rC6Uffrb61EFMCPzSVWGp28Vr2RtiMRnjMhhhb8rdmDAE2yqcdAKuRkeFFSQY/d04ZaGsoIOP7uLwFBL5hnZnTY6Qvr09Me83kRmiKUCwemB9oGgGZnmNcpwoab0zA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MMZPR04MB481271.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 1 Dec
 2026 19:41:47 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 19:41:47 +0000
Date: Tue, 1 Dec 2026 13:41:38 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vkoul@kernel.org, alex@sverdlin.org, nikita.shubin@maquefel.me,
	arnd@arndb.de, Frank.Li@kernel.org, dmaengine@vger.kernel.org,
	liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH] dmaengine: ep93xx: Withdraw the DMA providers on removal
Message-ID: <aw8i8ioNrRMoRliI@SMW015318>
References: <20261128110227.875382-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128110227.875382-1-202300460064@mail.sdu.edu.cn>
X-ClientProxiedBy: PH7P220CA0099.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32d::23) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MMZPR04MB481271:EE_
X-MS-PublicTrafficType: Email
client-request-id: 176ce451-86a6-4dda-ba55-ab8929d6ea25
request-id: d917cbc9-bfc8-48a8-ec79-08df4fe322b7
X-MS-Office365-Filtering-Correlation-Id: d917cbc9-bfc8-48a8-ec79-08df4fe322b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|19092799006|22082099003|10067099003|56012099006|261026140227099003|261102123227099003|261021123027099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	8RYDoANzhNXh5auZOmyZ8t60ar1PzghYbvBYA4nMwJHOVf7tdsl2DX9GM4JvQOnu+dCIiWauZcLiGFqcRwAF647GLt97BWZJZGptS7qtT602N0tv2K4iD3AZjlh/ns7kk89VdnNobf/0utlYUCDzTEN9oSebetuz+dqeYkXedZKIjYnjiKeTX2pDNHlmK+B4j1zYzyqvVjKHrrXDJLuPckugA94Za4CRk43RL4Px+ttpxbbnXta6uJUapbo/A235Od1gY/MEEhpBg5voTdxATzizArQptiAMKWZgCoiauQYn3Dj30xchXvOXmT34D2yEoAPZ0CbricBy/4p7UJvXlzO8A7MBsJjRYJ58Y6eo8kxDu+jNFRUVFgNQlw92RfutFufAYvCxjbyBH+S5vawOIy2rbNQeS6go/1Wgqg8QRJXcgWlJHfXi2KcALi80nZsCooor268L81FUYrNrXa567ETzj2091wCqqK8hvF33mxUfSkpr1P47F9vXVzi86+EgE189dwyH0PgOmDLx2T8Xhk7haxNHOSBS7qRUPH0ZotgLBtNimpiI2Bh2Ewpj3KXUs/VLalIrecPX25Encx7Buv08r83/J3RxwSJIsY9KRO2LJFlT45VFt+Gon4OTpX2IG7+TMiBU8MXkoFEsN027GA7ifKIzlgAeS7+TAizq9sM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(19092799006)(22082099003)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261021123027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DO5QzS1a+gauvMzZFutVM7PrtVRxpiU/0NGe1p72/ePcrSNr9LdHqWWbswjI?=
 =?us-ascii?Q?J5FzvAbHRJFs1yGbiXIO/zySzxQoJHz0d/H6LZZCDM/QopXiaqN/0mnwpPju?=
 =?us-ascii?Q?HikMBFROzUJLODOhMg+bqiwer98IpTkVlN+BzC9MJWQVAbbvVJTzGjFWP3zJ?=
 =?us-ascii?Q?ORjY8d4ZFUXg6N1IP/xkmm/Mns8GotYcmqqgVG0GXUShklUL2hQPuMjZzMER?=
 =?us-ascii?Q?jvyZngSWq+nC9Nvwd+eqJUx8lmugr88UuFFcxazwPTbmOMoPTVww6ttUhUYl?=
 =?us-ascii?Q?1aopDC7RMkWg3cciNOUmfmeXp4r/BjUl36nHsY4VKc7LydpKJb7ustEeTNbz?=
 =?us-ascii?Q?d+9STNI5TwkXRBddxD0E0IZqL9a8NXuszk+ygwnltZpcRRMMLJ825I5e+1Lx?=
 =?us-ascii?Q?Pac93TXGoYINIId4ZRHeMhWuSyhyIUqMdwzk8VHOXu/02OyJV7Fjt53MVIf8?=
 =?us-ascii?Q?/LfhsMJlR9OMjAoqQlJb15esrjZ5j+GUPTJJZWqjE7+NhPfYvXdnBl+tj/n6?=
 =?us-ascii?Q?ZhAJhRv5uJTkvoUg1xxKpoP+1r9pffvCZjCGH1D7D2iNdlTz0OCUmk/h2kM7?=
 =?us-ascii?Q?3KYWDnl2+vDmFXv+WzNcXmHs/CJFA8hT8M2zNsUVV8H4LRa5ap7+I5xfvvSg?=
 =?us-ascii?Q?ck9FKoZiSDpwm9NQ8WcSS92VdIB9VUPNwxJBozt/IAkbAzQAGljtfh1QwOGK?=
 =?us-ascii?Q?xUUcSAamSBMA593x6o43q427PHKyo2O6MPSYwDHhMofL05/FCwesa8om5ER6?=
 =?us-ascii?Q?Q0uDRsbp4XAeaOO+ihQM/i0PAKfpS352V+88Cgxgo0513i1EVsh5RKK3b1og?=
 =?us-ascii?Q?HsLm9RGVqszv2p4f2MjYYlv7T5CMpWGezJyAgumOWumv0XOLxkFfsHBLM1Ha?=
 =?us-ascii?Q?JiUB7oz1h/lxqLzf55BzvDuK2mmDRI8yUgA8FY+sbUNMU4RennvtdWxWOiot?=
 =?us-ascii?Q?GU+2QfhdvKl1p6rE9fK2BZncLJe1Wv+Pg5vSNmZwF/H5sQiqkUlZPalo+3aN?=
 =?us-ascii?Q?hNQ36w6kTj3vOY5ik3bC9y/xvFN9V73ftJVeJPxnBoD5cbpU62/1jUKbfKEn?=
 =?us-ascii?Q?wBXOGGshFZ2D8iBl4TTWFmmTi0bs8vDTW4KwR9cPdCXklVQzRuto5/3U7vk+?=
 =?us-ascii?Q?wg8cVjovYoBrcXZLl2QEbqxj4JBn1W+xoOnbzyeffBW/IciS7fbXGckXOLpT?=
 =?us-ascii?Q?8HwJUjZvxibt+wJ8NbjAJHPef0y+rNAanUT1Ulu03rLllCL5ikOdXhDDOJr9?=
 =?us-ascii?Q?LYzbo8k0b5HmAMC/xEOGx+WZi4c4bMyVWhoIt6fJhW/+fqld/B0BBwY0V2+b?=
 =?us-ascii?Q?VU1FrOiOY4ZoJAM0ueU1iMgTsI0bKyAL9lS0tSxgDdLcZVtjm0tNdNSHfErk?=
 =?us-ascii?Q?2dJlGIjGhBZEmMf8ElrnYlS5gfcHStXCXlsaTrK6FROgA1wtgD6NxnnKPZvc?=
 =?us-ascii?Q?5BJDMGIBIldBJA3Bm6vT7tOBlhTISodD0QQO1nGhh2ekzZ4qzaM30rZV6quG?=
 =?us-ascii?Q?Y1Zftd+jkgL8gGsS8e0no4pLRqHCb8vqIqorslfbeLJq4qGgp82lIDmL09eN?=
 =?us-ascii?Q?tE4a1k96Z8fCauqP+i4qJ5RrV5evQtcltS8WX1bhiaVSIFp9Vc7nCZixZAE2?=
 =?us-ascii?Q?wuN1/d+EZGd7va51/MUThf1XilMLtOZj5seyYxHNbIzPTzc8V98H1gY94x9i?=
 =?us-ascii?Q?DpBCHfLeLSXmA4X/96hFADjKRC9zASyC5nFA9b/w6hCpVQdIdH8Ap7VR4ABY?=
 =?us-ascii?Q?Cb9+fr389fTc0jngLp0pp2scmXkiadAB4Pz2MosXq748I3VmfUX3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d917cbc9-bfc8-48a8-ec79-08df4fe322b7
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:41:47.0883
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: R2A0W9xhL0k6fWN4nofhYMMVYMweSsXIiQ3Mja3av8c03kJ5Xlh63qojRTT9ULLllNiQncipZKfqpQ9FZq+3Ycd9ca96PqW3WM3MmOiQMIc53wyia49+mzuBK+qJFpHM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR04MB481271

On Sat, Nov 28, 2026 at 07:02:27PM +0800, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> The OF controller and DMA engine are still registered when devres
> releases their channel data. Manage both registrations so the OF
> controller is withdrawn first, followed by the DMA engine.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 2e7f55ce4302 ("dmaengine: cirrus: Convert to DT for Cirrus EP93xx")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/ep93xx_dma.c | 19 +++++--------------
>  1 file changed, 5 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/dma/ep93xx_dma.c b/drivers/dma/ep93xx_dma.c
> index 8a0b66a7d886..dc11cf740edf 100644
> --- a/drivers/dma/ep93xx_dma.c
> +++ b/drivers/dma/ep93xx_dma.c
> @@ -1539,28 +1539,19 @@ static int ep93xx_dma_probe(struct platform_device *pdev)
>  		edma->hw_interrupt = m2p_hw_interrupt;
>  	}
>
> -	ret = dma_async_device_register(dma_dev);
> +	ret = dmaenginem_async_device_register(dma_dev);
>  	if (ret)
>  		return ret;
>
> -	if (edma->m2m) {
> -		ret = of_dma_controller_register(pdev->dev.of_node, ep93xx_m2m_dma_of_xlate,
> -						 edma);
> -	} else {
> -		ret = of_dma_controller_register(pdev->dev.of_node, ep93xx_m2p_dma_of_xlate,
> -						 edma);
> -	}
> +	ret = devm_of_dma_controller_register(&pdev->dev, pdev->dev.of_node,
> +					      edma->m2m ? ep93xx_m2m_dma_of_xlate :
> +							  ep93xx_m2p_dma_of_xlate, edma);
>  	if (ret)
> -		goto err_dma_unregister;
> +		return ret;
>
>  	dev_info(dma_dev->dev, "EP93xx M2%s DMA ready\n", edma->m2m ? "M" : "P");
>
>  	return 0;
> -
> -err_dma_unregister:
> -	dma_async_device_unregister(dma_dev);
> -
> -	return ret;
>  }
>
>  static const struct ep93xx_edma_data edma_m2p = {
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.43.0
>
