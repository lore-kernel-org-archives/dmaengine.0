Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797365708;
	b=2/k9WIJkM44mZO+hFjdPzcboBcHZqPMbWXGYoKef/cTtQxyWEt79PP5njtHsX1Wq/wxo
	 dfV9PLVOdEUUPItDlKSV0uqbIrvOL+SClpmOmvwfJ4TaworazQefnt3ee6da1he6/J4x+
	 f7GWHIMScC7DGfZlo4Ckk8NbxKj/RMWwXFnJtEqcrjHGiXfByHeHfgXsMQlAA7BHk1uAm
	 PPeRNSDEaqod7Lekf4biLek1OVV6Av9101jeERdx0TsPj08nCwdUAys7OofCQ7JBdXfnU
	 g7bdfa0MeNvqLIubdjQTDpzx0y08BEmnaGBUMtF10PxOeOc3t+LvDSSdsaLADrJRkJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365708;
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
	bh=2NW7PiML1hQiZgpBjYsGBRLYk0pQ1Q8Og1srG0LTzvs=;
	b=mhevVDANARip51DOW/gmSprXx51nKhHQgpScuVxF4CmHMTu12XojH4/9+QXp74ZOl2I9
	 5ubMp8hb/f3K7I34bOuNIpc3bJJWvAFNC4AXk9fx9MmPLWwS7QvB5GNktbIVkXbtz3WMd
	 Osdnk+HykbyPfN1OtL0D0oLiWS1Fh3T0gf/anUlSv/aB+s7IJcNZMNPLVhAd/A/GA60RH
	 Nmtbez82SYtYlHUA4Wpo3a2YM5R8tWhJ3gPo0ZCqca7EOoEFjH/tJhn1QVQDPnE4PntqC
	 61Gk6k1maWcvzBUQ7Zdpe2q1k2AztU5VyUb/Hf/IpVfh4+2fgFfQRGEx2Lv3iRMTttg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SRSVXo6C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.25
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013025.outbound.protection.outlook.com [52.101.72.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FE3606A31D
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 20:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36FE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SRSVXo6C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UcJk5jx8+Lr5LRXPozxfuVK0YUDfWmrFN4JfjBNNjlWx6eUGPvnS9K7E1Z0gKcNB8/q9kwoiJ5HV0/vz8uzMAMSCi4x86vNc2CiusctCaz1xdWozsWGtoQIUEnWvHVrnt9ISSN/9mIo3tmXXp+K6gtwcimz2P/M0cZcXXdX3tAlqyclWYpZphoHbZKQ73Ut+vw3yt6JbEgRu0gnWi30CqWtztTyvahppZDyfwsBSkxzhDOZ0LtHzKpahc/k2u480Wi1fvuRhQvXX9tUSw1uy3qU/dXWAvVnSDPF+LBuKJVC+X3lEJ11V8j78lTXUSlqG4nn1fVWUqeHkZnwoeFZ5FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2NW7PiML1hQiZgpBjYsGBRLYk0pQ1Q8Og1srG0LTzvs=;
 b=W3C32Yoz4TtdnN5HUE+BB/+hmo9bkWk/QNgtG5wuaLb0b3yVWj/B/u1VL5zNPXOygI/5ic2CKBXDqrJdO7CyYCHE2qXIX59wHuzN0FlkLl3WDT0OI6U3t25OW00yn0x4ZUlro6RRh/SqX0vrvURE6YdHkCBq04PpY8B5Dq0O/evL6AM15Wr3V3fk66Cr4hfC4w8FqqGXAWS73mMp6/AjC/R0zbaVxjB8W9aK4m2M6zilWe7Sth3durg+VYF7Weyk+QkKrOKyQNQY58/hTPCa2EtUitUJo+QZ4bXWGGDkzciUg0azAEaC4Duy2VNShUk7r1u+6mJPaCaygTCOzSkHJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2NW7PiML1hQiZgpBjYsGBRLYk0pQ1Q8Og1srG0LTzvs=;
 b=SRSVXo6ClHpE5iam6bWTv8Yb/0OC+JGa1UZHzzunY3pP7IQ8J0bdf8Pr/NeTm8lfRph0I4APmZ8nFH/ymV2hKa/NWBTccZzXoMV95BFXjd1gzlV8KITGvgMf2PRmTgYZerjIN2loZ2fvCqvig7YhAtDl/U95pC27wbTSI74CbacDCq6cKkU6qzHoHF52lOxsEEOCEsdPyeW4SH6AI7pqISdCV9jis9wnuo8DLAAGBlLmLQ0E3O671KCYSvqTN2+kfU74XDOfkj+6E+IxIro+tskphIJRsS4JXea/e8KGhoQYWQWVbdfY9XHBt3uvhCTfzRP1K2ck6OTnwnmjyWC89A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GVXPR04MB12157.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 20:15:00 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:14:59 +0000
Date: Tue, 15 Dec 2026 15:14:52 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vigneshr@ti.com, vkoul@kernel.org, peter.ujfalusi@ti.com,
	grygorii.strashko@ti.com, Frank.Li@kernel.org,
	dmaengine@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH 1/2] dmaengine: ti: k3-udma: Withdraw the DMA providers
 on removal
