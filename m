Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848041;
	b=FeC6e0OpjkAGbJrIk/kWgtWr5ZjPWpJGEVAjAVY273OMfbN8cjjeAfmw52VAiKtBOjMz
	 ZNSKEB1F7jDec1avk/8E62tQ9MCnRoepUipXXa0JI+lN6gRfQVT8SLyYp/KeKmqe7pXQT
	 a+9vUZl90Gtdn8T/hmdQL5NpBDsTtyFUrjvNR4TkeSynbNQOY+36x5C7ROsDqPDXMx4M5
	 TySqPnwZU5+Txymm+XdERq2m7IknHbXiX+mwnfXDNLF2E+xRxHIcKu+/YbwumODbULpo4
	 ZxQnY5EjS+J5V3ujjph/uatfHUzMx/oJ/+6a5qHqWykowmofnCvCcYsh9h+injniUZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848041;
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
	bh=uQxYmzjo27TWksy/2XkpTo9u9KwtLRisJ3OV2xH5brQ=;
	b=Cjq9oqUpYiLhExKre6zlSLBGqbqQk27E/eg7BDOgkv2dMNo6ceOtyDBFvSAI9tqV5b/i
	 0VDLxJu9xiREKpI7R71DNh6Ix3RqO/6oGGAl/xHbNyosN2mAjn51ign0dJ3eO9GiV2w2q
	 K5gduosAcdn4AC3afMBMNAfAEEHMQNJQeMs/xMWXEkqmvgXhcQ7LIK4ZjXwWdlCUFfYTB
	 Gzl+Fv7lQwveiolrNG6BZB0ibPDV80xuV1lnCLbh61wOSmhrfVdp9+byk+FIvmQ5JpZkH
	 Kmu9EzfCDISR3n940BngTjtbys426DtLkdzF6dGzeZy43ohKPctLOOEyEW6pUcUBJlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uaOKQETQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.19
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013019.outbound.protection.outlook.com [52.101.83.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA29606A31A;
	Wed,  9 Dec 2026 20:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uaOKQETQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pgzECss93DVwuwlzXXCE2iCEQhdcTTooLQjBaPQjtjjCJwag9+4xPgc2CTXEKbtJtbcbGtYbXbAqm0K8luorPLfseFtwdkUqevuJecdkQtpjKx3tK9wMvhoMwHeJ7CNVW8u34FIrWSspLnswO4rwPIF9jOEYzJd66HsaG3qDT6Jn8rsj89pPsl3Ewn0Z3bQ3BMRv1FaoIwE9P2kDPZmJbtl6R6jul2ClSI1EpkwfSg1voCo43my/tDCVyY/EmbRHSzG0ZdymImP5L3dTyiv/Z+O32uUcPzVvahzTTCZ5oPMlreQ3rLmbu82mSQ5kGtkdrp3sLCTDz8wHk/51tojoMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uQxYmzjo27TWksy/2XkpTo9u9KwtLRisJ3OV2xH5brQ=;
 b=HPKWRPkh6N0nOAlnalUBvvIFGrLEhg5EKk/Y70tFeAP7686JpaUcwknrbdUPf7kXayTMzWcKdn1my9iOftwsE7Q9ZIXqWhDyd1UtFFS0d5BMi2gmG14L1w4cOtLSmVWqWKahq+1nwcv29ZB+FZqAemwCn/nOLBGUDEoiXBvvrGigbEFRj3rkOI9nWTevVjkqs8ml80aoz1NMuxkfuWSpiciqz+gCqfp/93S4GNOgtjId7rISSjfFeF8yuCvdQtL58nhleooNAtgV3m3G0ajJpG0O7nPNour/OZCyXo37IwOnnqxj8Klnk4Ng3lkGcfBh64x5s1X94kWJU42AqeBLfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uQxYmzjo27TWksy/2XkpTo9u9KwtLRisJ3OV2xH5brQ=;
 b=uaOKQETQl6YYGNkGp5w/SvXWHVssasP5ErhwtDvdPfwG+QWtxR04astf+lGm0GetOyZSc2CeCfxNPonBym7rZcY71k27jY+gSrBgFKoM28eXtRQJdYeY8qWH4GMESlSo/TCzTZtKbMVgS8k0/i3enS6fqYL3lk8VZsryIAN7d8Bhziifthm7faqCKKu1pe+PQ5PYY9VhE/PE0gri8ZpeW7273Fjt6KXzscP2keL5Ih3LcE1rCQ9yEF2g1a+e/ahUbCXzT7YYmucqC5pgL0cuAB4Fm2u69z2i63J0+t7a3CKCT/3AHrZXHtIoeaGFZiyHzhDU+1IiKlnWGufuxzxzxA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM6PR04MB11265.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 20:27:14 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 20:27:13 +0000
Date: Wed, 9 Dec 2026 14:27:05 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Allen Pais <allen.lkml@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, Frank Li <Frank.Li@kernel.org>
Subject: Re: [PATCH v5 24/30] dmaengine: txx9dmac: route callbacks via
 channel BH
Message-ID: <axm5mQewrGpGk2YM@SMW015318>
References: <cover.1796741955.git.allen.lkml@gmail.com>
 <b1a552be53a287846e2f047102441f1c5d8f3cf2.1796741956.git.allen.lkml@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b1a552be53a287846e2f047102441f1c5d8f3cf2.1796741956.git.allen.lkml@gmail.com>
X-ClientProxiedBy: CPCP307CA0004.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::17)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM6PR04MB11265:EE_
X-MS-PublicTrafficType: Email
client-request-id: 37a1f36c-50eb-4e6d-95c2-e5f334323e31
request-id: adfaeabf-ac46-411a-e8c8-08df5632cf44
X-MS-Office365-Filtering-Correlation-Id: adfaeabf-ac46-411a-e8c8-08df5632cf44
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|19092799006|366016|1800799024|11063799006|4143699003|5023799004|261009223027099003|261021123027099003|261021121427099003|18002099003|22082099003|261102123227099003|56012099006|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	G0VImltRj1m4Hvzl+d80uo+ux0KSCKsJZOVZaZNRJoOSB81ByC+hY+pCiQmUGHeDk5I1TrIB/nUyJztzqqPelv5njIXVGlycksER3xp04Njw7V0YHPSHLQRrZQ0ZtmFAMOcZtuytX2v8bP5q+tZWGo+zw1wTy721XYGqJvRQ0x+GwTB2DuxRZgGzrp7X+sQCxmht1x/QDbUcqtSptSn4Xg+LEZr7ikqIZ4Xqmkhch1N1LK3L3Gw4zvBtjNLuXqyOYv/yGPTdHa3aStyFTxHCiUknHlH3Scp42W3R27iQORsZacGfOrDU+RoegWDLwsvKPWiiXZt5Cvwrn+mHJ0uEe3bzV4ix8ZD/Tj2FwnxbYN9fbQvQVwbZkRXbbIVi4LCuugPwuNQWii7a42VnqWu4Dnv22A4wOIiMfZbuGT1f/w+5IpsvZxfdGuxovuSmQdSrogHkxLlofOc5ViWUM/i/fD/bjRkEkKZOszCOPhisCQNRhaLrtBfVNhNupbH1y0ZPI5SwjY1ywjt/z1lio+Ydt+njQRodHCSmSwQ/XRGmShvq8iSI3JwS9O168DFkJUui5BjvUj3QcqUFWb01koForq1XPifYNJNGjbOUkVs8Ra3zL2DwkDHNzrFHdyv9EgDp4KrZ2GIcU/r93s5h6f8lmwlkazEjdXXdAO9AGXlECmM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(19092799006)(366016)(1800799024)(11063799006)(4143699003)(5023799004)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?c643iP2lx2YxurDDVGTY5V7nH6AiCPZKnyCSVj4tyCdd+QMukY1Nk2XQXtFt?=
 =?us-ascii?Q?WT2qfAEET449cZdnsdyJ78fIimzp8FRGSVLBXmq66HxH66PcCO6egzyRWC5d?=
 =?us-ascii?Q?UBhqM7uhR98X7hNwpsHIirsHjvynqchr/qPVoaXO+hfM+m3Wpw33BRMEkxaR?=
 =?us-ascii?Q?/GZNeEZ/3+PBj0WX00t90LtttXXt6ocbFY12eI5NHhM1uAJunwt+Re+ApVYw?=
 =?us-ascii?Q?qs1asUn6O8ucVv3NCgzJI9/xOKLC7OQiW14jKSbX2IW0fW+94mN56J0LHjcL?=
 =?us-ascii?Q?ioSSlZgnkA9lCbJJspjXX4Cjczk5Mu23WyRn4idZiXQPYxw3fub3P4Ri0qvk?=
 =?us-ascii?Q?CxPs0s5/T8EI2RYwscA/gwdoXXsE7HyCrU1kRKsPLWGBbk/+tXKZHa75P0mm?=
 =?us-ascii?Q?sI+GUAY7xlvbwlHjhKA9tAe0CSBbW+BclD8uO7rZSzC2Q8V4iD8lGqa2ziUT?=
 =?us-ascii?Q?yKRIaCYMc+ioNL2fDOcd1bBpqC92XxDovLXcV4UIoHtQo3OmfoGPC1i5Ebf7?=
 =?us-ascii?Q?iOiI7CQKNfa2M6sjRPcA99zHPD+WtZQoXjMwmPKhcK04Qzo5UjVDr3LwC/ZD?=
 =?us-ascii?Q?narKTvRIL5eqtzLqDnDxFlLzIcOqp/fqVoXiaI2sGUx3tEXrRrR7A2s/dBrT?=
 =?us-ascii?Q?wGN41l2FJ3A1dO0PkJh25gMtpAKkFfhJU6JUk9YlRjHe310nvwEeD/MksKRb?=
 =?us-ascii?Q?71MpvTTUULGH13cUuT/SZ2reZ3dbDNWr0eBiwCE4XboJP3Wtm0D1YHkApxCe?=
 =?us-ascii?Q?rIrATLg/Ghxmn91ZGR4yO9mLitquYQAE4D5jn7JS4sLYG/IAndPpBlyGoC6K?=
 =?us-ascii?Q?xp2nh4hG3zm/mJ1h2q6mavOaJK+xTqvbYLnYOK31qO5RRwzShWLJfdr2eznl?=
 =?us-ascii?Q?E72E2IqhCbHipKhIFD7ig/Yauv1ysHPbntQj4nrdLnW84PGHdXTf9120trl+?=
 =?us-ascii?Q?5aZJbPteInY/gGx/sJeoLOpL2d4gFtXLvI1TVa+q1/p1vLsXXwjQHDBpVLXD?=
 =?us-ascii?Q?hBMtJZg7gb6X3fmOzcwi3ZDU6ZTefq9o5TwccZ1OluushvDl8ufCM6/NePAW?=
 =?us-ascii?Q?fF1E2bbCdmM3lCXP+uu3rdmx4f3oFJe8S7wdZ4GHc88Y7H7sGzIkYkaWXtsW?=
 =?us-ascii?Q?ztXl8XfsSGGcljNUozKkX7Rw1brJm3xw8Uvc06kdz/0d6JnbusNQ3xf3737S?=
 =?us-ascii?Q?jSGAw5YQoO4Ng+UE/NWd1wnytguo5AYo8Lz2084BqOZo2qlsqMPofNIT2SQe?=
 =?us-ascii?Q?ujgUh0MaVZB500Q/s909EAjlOVTra53yFRTsHEqofiB/x3Z1LrcJcLZp8h0o?=
 =?us-ascii?Q?UGkfqUbcR/wgTUEYXd8t3dvacm169ZTPUGb3Gj9GUPvNUHfA/yhBqlT896I0?=
 =?us-ascii?Q?zurc61SOAgS0MQQKvLxNVkLlUjSYoDVL2BOxrWC8wD5txP6sIl6sre/hq1B1?=
 =?us-ascii?Q?BfRsUO//eA5PUpznrdFk1MW1rLSAFRju+0hWO9TGmS0ZqeKjPecmuqvKUxKP?=
 =?us-ascii?Q?uGR1vVHFVgLWW+blU+8yQUnsR6sZGNBzQPyHcvd27sslyJDmJKu2xFHXhN16?=
 =?us-ascii?Q?SuAAJbUDieU1GqIvNtjEGT/2KnW35xxwjJdNl30q2j4jlt1FDTIq1DQMvytx?=
 =?us-ascii?Q?k37ZS+r8w2+6qa1q3+n9o4uVCcpiHaLDoh1Ps3AAGruF2e0qbHIiYuGwgOfU?=
 =?us-ascii?Q?iN3XICleL1V3ZmWFnaXRONoOW0jXFem6w2jE3Tw/uZrPF9HCMSwzFrKD0Oke?=
 =?us-ascii?Q?456mMnlXXHa8gSfWNTqi0IQhQQyrbeMygf1EI3BndTWzQJaRwsQy?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: adfaeabf-ac46-411a-e8c8-08df5632cf44
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:27:13.8467
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7GseABTRjAmJLe2nBY5Buxx9CbM2cLly4ZsKo36Jk4SM/W6CPv49XzV/DSphsRo5GiEVl1UGbOlj7RISL5OQTpiAb6OwJOyTBzY4kDBWqyCLrHrU7uM2wMPJVJb50q35
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM6PR04MB11265

