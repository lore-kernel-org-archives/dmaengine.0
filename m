Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797365592;
	b=C8yA4aid2ePTqu+clXd0JRDR+g30T5ayGriAQ+yf0AFk5IQLtcx4weIZPATsi6hdFW6f
	 RHdexjrSeQXWzKLCKfDyd2nSuH9kMDy++3UpXcyeXySL4LXK7rYc2QRfbLhGSRuHiGygZ
	 fR+xQOkeBD+DqJwaea14QR/A+M+tV6GwTPuehvX7Q4W19uwVrgCWM3bx7gbR8jk9IRDEB
	 cY/aBuJHhaRVObIzjlWbmvF061ao+3UvIc+7bLdCnlsC1zX53cBFgWLI901K+5JQkCzFx
	 XkkAjLJtORQPe0CW6zpAZVwQ2EUIMATb+0ujVuMpvPOm6jHCG1hqbFA5uTEDwtq9W+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365592;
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
	bh=ACHX8QJwWwq1Hm4auho7QNVVyTFRzklmfNXBbtTKOfg=;
	b=jsxVRrSCGo+i33BffkmJbyuc1auZ6k+lBgE96rmTFjByLSt4NbSc3zFbgWMwHBCsFuzA
	 sDlzVJnXfsQMP8uZwDIFTVhPfivrwT/bEJ2vJLdkEKSKdbliTKSzLJH9ZJ4nxMJmu4UDc
	 ZqvlOT1Z0GHXMAbKwu+A22QJNusWr6vIiklod2udj2f6xhmnxq2E6Qh2NyYk4I0jM7egq
	 EVWE+mtUqN8GJ0/p5XKifWSweZfSYpk5AaQ8zqEMUgK58kAnA1DvOdtF9iX6rsg/IbxZH
	 JF4eywH/OrNdtoRsve1nDp8yCaOhQvJvjsCnLfetcJ6swBhRE8d0Dnjwo+wo1gZ5qng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XDusuYWp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.66
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013066.outbound.protection.outlook.com [52.101.72.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77217606A31D;
	Tue, 15 Dec 2026 20:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77217606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XDusuYWp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=StCExzfi/3jTIAoljnnlgnY1Ly7H3iRpY/2Jm8QRqEObdH69kI5gla2p6FJUh6UtGcZE9VK4sAzCpe7Lqp1oI3zkHMXlANdfxl1oQQEkkrV+Ud0f2kvWqSkvgduRyFhR8UzEzjHVk3HlB1CjFKRiD4TT6zCbUQIrFL39D7Hgv7L1+/k2nz+1b1nvmMcriAGvMlhQFzxDBOj0yuLvZA2o9FzGSTjWiQJUrBOg2/raYLleCeLTo0p90ty1RkqwC0zXqaWMAYv2l1vtY3UFF7soQilI2AqnwE1ugZLpBkZJSPixALOG3eIIF3wp2S7ROwMipBO4Htzv6hPXvnZ6gThlgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ACHX8QJwWwq1Hm4auho7QNVVyTFRzklmfNXBbtTKOfg=;
 b=TCG9V+Prubs71c3rWXrlaqnl6Pbst0ArLwuR+Mzn7rrmEGReBjOpJdzUfZjX2jufrXaOtOOWQhRRKY15Y1n2d5jMtj09JbcR86scZypEaV1NjwcFexRYVBMp0ggShQ+cvD2pZxb2t5QKsnAoyaXZz0lApA5TvCslP3j9a1ppQPpjvKx4ysMCdLwPIEmg04ZwAwyEq5gP2kNebPoi85tzSYH8/tOiKBjJRXckV4+FfsowoF8wBCuE/vYnMxt6l85eAp7aNhKEVKIv6swi9k1kjYZ9Etlp2w0teWD2bO5exQwLtknClrYGBn//vzlibqRxBzgvRzA8fZSe6RWOr9GAyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ACHX8QJwWwq1Hm4auho7QNVVyTFRzklmfNXBbtTKOfg=;
 b=XDusuYWp9+vu/vWRixIwDH0qZC6ltumtc9AcSfSYk1ovq+M3TpXjWdyHLxQyZIS7sLd05YB8oZZ45R/AxXkTIm2qwtgpfdVJPBi7MO0MuU4dyys04ou2PBf7suMMbzrtp75yhyeOH70gRkrTxYXXq6tX7Oy9P/8NymyqjiiVJznOzOwc+xl8o1mQRKNhw8sJvL6a4eOBK8qFCOPvwonVkt9TIknr+OrWTWpGU2gIuVvoJ+LzVd73o8u1gtWI/oa8Kc64KItx5YwNz2DO4h6QJTa2qr7prlOzc8fPwPkreTQhjEp/uXJ7Bw0XMpYWzGFpqko+5VqC5VKOxRna01CQyQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB11096.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 20:13:05 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:13:04 +0000
Date: Tue, 15 Dec 2026 15:12:57 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2] dmaengine: qcom: gpi: Use managed APIs to register
 the DMA engine
