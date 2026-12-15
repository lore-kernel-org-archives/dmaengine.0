Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797362365;
	b=iCdoCOVLZxQtCWa9njTgpCCNAC7k7mMcfCPSYJM4/mL5Ja/gX3z6Gl9paiD1EXalzkI3
	 PIxYQROHbcBFz5BBa0l1j2jKx+ue4N/YyrfvLTO0+CxUetFItNbgjeDbiayu2BoeR3Xoz
	 2qP0xCg45N2BIK0IJjaPcAkzMzCN9FcVq4sMl6RLgHJpg+HUymDSVjzeEDzBe1A2fDJoz
	 mSLT5BxfSriqPWYV91cc8h5hY+52GEw/hb7FcFgiQ1D9Xd8BtN6fT3SYnsmhYC9jhyKry
	 lTN5tb+7+39RuTeqCp9zC6NypBkrMiBo60WAiXVLFj2qinubd6nNJH6rBW7oIP0sD0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362365;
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
	bh=cHqxwFWGgW4iJ2wnBjb6ICTDK2skTc6Wlh9baVU0/SU=;
	b=D/ksPFIM0Q1mPBJzhCTSdbFvvvkjvVHA3K5oolwdmFnBDhlkJn1klCBTcNvpXEBoJJZ3
	 9ryePX1pFSqqI9nPeAF/RAyLCoynqLl5vD4SNS28fw0qdujPsvLA/69cuh4X73135/bQp
	 ZZjmjR9xBn8uwye0fgptxzcUbjpZqd1TCXz3aXVdTk2YhGYf8mDNmN+WQywGblFl3Uwkd
	 PE/NlRv9RiOsXEH2uUd/Va9wdkZ3O601Bklai0bR0auPXV2LRWHzk45hSpF/ec9ItAWQX
	 6QtXL/zsfZcGMFnPCElw4J+jWf9XDp6yql82B5wzvZo5XxGD3yk/dWpJwNnIWD7gdZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wjIkqliz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.11
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013011.outbound.protection.outlook.com [52.101.72.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9D0606A31D
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 19:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E9D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wjIkqliz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LdtmV43Mwh7wKUj3+dbgcIDWoEvqS3RgJGFfAhokP1ZntxCYaCOxctj/yMLCIVoR1DZxwtbs4MamyiKlxOGWJSVJqf5tyBq2De/XrGQ8Fs1yvgg/mtQwwhU1xlqa5MzvIIpLUQk/QZu4M+u8W1lgkt9phK94MiP+z6eCVFubpGDIu8SvlKN6qJ0ZExuCG2YuWSYN2flFuZQoq0TkqLlqEC11Y02KaeNTxpejuJbzagO9XkmKcF0slGLFhYJcTXKtsF/lZ0teSW9i8wdpKcSGXninS70s7b7H7QI6KwcRBKAA61/QvKZT8hWw2PXvHKnQOt7Mf6sCB41TbDAekPQCyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cHqxwFWGgW4iJ2wnBjb6ICTDK2skTc6Wlh9baVU0/SU=;
 b=KvpuBEei/fEseCyfL5i3jlwL4spQ/547snZItp7T+ndzTBCW0Yk4PcUjtKIbhpMzEJ5APbPhkrB2q93fyPCFaI4mmmAiO014GMv7ERz5xp2tdX0jDDgZPHeWhPM/qDMYyjeyIhRx2XPiLYtESzEnZQNtmGcMIJkw7t6VAumTyAySOu5rfoVXf+t2UCCtBy36+KmMnfjnngRwKOcHPlBXiC7XbtJcka+mJmCoXkuLtngE+LZrzK8tYMlD6Z+0RNti1SlkIkbq26XpSwR1iNS1G6qIJLgs1BGnmNcCvlG6MdY/ZAz9wYLmXw6oKG9I5h9kn+eeRUeTSImLR3dJDnlF4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cHqxwFWGgW4iJ2wnBjb6ICTDK2skTc6Wlh9baVU0/SU=;
 b=wjIkqlizJWc3XjaHP8oGT6VkIjrWJvQmcp4SgswRMp5CSx+FidfXW1yDDWxWizrfr5Vob8mJF37UKmgJyN6dRUKZUtX6SMMijWE0eLV/f12V/rDmBADl1bLD9XvhwVpLOguli2q3LvRhE/GMUk1RLTCBV4Pe4+RUHQytUwxL631BLwJ5iRoYL7fj+O40Njva57mmADZd/+mV/NsxXqbfxg2hXMeit1aYIi+xfu0F6GM+GdvChpmjj9KVgIRhDKmzE8YxeIPT/aRiVB12gbku+1jNUOIWXr/4DCJuKXSmsUhy+farYkgr/3vHVSYvVqmOi8XRppikmMn+V+2w5YluvQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU6PR04MB11205.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 19:19:19 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 19:19:19 +0000
Date: Tue, 15 Dec 2026 14:19:12 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com, ray.jui@broadcom.com,
	scott.branden@broadcom.com, daniel@zonque.org,
	haojian.zhuang@gmail.com, robert.jarzmik@free.fr,
	amelie.delaunay@foss.st.com, mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com, dmaengine@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH 1/3] dmaengine: bcm2835: Unregister the OF DMA controller
 on teardown
