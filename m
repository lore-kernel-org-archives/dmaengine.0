Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796244046;
	b=MAuLbN+dWvsqBRd7JJnYGv1iNLLbcJVDFYHht8LnIIPEtqx7V5rI3xv8/uiYjgn1XOiO
	 D35vjc3VBGQgQ60dHU8aF5w8Sf/RoMpyWN43KNidHJHKX/BwH8+fPV04p24vrZpkI2Fr2
	 9ATLqng9DWZ4/SmZAL2aBityz4he9Z80P/e8amscnEODYEwTpZQeYGRVfzBfDFaGwyQnt
	 kv7x6cHVVUPwcGUWHlCyUC3gq7y2dNX8j63t0j6bZWR8F/rfV6DXkMFHSohJnGK80dC3W
	 SFTuDPrhOXmYfYMtQGhCT0e+CgDwPN/tQ6OPNQhDBpzS28pFgyJNQJ6HCdjnpD9hUtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244046;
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
	bh=RDnrJoAfyhSnWZV5k9RAr81wBI5rx4F/BNdOnzci8GA=;
	b=j0/7X7C+gCY+tGilFiFiXZAR8udcBKBIJ5N6GwJpCpuN80WHwhD6W1EER83bEeHV0OUB
	 aq5K6MPWqq0Lnupmh1T4hcJlAzrbh3k4f9v6REPNqfj+yiUlG5QqsfcaUQFECUlzuLqNl
	 uQjNGtGIk4Y5CSBPO1zbsWIvFYY0tNbathEz1WEF4+nChurtzP7uls1N8lpQNDdSNrUE3
	 BLvtWrq0L11XwjVBck4z0erfjtFcK//VKS0+eQJUzcyaYLAW9qofCesa0+WkeB8usYCSj
	 SHD6dWf+fTpvfG6T9mv+zqTErZB5dU4r7pMGkeBhL7Z9ESKYZ3YAOWuUtYCYOli0lGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UOD7i9iD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.55
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013055.outbound.protection.outlook.com [52.101.83.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 939F0606A322;
	Wed,  2 Dec 2026 20:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 939F0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UOD7i9iD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qotDE5v/UaL5P6dx+yJRhZgJxQ/y+gKu9SCW/sJ9bVCXqq0pie0Vyz8jjL6AEKqREpgV47SBriNABt/uhdQY2jaH8+FntlcJU6JMDcJpUbz+zHYDiFwHBB1Pjc7h/HPj9jP+jCeavDuqeww2FMl7Vf+X1Q2q/QgPkDZeEUF9XM8dHoA3Z1i4bvOgh+2ZEjyofxc1nUp/PI9SMg+nIfWxwpo3xkEqMmt+EC9pFWhzO8nM9MoQ6ZqCiA7FOLpgBM3UsF/dbzHpYLQZlyTPCyZ0LK/j0sEerQtZ5WjTcjHYxJ/ruOo69VgfLBqB+n6hOClBWbQbPwpFEmKGw8l4RwNgvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RDnrJoAfyhSnWZV5k9RAr81wBI5rx4F/BNdOnzci8GA=;
 b=E6u+al23pCtHiX9GtbUd/qCr5fEXB7RBiRR35xq0uvgE15ebjGsMe++X+qPNCgNgB1ULrGdTII4y38KaGMOaK+w0ZFOt0UHOg0qvK/Jfjfkn08jND4Yfo+B3+Vfh5gmjN1T11jvz1e1dmwBjQw1J9JOzy585afCq8qKH1k8SvYbBpC5Mx3WN0LTxCbnsx9h/Kk4cKKGMnCChsX2M5huzXhhr/Jttv5YCXzcwDfuhASh1IU98iO7VehLW6wmJfO58bbg7u47QZaWjF93HqhSKppV+O446K86EFTZqtjuMrpf10o6EB7UCHY/7Vw1Z+ao0+HdX+dN+m1SVM38XEQCE6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RDnrJoAfyhSnWZV5k9RAr81wBI5rx4F/BNdOnzci8GA=;
 b=UOD7i9iDb3L1OBLKUliMQgPnst6q6YSxzbVD6NneHX0BmgoxEVMJOSKezNkjoj8RIYUJOZaWaiuy7PuDKVqMyqONov037h9n9ju/wRgBAPKb/u35JlppfoFSz76Nlb0+5W6ZcnyJBHuQZaj6HP0tMgypwP/jg4tdrF6KS9Wg6bsu/OMKXNlLG5kSzevG7pQ2hqzVNyI5zB8mO3UE6WaGL8wSxcUkMR9kAsFY3urpu8s3C7PPLDm7k+aPHdELNyU4Jk9iyTXXZSYLK1G+PNkQ2XlWrHTo4uh+YxCHh1Hor7lfU3fbt5R5JWj4T23uKRKzW/e7XwaX591uCb8dzsIiZg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by ZR6PR04MB604709.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 2 Dec
 2026 20:40:41 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:40:41 +0000
Date: Wed, 2 Dec 2026 14:40:28 -0600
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
Subject: Re: [PATCH v4 01/28] dmaengine: bcm2835: Fix coding style issues
Message-ID: <axCCPAF0JiT72j0e@SMW015318>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-2-andrea.porta@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-2-andrea.porta@suse.com>
X-ClientProxiedBy: PH8P223CA0012.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:510:2db::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|ZR6PR04MB604709:EE_
X-MS-PublicTrafficType: Email
client-request-id: 41f5e2ee-6787-4340-93d7-0331603a79d4
request-id: bd31bfc8-68bb-4e0a-d999-08df50b487f9
X-MS-Office365-Filtering-Correlation-Id: bd31bfc8-68bb-4e0a-d999-08df50b487f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|366016|23010399003|1800799024|4143699003|11063799006|261009223027099003|261022075727099003|10067099003|56012099006|261102123227099003|261026140227099003|261021123027099003|261021135927099003|261021121427099003|261028144727099003|261022105027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	rnaWwNDEJAe9ft32goXRedCkDbvMUr5UbutcLCwpslL07dOErNSWzY8EqJ/57gZg0kLIyVyct7/qKQeGfalHoU9lAfHxdBDLCh3vtzr1TGRFYVvhdwmcmTiUYc5e2e6c0PnJRQNx/sB+DZSTsIi5sp0SdNXsf0ojUTpDxsALuRdXxRh6bEo7GHBXhtIqJfjgUaGzjWaiEE0tHojUBOrFV0zumRyVtHz8rr5I0k9DAnl/r6CeGUZXicaMVZQDwZITwyu5EnLCn1FhKrXzM87RuaclilzbJxwtHRapQPN7wXh8bx5siBtHRkhxcc9j3uj9z7J2+XJtgIOYq50bR7yoY+oqPG9oq+oeVSsowNngkH0U06+3IA1LEDxnv/8Eh9SFRDpefjyY1p1Vy2h4M5kQfR4srpwsJntHaAjske6eKj2xCq1Ublv/Sy25XAaZkgb+K6fLyhewBFVPukv7m2DXnv1cykbTJ1+mbvfUzJ6Jk8a75lvsnjJmTPn19NUebac75AraNQSBAGhrAfNmXqm0MbR6RsyVD+ftxHdmPyT+ptaiufKS02R+woNMq0SF0ubaFwnwgRlrcdAue/gOVW347L7tP9Vua89BSHTYc6AGG0iqLpbMk/wV7ixg1KcN6V4tFt3RbyEF4GiTSb/zHglH/u1U5Qs7FhZaqoDLHOhOR0I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(261022075727099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261021123027099003)(261021135927099003)(261021121427099003)(261028144727099003)(261022105027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ctjinmcmTbtT0GrCAgbLnRLpk4aWGsOABxPOEjfJw94T7anejyIZw5N4lJnn?=
 =?us-ascii?Q?jaomvJjXBGdxsY5Z8y0FUXMNSAmauzRDocT56N36SdGuT2ZHVkXGdOPZnKrN?=
 =?us-ascii?Q?sKANy2jaxpG9BX+j85A7aVBCew26aKVRlgaiz+z4L7XwP8YILsTuKlmSfGLm?=
 =?us-ascii?Q?KEMUW5tYBKFKas/Ld0vsBuo8tNbJIVbRndbQgUFTAbeZ6kwUWbW2a3RjQ7lc?=
 =?us-ascii?Q?gWON0ApvMXoRvgUZSMSiwXv05OBDnO8aO/7uc8M2YepBLkqLu6v8q/v2rUuT?=
 =?us-ascii?Q?WUOBf3IWa42h7/IpsxnZZP/LyGPGelEWS4uVEcVkLGx8mYWAqoNXw+yJQCu5?=
 =?us-ascii?Q?u+jdPIJC3tQzgC/zxrVgntUytnRL/UI4ZGomFmqskdiC4QOe9tFRxwnfuvvl?=
 =?us-ascii?Q?8UVGxz3ONlbWHjoMw4btW0ZEbHGOEMBNozslwM3aUHlnbRn79szpIA7XWrSF?=
 =?us-ascii?Q?tyzD7p0fquK96u+vRqPUgqlKy/XjJzjI/nxo2dQap92qtttQr1tGIeRgtPwT?=
 =?us-ascii?Q?KREYw4aJd+dHtxErl4K5G8edemVETKeHkcDVda/dJDEq9DbvLKxAP4vTvu0v?=
 =?us-ascii?Q?9a2PnAowVlnjUYVdF8lC+bqGzpOCOCD3y66KTGiIcrw+eJk7De12cpJa1dfq?=
 =?us-ascii?Q?l44fZFubDay5kDygR0Uh32wpJN01St1gGOWzVahgwQUL8hbZvqSegQRCzcI9?=
 =?us-ascii?Q?kKHcUcFfgwCvG2K6IBI7L9giWi1Hfk0H9jtlyJt88okxX7ic0e7DZDJuP2Xd?=
 =?us-ascii?Q?eJqYaH74SFJBOlZNZ6kjaHKBiapeGEOMk9IKt0BMGYDlP6IdNR0vsCMcAFf1?=
 =?us-ascii?Q?zn4+Puf7IAdiiXlazIO9tgjWqr09vU85QnAee1a7/a86+9HqEruj8cT0bvlI?=
 =?us-ascii?Q?ko4T88hdlUIaBlH6wyRhN9d980TvgIaDZJ4/gAdpBbLqCpBCwFgjby996LOG?=
 =?us-ascii?Q?A3KPTL7XFvwOLRCA17liP6vtc3qbvTcgJtwmtrogxb/IsQ0ZwoCbd6lUca/3?=
 =?us-ascii?Q?qAahff2/fbgtWrr7Mkorweg7pU57mhiFnjdgPpVeSXkFPHFdlZ1GeR/nAi8I?=
 =?us-ascii?Q?WrQODV6Q4YBAoKAecoeVGrN7936tAYsTMsFY9G6fSh/T3QU3KOWCKmzKreGm?=
 =?us-ascii?Q?9IazBlP3tAedDtsQgcEaGRq/gPQFoBwD2rTtqWWspfavc2gpxDnSAwvOT1WD?=
 =?us-ascii?Q?b/mRkK0pm2T2nNoc5JddQ5lMsvCtJ6pVsazZghjSUH+3jT+KXCd+csTSwSOe?=
 =?us-ascii?Q?OV9ylbqFu1S6U5jqBPnNQ5kKqaxr0OrowMTmFGYH9RLPGlHGM49EWVfPPUKx?=
 =?us-ascii?Q?i8bJzxaXVjf7coRICc/9kzG2NYOiwVZEGbj1tHw3BBsoAPpvBFWZuIbZpRZY?=
 =?us-ascii?Q?YFnYJTmtzUlkDPIIMzXno+6Lym8RILWwLJFnsl4gE1aR2tC5GvELa51VlqvX?=
 =?us-ascii?Q?ckgyV/kYuGCt95iBRva5FML6or3oi9fF6Xc0ZazmbGvXXoigsZk4a2AaSKiH?=
 =?us-ascii?Q?RA1xUm7QUBaQnKCqJxF17J3n1uogxlN4VEb9P2zICjy+WiBv/2zHtp5fVkJb?=
 =?us-ascii?Q?tYyarAJC5su/vDDeSDoXyyrZZHGNvhcJCYnGzjb6Y6gF5kRSnk7RtpTRzYgg?=
 =?us-ascii?Q?5CdIodVQFX5+MWiA7LpJFiFvpSENL09jfx4dNHY//NRyft380yq4b7mP3n/u?=
 =?us-ascii?Q?nnPlv6PgetljRTV5p9LCgrR8Se0mXJFbIaVwHkjIqya1L3Sk5WnOrZ2OMduP?=
 =?us-ascii?Q?nxGAJlCXn8+Y41zuf/Rui6nj8zLZZfJi8mFArfpuvjCoBiF+25GR?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bd31bfc8-68bb-4e0a-d999-08df50b487f9
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:40:41.7665
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 06VLX0HSGhecRLEfa9YJkJgi9twMM1Ler43Z2L6j4EGomVH7LKKAFzCZ7SAkab0ueGkVwsXQ9AuxjDrO7ubVzYB8Ihs+SR/dQM6XBtlBS2FeA/8iXgDe7uKjTHmi8jAM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR04MB604709

On Fri, Nov 27, 2026 at 01:21:51PM +0100, Andrea della Porta wrote:
> Fix the coding style issues reported by checkpatch: use u32 instead of
> uint32_t, drop superfluous parentheses and long int, and align the
> function arguments. Drop the local variable of bcm2835_dma_start_desc(),
> which was only used by a chained assignment.
>
> Also convert the register field macros to FIELD_PREP(), which takes care
> of the missing parentheses around their arguments, which could lead to
> operator precedence issues.
>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/bcm2835-dma.c | 85 ++++++++++++++++++++-------------------
>  1 file changed, 44 insertions(+), 41 deletions(-)
>
> diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> index 06d830d36882..036a7a1727a5 100644
> --- a/drivers/dma/bcm2835-dma.c
> +++ b/drivers/dma/bcm2835-dma.c
> @@ -17,6 +17,7 @@
>   *	MARVELL MMP Peripheral DMA Driver
>   *	Copyright 2012 Marvell International Ltd.
>   */
> +#include <linux/bitfield.h>
>  #include <linux/dmaengine.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/dmapool.h>
> @@ -51,13 +52,13 @@ struct bcm2835_dmadev {
>  };
>
>  struct bcm2835_dma_cb {
> -	uint32_t info;
> -	uint32_t src;
> -	uint32_t dst;
> -	uint32_t length;
> -	uint32_t stride;
> -	uint32_t next;
> -	uint32_t pad[2];
> +	u32 info;
> +	u32 src;
> +	u32 dst;
> +	u32 length;
> +	u32 stride;
> +	u32 next;
> +	u32 pad[2];
>  };
>
>  struct bcm2835_cb_entry {
> @@ -116,8 +117,8 @@ struct bcm2835_desc {
>  					       * AXI-write to ack
>  					       */
>  #define BCM2835_DMA_ERR		BIT(8)
> -#define BCM2835_DMA_PRIORITY(x) ((x & 15) << 16) /* AXI priority */
> -#define BCM2835_DMA_PANIC_PRIORITY(x) ((x & 15) << 20) /* panic priority */
> +#define BCM2835_DMA_PRIORITY(x) FIELD_PREP(GENMASK(19, 16), x) /* AXI priority */
> +#define BCM2835_DMA_PANIC_PRIORITY(x) FIELD_PREP(GENMASK(23, 20), x) /* panic priority */
>  /* current value of TI.BCM2835_DMA_WAIT_RESP */
>  #define BCM2835_DMA_WAIT_FOR_WRITES BIT(28)
>  #define BCM2835_DMA_DIS_DEBUG	BIT(29) /* disable debug pause signal */
> @@ -136,9 +137,10 @@ struct bcm2835_desc {
>  #define BCM2835_DMA_S_WIDTH	BIT(9) /* 128bit writes if set */
>  #define BCM2835_DMA_S_DREQ	BIT(10) /* enable SREQ for source */
>  #define BCM2835_DMA_S_IGNORE	BIT(11) /* ignore source reads - read 0 */
> -#define BCM2835_DMA_BURST_LENGTH(x) ((x & 15) << 12)
> -#define BCM2835_DMA_PER_MAP(x)	((x & 31) << 16) /* REQ source */
> -#define BCM2835_DMA_WAIT(x)	((x & 31) << 21) /* add DMA-wait cycles */
> +#define BCM2835_DMA_BURST_LENGTH_MASK GENMASK(15, 12)
> +#define BCM2835_DMA_BURST_LENGTH(x) FIELD_PREP(BCM2835_DMA_BURST_LENGTH_MASK, x)
> +#define BCM2835_DMA_PER_MAP(x)	FIELD_PREP(GENMASK(20, 16), x) /* REQ source */
> +#define BCM2835_DMA_WAIT(x)	FIELD_PREP(GENMASK(25, 21), x) /* add DMA-wait cycles */
>  #define BCM2835_DMA_NO_WIDE_BURSTS BIT(26) /* no 2 beat write bursts */
>
>  /* debug register bits */
> @@ -214,17 +216,15 @@ static void bcm2835_dma_free_cb_chain(struct bcm2835_desc *desc)
>
>  static void bcm2835_dma_desc_free(struct virt_dma_desc *vd)
>  {
> -	bcm2835_dma_free_cb_chain(
> -		container_of(vd, struct bcm2835_desc, vd));
> +	bcm2835_dma_free_cb_chain(container_of(vd, struct bcm2835_desc, vd));
>  }
>
> -static void bcm2835_dma_create_cb_set_length(
> -	struct bcm2835_chan *chan,
> -	struct bcm2835_dma_cb *control_block,
> -	size_t len,
> -	size_t period_len,
> -	size_t *total_len,
> -	u32 finalextrainfo)
> +static void bcm2835_dma_create_cb_set_length(struct bcm2835_chan *chan,
> +					     struct bcm2835_dma_cb *control_block,
> +					     size_t len,
> +					     size_t period_len,
> +					     size_t *total_len,
> +					     u32 finalextrainfo)
>  {
>  	size_t max_len = bcm2835_dma_max_frame_length(chan);
>
> @@ -281,10 +281,13 @@ static void bcm2835_dma_create_cb_set_length(
>   * @gfp:            the GFP flag to use for allocation
>   */
>  static struct bcm2835_desc *bcm2835_dma_create_cb_chain(
> -	struct dma_chan *chan, enum dma_transfer_direction direction,
> -	bool cyclic, u32 info, u32 finalextrainfo, size_t frames,
> -	dma_addr_t src, dma_addr_t dst, size_t buf_len,
> -	size_t period_len, gfp_t gfp)
> +					struct dma_chan *chan,
> +					enum dma_transfer_direction direction,
> +					bool cyclic, u32 info,
> +					u32 finalextrainfo,
> +					size_t frames, dma_addr_t src,
> +					dma_addr_t dst, size_t buf_len,
> +					size_t period_len, gfp_t gfp)
>  {
>  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
>  	size_t len = buf_len, total_len;
> @@ -326,10 +329,10 @@ static struct bcm2835_desc *bcm2835_dma_create_cb_chain(
>  		/* set up length in control_block if requested */
>  		if (buf_len) {
>  			/* calculate length honoring period_length */
> -			bcm2835_dma_create_cb_set_length(
> -				c, control_block,
> -				len, period_len, &total_len,
> -				cyclic ? finalextrainfo : 0);
> +			bcm2835_dma_create_cb_set_length(c, control_block,
> +							 len, period_len,
> +							 &total_len,
> +							 cyclic ? finalextrainfo : 0);
>
>  			/* calculate new remaining length */
>  			len -= control_block->length;
> @@ -353,7 +356,7 @@ static struct bcm2835_desc *bcm2835_dma_create_cb_chain(
>  	d->cb_list[d->frames - 1].cb->info |= finalextrainfo;
>
>  	/* detect a size mismatch */
> -	if (buf_len && (d->size != buf_len))
> +	if (buf_len && d->size != buf_len)
>  		goto error_cb;
>
>  	return d;
> @@ -393,7 +396,7 @@ static void bcm2835_dma_fill_cb_chain_with_sg(
>  static void bcm2835_dma_abort(struct bcm2835_chan *c)
>  {
>  	void __iomem *chan_base = c->chan_base;
> -	long int timeout = 10000;
> +	long timeout = 10000;
>
>  	/*
>  	 * A zero control block address means the channel is idle.
> @@ -421,7 +424,6 @@ static void bcm2835_dma_abort(struct bcm2835_chan *c)
>  static void bcm2835_dma_start_desc(struct bcm2835_chan *c)
>  {
>  	struct virt_dma_desc *vd = vchan_next_desc(&c->vc);
> -	struct bcm2835_desc *d;
>
>  	if (!vd) {
>  		c->desc = NULL;
> @@ -430,9 +432,9 @@ static void bcm2835_dma_start_desc(struct bcm2835_chan *c)
>
>  	list_del(&vd->node);
>
> -	c->desc = d = to_bcm2835_dma_desc(&vd->tx);
> +	c->desc = to_bcm2835_dma_desc(&vd->tx);
>
> -	writel(d->cb_list[0].paddr, c->chan_base + BCM2835_DMA_ADDR);
> +	writel(c->desc->cb_list[0].paddr, c->chan_base + BCM2835_DMA_ADDR);
>  	writel(BCM2835_DMA_ACTIVE, c->chan_base + BCM2835_DMA_CS);
>  }
>
> @@ -543,7 +545,8 @@ static size_t bcm2835_dma_desc_size_pos(struct bcm2835_desc *d, dma_addr_t addr)
>  }
>
>  static enum dma_status bcm2835_dma_tx_status(struct dma_chan *chan,
> -	dma_cookie_t cookie, struct dma_tx_state *txstate)
> +					     dma_cookie_t cookie,
> +					     struct dma_tx_state *txstate)
>  {
>  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
>  	struct virt_dma_desc *vd;
> @@ -843,7 +846,7 @@ static const struct of_device_id bcm2835_dma_of_match[] = {
>  MODULE_DEVICE_TABLE(of, bcm2835_dma_of_match);
>
>  static struct dma_chan *bcm2835_dma_xlate(struct of_phandle_args *spec,
> -					   struct of_dma *ofdma)
> +					  struct of_dma *ofdma)
>  {
>  	struct bcm2835_dmadev *d = ofdma->of_dma_data;
>  	struct dma_chan *chan;
> @@ -887,7 +890,7 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
>  	int i, j;
>  	int irq[BCM2835_DMA_MAX_DMA_CHAN_SUPPORTED + 1];
>  	int irq_flags;
> -	uint32_t chans_available;
> +	u32 chans_available;
>  	char chan_name[BCM2835_DMA_CHAN_NAME_SIZE];
>
>  	if (!pdev->dev.dma_mask)
> @@ -946,8 +949,8 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
>
>  	/* Request DMA channel mask from device tree */
>  	if (of_property_read_u32(pdev->dev.of_node,
> -			"brcm,dma-channel-mask",
> -			&chans_available)) {
> +				 "brcm,dma-channel-mask",
> +				 &chans_available)) {
>  		dev_err(&pdev->dev, "Failed to get channel mask\n");
>  		rc = -EINVAL;
>  		goto err_no_dma;
> @@ -986,7 +989,7 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
>  		/* check if there are other channels that also use this irq */
>  		irq_flags = 0;
>  		for (j = 0; j <= BCM2835_DMA_MAX_DMA_CHAN_SUPPORTED; j++)
> -			if ((i != j) && (irq[j] == irq[i])) {
> +			if (i != j && irq[j] == irq[i]) {
>  				irq_flags = IRQF_SHARED;
>  				break;
>  			}
> @@ -1001,7 +1004,7 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
>
>  	/* Device-tree DMA controller registration */
>  	rc = of_dma_controller_register(pdev->dev.of_node,
> -			bcm2835_dma_xlate, od);
> +					bcm2835_dma_xlate, od);
>  	if (rc) {
>  		dev_err(&pdev->dev, "Failed to register DMA controller\n");
>  		goto err_no_dma;
> --
> 2.51.0
>
