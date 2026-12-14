Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265762;
	b=IEnNRpHmoe7+l0JXbmfZfKWNhtzKdN6HdOZuwAp1DmlTSTs6iX0ThsNmjInAutgz2sJP
	 LMmYptL3I8eWiPrUC4WwxO7J3c9VAuATUX/MBgj73AfjZr+zGB0Nnqvd8NIXnGj9ZjaZz
	 HiWVtwHlYcC5X2QBBwGodrE4z66kWKTHTEwaWfjGOPze6M5qzg9k85VUIkTFsdhz7qaZk
	 y1640k1CrdBofUmY74H5eMMlbhTSuvqMW+Sib5rtQHJh9zOeXmXxtBoPxphs6Eq3kRwrm
	 BA9RZpVhE5iGkAkFY/DiwwX6Ciba4H+QHpfVPicc5/XIcbE4/7hYx9YCSO/degs2Tww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265762;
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
	bh=znS+XcZALKgqlfdreirVhiZu8XZY7XjDM4P1wju/PPA=;
	b=FuOYCus1uRpCRBWBXgjzKMBHbKI00TVNL258pqpjqOhc3EhEoiS8nIuzprfGFD7XCQaJ
	 bF/j7cb9LWjV0hq6nbsMSfa8CGmAN8CCEXxMy8l+QRC56SFvRomccGuu296C2Fyurnn7D
	 JDtmAcPoG+rWmBA8Ib44NGoZFpB0W5MosMZUbkMLR8x8hikgdDJuFOvRr061IbZQEb+j2
	 4HjO6nwys7yTcKbliUTmV/A5JXfYLQ7XLf76SD2h15hjnXq8cSRKqHWSUhJgYWJ7Q1eHF
	 JopyHk+6SFPH57ZRPi1IC0mJ1KBnun/8hzX66B430aE4jog8G/V45vDOz2Hm+18JTng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=r3b2Szm8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.8
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011008.outbound.protection.outlook.com [52.101.65.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22AE2606A327;
	Mon, 14 Dec 2026 16:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22AE2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=r3b2Szm8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FGXDJ1JcjV60w5sxY1NwLHBlFhjUX74WFeUuAN7pqnMXSvUSEqEb87AJuD5yW0ynQ55bNX/bi7ROiUo1phW/oHQHz+7MvhU9PN0nGjgs2E/RCg0swvpIfICbQmFhVmLYqe7tjMlU/LV5NrJ6pjAqLt/Jj3pZ3PHK532Kd070a6H+ox9dKoJ3BL/95szf6u+uxfIFzQMSWqmdstSGYKp55Qkhk3znbgJZCNKyP2I4uyxn+ZgBXXdibEJq32+nOUWQje1CQaLPvR5/MlyaJc8QqHb4rJ6yM/l2STAKTLdyHCMipC+irBDQmOIfoj0k1rGt4NtymK16DMIXgoAgH1z77Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=znS+XcZALKgqlfdreirVhiZu8XZY7XjDM4P1wju/PPA=;
 b=Gsg77nrrLhQEC8Yt9LTWOCDOKkA/3Ox+BCNmgFinbERavqy9JA1hFuuCJCjSmaUTbOtRfWD7bT808v+nyB+L+waeRcH5jB22n4qSGm1WqWuOmPIz+lWZBIunmGiExvQrZIkFQCbV+6W1clCvtKoozMS6Br+PoH+Q7zYeNSlzWJPtat3Ub6vBy2q+SWIH/aa5+TTrNYFmzDSSuXWaHBtfikviaxsAVei4VxnYQmyfb7anCbPFz2CI/NR2rSCCxLQMXsedWTMgs/gDvabDBkYyvzQM8BFHq9/BJxwAdU0RuHmLG9j0TLMvJYx0NARTY7YXzd74a3yWoqVHQPysh9bMaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=znS+XcZALKgqlfdreirVhiZu8XZY7XjDM4P1wju/PPA=;
 b=r3b2Szm8CEqLDNJz6xsljtY3axfL7g9DwazOTszhF2UN1AI/HVqMwPrp1xjXRt69f5GUR0FuNU99iW0R6TOM5EoITLMm0NbZvCKrgcGx8Uh/zxJt6W003RHkWTM9hWpbwrGBBpf3xk9DBRbbwUHAhUzgQ+ARWyxE2eBTT27V7uoicsay1dKoQmOqVQV9gY7WMelA5xEHjw3pI/jsdf/V6TZw21cUqyquPHCe8N68AE6an4gC5oCPw8ims9tAf/xQwfbaa7xVJR89z6r3pjOqOnXVT2o3Na3IB1Ow+PpoI7kxDqdchuFkqVMO1xatzaF6hA5xrdALADvXbXI5qF6puA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV1PR04MB517044.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 16:29:19 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:29:19 +0000
Date: Mon, 14 Dec 2026 10:29:10 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jelly Jia <jelly.jia@cixtech.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
	devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 11/15] dmaengine: arm-dma350: Configure peripheral
 transfers
