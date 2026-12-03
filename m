Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796266183;
	b=G5oDuHDKR6gcJUjmnX0wuUDSvQChD98gABuCOHv8vbjd0X308R7/DoA3dEH5yOu+mcWk
	 6siEGaj4u9BYF4c9gUAtFdpU7gUgd6vw3SoskopLQpeQqpR2wfM0vJbRz99Zzw/pt+eJ8
	 Iu+ashW1VdQkZt7vSzfOd4OFNpwvxZwAbPd3hHW3gNF2XVySsDiFcvssb9VMH0u3gMFNB
	 upxcGrXuDlZd2d/qBpnyZGn1ZTQVtE30H8/RRPuNgglhPIVp93VCJciGDos/KUCXXe4VQ
	 va1o+8Qh3/nfuFj+PALEB1giA1JcqSMLCJqknOxzRA4PJEHTyuDNcka+PNlTqwQEvUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796266183;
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
	bh=HTKcXA7/k/es3RW9Uy/xuf22xDM13T9gbn4fVcqyEJI=;
	b=j93+HQLaWF+3BEM9sezgYHAxz417reN5wgKIgQvJBenum4ep8eF5W87YbGVn74TAfDVp
	 SmbFMIg/KV6Lt0bSQAxq2BYM3yCR7+xrjMgxYNWxWCM5xuks4aWRBDkptOV0uzerPjdTu
	 tmd281ihgxcJYcuHwNMCLTtneHKZjKyx2SDbu7omarbZJaT+8K9hotiPrnVBURbj7M3vo
	 HBz3BD74iod5fLs/p5olsha9V2HLfPExnta8m1o6C9gtJsYodBeFaXCJMFwjaoUpkGWd+
	 dCptVmjGGqrfxiYShpycdcYJLERIotXhs5pz2vnxHjYBwG23sFusPeP7RN3Pw1/ZeMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TorOLj6T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.44
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012044.outbound.protection.outlook.com [52.101.66.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA847606A322;
	Thu,  3 Dec 2026 02:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA847606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TorOLj6T
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q2IGaK3nLscotrZ8CKIyyhgXvG89S+FU6DF7OpcDUtWtbKvzqkCw5cH0+0vrpa/ALGC/7CFI/OQPQUWlJGEcpthcKP9Ru/UyAC924f21MJGmwccSCKBgKGdoDiy3tCEGPEeFDlkCP4JeJO6SGKM71WRbVck6/1yGMhButPCeuoTy1YdvOm8GYNDOWXbokv8GI6SQjtsSYwZW+UIAZZV3sjPFHECjg/rpJKp/kpBWQoZFbxX6NYX2/R6ccnKh/mS0JRIaitT47IbSQ8TE3SBe3sREjKIdHfSCKeGudg5tIEWbxEO1RF5ZiWOrTQ5hISsoO8Aw4vlVGG6DriO+J4qqMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HTKcXA7/k/es3RW9Uy/xuf22xDM13T9gbn4fVcqyEJI=;
 b=vt6VKViXaVNRJZOfvzUjC6+kUXS74BVzJjM5WA6k1Ca5/8m23ceEtHEZzycC1lqxeLRJLgy0A4yi+ahcqEJn3lZU9Omd4V1S750PH1K2Ea25tyztrsuiYjWZGJWZhMfuhvVkFxhRJqGSsLGv7pC4pZZpLM1ynXbnhKXNDu7gTWrgZhqtsuHhdQGSqE71QO9Tps49tooCLHkBakrrKF7dBxGNPQvwrM3FwSk/C2KyqhBfERpLL1AGqTVoegqMIa2INLvN6Ft/wFw5gJIps5L/Qu3b+wwead7IPYH0fj9mQdZkwRq1t6gsxjHIUZUh3Qpk+pfn+3/VIJSS/dEchauqgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HTKcXA7/k/es3RW9Uy/xuf22xDM13T9gbn4fVcqyEJI=;
 b=TorOLj6TydCnykOZPZImta4P+CrLhkQ6ZTIONzvhDQpRGM+k8HAbgxYJzIz00Vo+Y0/VxFujttjQOVRpSao8f9HPKXExBZLIydhmYKyyY/8y97DCWgJf4aJ+1xtzGXnBTxD2WeqHk1a8+ig1e7eY5IcB8KLtqC0x1Nd6q+2RyTDBlShQ6WMFel+ie35YLvM7fD/ajU8oc13hwyxm/pUMB5kra4EShhroqjf/F57EGOSa8v+xMgVrb4bHKHxoJU7wTyVPKU0JlxCetXfnK5vKzoZCpzOM/RvC6jlC8iDFvmg70FJ+3LzLvXQB3ucgbXXYYen1KgycQ39WJXTDZV8GJw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI1PR04MB10074.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 3 Dec
 2026 02:49:38 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:49:38 +0000
Date: Wed, 2 Dec 2026 20:49:27 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 08/28] dmaengine: bcm2835: move CB info generation
 into separate function
