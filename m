Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796267805;
	b=Ij4N0BQImuY52zz+qYXDQVAKt5q175jGOsvmyLSrkjY2bKp2dZIkaELZvIhc1iSJ9Urr
	 nHTGzNlmIQ3zlXudFwEspgFL9X0D9uK7fCBaPIP/xPdst+xJ9nijfEYHJajnmTl4ugmp0
	 MAaqH1hsI/0TUnosFfqB8mQyohB5uJvA47GBrnYl5LVX4Cl+67gc1rJ57WKLYp4r/co6q
	 x9IO1W+H+7vziU8FKEeBLCmV0JwDAbQ4vQ617Kw6LeX79Jx8JqD+jdC/WxE5z4NAYLH+8
	 3LHx/imLef1GJGfve4x/MmPLzU9TY6O9+JEWPSmK50y21jik4f2uuCncR4acL16brbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267805;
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
	bh=hvs2EcTVWZaOrIdmtSS5zEH66Fpz50r2RLDGdWeVoOo=;
	b=oJwz52TwcWeanXidcDS39a8lfs1RV7oD84MQuKeH9Jpq8agRqlmbPGd22JpUhBqVCpnl
	 xAS0fglEFTJRunFYZoYmKwiqWo7+jRjw+z3lyj+nDR1/VrQtl4q4brCDPljn5EP+rutmB
	 vMb9PsxT8/VMmddPM1bxKts5yNAXJzpeO7mmoJsrAKYOH0CiQsoE2ag6swmavufCSQGm1
	 MI3j4jQAlekFP3K5oN1m3Qqmml8tZCN8VDizPpxfV0DqpVrzEwA47GCLqvwshi5sNlIB1
	 lSgnrQsJXmT61HCsy+JqkHpc0mylpMWbyrRaw1N5RThNO1qjN5JS/RexFeRnE6U0Gng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="c/cOvKBL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.31
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013031.outbound.protection.outlook.com [52.101.83.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CDA2606A322;
	Thu,  3 Dec 2026 03:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CDA2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=c/cOvKBL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sKHYaaR6Vcf0diR+O8GbAIsby/4qjCnJ3a1AsNs/AzueVRXFlsYkjmidyn7wpDqhV0EJmdWElNCwyDE1tfHCpunpIb38tSVJvXVvJ7I9RU8Yo1IUlUi7A/NaqCAq70Bbk+yZyKCXnjKoXOWytUwwjMA5FFmktQgtyWAfllVj/WYUcwlJkn3UJ9qep4M9dAOrtPeGgZ6y2Aqiq9Pl8J9va0v3u8kToMPLzbA4ZCVMvwO6/hjZb+Yd72tV+aEC4J2O+q864vCC3CHsg6ElfAI4d0d52MyH75nz9M8/Al+xeA4QeRiYlrLOhPPq0F6/UCVgVtpEG1iI5Opkqnzj1W723A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hvs2EcTVWZaOrIdmtSS5zEH66Fpz50r2RLDGdWeVoOo=;
 b=TQSDPneXoh4rT2saXJJR5W2eRy3j96068Ktb4fsGA/yJ2JOynEYkHUmpJQPrf/A8KaCmyJykUYjJ5RQo1AuifAeMBL6kLXMzL5oIKYr4tq3DtfmidigMXllNaeso8FtZjKlARNvZN8T+fgdrWMGNjd9VD6j33yyig4j/CKgUJ+chMzTmzv4m4ojqa1G9ftuag4JcoFOg3iHR1/tYnVAZCIO8m1yZUWbw/vr/YdKVte5BS/DvNwTBQDM5F2bsxK78uD3yLy3Roara/tIBumy+B0H3fLbaP8pT+K+QRjJl4qMjIYa0CCJ5xB1IeHBF7UoCNvxpKnfYOdGVt4kZCmzabg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hvs2EcTVWZaOrIdmtSS5zEH66Fpz50r2RLDGdWeVoOo=;
 b=c/cOvKBLZQNPGxb+jaSyK5wpbtuKHB9q0vCa4jQ3bkzjB0j7ve6X1kZ5WVN++9e611N8IKHfqhnS0BIgody6q8v+ioLGLM/nwEsrWYyLRuN8ryP0UEK8RL138a7p338vponqMcRvzKWjwFy6PxA9dytXbV77bCkTpRHhLuBsW97q2qiJ3IEyw7l7TyAkOLe0CYn/Uv9+T1cl12Ui83eDHeyZmSB3I4htCxN/vHd1wh+yyLbRvX9UMqS9EpDIs7pdGHd++cQhV0NBL8QFVBKx5aU8NDqvi/B4av5VG7JtlTTIYgYolTzPnhKJSrZY37oWcPQRJXR5X/PS2xtsdDWozQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DBAPR04MB7253.eurprd04.prod.outlook.com (2603:10a6:10:1a2::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 03:16:41 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:16:41 +0000
Date: Wed, 2 Dec 2026 21:16:27 -0600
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
Subject: Re: [PATCH v4 12/28] dmaengine: bcm2835: pass dma_chan to generic
 functions
Message-ID: <axDfCxbRwZRHB3OJ@SMW015318>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-13-andrea.porta@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-13-andrea.porta@suse.com>
X-ClientProxiedBy: PH8P222CA0029.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:2d7::7) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DBAPR04MB7253:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a3cc4d1-907d-4c95-ff68-08df50ebd9f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|7416014|376014|10067099003|56012099006|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	k6a9zHdm+A3miI0IpsvV4OsCXIs2nsryKeHywata+zpNW4DGmaRG1N6Q4HwW06trjxXAW9Pj0xcL9mnX3e2IQFyMCh0eMQTVQ07KgdpZ6gnhwdhZFdA0AaG+JgTe4BDoP3CZqgnfRkvpOWfrhv4mQk4aeldpuG2IK977NjUQkQDuuY66xClDKYVZp5U9w9pmqcGbj6+P5tQDbjO+GoyEvy5jp897T5pY7x5k+WFVH9PJ6oOiRnv7BWfFJVVP2pQRBgY6+kTeEhkkfYEmmPyos9++kBgVe3f65vkE4Zpvx6/47c4q6cuTOdXMY72E0AVfD/JuCSAl0FW+rADxrJpmUF4oTkuHC0ZcRfR4tKTunPCxgdCZnB848OIOk0KGbJaw4cum8Z50SiSw3bBEhzddocUPFAs1ETN0cFp6HJ74WoKpsnYGzAvOoc07QeT98A6+eKerZpb7SNC71iIog74/Gc8iV99OBMtnSEfcJk7hXpPeGwWNY3HSdShJJIOoY6QWbX0DtVC8hjYIvxENol1bju/pJ5XZpW8/SXo/Q0jFs61Oxj7lpGVeYE+UJ1pqtMJ9kmGEzIESr/oZl6Beug6FMSP09vdXORpa/6WiH18Y7OS4DSlKBOhJBqUWAX5ZFxEnIjvDslf3TDMC+gCGFJnkIKMx3BsDD3xkvzp/lV96bZM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wxoqPZtAFF9DgVxS2OC+QkPY+rY1hdzYmGZGoGDxAZPvfnpkPBIZ/7SfG24y?=
 =?us-ascii?Q?tHBN2rhcgw2xz6TYCcWLQbkgFD3Jk18YTpLhR5UJ557VKuOSEPHTocjO4VJV?=
 =?us-ascii?Q?W1JDO3DOEfnuoZjaqGBXH+VUFee5wdNqaxZ125pTePmXq/9DotFANaYnUJWS?=
 =?us-ascii?Q?goM/AIkD4L1w+uWewETLd2LSpbjfU0OV7Sj0Ffu2Dt3h0TShU5sytcFzGn/b?=
 =?us-ascii?Q?/PaLIzzEvT90Ycoh5EQZpAfhNQkvMulJOSkynxBSuLbdOvbQeTYHKcqGvA6k?=
 =?us-ascii?Q?h0H7dmuVmh6Ox0YboFpRaHIOMv8SX83ZZuRUOeK2flJh05mVolwC/LrrfBxx?=
 =?us-ascii?Q?pzW5PBIN72j1OLMibmcugaXUoE1m2Cb/v2Q3+soC0p3og7j83//FzKQm+o1t?=
 =?us-ascii?Q?zGgTQYRGQX5Z6R2bUXaZ01uFyov/MvCixjobMfDNuQtrW58h6Zfq1z9qzliG?=
 =?us-ascii?Q?oARdDz/4z6zwRBp1YxumLc3h40Yv2++dKIF/kBnCNVHmUfpNI24jlpguSFv4?=
 =?us-ascii?Q?aJsO9oOJ8djntNye8aD0KLUsW+046jZ+QUlzQMe6FnIZ0hxhlIasq0qy7ZzA?=
 =?us-ascii?Q?PYz7QpX+FTqsvmlMic4fgqe/m/uPt3geTXoxE8g12I6d01pOfLBzsRMaHIjd?=
 =?us-ascii?Q?bh7CrzZF6t2/i1KJvOck4Sh/UPJN/ct+Pk+09pIeretG0o6gas8PO53d5FLq?=
 =?us-ascii?Q?EAJwWninQ5OBHLeHuwM38JPQaR29n8aUMDhXvF47JjAFfcOg2O3aiOGf5EFe?=
 =?us-ascii?Q?0swFd8zO0+yggHNGg/GRRgM5GtOcaCwou7qu39xon7/gcGhEA9TdTxbEtm2b?=
 =?us-ascii?Q?9yQAFEzKBZcSTRdQl7vHulVqdDkxQdBdmwTdj/3QWDxM1k/eI5QKQL0q7ysR?=
 =?us-ascii?Q?DCqssCFGadp+DMvh1yBnUaTSmhNEZtx+4zpOcu/+Lbgdv4e3YeTX2TW1+Plk?=
 =?us-ascii?Q?PAEv/F4qbtC/yieyqgvfftKuAl/KzPZ+jmbp8toiiBUqqTovULpxVjSd8puK?=
 =?us-ascii?Q?cf8sSpIyjTzwq5TdWVJcl3TIGye0YLOTiojamdjOeoyIQfTNJG35LtOOcd2g?=
 =?us-ascii?Q?4xcKVHCSLgogDqNSXOKtR7R+k8taiBrw7F38y8KXpfBhgrYWtqgk6eLntyTG?=
 =?us-ascii?Q?XtfOcDRXgz3EYqbQ6abHcwnLREc0O0M6kzLRDORkdrMs4KrZHDfxy2BF5KKg?=
 =?us-ascii?Q?D3EdPPWy5nNHki0Sy3gQL7oQKDp0LdrEf2VJAvm91PTxPyKXSHZeUG7ctf/h?=
 =?us-ascii?Q?0Wj4PreNVNxQE8h1vTH5fQk0OX/ry2jzzrPSbKnde989Gr/7j9LDHHMAjJP4?=
 =?us-ascii?Q?EWGF9qAagzTmBz4rXZVRFbf36mliJoXJElhjA1MaqTz9NY50hyK2JqRki8er?=
 =?us-ascii?Q?QVwgdjyF65v+61UF5kA3d5PnA1OQ/E3J+KKIlUNkRQzaY2Q/JEDzIbdgptY5?=
 =?us-ascii?Q?yNRWkIb/kXOfBViOdWUmvkOpUtUQhd+ovVVWrXR26+7h2F0xrBkd8H2LPN/0?=
 =?us-ascii?Q?zeeipw+imsQsSQbxdCYvA9HBT9iLJ/az3y2EEKB2NuxlX4x+/Rnw0UJOu0nc?=
 =?us-ascii?Q?jwUVHkY9G0DJ7l7pY3aMUkegDINGFjqA1CfPuNoL+4t+bAql4AKpl5wE9OIG?=
 =?us-ascii?Q?Fu1LaJ+RZ2ZPlO9STKWt0S7GSxIi1PCslMofZNHgwLmwyXBeQxx7GypUV6Zn?=
 =?us-ascii?Q?vQrW2DQouk8cjNvxLke2jByBZp8AzZEjcsgHBcy+17B3XRzUvZZFqXrvs8P+?=
 =?us-ascii?Q?FRBeIqTLuLMOI6vdTizeBnFoyY8C+859BxQ9My5hgrQDQGbzRIYe?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a3cc4d1-907d-4c95-ff68-08df50ebd9f9
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:16:41.6888
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BV0DzrPOpU0d4hLsidr5kkLZnGgP3uwKHh20exB4r+z7XZ+uhFL30iZuUJJqTHTLs5cAiUOX79cZzkMR+AMDfKfUHa6lRbsTStXtYHt7o9czJ6JDrTWZgLFBcJZkuEFF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR04MB7253

On Fri, Nov 27, 2026 at 01:22:02PM +0100, Andrea della Porta wrote:
> In preparation to support more platforms pass the dma_chan to the
> generic functions. This provides access to the DMA device and possible
> platform specific data.
>
> Signed-off-by: Stefan Wahren <stefan.wahren@i2se.com>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  drivers/dma/bcm2835-dma.c | 26 +++++++++++++++-----------
>  1 file changed, 15 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> index 416d9882aeb2..42a7e6eaff9f 100644
> --- a/drivers/dma/bcm2835-dma.c
> +++ b/drivers/dma/bcm2835-dma.c
> @@ -305,13 +305,14 @@ static void bcm2835_dma_desc_free(struct virt_dma_desc *vd)
>  	bcm2835_dma_free_cb_chain(container_of(vd, struct bcm2835_desc, vd));
>  }
>
> -static bool bcm2835_dma_create_cb_set_length(struct bcm2835_chan *chan,
> +static bool bcm2835_dma_create_cb_set_length(struct dma_chan *chan,

No sure why need this change, dma_chan is embeded field in bcm2835_chan.

Frank
