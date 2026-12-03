Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796330968;
	b=w6JzSTOKv5cswKgiZrXPvyZt7vjHZ3o05XhwAs61BqOMXbSWzPpbiXp/oSAYSxtK2qtF
	 DEbgtdETB/PBUXWtf9hVN/GUx1JKBvePhLZKQNh8ValdiMJy3FsJ4m+7AMtNLHUM15A7o
	 RDH3VDyaW1javcrcFlddT8n/tBgEMtZAdM7Uilez0VaklGheaY+IRMwpXD0kSjqR4PU2S
	 cfl704hzNRmG6KLgJV1aUuCeagMsa7JcS5If+PcjHZcOr1hNEUtoH0i/MfLbOmyXzu2FM
	 xQAdVhAwzW+yUdK5syq2v2sCJMAcmwsEFS2MMqw43S6wrlxKqZgm8gFr03owIWefa/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330968;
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
	bh=oRJJzwttgSTFNaDd0aRY2BH48OhwiNvsY0Yee4+7kTA=;
	b=3KsXhWykcHuqNr2S3RDWDCvEnMl0ICEGjEGOka4BNWUoD9dNq8HKYMN6fm/4NTN8rINF
	 K9DAyx32vzQd+9VnJ0CBHiAPS4fNgWfiP6x0Bo9W4Q+Egk89HkO360dHFywuXp+0uY1/h
	 Y49eOLjqnWtdprDTQcFwL5KPMGxKZpxKXqjR3ppXPn+e0Hnw8bzHaUgYkcdYVjE8rLQqi
	 yfK4dw7VWHLPTbLhN0fnnNAR2jZi2RD5IJ6Knty3sgjDtIXLB/eBFHnynff89tJv3mqps
	 xTJ0g6b0KXYJv1nheHZUuTFvtqUofu4ehIfUxmD10zRQCrNi5e/iX04jjFUccEF3JcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=q3JM8caT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.6
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011006.outbound.protection.outlook.com [52.101.65.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9857C606A322;
	Thu,  3 Dec 2026 20:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9857C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=q3JM8caT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xBLBUOOlOeJAuxGg9uV24Z4zftVegZOHbBqNjBoXWKoUFfbpBuddEzVsZZA8q5d/Dnwos1btjjpocAMy7sFbdk1jwVM8Nz1zfRESkVPNB+03HcIai3AYW6qiZliCTBV6nXDpZ5iPZb4a2yI3DuPW2cOBvzWjzdk88WPuiKJ/dYZNJ6RGzoUYt1bwywWM8Pemda5HdxB4SQspJa14mOWbPrl/+NkuYdgQYnJ66megNf3UompvHMTV2wQHl01+gU2XandrFnIx+9tfsEaeUywnhVl7QQT/ebcREQw3W+1cG4VkFVeVf/opOulW+uTkOSE+mDsRTl6fANvM4PtVk9OkgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oRJJzwttgSTFNaDd0aRY2BH48OhwiNvsY0Yee4+7kTA=;
 b=X1DqvPRGGcfd+3T/0A7uHpuTOaZw7T1FrjoWk69VwsTL9pWNuAcQ2mgSVGNEZJJeh6M15HzcvueyqJX0DoOvpk6Zf7zGS8Zx8dZ7c23F5vNv8p26OYGCwVRiMgrXtSOFPga22OS3In3NacrjXj92LeI+/le81Q9ozSOfHEeWdu0RrS4sZjgULlPigxwfrQqYhMo/zYEsq4ddLvYmY8Gtzfc01cmwwMrexCtHXBMdrkeeaSuWEVVg+hES1ebbh/YpMcMSHSIwZSChGeh80SdFybgOlu/swaFmwy8n2AXpw8cC0PcAixQszDKYbzgWvoyBn24qDCBAJfOwPkUu5/Zwkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oRJJzwttgSTFNaDd0aRY2BH48OhwiNvsY0Yee4+7kTA=;
 b=q3JM8caTAELtxllc5jp7KPWHNsp+Rv8i93LAG/9U9QluZPKaG0z0XmzmVFMTCzuq+lQObOjYZXWnfXf4UIUvvm8kjv3RuzJZ1oiboBA9jprLEkny1c8Ir/52CetMQdXVQZBupha6kRfUkc3ovYfaEu5UApQh2Ln383a1RK2FC5/sQfec8+4+TOoEb0WXxDnYwQS6DPnxx1JZce7kPMuleIb4u/HWRG5hAuJkU6YeC30o+lfUE3XsH6otRBBMyzBfvgBB3QMY8D0ZWhQMufi7fFK+5jq6lasDmioL3Lvl4FGJ+IGFaFkeHbJcS/f+Hx54ny5hxl+XMzTrWZfCtMJaGg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DBBPR04MB7564.eurprd04.prod.outlook.com (2603:10a6:10:1f7::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 3 Dec
 2026 20:49:24 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 20:49:24 +0000
Date: Thu, 3 Dec 2026 14:49:15 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Nickolay Goppen <setotau@mainlining.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] dmaengine: qcom: bam_dma: Report the residue of packet
Message-ID: <axHVy6MidHgUZJFl@SMW015318>
References: <20261116-qcom-bam-dma-metadata-v2-1-aade3a42fcb4@mainlining.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116-qcom-bam-dma-metadata-v2-1-aade3a42fcb4@mainlining.org>
X-ClientProxiedBy: PH7PR17CA0022.namprd17.prod.outlook.com
 (2603:10b6:510:324::7) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DBBPR04MB7564:EE_
X-MS-Office365-Filtering-Correlation-Id: e867ef61-4ac5-45b7-ee8a-08df517ee9d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|19092799006|261102123227099003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261021135927099003|261021123027099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	qV9PdxMbmHnBbGxZRodSONA4HZ3h0HTDiEQIcSBJLdMxytVcYXdOIYELsCJppg01l72DxJRxL+M30o6t/Qe2BRvDxdQ9qSJEXrl84Xoj8pUuaToddo6oN98wdunVsKq5n+d++Ebikc6HDZvF7RTOXK0AYuH5rxZ2CSKXmhMCCfpHV9HgNFDd9/Vkiq03Nihl+xmBRVVghzNqjDO8wFlw3asE4TQ3ATAgAbymS+Ewx/D3mu8XJ7NxscjIeCAF/m8HgnEZyfPbyMrbTFWRtqHmdQG2CTo2XfYexcCQji7QrNmEfB8/IaG0mYyVFc/Qfd6P7MTk51ChiV+2gHYwm2/0u6jQotRmBNLo3fSe7EsDRC/ph+k5pvlPS1jvEO5KZSW4ikPjILuMFwzB5V7W1oO8d9tIs9zAMVTSfgYfM/56jzdUUW37ggtKU0P2kpOCsJWFwPOL5CqiNC9RxmkPQe/+kMiL1W9tGQGRWKsNxhSxayl3xw/cs6Oc2iibdWsk37xERFfx/BEpVQCJ28eUSRxDqGC1QmLpK723g2nNOa20dDGt2GoQ76dnBMT8TXtPUuSeyA1FA26dZ0EdxfbK6yiHrczjROsHFq4MqWLmk9dbFzs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(19092799006)(261102123227099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021135927099003)(261021123027099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3x0gP/xkz1UH9SM9YK3UNr/m3vIXfWXSJSqHA1BF7UhlVqgOvhwntgJ/WRDN?=
 =?us-ascii?Q?eHWbV1zVpJSclf1eNhcpAHM9E3rVjjUMu3S8FnF+Pl3AK4lTTyt0B/Sg0prP?=
 =?us-ascii?Q?tfSEZUwpIo/ylVb3k/IufeP46KoO2qnmdSNW4M1Qd5vt7mZeFsMjv10YASAy?=
 =?us-ascii?Q?yqJPdKTpcJEIr3zf+g/p5L2R+h6XDArenI1iv28gBBt+KHw+VR28egnogUh4?=
 =?us-ascii?Q?cROVQDWD1+1DkN33b+OHxIdZbzbwz+n9UwZn/ub9r2zVNbtg6+tkmxvb9O8x?=
 =?us-ascii?Q?oRPgL6ivUcdxmmorkGbnXQtW4H76ejL5MuKKHoArATTisvArZJ46CF1qm+Ee?=
 =?us-ascii?Q?ynSvZDh1bV2sANX0qxHKZYP1n//JgnyRN04tdB55sfvJy+4uXf/rT9d00Ct2?=
 =?us-ascii?Q?hyOZ6XDRkPSgK/weIISjtDTHCKZJ5OtAlCiNOvs2LVEacYF1alhwXU3LT2Ob?=
 =?us-ascii?Q?fu3QxCANzqJr6qGZaHTcxvOUVJOn18vQgXHbsXmXdl2Hrf3ul6YiTPCBUCTY?=
 =?us-ascii?Q?uaQonsiQU5kXoR8kbfINULTdrv1tk9ZxYwWcaf4r1JJzEi/YIfau1i6HNmSn?=
 =?us-ascii?Q?UwZ/O+LNZ+UqQOY0S6rUMj2x0rA4ze+tYxI+L75nuMpjP9+FFmr7sRqHI5ip?=
 =?us-ascii?Q?/RNn9MPto5HddXYKP7ytflWHjaZeYNauk+Ga6+AEj2xbj4jxVlsgnUD4FF2M?=
 =?us-ascii?Q?LEqBAfbuCiHLQJ1ZLdfejhV5J9oYLmkLMAYDInqjCy4gpN83+6xN34mZGiLu?=
 =?us-ascii?Q?WZs5fSPJpitmbFl6Njf7M2qjp51ZyMxWNF+hllYe0kWFLdpTRyey2bKL06fb?=
 =?us-ascii?Q?T50lfSO8dbSEeLX2rlJ6OmoS6EKzl8c19fAoaKfnT/w3Lbd/gnySw3dntpPj?=
 =?us-ascii?Q?wgHStpMGXQMmnfdS3YBI37x0+6QkNVAT03s6c2yNJsRmgjymHxGpyyOUBuFl?=
 =?us-ascii?Q?UPpGnImwQ8/LKXSPyLXJO3UXKGoxORVLLB9O1bNAyLFyn7GxoYarAFfOp/iV?=
 =?us-ascii?Q?8rOOz1t+TIO/QqjiJvkMQWozYA+shO1StXIdosaf+2SB9R+b+X1QwcE/kTSt?=
 =?us-ascii?Q?RlZpSgDli81DS18Bw3UKPj1ArhkgbycPQlkKHZbzsJGMSkHIE4L08wI7UjEo?=
 =?us-ascii?Q?NJAkhnI9AT9jasvrxfHwVwJAZNJIROra/VpBJDx5rHVPioiGpQW0ND7tdx1h?=
 =?us-ascii?Q?8RUjqYO6kqkpKhfnN1+9LvE6b79UoW2SzCrJ901VplnvEsSTI2F0HoFKe3FR?=
 =?us-ascii?Q?6hbEmnv0z5y6i7OpQqjzr9BV62sLRBzIH63LVStoX/yvjdcojY+m+JXz/A1a?=
 =?us-ascii?Q?j8TkxLqguQjvdRoFLoH4PcjJRhsY1BxmRilg/KctDks8XiwSzfzWS2cGOUAm?=
 =?us-ascii?Q?k9BMPAigncycsGGROaZTGAZnLQ1jqVleYCrQbwDQBgBjI7Jn6kb51koGpyi+?=
 =?us-ascii?Q?BJ4utsFQJ2SgSZ1WoghHeca3BG9owhAQnzMXCYgtO0KIMgxriHqH5O7QG/x6?=
 =?us-ascii?Q?fhdSHpqUJ+9g0JogiE8mwqb16Td5k2tlLcFv5v7pgM7eCDP09nMfNQFssQaq?=
 =?us-ascii?Q?56AIXhcH5rWlcLEAE35sM8nfRXP6PNosy54ZOZRi+tULsQcG/vk2OXy/pUcY?=
 =?us-ascii?Q?0ykYNzpreRJrrB9Xuno++5zpxYAtaWVYd8rrw3TMAyubMzMzQYzD+S1qrnDx?=
 =?us-ascii?Q?G9uLR/PqQWj5edJQy0n/O4LYIIMjf2cGfkg8eGTvnNO729vfKYWoIz//4cHY?=
 =?us-ascii?Q?MpGK8tiztpYcGcN9EsNOu0eCvfaNMV8DTapzbZGzi6RnAUCEacOz?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e867ef61-4ac5-45b7-ee8a-08df517ee9d3
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:49:24.2722
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dO1WVe3WJkU0/1nIDLIBXmkCsHHBpzyb4gtccLyAzGmjyviP7tSp0FbWPQLyEQ5xErDdq8R+6swEXg6cUqr810KJQ/BUMP1mvPIOyitqY1T46l6RC7GmribFCN4OX31X
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7564

On Mon, Nov 16, 2026 at 04:49:17PM +0300, Nickolay Goppen wrote:
> The BAM writes back the number of bytes actually received into the
> descriptor that ended an RX transfer. Report this through the standard
> dmaengine_result (residue = length - transferred) so clients get the
> packet length from callback_result().
>
> Assisted-by: LLM
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---
> IPA v2.x uses BAM to send and receive IP packets, to and from the AP.
> However, unlike its predecessor BAM-DMUX, it doesn't send information
> about the packet length, but ipa2 driver will need that. To find the
> length of the packet, one must instead read the difference between
> packet length and residue.
> ---
> Changes in v2:
> - Fixed residues of old patch (sashiko)
> - changed readl_relaxed to readl for offset reading in proccess_channel_irqs (sashiko)
> - Link to v1: https://patch.msgid.link/20261115-qcom-bam-dma-metadata-v1-1-52e4de54ffd3@mainlining.org
>
> To: Vinod Koul <vkoul@kernel.org>
> To: Frank Li <Frank.Li@kernel.org>
> Cc: linux-arm-msm@vger.kernel.org
> Cc: dmaengine@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> ---
>  drivers/dma/qcom/bam_dma.c | 33 ++++++++++++++++++++++++++++++++-
>  1 file changed, 32 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index e62e411dc8f8..bf0c25d7c111 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c
> @@ -65,6 +65,7 @@ struct bam_async_desc {
>
>  	u32 num_desc;
>  	u32 xfer_len;
> +	size_t transferred;
>
>  	/* transaction flags, EOT|EOB|NWD */
>  	u16 flags;
> @@ -447,6 +448,31 @@ static inline void __iomem *bam_addr(struct bam_device *bdev, u32 pipe,
>  		r.ee_mult * bdev->ee;
>  }
>
> +/**
> + * bam_fifo_xfer_len - bytes transferred for a completed descriptor chunk
> + * @bchan: BAM channel the chunk was queued on
> + * @async_desc: BAM async descriptor owning the chunk
> + *
> + * For RX pipes the BAM overwrites the size field of the descriptor that
> + * ended the transfer with the number of bytes actually written to memory,
> + * which can be less than the buffer size (e.g. an IPA packet).  Those
> + * values live in the FIFO copy, not in async_desc->desc[].
> + */
> +
> +static u32 bam_fifo_xfer_len(struct bam_chan *bchan,
> +			     const struct bam_async_desc *async_desc)
> +{
> +	struct bam_desc_hw *fifo = PTR_ALIGN(bchan->fifo_virt,
> +					     sizeof(struct bam_desc_hw));
> +	u32 len = 0;
> +	unsigned int i;
> +
> +	for (i = bchan->head; i < bchan->head + async_desc->xfer_len; i++)
> +		len += le16_to_cpu(fifo[i % MAX_DESCRIPTORS].size);
> +
> +	return len;
> +}
> +
>  /**
>   * bam_reset() - reset and initialize BAM registers
>   * @bdev: bam device
> @@ -865,7 +891,7 @@ static u32 process_channel_irqs(struct bam_device *bdev)
>
>  		guard(spinlock_irqsave)(&bchan->vc.lock);
>
> -		offset = readl_relaxed(bam_addr(bdev, i, BAM_P_SW_OFSTS)) &
> +		offset = readl(bam_addr(bdev, i, BAM_P_SW_OFSTS)) &
>  				       P_SW_OFSTS_MASK;

Use differece patch fix this problem.

>  		offset /= sizeof(struct bam_desc_hw);
>
> @@ -881,6 +907,11 @@ static u32 process_channel_irqs(struct bam_device *bdev)
>  			if (avail < async_desc->xfer_len)
>  				break;
>
> +			async_desc->transferred +=
> +				bam_fifo_xfer_len(bchan, async_desc);

why += here

suppose below logic should work
async_desc->vd.tx_result.residue = async_desc->length - bam_fifo_xfer_len(bchan, async_desc);

Frank

> +			async_desc->vd.tx_result.residue =
> +				async_desc->length - async_desc->transferred;
> +
>  			/* manage FIFO */
>  			bchan->head += async_desc->xfer_len;
>  			bchan->head %= MAX_DESCRIPTORS;
>
> ---
> base-commit: 2cc223d6ffadd48e25eff0c8a03108a5d7a61c41
> change-id: 20261115-qcom-bam-dma-metadata-f34e592d400c
>
> Best regards,
> --
A
> Nickolay Goppen <setotau@mainlining.org>