Message-ID: <ayAZVtU-oNzAv6k3@SMW015318>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
 <20261214105632.1938335-12-jelly.jia@cixtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214105632.1938335-12-jelly.jia@cixtech.com>
X-ClientProxiedBy: PH7P220CA0036.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32b::35) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV1PR04MB517044:EE_
X-MS-PublicTrafficType: Email
client-request-id: 43f489bd-3257-4150-bda5-6214ff24532e
request-id: 10e72f85-20ec-421a-7cf6-08df59ff66de
X-MS-Office365-Filtering-Correlation-Id: 10e72f85-20ec-421a-7cf6-08df59ff66de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|7416014|19092799006|23010399003|366016|11063799006|5023799004|4143699003|56012099006|261009223027099003|6133799003|22082099003|18002099003|261022105027099003|261102123227099003|261026140227099003|261021121427099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	X5uL+LcdezvZjz/cmRle3T1/jPpcjo7hVJMs1+GjvOp9YaHr7kWsg86c99XA9PNWZ1OmlBspUvTMgkXQVe+Q1fvbBxp+f7qBU/fMThtKOKpXqDJmcy4yYqKbHOKiMDV9pCw0q3xgPun0gUG31enJcElSkmbGEVTs+7xfK6OasVp9qY++eaMyrr9SZGkYyOFmA2HUcRUdAP3RQSvPi3Hwu/XW+/51bc0aF9QYYruZDOsUzqi8O0fiibxDKaRtXwvbTtZS0SsVKASBy8+DxqnBcdT3tDdac2T99YXE1mkR3hHVOXrKFATV3paokZVvKvrizLeVQk151uXOFSKetexTe8HJlA/9INa5PXTcbcHdafxdlD0cbyoYaJNMXN25sjo3mmm3OoUMp1J3QTltei496CeXZgkZ8jIfivT+zkYXqAu9/jz9iEqojXppEFQZXQoCS9x+IQMbvVLloGEAbMaSqncp9is3spuw2V9dM/KLFiXS6UnmO5KXaqvIbH9a4/WJCJ3Wy6oHw7BZ245TkhkLbUHTTUkO8pg+UQyBVBRyH/3gK/7zEtbPrdVtzKZzLwKHCqopwj+882gegXCfMf+KO/A5bi3r/j4QJZKJD2D7fSiwaljD7E7dlnkzaXVO9VWA
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(19092799006)(23010399003)(366016)(11063799006)(5023799004)(4143699003)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FJB30m08a1xuygPkH7ZG1nwSSPffv9klaeUZ8eR3bVRF6QqpN65DqC7sy6oY?=
 =?us-ascii?Q?ZEDkb/Mwpvha1EnqhEWiC77bAEk+qY3S8Rw8n3IT3pMo1UIPEMT897cz5qWm?=
 =?us-ascii?Q?QVl7aTyRife5bELeKK2EbsGLNenRqkOtbh6m9mz8+qhuZ3EnC05x1jEqfM49?=
 =?us-ascii?Q?uacu/nc/4c8mp3EWKqO601xwD4/5BU8GPOLJIpTKrL9LkE3KX1VTbOBzljpz?=
 =?us-ascii?Q?csM2ylLoMAzAaXOj6bRzQ5twssJ3DnhBZ49rrbUiAhbkC8naDGnwVaYhcfDr?=
 =?us-ascii?Q?1xm74qyEVVkOK4aWuMCxGHqZYb3haBB582bcKPVnqX0xgE+vVdjv0wFVO3V2?=
 =?us-ascii?Q?63KZ6vOMnYZk5km72YSafdwTcXOOIGQqIfsu4WayqjZM7GCcrmn9kND7cDwb?=
 =?us-ascii?Q?xMR0aRfDkg5kCYjNtv3oKPchiRuq5+z4y1U307zYYmZtlBwGV4/7HfAax2JL?=
 =?us-ascii?Q?AqPJwa3uBh3ahQedqT2TSY17V6jZ47Pvjp3Ccqgg1/REOEgAetZJYU7k9mV+?=
 =?us-ascii?Q?MnULY8Zd6bO8jQkhTsdNMpFZv+WOD9LnihGVHr8XmLIUddFavTgmlE0yvD3j?=
 =?us-ascii?Q?0Fq5Uex5oIa98+e9ktDGuceTQczcxPiU8YaSsiHO2F/5bFVcPepyotgLaODs?=
 =?us-ascii?Q?P/UVTrY/HN8z0wkTlpEQm4DNzwbgk6v+RGLR8RsNVA412pyRKJZjnmfcmxkQ?=
 =?us-ascii?Q?kl0sKBl/yt0LoJCYfUXMm6Zr4a/fkI0nfMx5wwX8HJ82nIHnctfHvNi8BBp+?=
 =?us-ascii?Q?7wLQAm26uw77ZA5YEDs0frMQ/UaYEHfXl8r0+OxJh3F716jXj23bWmw6B9kZ?=
 =?us-ascii?Q?ch8vBOdKiHaYs4Qg32E/eazD6D4YL99MDmEJyDsiyLSIuU1C5RWLvlA2n77Z?=
 =?us-ascii?Q?z1GGFvcxFnArpjt6F+EsvgkXIXTtCEU6mfsdNz6CaHVWOEJGbTeKnhfPaFSx?=
 =?us-ascii?Q?p3Dx9XE4uycXfSBw1BBqprVVJss98x4DpdsWqcCX9GO3E8jtV5OO/A6xyCeA?=
 =?us-ascii?Q?8uh1KZeBohD0Fdyu2PC/cNDcVSa/FBJ9Y/VdXPud8VQcEQbYkN6FSd2h8uaM?=
 =?us-ascii?Q?hdQRien75snhn2oJXiv8V85OYCj74JlHUI8mwS8cGUTqICXCgy0Aal/4gwHA?=
 =?us-ascii?Q?6C7eejdb1t5pDJNexZCW3QQlHxuotqh1tbzAo3uN3FxPzww7lboDb0zt0SzV?=
 =?us-ascii?Q?zjnM3CNWIK2XGbriQVZ13KLCZTGwdB05htaMdbBztJtSSR3LTdptLcWFWe7H?=
 =?us-ascii?Q?wdhO8dNhrZd3fHyNPgPxL+xC8VxqcnUKRjBwr4nTjU+6xKN4AnesTNr2E5xk?=
 =?us-ascii?Q?W5/+Mfoz6id0bDhDGuKq9watvBPW5aI9xNBDHs+Ip65O6xvrz/+8wGDXfOGz?=
 =?us-ascii?Q?6X90Dwwb9E+cnlwEt9ReCuC5IcELREv4WP8blVv6habwL39gVvNgAGUMZEXZ?=
 =?us-ascii?Q?w4kdJ5BIoQJGlG8ad3qUBR7NinFovVABxM6UXLSP5ImXKtZCJf5DflErr+DQ?=
 =?us-ascii?Q?eHHvXQHmMpv2IolYMhwji8CGtOw5LO3s8ID6fbmPutv8LUfdhYG5PXqK8EGZ?=
 =?us-ascii?Q?a/SCQyXMAXjL+0XNmCp/6py8To4MFcZeejRLB6scHjcqDt6vAFK5SWubI3LB?=
 =?us-ascii?Q?5/4PkQ177VDMfkN3L5ksya7MjP3Y99hwjwwIQHc1EzDnSG9JwRXkJ1oL3PKW?=
 =?us-ascii?Q?H9rtQjrthp5IRYoMoVJpLpW1/Glem+r83CgpdCp+S/KYf+bYM+m5zwuyyqAt?=
 =?us-ascii?Q?J4ZP2mgSjiHt3uZ1JEwEcf31tXIc+LuGFCWhUr8olyLoYsu5taFE?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 10e72f85-20ec-421a-7cf6-08df59ff66de
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:29:18.9446
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: brKyKhb/MxThkTv/3weZqYiGYw//3eNi4thRcKqO1cEfkoc7PEhK6um7Cgd7aJU5Fk+Hhnaz3CVcwSTWWrbjky71Gz2hjptffpER5yEvsIHSyO2l3gBp2Auv8idLTAvg
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB517044

