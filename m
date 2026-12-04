Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796412051;
	b=GMTj2RxHZ4MpIe3wiP9HRzoxrN3xkB1qh4uzTgrOR0nI3OliW33ylLnmhKwpeREgzPWk
	 Ewq7ltLsxCvQhNWWWJKUzc6FgMN2/jYKiz7Zxa4GvUHpjLz3fPef+Xd1fsEB+C2OEZJws
	 EXWYUZEoa5o4DL1iuF9YrqRf29qvRaQb+GalKUWKYhSbfZgKelq+SLz/8aS3DH81Onp9B
	 U2VxtGUj8KHUkOXkXBFuVckJta9KtnAGSOjicmsBCiSk0cfFnfDaxJ2uPnR0ePqKfxKms
	 tlU5WtJuJau843A6ymD6br1ZfXAd+M7opwxnFaN23KwwBRy3Scbr9vqYjFgo37ghNQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412051;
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
	bh=kdTzSmyIkFMIppyy/vSL4xgrh3pqlAwv2EZ+TH5yFJE=;
	b=yDFBDus/LYu2AO+CNVLosIUXYDR4UlgoFgcegO2XHlO2pRw2GsmWthQplH42/cSElaM6
	 /HR+9hurNBICnrE/s7MWmReox/7jDRfKaqMdOc4kMnKGagXMN7ohyJ9zknIc55kR+5hR1
	 QeCnE5gwPE+X28vjB/wn38PYLKIDDx8CVC37HDsVIvAe6FhjFLS/HvqJ69bTr1qs9oAPR
	 QJT1mXbwyC+g2pKLe0eVKbJErTBFGLb5wky1Ji3Oft8yHlZvDba5Y9kJUuCujKQl0Xx8W
	 XbR7i0EHQS5wWq9eUhNgbD1tOcbbfpX3ZtQMmxBGJ5iV4H2yOqjMHp12ObOvfNUabBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=joUcY7j7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.4
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011004.outbound.protection.outlook.com [40.107.130.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D3F0606A336;
	Fri,  4 Dec 2026 19:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D3F0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=joUcY7j7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mvOt2nf1pbdhcRSdvA5SYnYkriDWyPO9ezZhfW8Eci8kJb7cpnOceHzZEk/BC6wa6qzmpqXOsrgJyUAdBi62c8NilZv0zJ6QzZQnEop/8Ov69tnpxdtwdhbUGdyClkozDwWgQc6G8Q6JmBkD1KReKcY9niaPHux/MTqOr4bo2zmrNd/gNERMj3389nQui4IH7nXN4Sbh7fuRbICF9a2Xe0YVLp8JwvBt+SkVfDJwXysI55rnR2Gq56UfyeNFkAZ/9tZY5KFKI4rgzvtaRiBkSPKxgIXtfpKBZ6ouaEjgbaAM/F4x/wcZcRTRw39wNJ0GYJKJCTyllyJWMfuAgUgNcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kdTzSmyIkFMIppyy/vSL4xgrh3pqlAwv2EZ+TH5yFJE=;
 b=cezZBfHyC0vXMb3bHQex6EmxQXLDOAdA/l01hyQTYbyffylHzb2ULpN9nCEUlmrBYExn+yQRRqGkcBKTrhFVIa4Rdgv/0n1sBSk7rjPo8dEACLXM06CIUOozMrWR0fq1fe+zsl/NRljmYeIOhIFaWa1BE4GkNA/JIX+lyEWZysdC/2WgGxcVog7/nV99N9a+3YtD6AWfAB2AFaWR+F0e1kOIzyhqEvrPHNvNUf8QdNWUfFpbeXsJi0bwL8AKx5DPvssW4/Uqu9TDffSbUtWjrX+RRJT4hAzhH+5VrrBuM7FPrKF0jv86BWecF6AK8Bddf6SqJrMczFM9XAnh8nWHWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kdTzSmyIkFMIppyy/vSL4xgrh3pqlAwv2EZ+TH5yFJE=;
 b=joUcY7j7IVKx9dwOVlKBV4jt1bhe8G53wz6sb710ykWr6ZREPQzm2NZXF/3rU4lEfaZtCh9AMRs7ISjrVDHnw97K6cWgRw99MkBCiJ0038K2enml/NNKFpqOJdXxTkrkes42GS+l5tSXNOKkpibc3ThNnO8ozFqHPEE3fr3nC5lsSpkCU6221Gs1/2WGl9h8b/RCVon196/SDhj9RjSQVEe34+EmAJck/wWT/SEXyeyR/veCNNiNw326fm0B/KgRNAJ48vc0PFnMK8z6wnY3jejeOh8gYSyL9lY7Yvj9qmIeJp34qm0qSHps1poVIU7EOr13Ozs9uLPMkFKcbdT/6w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB10615.eurprd04.prod.outlook.com (2603:10a6:800:26a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 19:20:48 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 19:20:47 +0000
Date: Fri, 4 Dec 2026 13:20:37 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jelly Jia <Jelly.Jia@cixtech.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
	devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 06/10] dmaengine: arm-dma350: Use managed device
 registration
Message-ID: <axMShbgpkZeJyc3R@SMW015318>
References: <20261117094335.1393735-1-Jelly.Jia@cixtech.com>
 <20261117094335.1393735-7-Jelly.Jia@cixtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117094335.1393735-7-Jelly.Jia@cixtech.com>
X-ClientProxiedBy: PH8PR20CA0017.namprd20.prod.outlook.com
 (2603:10b6:510:23c::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB10615:EE_
X-MS-Office365-Filtering-Correlation-Id: 97672970-0294-405e-713e-08df523bb372
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|23010399003|366016|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	QNSSHCFbLUZBILtlBq8P/EcEu3xBrJB+mFDuAyn+5iQV/uCiCF6TYp/6oc5dod4dhwLDCz1Wmj2S8iTwtnl8y7k+DRC1f2oZYIemXJJwiIM5pqTrh1ijuzY0sXny9KwUTpJkWzunE/wV/a8JUeDqeN0cXzJKebPQMOhjw3sQOC/QuiTNfdibXTPHlD7UZ9u92GDqJmmq+0Guv+Zv0VHJ99Hp808teXQFDZNPgMttBKq5ljbo0CLXyaAN6ezwEZ75vrmWj8F/16MJIuAibGEQ/xBfiW1NJyXfLwY6ZQLsEo+7xFx9JCBhbaQKYCxLYTHAUYRC3WvXRUXCZk+CXrawEEUhpprK90vDHwnOA9+Rl3madii8Nh5S+h+NgWTJW5mG8cTz0ZAqr6GUnEdU8KldrFe7hmVIR9M9OzDGjYHOzm1yU4vq28rMmC3K1wahvRe/oO42HIClBexgrtf86+bA7ZD1Mk4pGPPFCUJVLCLeeXJ6a6pesIk4y3JOSjPqJajoZsDVqfB8uGfvYirmWkiA2H9h7zqnrAln+rU6kWDVfsR5N4RRKUirIVrNAg2jM8U4dV+acccjsRk8NwN5dGhSI+C1NVgzx8gsFX8KcNPMWRkkI5RuVRn52UtrDTtbBqV9UG9m37zQmRxT5Kvo4g3umeMVoLNEnXBMe6QZzCwTimo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KyUN+QviIwM3n7oFQZzcJKcVxcAeLtomwifQUN275Zfyxxc+Bkl+dceIXzYH?=
 =?us-ascii?Q?6TrDc/r7Sp1SnN3LHW9wyZ054+uJDvijvyhyYSNRsDJGJWEHu1e514SLhBej?=
 =?us-ascii?Q?PH6YPNdHD0Sa+6hKYzijevXdYjnrKelzwaGzUaTQrLqUhf3OoHl3UHwomcYM?=
 =?us-ascii?Q?7NLqet8D0rHfuCDNglotdE1vbsOr2qM0qnoqbACtQLsgiKn/sYm1kzVv7b3m?=
 =?us-ascii?Q?vWK4kBFWjCa9OJrmRqZXzlOZjiqC4zOubMeOz08QWKNJ9wMbmMyJOCv3y5Hm?=
 =?us-ascii?Q?jHl/0ZvaUO6uTs81yoi2stS6ONQKvMXiLDhzcXifuDK6rWG4vzTZyWcMpVTB?=
 =?us-ascii?Q?NzJ6xCNei00BRSa4YD8tVXlbK79AjZf3ODg/cc15oISLoLg2ToX1qxuu9ZrD?=
 =?us-ascii?Q?7YeFFhWH1zgpEP+VpbBcBK8l+q/kNwzl/jz2z76KD5GOdIz9Itm0BCO/Wuvs?=
 =?us-ascii?Q?dYSh8rClXM4vVxxDBdFuz313ZuXF08wao+52hOsFf0keTbnIDVFs2jIxoAxE?=
 =?us-ascii?Q?Bvm4mBMO4U4r5KzoNMfyF4+5C6fuXw/KV78hOoMViwqwWCWfiIjg0kVXJgkm?=
 =?us-ascii?Q?+Zve6KwMudSoYAuIS0YbSAkga2RQaJjqPhVeN8m4OesfzKS3pay2yA6/qdSQ?=
 =?us-ascii?Q?H1n5L8UQTIKyW/1ByhlsTguHsrgyNfbKCkqPaDvs2VswBkeNtrCeDcIcBnQh?=
 =?us-ascii?Q?UWmUPE02iekDVnWMV4hP1c4uGrxbc7jh3pSGOdb3d3k5EJ782a8/JHg8tcAt?=
 =?us-ascii?Q?LRFmjy0icTE/Bjeang3cMARZ0bX+UJrpjN0FDwfB1wVoLHGzcwEDMmF0BHxY?=
 =?us-ascii?Q?iREw6hyciQq9T5VUL//ftDBFuYmaam61AdNqOSt5Aa/sU2qYX7awli7uB3/h?=
 =?us-ascii?Q?NaYEPC89fDmhxC8ZAWmXuKCq1eLmbF0/EZriPAnOHxMF3HAuHuZ9s46HjUNf?=
 =?us-ascii?Q?sH8kKLTLdob/LcdnkO2ankCWcqHhGF/n6oxhsXTKm4kzjKlmUH/i37Ty3+cm?=
 =?us-ascii?Q?VSob2UocYkr2cbZOsgDmk2nR7okPkRw9xcY3O0JAfss2eJSNRREKV9z5oWYZ?=
 =?us-ascii?Q?kBWqfsZRoFFxSloYC9N//cponX9j9tkDNQWdtcEXtKN70o4wvIZEynYJBR0D?=
 =?us-ascii?Q?8NtW/Jl9/qbEwUVJOvkkVASkYl3jyLmgURJV8/zwnlflSL9RVXuu90gk23p/?=
 =?us-ascii?Q?YO63dDGMVDWKAVcooW+IR7IrbZpt9BSoy2tlqARHBgYjVv8EK75mkFNGgWXD?=
 =?us-ascii?Q?ObTsD/UJchLwsp5CByvUH49KU/gc+rslwH17J6iwEcermnno/AeiOqPSnYMN?=
 =?us-ascii?Q?LwVanMr4nvoa9tXmdiG5EJAEGqKliXaoQrZBU1+Qp1HlJjIUAaCHHrMz2Zn+?=
 =?us-ascii?Q?S4cNStDt97Yr7g32hnlyUm7apy5Ngik4m8xxKsQnTUehyE9Xi/yj6nDRnOSQ?=
 =?us-ascii?Q?vU7+Jcp0pSzF6tNJDiIKb19E4MnojdZp4RH6yLA7NAsGEIlMiCFYppMVtQcB?=
 =?us-ascii?Q?1nb9Wwt99rJUyWqGo6zhU/FWLpHjEeQ3GViEe/3XOL/I9is8KDHyGNWFB1jW?=
 =?us-ascii?Q?p4hpOqfyZIFaroAnqQTHolDivENDrQ+TXaP0f5Aq36ngxTp/CP0FiEF51ys0?=
 =?us-ascii?Q?0ds6RAF+g+uCkJRi7yRMz/klze+PKrKDTWLD87poqchhiTkj5luzQi8ZcXXE?=
 =?us-ascii?Q?APGsShPgLYdocWocewn12P0CW7DmLzK0A1Ndz3Xe1dRwFjyjvQGijWq2zcBB?=
 =?us-ascii?Q?VJ9kv8gxhUAcNBYezrB6yFTITEhAMttZMExg/MwofQTtp4tsoBAM?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97672970-0294-405e-713e-08df523bb372
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:20:47.9171
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rv/72/jTOR++xnStjwqsGVQ4/AHdcp0rpgI/Dy8fnrxxjUZKScgK44VQ2MD+6mwDSL+DYXZWWWgdkT+/Zf1qJvWfzHwYxfFviYQ4lTUk1dY/8gb3mqUGiAjjqrVT9mR9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10615

On Tue, Nov 17, 2026 at 05:43:31PM +0800, Jelly Jia wrote:
> Use managed DMA device registration so probe unwind and device removal
> unregister the DMA device before its managed resources are released. Drop
> the explicit remove callback.
>
> Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

move this patch to beginning, in case vinod can pick part of this serise.

Frank

>  drivers/dma/arm-dma350.c | 10 +---------
>  1 file changed, 1 insertion(+), 9 deletions(-)
>
> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index f785251935f4..bf87460c1c20 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -690,20 +690,13 @@ static int d350_probe(struct platform_device *pdev)
>
>  	platform_set_drvdata(pdev, dmac);
>
> -	ret = dma_async_device_register(&dmac->dma);
> +	ret = dmaenginem_async_device_register(&dmac->dma);
>  	if (ret)
>  		return dev_err_probe(dev, ret, "Failed to register DMA device\n");
>
>  	return 0;
>  }
>
> -static void d350_remove(struct platform_device *pdev)
> -{
> -	struct d350 *dmac = platform_get_drvdata(pdev);
> -
> -	dma_async_device_unregister(&dmac->dma);
> -}
> -
>  static const struct of_device_id d350_of_match[] __maybe_unused = {
>  	{ .compatible = "arm,dma-350" },
>  	{}
> @@ -716,7 +709,6 @@ static struct platform_driver d350_driver = {
>  		.of_match_table = of_match_ptr(d350_of_match),
>  	},
>  	.probe = d350_probe,
> -	.remove = d350_remove,
>  };
>  module_platform_driver(d350_driver);
>
> --
> 2.54.0
>