Message-ID: <axDYtytzsV4Yu2vq@SMW015318>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-9-andrea.porta@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-9-andrea.porta@suse.com>
X-ClientProxiedBy: CPBP307CA0004.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI1PR04MB10074:EE_
X-MS-PublicTrafficType: Email
client-request-id: 69c86260-5ad0-4002-8e2c-ec9b3635ea8b
request-id: a8ee5a97-e9da-4dce-64fe-08df50e81278
X-MS-Office365-Filtering-Correlation-Id: a8ee5a97-e9da-4dce-64fe-08df50e81278
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|7416014|376014|10067099003|56012099006|261028144727099003|261026130827099003|261022115727099003|261026135527099003|261022105027099003|261026121527099003|261026140227099003|261021130227099003|261021133027099003|261021123027099003|261021121427099003|261021135927099003|261022075727099003|261102123227099003|261022113327099003|261009223027099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	JCDNJLG32drgx37QXeqMQksTs4NjmO0Ml6CA8qo1Wo6ozBWUr9ZXbVgt5rQMZgNSP53r2k/jQUslxMrelqD4nAwaMyc7+Uv6hT0NbLJBQy1T57AT9FxhkjzBsO7wn+ZHYsRaafApqIl7gBfE3zmir1pYdFORt1rPbvnqG5FMFfaOS90yB6eIRTDYX0+GIjTFlZMb9WhtOORlgfN1vO2Gg7+gqGNNa7fSoEIOuJOlHZ9fMcYnEDGpIKxinmZM6mNjv0G7ZyMQUJx7COxOItPNrIn6RXzg9xKpnJK8P9BUe2rqPIIe9J7VZ+4lcyUS5OiG1zdzhCK/JWMKda8y8LQ08RiEDGXla4P167+ygsX/6DuYNJJ4tku74hd76728WIxO1fFKl7E00WHZbztUCgfS58L/icdW1OUd37oc6ruSvhsGv7mw3hjDQuCF/gyH5+qhfAydWaiu2KRIuZihnxIlFPDQW1EjRH4Nm5xVR4ewo7jcR8YBZavhAWbxGl0JIfEsRiSzjlE4Xn7berZ0wJpHj0yBKz07AGq5qa7Ghysz/Rh3T2SUum2phHr+ppDxId3uUGhtOiUEh69+bILCRAqMINvU3lES02eNvlsN06YuZvhS/hf/jnBaPbXMTZkdwifPCdn2cFClyZyMdjWIAm7a1EXSN4Cyvy7DIaXSwfxcal0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026130827099003)(261022115727099003)(261026135527099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021130227099003)(261021133027099003)(261021123027099003)(261021121427099003)(261021135927099003)(261022075727099003)(261102123227099003)(261022113327099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rRx6tYFxthu88NOZ62/gOGanLy3NuI55slmKlcu39/oTEyDrQnNpvf3ydrOv?=
 =?us-ascii?Q?UHuMNniGHp/uz8BkBBdBSGJL/kTah5NkNNuFCAvQNRytv6DoJd4QcjAkpuqv?=
 =?us-ascii?Q?TKpiKRXD4Nia6q+5W6mQLqT3YUWjvikqXIAZ12zMdk+4TfHyA4XiQ33yOAMX?=
 =?us-ascii?Q?GQ7waWFRqISw43E9ACFgiuNZjI8pFZh+BTSZDobpFTuw/x+jQ2fTewiI9DA6?=
 =?us-ascii?Q?4xd+0bE8UIwYrd4sIQK0BYrLAonU3ZgQGmA41ggi6pvMd+KGVpOJXsJAgkTO?=
 =?us-ascii?Q?h9CR0qooW/x/PG+0UEj0YmYy2XP1ntomFp0oCMy4Ram04Cqe10XYuFIaZbsi?=
 =?us-ascii?Q?rMZojY7Co2NhO0GnUHorR2en3CLbbfbsXsBB4in2yUv4HJotW9hFePUp8wmO?=
 =?us-ascii?Q?AMNksZh4aspfstXe8IPvoh757MH/Ch6Yr+1bwI4QioeRXLnXtY7wTyVGeGsx?=
 =?us-ascii?Q?kz63/kzNRtCTZS+jFzxnoUhS9QOoyxAceZYl8ini8VIhuaUfXNKlI4ZNXXqG?=
 =?us-ascii?Q?Dmya8sg7XiUD/3E/NWdj9vmFhJQA9qaNGb/Ea0hjj8EeC4rPfxmQvCqPpYNY?=
 =?us-ascii?Q?Oz/DtnrAJLzu+sQq8Nq7eAEOFPvBG4k/zQjhbnbQDaTGqu+zy35DUm142HoN?=
 =?us-ascii?Q?+eO3SD59J2FfXXL+WXGO5QAqgoDQfc9blhU1nM5RtlHZTO3DGd7kh9H42w7N?=
 =?us-ascii?Q?2QB4bO5ZZfGekb4l9+S1qSRjAvnpjt7dos9jz3IC9L5IX9o4qqDOiKNinNPE?=
 =?us-ascii?Q?rfF5S9izKYccOPShvtIRc7kbjVEbxufOajP/6W81t/if2JAA+XLAvyX32QSc?=
 =?us-ascii?Q?rut1b8LYIwjaAAqj2roCIyvHfwUDnJ6Vaml26OfTVB0FDVAcbd3QD5uy292B?=
 =?us-ascii?Q?GTJVKflnjUdwzcF9riouVJLxWsfRm+U4DDmpNIxB/qW9mJy8N/A3JzRe6IQB?=
 =?us-ascii?Q?W7aR2PQyPRZjPEXwkJgRW+RstfWPvZBpuiNB18AMAPQ6aviaRhRUsz5SwtJ3?=
 =?us-ascii?Q?SQEnJAFDSPOybeZ7Bn70R+05JH3Ao+d8K9scvo/Sb/C8mWQUCqNzp+KsZiz2?=
 =?us-ascii?Q?p9k85yeoU3HfCIgAwy+W2mQYDjNan++8lI0Gh3u7MqS3f59IvF+0t0+YciBD?=
 =?us-ascii?Q?x5tdO4mWIFZuo9utrGUWXFrjPhs4glWtc2Ex75Vys4CvgCL+VJPtjIU551HR?=
 =?us-ascii?Q?CU+SrGr3DVBvvIbabkyBvYRh/tewP24zoDQjNxka0r0iw6R/NTY53A6cULQb?=
 =?us-ascii?Q?d/eqNW5LRgq5xRixa9AAXi9by3uPF6qZPhWSnqLgfiFFparoam+TeRaiW3E6?=
 =?us-ascii?Q?0qUS/Erorjw9d4+DhHb1xpj4NPpDSI24QKkJ25Kt8i4nVgUGSLTzf2TD6Me/?=
 =?us-ascii?Q?FKY8gIBfzIvKsxWg3XUrkXkQfSuMnrFa0139hpH5IZyGjeqskvYCELwub/gN?=
 =?us-ascii?Q?KofO+zABDbR3JB2BYPmIqk5QNGIhUxFi39YcdiFUiHc1LEtTkJ+1pwpC1cNv?=
 =?us-ascii?Q?bqM58YfNL2nduCF9ybtOSx0s3ePnYg823vBlqziXfGaAWHsute8DmJcoprQ5?=
 =?us-ascii?Q?B4vSUObV//N2PRUF+IL4lYN5fqr8Sjvsz8Bn48oeksxRMPNs5JwJltyB1FaS?=
 =?us-ascii?Q?vrfdrnXV4uEJArF6zHEYQ9N8WcKX3QbuKUHxCJAn9RPZDshdhzEDLhfTLnVQ?=
 =?us-ascii?Q?aLElIEnQmZXcQP5mm2fvb6Lqi6aGuk57LKq0Slfu857REu8oQWaJDqRlGKSX?=
 =?us-ascii?Q?YRUkxYwQkvY7MsyWpmjqR8OwvbLxgr9gZc7Uxq0k/PcNGDy72dSb?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a8ee5a97-e9da-4dce-64fe-08df50e81278
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:49:38.4650
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZT1IKdsr0BoetwwZ6WUVhwo2Z76MuQMgvimy6QI1P+3+zYai84n7AC92sRls/z41ZWGoCOYag+aAxTdAcbaqlzm3YExfDiAhEGf7iXJvfLeq7L4BuY/mxh4AE8TMt5qu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB10074

On Fri, Nov 27, 2026 at 01:21:58PM +0100, Andrea della Porta wrote:
> Actually the generation of the Control Block info follows some simple
> rules. So handle this with a separate function to avoid open coding
> for every DMA operation. Another advantage is that we can easier
> introduce other platforms with different info bits.
>
> Signed-off-by: Stefan Wahren <stefan.wahren@i2se.com>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/bcm2835-dma.c | 53 +++++++++++++++++++++++----------------
>  1 file changed, 31 insertions(+), 22 deletions(-)
>
> diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> index d2e000e94347..eb306397b0fa 100644
> --- a/drivers/dma/bcm2835-dma.c
> +++ b/drivers/dma/bcm2835-dma.c
> @@ -228,6 +228,33 @@ static inline struct bcm2835_desc *to_bcm2835_dma_desc(
>  	return container_of(t, struct bcm2835_desc, vd.tx);
>  }
>
> +static u32 bcm2835_dma_prepare_cb_info(struct bcm2835_chan *c,
> +				       enum dma_transfer_direction direction,
> +				       bool zero_page)
> +{
> +	u32 result = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> +		     WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> +
> +	if (direction == DMA_MEM_TO_MEM)
> +		return result | BCM2835_DMA_D_INC | BCM2835_DMA_S_INC;
> +
> +	/* Setup DREQ channel */
> +	if (c->dreq != 0)
> +		result |= BCM2835_DMA_PER_MAP(c->dreq);
> +
> +	if (direction == DMA_DEV_TO_MEM) {
> +		result |= BCM2835_DMA_S_DREQ | BCM2835_DMA_D_INC;
> +	} else {
> +		result |= BCM2835_DMA_D_DREQ | BCM2835_DMA_S_INC;
> +
> +		/* non-lite channels can write zeroes w/o accessing memory */
> +		if (zero_page && !c->is_lite_channel)
> +			result |= BCM2835_DMA_S_IGNORE;
> +	}
> +
> +	return result;
> +}
> +
>  static void bcm2835_dma_free_cb_chain(struct bcm2835_desc *desc)
>  {
>  	size_t i;
> @@ -631,9 +658,7 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
>  {
>  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
>  	struct bcm2835_desc *d;
> -	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> -		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> -		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> +	u32 info = bcm2835_dma_prepare_cb_info(c, DMA_MEM_TO_MEM, false);
>  	u32 extra = BCM2835_DMA_INT_EN;
>  	size_t max_len = bcm2835_dma_max_frame_length(c);
>  	size_t frames;
> @@ -664,8 +689,7 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_slave_sg(
>  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
>  	struct bcm2835_desc *d;
>  	dma_addr_t src = 0, dst = 0;
> -	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> -		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> +	u32 info = bcm2835_dma_prepare_cb_info(c, direction, false);
>  	u32 extra = BCM2835_DMA_INT_EN;
>  	size_t frames;
>
> @@ -675,19 +699,14 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_slave_sg(
>  		return NULL;
>  	}
>
> -	if (c->dreq != 0)
> -		info |= BCM2835_DMA_PER_MAP(c->dreq);
> -
>  	if (direction == DMA_DEV_TO_MEM) {
>  		if (c->cfg.src_addr_width != DMA_SLAVE_BUSWIDTH_4_BYTES)
>  			return NULL;
>  		src = c->cfg.src_addr;
> -		info |= BCM2835_DMA_S_DREQ | BCM2835_DMA_D_INC;
>  	} else {
>  		if (c->cfg.dst_addr_width != DMA_SLAVE_BUSWIDTH_4_BYTES)
>  			return NULL;
>  		dst = c->cfg.dst_addr;
> -		info |= BCM2835_DMA_D_DREQ | BCM2835_DMA_S_INC;
>  	}
>
>  	/* count frames in sg list */
> @@ -717,8 +736,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
>  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
>  	struct bcm2835_desc *d;
>  	dma_addr_t src, dst;
> -	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> -		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> +	u32 info = bcm2835_dma_prepare_cb_info(c, direction,
> +					       buf_addr == od->zero_page);
>  	u32 extra = 0;
>  	size_t max_len = bcm2835_dma_max_frame_length(c);
>  	size_t frames;
> @@ -749,26 +768,16 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
>  			      "%s: buffer_length (%zd) is not a multiple of period_len (%zd)\n",
>  			      __func__, buf_len, period_len);
>
> -	/* Setup DREQ channel */
> -	if (c->dreq != 0)
> -		info |= BCM2835_DMA_PER_MAP(c->dreq);
> -
>  	if (direction == DMA_DEV_TO_MEM) {
>  		if (c->cfg.src_addr_width != DMA_SLAVE_BUSWIDTH_4_BYTES)
>  			return NULL;
>  		src = c->cfg.src_addr;
>  		dst = buf_addr;
> -		info |= BCM2835_DMA_S_DREQ | BCM2835_DMA_D_INC;
>  	} else {
>  		if (c->cfg.dst_addr_width != DMA_SLAVE_BUSWIDTH_4_BYTES)
>  			return NULL;
>  		dst = c->cfg.dst_addr;
>  		src = buf_addr;
> -		info |= BCM2835_DMA_D_DREQ | BCM2835_DMA_S_INC;
> -
> -		/* non-lite channels can write zeroes w/o accessing memory */
> -		if (buf_addr == od->zero_page && !c->is_lite_channel)
> -			info |= BCM2835_DMA_S_IGNORE;
>  	}
>
>  	/* calculate number of frames */
> --
> 2.51.0
>