Message-ID: <ayGSsJYws9R2aNOY@lizhi-Precision-Tower-5810>
References: <20261210115256.122293-1-202300460064@mail.sdu.edu.cn>
 <20261210115256.122293-2-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210115256.122293-2-202300460064@mail.sdu.edu.cn>
X-ClientProxiedBy: CPH1EPF0000054C.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::657) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU6PR04MB11205:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8cebfd5c-b542-4d73-a28d-f66fa37956b8
request-id: 07ec7463-f842-447a-0c47-08df5ae0513c
X-MS-Office365-Filtering-Correlation-Id: 07ec7463-f842-447a-0c47-08df5ae0513c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|1800799024|366016|7416014|376014|11063799006|56012099006|4143699003|261009223027099003|22082099003|18002099003|261021123027099003|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261022075727099003|261026140227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info:
	iz1X2LTIW+BEOm36oXnNgohj+ESIS4B5d3NXBPzRky8DF7k9Tl9/KdMjnEj92Hj2qGO5jUoo7W7vi4VJQZ8atK7MroHD2wWhf486yv04fv65pc0MBIeTTP1jqEvNtksu2sj06lhLEttb3MtK/gwL0V+zN+YkHMh5NgI79oRvF9oBlF74rgWCIVSmLmTX5skgkKDzEieMQLzSGQjA4oarfWT9rndBjc98mvWmw2H1cqSYXiX1jQKyvxcbCwK4RWCa6Stp4mB4qMcP8VDVcR5FMbxDCME5WoOCeWyihAnCPmDcHpGf77mptsUiy77HPFEc53qhyYiVkS5aqQ4J0q2i3Z2Wd2ckNM29g1Kzq1Pe4O9QoftLoqZXKcHiJrkMpkiYcfhfem0eqf31VdBCdkvsiNZFfNlkki+zRpOOxpfrbbG/Tlw1/ISqCF4DuaJOLmVpV7gzEeO82NQV9bTOm1W9UI+0zuJhWIPR06SnX83FDGYmEQM/+20Nw6cmLWF+1l204/mBLzKa4CinsnlqyBl07BTXqB3foqLYESEewEkqB3/eNc2hY0LfvsLNI9bjIUmP6I8dOr79rsCA2yDhvbObH6HlF+JD2Jwz2RlwWflZH0BdAUxjeNg1pOQqYIrGbSH8+NBr86Or56EnxxwQ56lPa30WsVj7q+f5jQkzImSvmsULgmjSZcAZPNNe6LtCzbQAacdmM+RcaomW21B4dMDbKMkQp+Kxv53PKn7kjs+oFnk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(366016)(7416014)(376014)(11063799006)(56012099006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261021123027099003)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261022075727099003)(261026140227099003)(10067099003)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CMNEqjzsNFrIMBUfug/VKzw7OCU5zAcICrRapDGGN4IV4vuCjpzOuaHmHK79?=
 =?us-ascii?Q?ghPcF2dLI7s4RiK0eZmlXrwJBS3sxsmqrowgvzLIC1A087mANI8IZZlSfdSo?=
 =?us-ascii?Q?qUHMJe18WYqFRgMrVPP31CL268j/gQW0oDVQF/pRglUuPH7+mh52NKLumEp2?=
 =?us-ascii?Q?CgGBlxrx3TN55KqhNB7xrYMUmQXR6SChZExUTUT0IDJwCic+lL02bDKHWME8?=
 =?us-ascii?Q?Y+YZLmM3tV8Gb28pRlWfLMV350YqUaMScj2llvwz9+FnscTN1JJg81D+IEcO?=
 =?us-ascii?Q?c84RvA+6D8wr8RJKC9qqEm8IoVxmBV+L0AAjOqPBDYyTEXK/H3rNqX9zIT57?=
 =?us-ascii?Q?+39PfHYdk53w2Cm3/uibch/UT+Io5CW0J4p6Xr8OxAvtzXdpXM1q+JnPi+aM?=
 =?us-ascii?Q?Jr/0hOilMmnNRMiPrKTCMxMF7peYl46DmkNIAd6gAwR4E+iXXr5rGRfzNu+v?=
 =?us-ascii?Q?pOaxjgmGgtmZsUkzsccZgcFmw8WBwjQn7YLcfuMmwjVXwKcerzaSnlPmkDu0?=
 =?us-ascii?Q?SrXQqUc65Q/lqIB8o11eik+5F3+vWOSIIzNzwz5X3nOJRN8RoDFLOdgpIAGs?=
 =?us-ascii?Q?82nn0fuSHkc0QL80s0LTBpabpGDetoXmlxGB1bQ23ey5cmOOTamavZWf7InA?=
 =?us-ascii?Q?v5bXuJ9TtxnSvZfxfTjUx9hXvecbsw/YN0O8pcjsLmuo54k2vC424MAxKspU?=
 =?us-ascii?Q?MtaAIYX3urU6FADNdRhGsGRTKrX06wnGobwIx3Su/B+zZBBhz7cB5UicKAP6?=
 =?us-ascii?Q?AvhkoHz5A3ujD91j6OfyiuITeX63s3Hy+QM4p9fet1bsc0ihsNszHGusvsQt?=
 =?us-ascii?Q?OTN0beUu0dDdij+UsxS1IZhQcbD8iMXUNamiLC+YMzvaxRthxb4jyu/VLh8T?=
 =?us-ascii?Q?QShxDNPTd/p1A+zZDuTADK5XQXbLBejMtJosTZczyAXXK/MmT3xewOiYoVbR?=
 =?us-ascii?Q?8Yj2evyucPCGVweGUbifjQA3zgtlRuaWDCGwEBVIFNlWNWoYT5VH+KgEJjFa?=
 =?us-ascii?Q?N586JXDCRYFDMsNCdldWtjh/8IJ8HiXkSuHLx1NGxm5F4zsZ2eyV/Hp8uftk?=
 =?us-ascii?Q?8eoFc3+MU+A1ykylVCsjWsgpP5EOZrUF4JxMet/gwear3leXiLzfU9hJBxlj?=
 =?us-ascii?Q?bNsI8ewpAG/TEadCsYlhugj8LTNU1eRCYC0pnemASEvB52USQPG1cacG4a5h?=
 =?us-ascii?Q?GMUn4TnrZVswGxH/nAmk18ZtDT37KlINFRPjUAPaDtjefRZ+/wdIdCRJEL/q?=
 =?us-ascii?Q?zPjJ6RMtnPrGm217/xAy9B460XjE36ylvGxPqGq/DjtetFx8cPRK238q49rz?=
 =?us-ascii?Q?gxKggHtnbppiD9mMrlVtRIJ0oSR6PHLEUiBxvhiMIfiZkCR9oR4AlgH6FCni?=
 =?us-ascii?Q?11xTUXHge4g0ExwUYTeIKOh7uusRsNCpf6dBF5IYZkox0F4dUrF7/KLNM+aF?=
 =?us-ascii?Q?amElWselU23Bs6XiMi44N0PUeVelkCLYdoPxnyy70z6Bsfj0hVzjkV3idYl9?=
 =?us-ascii?Q?BRmuRX5MfNUBwbZmDiU0PIauQgJWAt6OS1jhYe3qiA77bXF02wy2wqIKBkIw?=
 =?us-ascii?Q?0qMO1qbX3IUNsSXsNh7jYCsHsIgbnr9jpMOXCLzt39q1LWOgDlrI4S5gs8Rn?=
 =?us-ascii?Q?nVjh5IiwvOLA+X1h0ONJhZAYh1EDyayAvaxvLOL65CkiECihh4oIHBUznzrG?=
 =?us-ascii?Q?g3LTeewZHCOvBlCsspaPDhq32u3x8h9XlJRlogW/FIjWxYF5OmRY/BdAPGV3?=
 =?us-ascii?Q?dedBt+6jzWB3FTuIGPdawzRUynotgQzjW9Vetphh1o6gtCFdEKFg?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07ec7463-f842-447a-0c47-08df5ae0513c
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:19:19.2917
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B0Ld5Vp1MidNOVKKDmYue6V8JXxIn5UabWHABSJj0PG1mJQFO6lNMlLjROxz/zTv4454Q8bRi29mvD5onNsQHAvbUKRKUrHLB0Btu6D/35xiIhzq6pJzzFCFDC6ib57m
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU6PR04MB11205

