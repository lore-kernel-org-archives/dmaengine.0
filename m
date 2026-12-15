Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797365500;
	b=GwnLa+3cLnPyvtipPVL77UB+MmVcpUbSy+cSvNy3bBeOZVvyq4TxLBZbeeV+swF7ReUb
	 dDUM9uTgfbKqfyYQy+98e78128FD4Bs/qeFeM3yoB8PvMXuD3HU0CoKrvreG3VkfZTB2X
	 WsmGzrN6jFQrHeCsUd5Tha2CLj+mf7r7eU8Umnq7yCSgeZfBxEdnHEPJwoKocMSKAfAFV
	 CQCLJvrYAKoQ/J0OOvFKAmKjpwmPUzJwqM6/ryt0+A3L/ISHnHI0heHStXfdozKvtc8Wn
	 yNYr/y+gpNPh8sgHhpEI/RbYErC0Y/20N7B+XGNFndfBNuer066fU/JOMoe+ub+5WrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365500;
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
	bh=Q0RQN7P8V3teG/u6AUf7AyrT1+duAvRoABw4PRZzMCg=;
	b=kQYLMmTcUeZYRcS8+IyXcME1D8er0FbAGfWeNDnfZxnHpUWnTR7gC6rau3Do4FPkcjFQ
	 5JTTCS1pKMsxx1Jg4L0nPHGZuBpCO65c1OimtxtjCt8URL3UrpSrO+UrY7QnMD5iROV+R
	 XVMXJin8S+Wji/L8hzA1bKxTK8Bt14Ed1AI+cnXsE12jOI7J2GE0IMu9g44V3GBWYrw8H
	 /66/67yXCefUpcZzg8Gq4AuGDzAd6eP42nUJcW63/tjTZaJJbEbOAZ3WNnDxIgYsIGe+X
	 HXyeClLubzFYVdHSg+NUO7gNsQyt5TbMd4crjlIvLh7L1PXHwO9nUZr3myt5WLxxzHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cYASWfeU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.39
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012039.outbound.protection.outlook.com [52.101.66.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85060606A31D
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 20:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85060606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cYASWfeU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HY6kfzJ16LZt6VCo7Myj8M0F+qTIav6+orNlA0Kr+LQTPcb4n6O1eqWfFq/0er+Kgw6iUq4BmPsgassuax5TnA5tMtexhkH/YJdyZsoT2kwCHoma8YsxfExnJpAaAEdBcNK1/vv5V43iPfJWRd7dcNeot6ZQaD4QozRHefq9B8nbvm/1kLCZEZSzIM6yTJdpfEjvNj5t3vB9yeAE3p7uxlA6qwTXTHmJQhowVVVq9NfrYQyqBYh3WupKIVyMjnVnfU+f0iYOT80/AGlvIuZv2N8o8bUbVHFMo3verbFewr17Ska07mvKXb/C5V8TqFZfTkXhp2Peev5k1aIEVqVQwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q0RQN7P8V3teG/u6AUf7AyrT1+duAvRoABw4PRZzMCg=;
 b=KXJCHUa2AeVnMGNSwsc5B+gIOzQZiNrEbeEh/BFZfdPIQdbvcPeOyjiY00OzQWnSCe9Sp75uc/jvsssKgk8yLurb9TfLijY8clI8O0+NbIIMg0c9JMIixS7xKti7k5W/suhh4aX3WNS/D3qeq0QBGsGbM+ItlWq+Wy9zAlwA8wHKfQ+oalA61WnE7Btx38gRqxI63ptWq0r0BRReLl72x0cG02H86FNDLzkJjiY0u9QXIN2vpeGR5VUg89wtpmNZxBeIZgvPvMM2Tc6Q0VPV+9Tiw0p3VaRiaIMHZP5rozbTTRO4iDPeGFRwBD2kUgyphqVXkTsnV1rw/KISrvk34g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q0RQN7P8V3teG/u6AUf7AyrT1+duAvRoABw4PRZzMCg=;
 b=cYASWfeU8QXGhqgPgYBdVC/8mzpi1vC2XwT9AziUYIhNRgbl3BRZo6fR8ASseeu6bcHFskdYagFdoKxDcKjiGkMKinx+0m8hoZKrVB+xUmRNgeqSXsgVGLJ4UL40TRTEKvk0+zQsJXpoolsofm4ujCtYM2WoBZW/tlYN+xSsst1O7I8q1ZKsNbVzpu+OJxd68hlu1bZdYyEDz4uVVZqQ7G63rhG6yFi3kr4f/yQZs80Mv9bfOiBVi1DgIa33/4mFJSV6l9kckcf5ZZbxombxO1Ow0eiYBg8TRxb8z0enIS3QdlxA38y3c2SiYLz4pdnjBMXLV+mMa+v9VMTdRvx26w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB8507.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 20:11:32 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:11:32 +0000
Date: Tue, 15 Dec 2026 15:11:25 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vkoul@kernel.org, mallikarjunax.reddy@linux.intel.com,
	Frank.Li@kernel.org, dmaengine@vger.kernel.org,
	liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH] dmaengine: lgm: Withdraw the DMA providers on removal
