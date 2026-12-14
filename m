Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265207;
	b=k5Lbxc1y7tNwl3melgg/B1M0P3IjU8bC+c+Hkn26C8NFwknjSZUYXbj8GN/B1mwpGjfJ
	 EOYBnWECe4p7kIoqX7hVCVKDoUIkcmxodGZB/o8NTkXdIkg3vEEIeVSz3wUnKq2Pmv+pf
	 RLD9AdY4LK9qnFkN1y5wzAC8HWa2ahsOhJ58ye9OFyWQpcYeUGUNTZFNiv0qHJevDxaQM
	 y3tsefYzwgvHKFLVGDzlkeJFE7aGyvwVsygOD60HeSugqeoJjjX61cF0/C18NCaBAzv6p
	 u67w6jMIfsqTkBQKJDwc65q+O8VKy4sUk/kEdN+l/cOyMj1+DDcZjS8sMRr45NYeTjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265207;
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
	bh=mjgv1x5qwwmrHfbb3AUNJXps7HKkgYqMwp0E8p4GIqE=;
	b=FXRpnODQGnXpuIZY5AxhlkVgSf2zLVBUEbiIS0rhG4equuzzPrOgZwPUSyOPX14Sj4BC
	 BZ4RTc2kQWHAZxuxACUM+KXhGE1YvRWY8WonlP6X1FnrkiH/AdwzzomYqdBy/sMProYTO
	 UjSccJ8G/RHDlel3v6o4fs76eC5suy7TPWIo+wlyvzLrnO+u5s8j3AVrkWg8prjrASRFv
	 pTnNJqosMX3Uzggl1SvVBj5CT9r8h7hRBFqoQH+gkVb9WzpPAChTQwNAwVt5/hpBsyM1y
	 eUri3LEoJ6TQHGvEjItBXf1RMisYJphl47Ehcgt3ZrSGxYB/pPKHOkitON/FXFhqkMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rldlLDgr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.57
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012057.outbound.protection.outlook.com [52.101.66.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF36F606A31D;
	Mon, 14 Dec 2026 16:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF36F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rldlLDgr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W4nl3KGYUboDA4g5p2p/7wvryqitzxHxaRqSxfKvwnyCAV3osALQ93E4gS/kM4XW841cWMeGOwFBYMF+YJ7cBLXsYT+3M8I1ePGHRVSsVZbvIZJlcg/rwlrBFtBw+h3Y0eJS57cHDvfqgFfi6u4hFLBX0yAI/GFKTjh9vqYfGcw/bKy13kU+nBuVjwQ5y7mKSRXgJwOtqpq11KlcG5f/SM2z5LURNhDNgcajy3DiN06yQmaxmmeNB0ty4yxDwYu2PwaCBHEHkBoKDbKm0xQTi5YFRNkb2fJjDaUtE7WKJFukotag89ZufgsmI4ZnBHPRQWNGqpPmXvWuS/BLIfBgTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mjgv1x5qwwmrHfbb3AUNJXps7HKkgYqMwp0E8p4GIqE=;
 b=B+VveLZqLQtI6jibgNMtE+qmmFpOUFq/uyvSx2rBbtuCIKxZajaXsXvClY9Cuqn3DIpNvRDXAnA4RUE/2MyMvWrPwO7tjJ3tjiRitGsdFzdt+EHtGzatKcOdU0ImiXu7LH4VMAEFDqVzCvb67tb1GN35QbVFTBI/iavQLfjwmQUP8DgYD6cY+iMwbA+2gX68AVWwrtw2k1lWhFKtsraO/k2MgJwm+jZZSE+dgvURl+G4HoQUPvBdLu3XQBhsuMnu9NR1N+H4UsS6JZhtv6N8YNCFWgyefgQNOXPoL7gyvJk7Aw25mXRinudghYKOvq9h08tg9gqwAciJSSrxF33EfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mjgv1x5qwwmrHfbb3AUNJXps7HKkgYqMwp0E8p4GIqE=;
 b=rldlLDgrousAQ6GmAZ0icnCMGmhT05CvCML7wx95UtIKTXlSrx+jeDm8NyOH6fP/0VwEigo/BhRr/OstaNfcnDQm1O6MCKymISNS1WBwUHw9pu14746PHmOjSJZvtG0Ggium+Nj+JBjt+6bhEJGWlWc3vej1C4vV5hR7a7RrMHbuQz6NgAc740l1SPYC1GeR+DWOXwF4tuWzMbAdcNmhoFwTn7ZJ4etmEZq0ONd9fMsIq5z4+MG61Vysn9j3r5NkGdh8kjcnVvC1HsGFLtdySMkA3dafHfW810Mqro9DhqfQaAcfhLr2q8fSIxhpAfPYKN1o7c4SFDZuSbG+ZS6Z4w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA4PR04MB9590.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 16:20:02 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:20:02 +0000
Date: Mon, 14 Dec 2026 10:19:55 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jelly Jia <jelly.jia@cixtech.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
	devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 10/15] dmaengine: arm-dma350: Add linked-command pool
 infrastructure