Message-ID: <ayGfSX-K4pCr3aJU@lizhi-Precision-Tower-5810>
References: <20261127110406.379425-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127110406.379425-1-202300460064@mail.sdu.edu.cn>
X-ClientProxiedBy: SJ0PR03CA0137.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::22) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV2PR04MB11096:EE_
X-MS-PublicTrafficType: Email
client-request-id: b9632797-c027-4d52-85a2-e5dd94628d78
request-id: fc34ee6f-b38c-4105-1d2f-08df5ae7d3e3
X-MS-Office365-Filtering-Correlation-Id: fc34ee6f-b38c-4105-1d2f-08df5ae7d3e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|366016|23010399003|1800799024|11063799006|56012099006|261009223027099003|22082099003|18002099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	62LvPE61DE+hoREnaeY+L7hz+tpjj/hHrbqPYFd7MhKYKflR3jqHuu62hF9S2H5d0qNCIj9JgkMTiVTRXzifwowNuKKx6AVO4p5xyM4Akn3aSQn1i012lhrrvn9+cupZu7siodWyt7KZvrY1C3/VtixSnZd8scfXEQWaXh+aOe8S5F7k0fJZ4V2G2NaEZSQS+Jbac40u+cRyHnG3/r/I7l3ynnGNJfM2UK3rtvOo3ZxkKw200uyagDznKuCLlK63Rhh39rtHz/JeSCM0xLLaZOFatmMIB9Lkese7T1eBvnV38iZcmjIT6SVx8Dx+NWR6rv9XDTm9n3/KYlOlWlDroSZzb81SqlCOupb7bWycSUOhqGTY1ijP6x63bWVd5dU+YkWrVr9/GXV33R2JmsWo9fa/IywINJmovmmOy6izfHTktxP74cSjFxQTCW3B+Rm+C0ILsRgONxtLIutUrhjg30FQWdEtF1K1VSg1RQxZPzSh6YdHQLlG2Da0MVr5YIhEaJFAhtyGCET4AcsHu8rxE2pUexRj1fjfMMHodk20slQM5buxSVttALQ1kF7Thleg9ohLhwytqqFDZaEwl37n/rZ3/rTvk7XO/b2Qr5EmcJyRGM2RJb19z2dCnc2TPXynu+dJ6iCpTpaNw2x5/8sdaEK5oZ7P9gafUhF2RIm1zjQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4jT0BKYHvVFywb/plVliXIK/0zGTe7ongQe+8ED5gBZbxAqtvUWAXMCf0Ulk?=
 =?us-ascii?Q?eSN/YUqRHR7U9zmoEJEy/Fa+Nnyo3EdtXHd+WLbc8Vz7pNsfYPxCv5Z6ggIH?=
 =?us-ascii?Q?tp50p44F62EQDO+RkZx1Kj7ykOide7XAStWaOgyAVmHVgEuO6rzHnCCDArHE?=
 =?us-ascii?Q?GIwR+75KVTvXBKlxORkKoviJ15gZJyxlOnVy0VlxStDNtZsiSTTREVkulkQS?=
 =?us-ascii?Q?DdGLVTc5sIxMGXp0fVZBIwbGZKQmnUGqT7xun8WcmIQmNdbmQQsndmyGUCqU?=
 =?us-ascii?Q?iXV9q3l5HPwyXWgRVf/PrSIzb/+CHoVvzkV9YXCCq8v+FWlSTZqRpNdypeNK?=
 =?us-ascii?Q?fXViVKRtoM7Fi+wM39Z3ENtC5/R2Yrry6ockV7GoSCcpaUR+g070uRO/Q6J3?=
 =?us-ascii?Q?i5XuXX2TZQMZXLkWFpeQDvED/saL9E7GKaB1RIeJEutc32LOmbfXbjn40yYZ?=
 =?us-ascii?Q?pmehLDMG5iry9Tjuy9en5SsjWJox6F30twDkRqORx33J7VSXvSo3JXyYb+21?=
 =?us-ascii?Q?jsO0UTiFYKDoXB7h9ca312brkXqDXLT4vRruuyShIaV05nuA1hwanr2ZxpwW?=
 =?us-ascii?Q?66OKTte6tGXBxipY08g4cZ6zI0/IcYXWv7TKaL/jv+KfDJpADijv3b7d2lOq?=
 =?us-ascii?Q?y8VSgZIXvFNV2+4XXVCTMf4ZwTEHCpzpOK/EmXL2iFsaL1BoQQpGf8vwI+tu?=
 =?us-ascii?Q?dMI0eYop569lAulxgYukYRQkKMnWk16TOgOzFBB8oG+emIpggAf9qvTNN2eB?=
 =?us-ascii?Q?VjHA7hR/VMRd1oLFXciQYCmAlO3l9RWA1Oekr2Z80CbvhiCNXXwSo8YSBGYn?=
 =?us-ascii?Q?UuvSY/49q3f+2aFfQXfNQ1cTMDT0MbVt/2Q7DNgfqrNYA9d85w5Z8FijzKd4?=
 =?us-ascii?Q?5IQp6r84jEn0w/x+jN21JnJemGZgpbDFyeMo4TX4Re9OBE2+AG2qUewZuInL?=
 =?us-ascii?Q?6lQ9zDP2Baw/2fcWFk364j6HbG+TKxOE0O9y1eYyc1IhfvoCAVBrU9T4LJyW?=
 =?us-ascii?Q?8m8VEvlK1rpUIwqZDKge6L/40n6e3vq5JzESh4t02xJZ//VsPmasHM4aX1IS?=
 =?us-ascii?Q?x8RJlZVaOUv2ZDd5Gc+hRLQCdh9NJYw1e0GyGTqvDyNo7Mb1HGiga3uvGLMK?=
 =?us-ascii?Q?uVwUeOjYl0yee9Q9p4tvNEUgHuS5EYR7zijQmg8lAJ0JfB1oZUNh1y9CrpcF?=
 =?us-ascii?Q?B0uCoPlK/kEAgd+AcZKGY6IGBrj1nw2ZNcwVjpbbKYocRn13QOEKir3y3a4j?=
 =?us-ascii?Q?n9rLNl+BWvPl52JSgym9OVvq+B7s0Y/uXh7en7odEkRe2KVLxSBmwh0yWOfR?=
 =?us-ascii?Q?nxfNeyqEzfH8i0mkBNh0cALCi9m+Y+RmQZhUylpHUmDhcT4LwVgZCdnh3qB1?=
 =?us-ascii?Q?4etCOpQeYhGw8FIFP6ga9gZplnyHdwllKxUN5cbE94cv/GC34BWGczT2KU32?=
 =?us-ascii?Q?KD7KqSzrtmoxL8Rw4Lwh+TJrjD1Tj5ukg7S8WdF3ipgyNTCDFTrh0tgOFsjL?=
 =?us-ascii?Q?MYYaHF7ym07w2zp5nuYVneVJUoMXHAagzBUJLI+M58x8gyvWJtsUddDAotDF?=
 =?us-ascii?Q?dmKxbjmkU4uB/3gwJtEbKlWsY3H+ewm3Xbun2Hm5wkrgmIIjb45Br1tQLmnG?=
 =?us-ascii?Q?jZYygyUWok7Lwc5ecKvbcIeGdTf+uwgrWcDQzVQgcFgdb7uAkUg92IBHU/bF?=
 =?us-ascii?Q?niPiCjUmXZ2Oe4FF+EYeoW54zjQeMODS61Woeh18sMApBzZJ0IoNTiLN7Ct0?=
 =?us-ascii?Q?9zuAedlciSyjftJAuA3/apR6bo3TVnwwZEVWw14Ld6oohYG9Nf4a?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc34ee6f-b38c-4105-1d2f-08df5ae7d3e3
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:13:04.9391
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zfC7dGmVNoKf0nhap+BuAj0Kb9aHMqaeZ03fW+DhCZPiBOSFgzlpBiWt6xLLiAO1rSOzGfl5rBbuB9cR6GNwHQsj3iTnjtx+mx74OQgQgye0Dj3wgHeRtiSTn6bg3ko5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11096