On Thu, Dec 10, 2026 at 07:52:54PM +0800, Tian Xuechen wrote:
> A failed DMA engine registration and driver removal both leave the OF
> controller registered after its channels are freed. Withdraw the
> controller before releasing the channels on either path.
>
> We found this issue with a static analyzer we are developing to track
> memory objects that escape to kernel frameworks.

Needn't this paragraph.

>
> Fixes: 96286b576690 ("dmaengine: Add support for BCM2835")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/dma/bcm2835-dma.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> index d41b0f6ec427..aaf67f97ac6c 100644
> --- a/drivers/dma/bcm2835-dma.c
> +++ b/drivers/dma/bcm2835-dma.c
> @@ -1011,13 +1011,15 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
>  	if (rc) {
>  		dev_err(&pdev->dev,
>  			"Failed to register slave DMA engine device: %d\n", rc);
> -		goto err_no_dma;
> +		goto err_free_controller;
>  	}
>
>  	dev_dbg(&pdev->dev, "Load BCM2835 DMA engine driver\n");
>
>  	return 0;
>
> +err_free_controller:
> +	of_dma_controller_free(pdev->dev.of_node);
>  err_no_dma:
>  	bcm2835_dma_free(od);
>  	return rc;
> @@ -1027,6 +1029,7 @@ static void bcm2835_dma_remove(struct platform_device *pdev)
>  {
>  	struct bcm2835_dmadev *od = platform_get_drvdata(pdev);
>
> +	of_dma_controller_free(pdev->dev.of_node);
>  	dma_async_device_unregister(&od->ddev);

Use devm version API to fix this problem

Frank

>  	bcm2835_dma_free(od);
>  }