On Tue, Dec 08, 2026 at 07:19:41AM -0800, Allen Pais wrote:
> Use the per-channel BH helpers for descriptor completion handling on
> channels that own an interrupt line. The channel interrupt schedules the
> BH, which scans the descriptors and re-enables the interrupt, exactly as
> the per-channel tasklet did.
>
> Channels served by the shared controller interrupt do not initialize a
> channel BH, so the controller tasklet keeps scanning their descriptors
> directly, as before. Routing that path through a BH that was never set
> up would trip the WARN_ON() in dmaengine_schedule_bh() and stall the
> channel.
>
> Signed-off-by: Allen Pais <allen.lkml@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>


>  drivers/dma/txx9dmac.c | 10 +++++-----
>  drivers/dma/txx9dmac.h |  1 -
>  2 files changed, 5 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/dma/txx9dmac.c b/drivers/dma/txx9dmac.c
> index ecfaa6a765167..bbcc4a767a648 100644
> --- a/drivers/dma/txx9dmac.c
> +++ b/drivers/dma/txx9dmac.c
> @@ -596,13 +596,13 @@ static void txx9dmac_scan_descriptors(struct txx9dmac_chan *dc)
>  	}
>  }
>
> -static void txx9dmac_chan_tasklet(struct tasklet_struct *t)
> +static void txx9dmac_chan_tasklet(struct dma_chan *chan)
>  {
>  	int irq;
>  	u32 csr;
>  	struct txx9dmac_chan *dc;
>
> -	dc = from_tasklet(dc, t, tasklet);
> +	dc = container_of(chan, struct txx9dmac_chan, chan);
>  	csr = channel_readl(dc, CSR);
>  	dev_vdbg(dmaengine_chan_dev(&dc->chan), "tasklet: status=%x\n", csr);
>
> @@ -623,7 +623,7 @@ static irqreturn_t txx9dmac_chan_interrupt(int irq, void *dev_id)
>  	dev_vdbg(dmaengine_chan_dev(&dc->chan), "interrupt: status=%#x\n",
>  			channel_readl(dc, CSR));
>
> -	tasklet_schedule(&dc->tasklet);
> +	dmaengine_schedule_bh(&dc->chan);
>  	/*
>  	 * Just disable the interrupts. We'll turn them back on in the
>  	 * softirq handler.
> @@ -1108,7 +1108,7 @@ static int __init txx9dmac_chan_probe(struct platform_device *pdev)
>  		irq = platform_get_irq(pdev, 0);
>  		if (irq < 0)
>  			return irq;
> -		tasklet_setup(&dc->tasklet, txx9dmac_chan_tasklet);
> +		dmaengine_init_bh(&dc->chan, txx9dmac_chan_tasklet);
>  		dc->irq = irq;
>  		err = devm_request_irq(&pdev->dev, dc->irq,
>  			txx9dmac_chan_interrupt, 0, dev_name(&pdev->dev), dc);
> @@ -1154,7 +1154,7 @@ static void txx9dmac_chan_remove(struct platform_device *pdev)
>  	dma_async_device_unregister(&dc->dma);
>  	if (dc->irq >= 0) {
>  		devm_free_irq(&pdev->dev, dc->irq, dc);
> -		tasklet_kill(&dc->tasklet);
> +		dmaengine_kill_bh(&dc->chan);
>  	}
>  	dc->ddev->chan[pdev->id % TXX9_DMA_MAX_NR_CHANNELS] = NULL;
>  }
> diff --git a/drivers/dma/txx9dmac.h b/drivers/dma/txx9dmac.h
> index aa53eafb15195..f2abedb73d493 100644
> --- a/drivers/dma/txx9dmac.h
> +++ b/drivers/dma/txx9dmac.h
> @@ -162,7 +162,6 @@ struct txx9dmac_chan {
>  	struct dma_device	dma;
>  	struct txx9dmac_dev	*ddev;
>  	void __iomem		*ch_regs;
> -	struct tasklet_struct	tasklet;
>  	int			irq;
>  	u32			ccr;
>
> --
> 2.43.0
>
