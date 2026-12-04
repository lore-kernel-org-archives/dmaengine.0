Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796407073;
	b=Y2wBhDeQDP8p2OdWMqUtD/bBYXKzNGDbHNP6QFG8495fLobayEA3sWebizONU1Xomlde
	 ZLagCEUphx8+lOVPt1gFBxNPMRW2+NFLa8qqeQjhwYtSWtPTi45+yeLxom2nX7tzLsWaa
	 Jknn8xAdrk1UHy9XU7oLUA814gKxAKwDMwuWr+9UxOdfX5Ojq+E31blDtPmkCsQ/PC1uC
	 GTpAALARiFMO3wDtP4BRmyPZdWZ4aWnu/9JCY2OA9xp/qzOxU6ttvqHT+Y49YaKvf1d9r
	 JFFhJV8Jj+pY/vGuAq2AD3KctAuL7wgSlpB2zVX2iDhiS+D/V582ZH1mrSdAqEQoNNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407073;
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
	bh=KJqbJ27pG+oxV3x+4Ejc/yABNy+iQiBGF1l6BPOgOsU=;
	b=I3DuuOyqpvnSIxT6gje6V8UdGhRStzzXbe3sLBFBQx3Fo/No4Xy1LF7uiaNO9jjNOeFK
	 b54nIBDXPOUbqtVrir23Wlz39wayoz5VVBFczSIudPWciAJLMAkyBK0tuT3wUMgkE4FYA
	 iL+zlX1vRD8tnoeoAoS/gWmcmqQVokdEVkeII/XIkdQNKkZPViW1vIpJOLNHKCKI5EFtQ
	 3jIKUgXRO+XSZyWRw8eSxzUhV80B41eDWy7oYn4MfSPE0HwvZKppbDnUhVfvHWnET3KIV
	 v38wzDqPLaq2i/D7U+kekn+ZItQ+FlBFVbTUQ8Myt78g9ktmIhR7eJsPO0ty63JPwJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=N9AwBvlP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.48
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011048.outbound.protection.outlook.com [40.107.130.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368D1606A690
	for <dmaengine@vger.kernel.org>; Fri,  4 Dec 2026 17:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 368D1606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=N9AwBvlP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pJmu9uaYjseo82pjGLm/B2hkdyGXW7reDINUVqExsLxR5UvC78ltejO6gpedpMSf51UN1PtRDFIG0S3F6PCYazxZMA7os6QKq3zyYoWTEQ/Yjzf49URBxsCNPX+QDWgvyy96mSf8uOiS5O/hn6n+6UU9cARtQa1SnrG+dV2N0cTJK+/ZaSAyDwrOVjERuTN+daCmmNPMU/3lJd4xooVQg4Pwq8GdGGAxyTT8rDGVFcD6xuUC0NjAaAg3fe3vfcg9DoL0M6vbEbbt7DWK09zaS9Av5Bi2nCvKUTtGEyqN6DIgUtNOITZ/ScgXa5L9fVF4uqlM4aA5p/KEtrwmW/ZLQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KJqbJ27pG+oxV3x+4Ejc/yABNy+iQiBGF1l6BPOgOsU=;
 b=wMx54xDnWGmVX/wPKXsqDHSYfY6er6m781bfo6LAIrzmgigYvS6AJs0sJxS46UywWUF8gt/NbY63VoL6Rs03DkjsU32sUyEwqeyXZgKCry9K9anVhaNtP+9lNtAWfdvMOKZaAJMm/26tV1Ab3CWqwDzS/YrXVox06jrIRH1r6WLGo/Qa6wgFSeNN2qgGwIB/CEUE8asb1afm76b3t5w4tw11JprTBzdp2br5XsQICsfCs1GhsjuGAAZ8IJFSKoWCnw5wtQMpZrNQgdG+FAodBIrZimWNMPvQj1y/WebxLAM56WsNOeYIvh5mjyTBMn9KSwLwBgZPMdZdF13svF6sDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KJqbJ27pG+oxV3x+4Ejc/yABNy+iQiBGF1l6BPOgOsU=;
 b=N9AwBvlPj9RRsF2sDU5Mbz+reqwQfPeAF2XvCWeUFSM/aBsNfWdpUXI6hdFssG3Tp89/O9v0ACXFEHyt81MaAMLg1zvSQJG3KtGCX1sNSNRbzvJG5Vosczlaw9s8a1WCjApscM48TGtxaPThS4meNyLSjvS9l1TcstqMtFDTKY8ZARj1+btB6P1vIi2Tevol75Xz1Y1YoEyVwX/OyjZdTGGiFcRzbhXHOqwWYo/+qYyWdum+SLv2froIiQGj9khZDk4I+jY22MZs1MjAQkLa45knbR6YaVDMqUAaEjPWJnMoCqpVADbhbjUfSrIrvfOcrJ3+WOcr9Jds42ed6OIh8w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM8PR04MB8018.eurprd04.prod.outlook.com (2603:10a6:20b:236::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 17:57:50 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 17:57:50 +0000
Date: Fri, 4 Dec 2026 11:57:41 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, dmaengine@vger.kernel.org,
	vigneshr@ti.com, peter.ujfalusi@ti.com, grygorii.strashko@ti.com
Subject: Re: [PATCH v3 7/7] dmaengine: ti-dma-crossbar: Use managed DMA
 router registration
Message-ID: <axL_FdjerCGKhqkr@SMW015318>
References: <20261204121630.1720746-1-202300460064@mail.sdu.edu.cn>
 <20261204121630.1720746-8-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204121630.1720746-8-202300460064@mail.sdu.edu.cn>
X-ClientProxiedBy: PH8PR02CA0047.namprd02.prod.outlook.com
 (2603:10b6:510:2da::8) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 1ac91f89-5217-4937-7536-08df52301cd1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|19092799006|10067099003|56012099006|261021123027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261022075727099003|261021121427099003|261009223027099003|261009221227099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	AlkmOS6GMJOqdlCN3b1j6ItEdaRWRyflvgUDx9oXgYA8Aai/Ig79JIEpWu7pmemxKNLO4aUAF/rtGzUn1v01bLyVfh80a/+UoeTuGVavWDqigNBdkf1m6h14rNGo3FLnnCXXLt7yJqLGcLTJsef/9n1AfdproNgkhYKNXWvqBeIFpI1/LUgCvpwjakO3IBqDgccmnb/3xK/D9+W8OXkGLnnhhDOxsJlmoqxtUBj9F/Izg37xgtt1a/lbHn4IJhZsDTdrgbos7JqgmtMujSm6LIJ3K/7v5IwPeOS7lFL9KbzsBPurdPXx2H87BDw+BgZlAqAIDVDO1e8ZObYmkd9+XdhtudRSigup13Gr4JImGeQLiWdz+vhZBSodwgqUh2tZuytkMacTu0+iVUW9TFx22O80a/AR4geBpeXuxCGTT9oMipZr8/oDuknfKrYEsYrVQHlPx85olzLnrd2TDLOBmqbQDNmoFooTnudALtWjl8P7tUVsqPkvkjCVDMI3yVbNL/+6J50di7Jq/zrqndxql6VEY0TtvO53FP3CkLpVi2RzzA4V99XQL/Lx/bpxrkqBM+JN/CNMt2FM5skGIhAOYfX1ZuSqFLspLhQF7K1kgNtB861dPe6jmy4e7gfRXeWEdB1aYbXRZd+TDYvw2eNdk0cNz6DG9h0hosQhAIuxuhI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(19092799006)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?sNZkxubGW6Tw/BWpROO53LegGvEsl95yBkJdQXRIMLhuEN/xJ2QDSXNe9R5U?=
 =?us-ascii?Q?P0jr3dgK34Tdn5nbCVJmB1nj64L31w+E91HoRSrwot04jmL+H1+igdylix7o?=
 =?us-ascii?Q?S8svolO80CiKmX6/Z8S4eCogyYWkFTOrQvwmVsmZyqofywXwJ+n3RlEa976U?=
 =?us-ascii?Q?6RTUZHKcJr8wV38AMXIJlcyI8zAcovats1npkMCBuj2Rwm8HeSm/KSmmBHOr?=
 =?us-ascii?Q?vCykfdjsmwgtgEemIXEyqlKC6NuPqtUuvrf5LRV9NaMymBKsFsqT3Zn5H1sd?=
 =?us-ascii?Q?a4KdoAQkMJw7W5QQzEnVp8UQZjuZXqJ59BLVfx3F1jyQbvja2wyXEzXjdUty?=
 =?us-ascii?Q?vfWBOKs/CuLE9ZGP3WmLziWZDZaqnEnAGyX4Ts+eoPdtr5KPbZ4mndFOW5FW?=
 =?us-ascii?Q?r0Q0mtfFy9/VuMU8a11S8HbtFfONd9nmDy77NFayKErewm6Tv2Vqx9ISY6Ja?=
 =?us-ascii?Q?FLfLdC57o2juICqfxZVFb5bwawFbw2Qzgya/Qx/qfQCwWDZPNotpb+oIdMyL?=
 =?us-ascii?Q?Jx17xAYNk1EHNWXHhy6+hd8hf7qrhmVP5CmILldxsgPhkG62MupjCApfcmkl?=
 =?us-ascii?Q?vfClZX/+h791gcGrcoO86T9H5ctPRZsTzEAGE7XnmIu3XbF9GMc5bW0e2bKl?=
 =?us-ascii?Q?iAxZmTTMPNXIi5wRuqiYMh/avon/xO5bYxT7kduOpnQ4GKxVz/CiUjK9F44W?=
 =?us-ascii?Q?s/of2u2rzLxuWTvZsnEXRJ+TCt5iMS2RzGEhkn6jXqgSj1idYk1kpkdPno4P?=
 =?us-ascii?Q?kqw+EgcdIYppDlnfXlAw0kDaqNhLUQIoLakc7PGzCmoAvzCIF5XvuOLpWEe3?=
 =?us-ascii?Q?t1q4VV9Fvhpi15FCWo9HA/MV7KhHVFQE6bJnSBPDND3TQGStHIHN/J4HCv7n?=
 =?us-ascii?Q?rDr4BNl/O2g3PX/e2SaC2a8onijUTIRDDm1zNGHhJrZdEXLkIs01UMh69Eog?=
 =?us-ascii?Q?bCBefLe8EsDqzt5OkGuTFLjnr1ix74Wysd2ZH+njF+sLE8fTd3aczMdFycQ/?=
 =?us-ascii?Q?QqFWWxHP7ZO3H0cfyvAUtj1rUqu3vtB6ZY4c6Fq2r+PCvSZxwfLqRT/eCVSI?=
 =?us-ascii?Q?VcGwNxreJQsJIKXDTOvJFU71+2jwhFl0w9VaGt0LT9YLFVWWr7BnRfv6m8++?=
 =?us-ascii?Q?alpjUxsvRv1kf8zwlQjOjGxB6CpRdbR8PXPQZz8aPc0vhghuAZFNEPEmob2g?=
 =?us-ascii?Q?uo1xjo1wS61GuydRdR62t8XT5aA6FE5RHQsSeCs6hFCzUJ9IlFidy1h17IBL?=
 =?us-ascii?Q?sBWqjzYvlIg6diU4+XOcGxFl4hXjk8gky27VrPvfM5SDFg7s5z7LH9RHwyLr?=
 =?us-ascii?Q?EN2Vqa093lkwQBrpYR5iOVgYMDpmgn4fGkOS/VoedpOWCPpEiVmgBn9Ysi5u?=
 =?us-ascii?Q?yAPXpPQqJrWIr1R3E7IzaAUajnVKD7PqHM2ii1YevsBkuNXw6qm1Moav87K6?=
 =?us-ascii?Q?2zz3+757ixoHeJ/R+1vKR5SenQCMgFmh9IaCgofpTH4RbVvAdyr3h5Me0UqQ?=
 =?us-ascii?Q?adtpzkQis6D3HB+ZmDyaAE4adHrJjhM35t2ab9SvtLvhoKfYmwxb0xMpJQiZ?=
 =?us-ascii?Q?aKUQgZ4QebVyCQOuQSEQ7iBrzup7z7xe7g788698Nt7paqrAO9jw8HGv7FgO?=
 =?us-ascii?Q?b0huxoUIkfqOts+GwELpVxWvrYU8F0rJaCGeu2WFtMFWD0WHtzNttEaeShJD?=
 =?us-ascii?Q?bP0PfCrg1K0iyjzVPlWbFNRRQS/E+6AGvJ0lz6mg+ShT3tqGf0FS8GwP31gQ?=
 =?us-ascii?Q?24Y7nbTTDaXFTy/pkr78Z9GeRZwvG4SoFJaDeFal2n+5PE0kKcFB?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ac91f89-5217-4937-7536-08df52301cd1
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:57:50.7236
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZjlPhRsHZ6zUOLY8cxensOfb2zoUDetxlkI9WQCZjztr35nLic1QsiLL2zpVA/3Gzbx7ipnKeMwBVlZeXj596pwUCyWY/u4mSr8jZZruyaXZUQ0zyWvDg6Q9WZw82540
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB8018

On Fri, Dec 04, 2026 at 08:16:30PM +0800, Tian Xuechen wrote:
> The AM335x/AM43xx and DRA7x probe paths register OF DMA routers backed
> by managed driver data. Their registry entries can outlive that data
> when the device is detached.
>
> Use devm_of_dma_router_register() for both probe paths so devres
> withdraws the entries before releasing their backing data. Preserve
> the DRA7x register reset on registration failure.
>
> Fixes: a074ae38f859 ("dmaengine: Add driver for TI DMA crossbar on DRA7x")
> Fixes: 42dbdcc6bf96 ("dmaengine: ti-dma-crossbar: Add support for crossbar on AM33xx/AM43xx")
> Cc: stable+noautosel@kernel.org # relies on new API
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/dma/ti/dma-crossbar.c | 10 ++++++----

Reviewed-by: Frank Li <Frank.Li@nxp.com>


>  1 file changed, 6 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/dma/ti/dma-crossbar.c b/drivers/dma/ti/dma-crossbar.c
> index f6d75ee94..87a728c48 100644
> --- a/drivers/dma/ti/dma-crossbar.c
> +++ b/drivers/dma/ti/dma-crossbar.c
> @@ -192,8 +192,9 @@ static int ti_am335x_xbar_probe(struct platform_device *pdev)
>  	for (i = 0; i < xbar->dma_requests; i++)
>  		ti_am335x_xbar_write(xbar->iomem, i, 0);
>
> -	ret = of_dma_router_register(node, ti_am335x_xbar_route_allocate,
> -				     &xbar->dmarouter);
> +	ret = devm_of_dma_router_register(&pdev->dev, node,
> +					  ti_am335x_xbar_route_allocate,
> +					  &xbar->dmarouter);
>
>  	return ret;
>  }
> @@ -430,8 +431,9 @@ static int ti_dra7_xbar_probe(struct platform_device *pdev)
>  			ti_dra7_xbar_write(xbar->iomem, i, xbar->safe_val);
>  	}
>
> -	ret = of_dma_router_register(node, ti_dra7_xbar_route_allocate,
> -				     &xbar->dmarouter);
> +	ret = devm_of_dma_router_register(&pdev->dev, node,
> +					  ti_dra7_xbar_route_allocate,
> +					  &xbar->dmarouter);
>  	if (ret) {
>  		/* Restore the defaults for the crossbar */
>  		for (i = 0; i < xbar->dma_requests; i++) {