Message-ID: <ayGe7VD7ooiSxspM@lizhi-Precision-Tower-5810>
References: <20261129094741.1691754-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129094741.1691754-1-202300460064@mail.sdu.edu.cn>
X-ClientProxiedBy: PH8P220CA0011.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:345::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB8507:EE_
X-MS-PublicTrafficType: Email
client-request-id: 23b4d43d-9fd1-4e78-b896-8abc006809b0
request-id: 463ff27e-0ae9-439b-708d-08df5ae79cbc
X-MS-Office365-Filtering-Correlation-Id: 463ff27e-0ae9-439b-708d-08df5ae79cbc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|376014|1800799024|11063799006|56012099006|261009223027099003|6133799003|22082099003|18002099003|261022105027099003|261022115727099003|261102123227099003|261026121527099003|261026140227099003|261021135927099003|261021123027099003|261022075727099003|261022113327099003|261021130227099003|261028144727099003|261026130827099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	A1NPcKvDNZUri0VQ6I1/poTyx1WDN2QhET4mkxFWud5NalNc25kNF690bjVVzTh1eh5qPnXD8iCOHpPjJJT5QL6Eza2xQ9T94yvtfjW5cdxqK90agAE2WZ4hxO660Y61YXynhVuChti7j02gFsLi8yo49vn3zRvtdW+gwsArS6F9cMAWg436uUcGPWdgJ29eHWibgqm6hUAAt15fN1Rn0NaN1PAy6gYljrrOpmsKCZAMfXzK1Ocv6OccDpR1dMIvrTyLKMXAyQwSfH6QSnmSvXmd3Kh5l8Pg5cbnMHTt+oJnRgmu+gMhlgezdrBqdPPpHJUbqSpZb2TtsACGPiHvM2S2SoW5RFrDCRNeS85odDVlAg9i0ig+1BD7dZXJZ0q5YvEkZ1ySrGSF/K5tzIT1KJ/3RdFAZxfm310x8m23EBbEPedlJEtpCBRArpOCc8ZiIIPFNtVjps16dTKAhaB/CO74KCCWNxU2RSJaJon1Q3RU5fT0X2rlSoKSW0rQm1jidb9NecmYd5AjAMAlzALRYqAJ+Kkzv/S/NCtciCo8588m6WfNK/yPWNevKBemk99lHqv0tmO/C+hue4HXfWEH9iJHPGFSh5BdXQI3b7h/vqcl9c6ddXw69aH5el5/Au5TkCbcfceFmEA/jze1z7sU+kPBDK9dDTbAPtOeHpzYBxg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261022105027099003)(261022115727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021123027099003)(261022075727099003)(261022113327099003)(261021130227099003)(261028144727099003)(261026130827099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?S8ot4r36xbsqa4VOfU1DNQBM2GzsLm/QqTtQ5Du+V1Ta997IHlLw7QJrllRj?=
 =?us-ascii?Q?fs2Ob4FVpHWixM6U2DnEizXOdxE03aZW/U9YJ7AB1ani5b857BexoTRYpFsW?=
 =?us-ascii?Q?bxO7RzUcP1gBRoGA3gWAH21jAz1350IgSqP2ajpJ+yzRz7i4NQZtdkM7EPYu?=
 =?us-ascii?Q?tRXlV4xFrfhBS5hIeyKPpK4UIhBEzP+OqN+FNJhzS+jFUytnX7kLZFaqcGDG?=
 =?us-ascii?Q?7fnQshg9wkMxxCe6qEdYP8R7V4h80j0OMbr5Gl399ouRNJexqE6Fvr8GSn3K?=
 =?us-ascii?Q?fJ2ouywVq66AJs2b3xa6ZBRQQAWi06eABUXt4dbHimBzTDO+hBkRxsfU3410?=
 =?us-ascii?Q?vqC/r5/H/uZAm3kPJcB+WPe3EFDRXpWZICkxsV81irQfLYx0vx0jVd60pTCx?=
 =?us-ascii?Q?fqJRm2RuTZASreD99x3b3AQnmu0b8zxsnHezDSlbkTfvXRjd+xfdbXxnCEp4?=
 =?us-ascii?Q?jS0VgKrnb+ZLN3e53oo/9JSoJhz7lM2/B4RjUrcgkm0R8adCoa5fhW6UN8ou?=
 =?us-ascii?Q?sFGBDJGSUO27m/WfxdeTrkcS1uu+PWuT6ZUlH1QJkm0aXEAmlYwjDvXczk8E?=
 =?us-ascii?Q?EWavQ24WCAAhoWz9akge5zxkl8J/HDEtnOIWuAZulCq9f11hIh1wX82afs4U?=
 =?us-ascii?Q?DDL/8w4GeuII5wneKgmLIMJQAYdZnIXl4bRZ3aLJOg2d7X5yf3X6m+qf5Kkl?=
 =?us-ascii?Q?uw/WinEYsSN/zD9hZuysz2UHPTx2VvskXmkgydxt7N4advv07WxHUGMhsDnl?=
 =?us-ascii?Q?V1ORW+T9ttndymO2RgePB0kUd4cA5t78UwHrLueKiztgFyPKuPTKS177HqU2?=
 =?us-ascii?Q?aXHG8MOG/Uk7FOA5Czi7567JPv+5EZEcMLpCxl+5Qnej4z9fmsDnjbehCi65?=
 =?us-ascii?Q?ZyHl4UYq1I+e7ieT9GpBp8kp6gmV4zM58Urb/epj+uaG/vdxowMNLMbtcGIy?=
 =?us-ascii?Q?y5rNJdkjiM2bbwagCSM575QTgmjZBPegMbK2Qhi95AEPj6in/7ZGyO7rHS7R?=
 =?us-ascii?Q?HLsLroQhS8m3hkgVcPYSgfLQ6fJ8LrE7QPP1MMgHE1+MyjN4PQnk81rtwmyL?=
 =?us-ascii?Q?E9UQun7KbTR1P5Kw/VevuKXqKHiBaPNf++3t3/MacnSYAnquPY8+g07JHWRh?=
 =?us-ascii?Q?TNvyUBrWekfMeJj3zaHdGrlRNTLzdSUgvCyVLDKmxhtKyMHd+E2JyCZUZGan?=
 =?us-ascii?Q?QQNE6YczyLXDaATXozW0kFkMDImpnKFjc0dsMz3rJkjmYORBBaIr/KQhfvt6?=
 =?us-ascii?Q?8doKdRvKheKNzRQTDr3yZ62mxCm/4afSaHHoRVYT32e1myuDgZd2iY9lz0Vo?=
 =?us-ascii?Q?Th0pBlZYtAS954TG7vpAikm2wTa4zF0Sb5KKi+dwCrR7fmTwuwtTll2ktsB+?=
 =?us-ascii?Q?TMZGpl2tD0NJvu5Gu1kFs2FXnv3v1c2dnBnxozCH+B4vifsZL8EQGtN+sPzH?=
 =?us-ascii?Q?gewyrRv486lu/sSK55gSdc51abUX7MDdJSRuGcSS5K4eFmygIYPPDU/TeEft?=
 =?us-ascii?Q?nh9wKwAxO7VEEUDnr2gxF36rO1ioAEHMeeBLLPBP+LiHkwqfg0pzNuUbilms?=
 =?us-ascii?Q?YZDYPx4Et4WU+U55VwqR9oq9f3xayrkIDKiC4/wyY1ZElliIDgHrfnrHdFmi?=
 =?us-ascii?Q?YjqwZM51XaU9snXetjhwWnwh5iVSbQQwGfnYrXbkZVfYpfqod02ZMBqqpUWk?=
 =?us-ascii?Q?MvIjqPzKM/+ZQTHold7WO37lfqGo70fcMNcPFX8Yp9gmlmwBahJ0HfKZIYuI?=
 =?us-ascii?Q?lNhhadNeCXn17sz2ztuyBYtm991bjoSRWMnyf4JPhjGsenUnS1Zr?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 463ff27e-0ae9-439b-708d-08df5ae79cbc
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:11:32.4185
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W/UlcnOKDfs/QLk0hN1Ljke7NWn6cV95240HJVgeNdeufpGR03Hvf3qjr+U/EQKP2e6zec53SY3U6FNf0R+b80kuRcFRE9Z87kJI1ok/vTE7Pke2/PAhIZG38LsZRKSN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8507

On Sun, Nov 29, 2026 at 05:47:41PM +0800, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

subject:

dmaengine: lgm: use managed registration APIs

Check other your similar patches.

Frank

>
> The OF controller and DMA engine retain the device's channel data
> after unbind. Use managed registrations so the controller and then
> the DMA engine are removed before devres frees that data.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 32d31c79a1a4 ("dmaengine: Add Intel LGM SoC DMA support.")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/dma/lgm/lgm-dma.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/dma/lgm/lgm-dma.c b/drivers/dma/lgm/lgm-dma.c
> index fb024946c8cf..5a35ae820761 100644
> --- a/drivers/dma/lgm/lgm-dma.c
> +++ b/drivers/dma/lgm/lgm-dma.c
> @@ -1694,16 +1694,15 @@ static int intel_ldma_probe(struct platform_device *pdev)
>
>  	ldma_dev_init(d);
>
> -	ret = dma_async_device_register(dma_dev);
> +	ret = dmaenginem_async_device_register(dma_dev);
>  	if (ret) {
>  		dev_err(dev, "Failed to register slave DMA engine device\n");
>  		return ret;
>  	}
>
> -	ret = of_dma_controller_register(pdev->dev.of_node, ldma_xlate, d);
> +	ret = devm_of_dma_controller_register(dev, dev->of_node, ldma_xlate, d);
>  	if (ret) {
>  		dev_err(dev, "Failed to register of DMA controller\n");
> -		dma_async_device_unregister(dma_dev);
>  		return ret;
>  	}
>
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.43.0
>