On Mon, Dec 14, 2026 at 06:56:28PM +0800, Jelly Jia wrote:
> From: Jelly Jia <Jelly.Jia@cixtech.com>
>
> DMA-350 channels differ in trigger and bus-width support. Validate slave
> configuration against each channel and register an OF request-line
> translator which considers only registered, trigger-capable channels.
>
> Map peripheral resource addresses during device_config(), not on each
> preparation. Retain the physical-to-DMA resource translation and keep a
> reference to each mapped configuration while prepared descriptors use
> it, so reconfiguration cannot invalidate their addresses.
>
> Reject zero burst lengths for configured directions. Release mappings
> on the last configuration reference, including failed setup and channel
> release. Slave transfer callbacks are added in the following changes.
>
> Link: https://lore.kernel.org/axMZG43wX_tu2Qu7@SMW015318/
> Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
> ---
>  drivers/dma/arm-dma350.c | 208 +++++++++++++++++++++++++++++++++++++++
>  1 file changed, 208 insertions(+)
>
> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index 0144b6ed8f8d..67a101bed236 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -12,9 +12,14 @@
>  #include <linux/dmapool.h>
>  #include <linux/io.h>
>  #include <linux/iopoll.h>
> +#include <linux/kref.h>
> +#include <linux/limits.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
> +#include <linux/of_dma.h>
> +#include <linux/overflow.h>
>  #include <linux/platform_device.h>
> +#include <linux/scatterlist.h>
>  #include <linux/slab.h>
>
>  #include "dmaengine.h"
> @@ -202,12 +207,21 @@ struct d350_hw_cmd {
>  	dma_addr_t dma;
>  };
>
> +struct d350_peripheral_config {
> +	struct kref ref;
> +	struct device *dev;
> +	struct dma_slave_config slave;
> +	dma_addr_t src_dma;
> +	dma_addr_t dst_dma;
> +};
> +
>  struct d350_desc {
>  	struct virt_dma_desc vd;
>  	union {
>  		u32 command[16];
>  		struct d350_slave_cmd slave;
>  	};
> +	struct d350_peripheral_config *config;

why not direct embedded config here or d350_chan (if config is the same
as for all desc)

Frank