Message-ID: <ayAXKykXvMwQo4ok@SMW015318>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
 <20261214105632.1938335-11-jelly.jia@cixtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214105632.1938335-11-jelly.jia@cixtech.com>
X-ClientProxiedBy: CPH2EPF00000136.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::617) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA4PR04MB9590:EE_
X-MS-PublicTrafficType: Email
client-request-id: 05b2bafe-d51e-41c2-a872-bb922980adad
request-id: 13680445-1811-4783-d4e0-08df59fe1b26
X-MS-Office365-Filtering-Correlation-Id: 13680445-1811-4783-d4e0-08df59fe1b26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|18002099003|22082099003|10067099003|261022075727099003|261022113327099003|261022115727099003|261022105027099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261028144727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	UDaz66POxaJRHyyloGgZ3u/zd7I7r5csGansXlQ40jpiZPNyN0ZN1LCjs/CiVk5V/yRBl1zIqPbEN+jmaK09CrFfb0qauIlrLAl1ntxUpKOXiV9ygwHFSRFjy82xc6zcEoYBD7+Lz2SgN1BZ2U+qBqmItJxmH1xRXXgGMnp4vOwYlGvby7DDB9t/mvdpHKVFODUY3CiQIx2gC6EJDdwa3x0WzgPNrd3SxvctqOivHnP25sd4EhnoFceA6cisXPORve3HNs8Y283hGdzluqQjQCKjLdfoixaAkRvL7x0fCd+HVOSpzbJ7c6EGju4pFuN8ji23c9z3JH911YWUi1Inu2F0We2dnUZ0x8WaytCJuHgH8TlMSANl0jJrvHAwGIFSRslu2bixE8sLBoLhyqCiS/WFg6nFV3oWGqIHHS6ZjaHgdXPFUgKogbuH+yED7Tg96xrLKHy7DBaFrUuYxJnm1YwZAbCuC+qR2CsX4TPaBAyGmTrYcupnPWHSJzqp4Ihut5e+Pb4SgBWnHb4YKDJAAqoPrWPjhb0H34JKJqaIx2DlkHaC47T53kUSKQkaPboPfmlGfOJM6AppDAEWMHaKed1+txdD+ZMuKP73fLBtbH1DPuHGPhE9NGr/8DQy7G5R
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022113327099003)(261022115727099003)(261022105027099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JNAkaswlM599A3w8fpUGOgR+HqqYnABtaS7PJ7IrTP4Jf6x607H/UsQMGVnF?=
 =?us-ascii?Q?rWtIjrmz3HxReSXTBiPPZYqNknQMmaqTq89cymeTSdHNXlbA7fwxDnq6CbQc?=
 =?us-ascii?Q?dJK4Kw9qQSilcVX73QZYCsdP36QGdL4dHJe5JcfpVn16iEKdsDBkm+hv/O2c?=
 =?us-ascii?Q?24lkdAHistPm5AvpNKD47N2DeMNJFw3cCNdLXqJuhS0zRAtKgE5K8ZTAxiPP?=
 =?us-ascii?Q?E1ckr2rtqVRuiONBdHnch1y6XngBK8lb7z7qb5g6MhsJZYGH+AVmdNTfd6Yf?=
 =?us-ascii?Q?z/qYK+kuBKY4lYwfqbVRplMUSnrRXnziIm5N+OrbfFZJbrgECRhff+JRp6GH?=
 =?us-ascii?Q?SykOl9hKxfMGAp1Wh6m1pzFZ+hNFMGghgo/ZNGMV71HM1mRE1tybj8f08hxb?=
 =?us-ascii?Q?K4vAi6DeVMGXhl+59SSEH7XVcmQu1qA+8Kg13Wm6I4LTc+eBV8VSgZ4bM0zV?=
 =?us-ascii?Q?6hINZzly/cKoO7RgZWnVh8n9MDbNzoe8armvyYPAO3RngsZAZd+x5Q1s05XX?=
 =?us-ascii?Q?wnjTAX3bXJlltDgugAkdC4J0a7SvYm4pY4rR3QSRn7fSlrY7R7h6vTGjA/DK?=
 =?us-ascii?Q?Yh2LYXqGFiQdIcN08KzUSbm6x/9OzZOHJrDcclB1C4CizNAeyCbwHbGFnwld?=
 =?us-ascii?Q?2iGhaXraixVjy2pTP6UQrRRAta54pfgSLKhzOxWlZJbiRFXczN9xh4Jmb+vU?=
 =?us-ascii?Q?/NIV4zLgusVg0o7u+sLwl3pHILzwcc8oCLix5Y/DLsx8Tp24lA4Mev+mUgjQ?=
 =?us-ascii?Q?cK4j5TfACjeJmproiVBWSctrOkcK0XXqdoXnVaFKwQ7wDgDbOZhPWeVB1+Bx?=
 =?us-ascii?Q?zC+NmAkPnHWo4Ey+Yj6IHJDzB6j1R9lqnP+ViHBMxi2VOIy8+RE7mwHoEfqE?=
 =?us-ascii?Q?JQ+IWK/x6ttGs0LzjS+EE9NhOzTGPhwanp6B+NmruBRJRhrzng+zH6qux1Gl?=
 =?us-ascii?Q?oa5O6xYnUelMIVRAPfj7nt1+EaLZRzZte1bTrFKSu3+YH6WivlMJ3ErPgKdz?=
 =?us-ascii?Q?LUtO/QBaICmg0fhM84Rhu6moowhJk6GW3YW0b6B4VJv2d+st4Bz2e2v2St8t?=
 =?us-ascii?Q?SCIuVgCjVVUkV3a5VUt/OsuVJbue3blhx7BgmEjvha+Vrnl/99HKapgfMzOh?=
 =?us-ascii?Q?9cWrFsZMLK2ZWmH7BUpGiqIlKgsDQc3zEG3kkC8Wtp3+hlqfSAyjeRI35+WF?=
 =?us-ascii?Q?AR3EcJiqD2JboXFv1nrIQblgpgUx7p4pGKhQPFIuy0e7P88slFeb3bC3Xjle?=
 =?us-ascii?Q?shhAuvmIMrAbQjcKlmkndF4e9okNZbzmtumYjugW/V28BKg0ZdEfdDs6KyRL?=
 =?us-ascii?Q?QwQ5V7Lj8HEz41vv4rz+DYH00XOsZk2K+z7TJCJwgm6XP9j694duz7uydcIg?=
 =?us-ascii?Q?FyRnNqVHrtt0uUbMvFwFgHLYJ9ibkSesjrNj75Jtx+eB+27q6VX65/UQpg5U?=
 =?us-ascii?Q?xD8J9XJUcpHtjxcDpNtj+az+fuPkpHryJ8Okrsv5CLI0qTPX3oLYfxk2Um8F?=
 =?us-ascii?Q?SKQlwOThaPpa+tdgWgRdfjuLxa1MSd8yHMiqcVJ6DgGq8qGyu/AD0wHXOrq0?=
 =?us-ascii?Q?mubziKie5NXfBvL8Xhaftw2lpaL+GdGNoJSeRWBn43nuOPy1e8X6wCY+j+K9?=
 =?us-ascii?Q?V4rdwRtLHyrIJ2/fEZ9KCgsjXzEJ/49Ttn9DZpdibJamPWE9Wka9TdNnZKRS?=
 =?us-ascii?Q?aGcLX9m9qHZR1Lvk/FTmj4Os9ShUSQscsyQumU2pBL8C0iqzItjVaSfuM74U?=
 =?us-ascii?Q?J6cA13pHNydyeFyeknsm5mUFdsZ5w8smv9+kXvCZxPNzs9cUA28S?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13680445-1811-4783-d4e0-08df59fe1b26
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:20:02.4557
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hCIag7HW0Hv4cNOFxo2fwCBSqGy1+Y19saY34+TKj461sqyh6ievyGa9907GEFyo5ZXReWx1zTyQBqamQwTPNuW1KrJFOqXo3T054msQhzk3AOZGMjad5FQKkGYWC3NV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB9590

On Mon, Dec 14, 2026 at 06:56:27PM +0800, Jelly Jia wrote:
> From: Jelly Jia <Jelly.Jia@cixtech.com>
>
> Peripheral command links are fetched by the DMA engine rather than
> loaded only by the CPU. Describe their little-endian layout explicitly
> and provide a coherent pool with cacheline-aligned allocations.
>
> Embed the command-address metadata in a flexible descriptor array to
> avoid a second metadata allocation. Keep CPU-loaded memcpy and memset
> commands in native byte order. Hardware command buffers remain separate
> coherent pool allocations.
>
> This prepares allocation and release without advertising slave support.
>
> Link: https://lore.kernel.org/axMZG43wX_tu2Qu7@SMW015318/
> Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
> ---
>  drivers/dma/arm-dma350.c | 63 ++++++++++++++++++++++++++++++++++++++--
>  1 file changed, 60 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index 271e014d0a19..0144b6ed8f8d 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -3,14 +3,19 @@
>  // Arm DMA-350 driver
>
>  #include <linux/bitfield.h>
> +#include <linux/bitops.h>
> +#include <linux/byteorder/generic.h>
> +#include <linux/cache.h>
>  #include <linux/cleanup.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/dmaengine.h>
> +#include <linux/dmapool.h>
>  #include <linux/io.h>
>  #include <linux/iopoll.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
> +#include <linux/slab.h>
>
>  #include "dmaengine.h"
>  #include "virt-dma.h"
> @@ -177,11 +182,36 @@ enum ch_cfg_memattr {
>  	MEMATTR_WB = 0xff
>  };
>
> +/* Register-update words in the order selected by the slave header. */
> +struct d350_slave_cmd {
> +	__le32 header;
> +	__le32 ctrl;
> +	__le64 src_addr;
> +	__le64 dst_addr;
> +	__le32 xsize;
> +	__le32 xsizehi;
> +	__le32 src_transcfg;
> +	__le32 dst_transcfg;
> +	__le32 xaddrinc;
> +	__le32 trigincfg;
> +	__le64 link_addr;
> +} __packed;
> +
> +struct d350_hw_cmd {
> +	struct d350_slave_cmd *cmd;
> +	dma_addr_t dma;
> +};
> +
>  struct d350_desc {
>  	struct virt_dma_desc vd;
> -	u32 command[16];
> +	union {
> +		u32 command[16];
> +		struct d350_slave_cmd slave;
> +	};
> +	size_t ncmds;
>  	size_t bytes;
>  	u8 tsz;
> +	struct d350_hw_cmd cmds[] __counted_by(ncmds);
>  };
>
>  struct d350_chan {
> @@ -200,6 +230,7 @@ struct d350_chan {
>
>  struct d350 {
>  	struct dma_device dma;
> +	struct dma_pool *cmd_pool;
>  	int nchan;
>  	int nreq;
>  	struct d350_chan channels[] __counted_by(nchan);
> @@ -210,14 +241,34 @@ static inline struct d350_chan *to_d350_chan(struct dma_chan *chan)
>  	return container_of(chan, struct d350_chan, vc.chan);
>  }
>
> +static inline struct d350 *d350_chan_to_dmac(struct d350_chan *dch)
> +{
> +	return container_of(dch->vc.chan.device, struct d350, dma);
> +}
> +
>  static inline struct d350_desc *to_d350_desc(struct virt_dma_desc *vd)
>  {
>  	return container_of(vd, struct d350_desc, vd);
>  }
>
> +static void d350_free_cmds(struct d350 *dmac, struct d350_desc *desc)
> +{
> +	size_t i;
> +
> +	for (i = 0; i < desc->ncmds; i++) {
> +		if (desc->cmds[i].cmd)
> +			dma_pool_free(dmac->cmd_pool, desc->cmds[i].cmd,
> +				      desc->cmds[i].dma);

where alloc it?

> +	}
> +}
> +
>  static void d350_desc_free(struct virt_dma_desc *vd)
>  {
> -	kfree(to_d350_desc(vd));
> +	struct d350_desc *desc = to_d350_desc(vd);
> +	struct d350 *dmac = d350_chan_to_dmac(to_d350_chan(vd->tx.chan));
> +
> +	d350_free_cmds(dmac, desc);
> +	kfree(desc);
>  }
>
>  static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
> @@ -611,6 +662,11 @@ static int d350_probe(struct platform_device *pdev)
>  		return -ENOMEM;
>
>  	dmac->nchan = nchan;
> +	dmac->cmd_pool = dmam_pool_create("dma350-cmd", dev,
> +					  sizeof(struct d350_slave_cmd),
> +					  SMP_CACHE_BYTES, 0);
> +	if (!dmac->cmd_pool)
> +		return -ENOMEM;
>
>  	reg = readl_relaxed(base + DMAINFO + DMA_BUILDCFG1);
>  	dmac->nreq = FIELD_GET(DMA_CFG_NUM_TRIGGER_IN, reg);
> @@ -641,7 +697,7 @@ static int d350_probe(struct platform_device *pdev)
>  	writel_relaxed(reg | INTREN_ANYCHINTR_EN,
>  		       base + DMANSECCTRL + NSEC_CTRL);
>
> -	/* Would be nice to have per-channel caps for this... */
> +	/* Advertise memset only if every usable channel supports wrap. */
>  	memset = true;
>  	for (int i = 0; i < nchan; i++) {
>  		struct d350_chan *dch = &dmac->channels[i];
> @@ -676,6 +732,7 @@ static int d350_probe(struct platform_device *pdev)
>  		dch->coherent = coherent;
>  		dch->vc.desc_free = d350_desc_free;
>  		vchan_init(&dch->vc, &dmac->dma);
> +

remove this unnecessary change

Frank

>  	}
>
>  	if (memset) {
> --
> 2.54.0
>