Message-ID: <ayGfvD2VFxy0CK31@lizhi-Precision-Tower-5810>
References: <20261128110224.875369-1-202300460064@mail.sdu.edu.cn>
 <20261128110224.875369-2-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128110224.875369-2-202300460064@mail.sdu.edu.cn>
X-ClientProxiedBy: PH7P220CA0178.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:33b::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GVXPR04MB12157:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8c8a229e-2829-4502-9531-221e2b61762b
request-id: a37f44a0-2912-4f66-8549-08df5ae81853
X-MS-Office365-Filtering-Correlation-Id: a37f44a0-2912-4f66-8549-08df5ae81853
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|19092799006|18002099003|22082099003|261021121427099003|261021123027099003|10067099003|260925021911599003|260925022911599003|260925021311599003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	SB8mvv03huMBVokdxmFE89JA0/+clg1ik84tLCcuNS5jqTEKkQAfEVDJ5JK7dGDTAFdXqYUSAHMvlw7NoLFiv00YBG3VwZ2l9w1fRKQlHrvqaw9lPB5ErLTkbxAjQ/4DpbaeJdYagZNOa1lWInS6DId6ljNwXagwb/Z7zC3ds5BujfdB/bqOTh+1tJtJuVugOkTgU48uT4m56iRxte6OqCWzCwPV1nJ1JAM56X4wH9EZwHPIlfy7Saolp19zBiPFlyHQ20EEta4+4vLpzAO2EWD2A17Ozz7jM1l1o/Gc6tMyFzDwmg7s+CQusIlVzkFdqszdxkqsBFlVcHFZmGbrJR7faHoQ8ytaItMRontFSuckIKn6mb2P2DOn41ymXp6sZVn8zezIXJ01DzRzfzNInXTTtf7wLIOyS4eaIi7sEMhl3takjDhUU4JY7Tt4MQx6VTIsPjHEeD7nJkVPk0hLWk5Xgnfeec0PxbT7eBoCRBLeuwryIgovOXU9WZVyh8LxPQ6pZXsMUswGMJ3RVbRQfx49IJJS2QZ6PDxOrmC/eV7kpIxp7fjcOZB8PPOl8Vn3dSySCWmo/r2vcOspDvbzNXfwa1JpXRdrf8/39dcSECPXUH/lMhGmy2R+yM78Eqs3reK4428k+EstL3gLYo/oLH2i2IM3w2Mqk710BMZLaUQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(19092799006)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KVzXNZGPfiFYKd8r8UAO5EiIxQq9zbV8Ln9c2Xt8BCeeUq7wQNS6QnJmlWX0?=
 =?us-ascii?Q?h+g2UEhxFvi9+P31pSzxbn6IhheuEeJ15gKokjl0XcUv9jkLV2MuwbSkLojK?=
 =?us-ascii?Q?+PVF4KdpV2eT1GRPZ/ZcevLt+XCc4oC5yQ9MApNJeq6KfXEAff6Ajs+awy6e?=
 =?us-ascii?Q?abq3dAJsbjv07CWjt31AD/55qboV8JXFXBcPESxyTycTspvIjVPPqcHTQ702?=
 =?us-ascii?Q?WqNy/2N5qdadEB8LAhSzmhsj20DejPeDmSfMR3f/kiqh8iI06siUk2MhuQqK?=
 =?us-ascii?Q?X3v47SeMi3nNmbreJOG5vcOOnamR/cSoZNJwjcR6sfVUilExIf3m2YDVBjYL?=
 =?us-ascii?Q?5ttOaKay/RYxsptT2nMYl4hxDjZ3JGJetH6Yft2I5H5jOoLdeapGAiAExK6J?=
 =?us-ascii?Q?9FJj1GFOmvXvgeoMg0HNRDqRmJCaAWTNCAzjT7NRx+XlZn1WgabHTagkmiD0?=
 =?us-ascii?Q?ucNlv8AjeJBk8tDoNCICJEhfXgQXNRMR0h288KN0Q+l2/u7QV6j9jH7hOdmM?=
 =?us-ascii?Q?o5HdiPSxdeJfith4U/XmIEF55BVzUpa4UX9WjNUw2Fi1cGMijFecTV5/56Vu?=
 =?us-ascii?Q?B+KJc+s8XzhaLQQWlgyQ+iFzeZgBYraH89LOh+SwLzJ9E2WgGmNBNacl9jxa?=
 =?us-ascii?Q?oqGhPq+O0iVCU/4WluIr2HZDwU8bTJ7YyyI20d6/cHZq/CObgMD2NpCYlNdG?=
 =?us-ascii?Q?Pp25q+qg/d+tSJ1lmkn8dPeNpP1iIAxJkIMZ9OTMvieVCyirpmHbuzyxGiUT?=
 =?us-ascii?Q?s/rCy4vbdMQD/alUlwoGO9d7oXLKIjOMhv/+ccoap844sAc1cAyd+/QNrIvJ?=
 =?us-ascii?Q?CG5SoModgrXvWnPSnZJekIbhoyHCQiKUqmWqXbqWdcE6XDwb4CevIRqPungR?=
 =?us-ascii?Q?fhWdJ+RniC4wLBSN3r2lBphbHjLOyJNmyZq8AcN4k2fkSkEJEvXYJamc9UM/?=
 =?us-ascii?Q?Eu60jzqQxEdP9D52Roon8brvYHZgkFSH+F9KAwj9m0hbjs38cWbDHcxW0l7P?=
 =?us-ascii?Q?zulgVaBGI965onU2/wLS+YTYAOAaz43Iztw+sjHcyX9FF8Le/3E5N9x3o0T7?=
 =?us-ascii?Q?4OJ81LTz7AqQ+7zz5gjGzeJFitfb8Sm+GdmZSSxx++YGm40EDHqARc3/wL3z?=
 =?us-ascii?Q?f5P2wscRvKNpklZ0+3nA7XErilFRubptmRNM9FhhrhWpP5sN8i3v5K1AcZG8?=
 =?us-ascii?Q?awUOQ6ky9VQnSZq1rh4xDwSYQuj++JE42ob68Cs31R1pCl86VkOHBPfybz9S?=
 =?us-ascii?Q?brsh2PWgutz9MTjes9KNStk7+hueSU1XKAub2VIum2K+/rgs/SvkW3F1zB+X?=
 =?us-ascii?Q?zfC0fLvkj9EYXg6zh6PUXSCMj29p+RIi9aW5f7I/WALe+kt6S5ujeKYdid4f?=
 =?us-ascii?Q?SpeFictVKFjijTzKFlFo+2jKivfTCUis3BB1EbppVstB8ThJdP8u4WbFP/FQ?=
 =?us-ascii?Q?cBtDWdoEbvPZAe+fkuFwlUX7IKHGl11vhHFH23uk0L8LwH7boLpJlrjjzFMv?=
 =?us-ascii?Q?iZhC+k30RpnOPrjafvDnO8wVbCTjkDZPRtQ/z5Enk6WrcPtLzQtgwABcbbbh?=
 =?us-ascii?Q?HtNVS4+O5rgH6XkcDUIegsMd1hHvi4B2sm5I4AbKDpRxQtV6tvll3RsDKv8G?=
 =?us-ascii?Q?N5tPAcKUlwAF7YDqyhg+XtX3965zRwn7xvGeL47wHFGZkEnXmTFoEq59mvIg?=
 =?us-ascii?Q?ix3gEuAXNynsw5ysFJb+Z0t1Bda6707LcNitn7+TPqRDKUzytrNYGTNOMbYx?=
 =?us-ascii?Q?9QVuNOySmcJb8yD7JmMEex4GDtLthkrx0Hwh+Z12K0Em61fxAb/k?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a37f44a0-2912-4f66-8549-08df5ae81853
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:14:59.7791
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ds+pWhhGCMLAkKhYj2txqOiolCYWh7Alvdw7Lm617kEPdlncx3rrBs6QQ5dfX8FVkzY/TSdcn9c2Fzn8R2Ivn1qOXmFdnCfEWaeCLOUY38k3vdpZ/67HVbAdkf0buspq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB12157