On Fri, Nov 27, 2026 at 07:04:06PM +0800, Tian Xuechen wrote:
> The GPI driver leaves the DMA device registered if OF controller
> registration fails, and leaves both registrations in place on unbind.
> Use the managed registration helpers so the OF controller and DMA
> device are unregistered before their backing storage is released.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 5d0c3533a19f ("dmaengine: qcom: Add GPI dma driver")
>
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Changes in v2:
>   - Update the subject as requested by Frank Li.
>   - Align the managed OF registration call continuation.
>
>  drivers/dma/qcom/gpi.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
> index 665d8a0bbaf8..f0cfc9b254f4 100644
> --- a/drivers/dma/qcom/gpi.c
> +++ b/drivers/dma/qcom/gpi.c
> @@ -2293,14 +2293,14 @@ static int gpi_probe(struct platform_device *pdev)
>  	gpi_dev->dma_device.device_resume = gpi_resume;
>
>  	/* register with dmaengine framework */
> -	ret = dma_async_device_register(&gpi_dev->dma_device);
> +	ret = dmaenginem_async_device_register(&gpi_dev->dma_device);
>  	if (ret) {
>  		dev_err(gpi_dev->dev, "async_device_register failed ret:%d", ret);
>  		return ret;
>  	}
>
> -	ret = of_dma_controller_register(gpi_dev->dev->of_node,
> -					 gpi_of_dma_xlate, gpi_dev);
> +	ret = devm_of_dma_controller_register(gpi_dev->dev, gpi_dev->dev->of_node,
> +					      gpi_of_dma_xlate, gpi_dev);
>  	if (ret) {
>  		dev_err(gpi_dev->dev, "of_dma_controller_reg failed ret:%d", ret);
>  		return ret;
>
> base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0
> --
> 2.43.0
>