On Sat, Nov 28, 2026 at 07:02:23PM +0800, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Please update title as same as your qcom patch

Frank
>
> The OF controller and DMA engine remain registered when the driver
> is unloaded. Manage the two registrations so they are undone in
> reverse order before devres releases the UDMA device.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 25dcb5dd7b7c ("dmaengine: ti: New driver for K3 UDMA")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/dma/ti/k3-udma.c | 8 +++-----
>  1 file changed, 3 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
> index 75bd1977fb42..1349585711b8 100644
> --- a/drivers/dma/ti/k3-udma.c
> +++ b/drivers/dma/ti/k3-udma.c
> @@ -5619,7 +5619,7 @@ static int udma_probe(struct platform_device *pdev)
>  	/* Configure the copy_align to the maximum burst size the device supports */
>  	ud->ddev.copy_align = udma_get_copy_align(ud);
>
> -	ret = dma_async_device_register(&ud->ddev);
> +	ret = dmaenginem_async_device_register(&ud->ddev);
>  	if (ret) {
>  		dev_err(dev, "failed to register slave DMA engine: %d\n", ret);
>  		return ret;
> @@ -5627,11 +5627,9 @@ static int udma_probe(struct platform_device *pdev)
>
>  	platform_set_drvdata(pdev, ud);
>
> -	ret = of_dma_controller_register(dev->of_node, udma_of_xlate, ud);
> -	if (ret) {
> +	ret = devm_of_dma_controller_register(dev, dev->of_node, udma_of_xlate, ud);
> +	if (ret)
>  		dev_err(dev, "failed to register of_dma controller\n");
> -		dma_async_device_unregister(&ud->ddev);
> -	}
>
>  	return ret;
>  }
>
> --
> 2.43.0
>
