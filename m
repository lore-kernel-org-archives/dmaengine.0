Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796334847;
	b=A2LU0+uei9Yw2Pz+ml8kOkuf9xT0WzNEuWWKJvGd9FSELA6j+6yZppxMLhicd/b8JrQa
	 iEpldwMLpfa1yK9/7hB0N9gCNsVytW8mOd0+cXQ8REy43XXIpn4d5D2Nios0zBC0q2aEh
	 UG6seX1vbny1kOQMVYR8LhW0K3Sa8rR/KGdAyI/oAEabLR+JuMEaPM73ffgV7CNsKyalH
	 EVVAVIkOz0LLl7BLwVlvX+gY9Pt6t5PDlFAUY+SZkCaQvn9OaZ9Ll+Iqy5uyUXejVoIBr
	 x4mY6YXV5sjYWMEMzWdqPGu7sfkGS4tYUDq7MYpfM+1qf72n5vszo1XrI9d1y7UWrwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334847;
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
	bh=HBpLM4PaopvP6TBZrf+fr7LRuhDosa7fhI29C02izO4=;
	b=XKV+uVQjDsjkhMRLZaEU7MxoEJI4FwFVtFXfN7ZE9A+FPhWjt32qR6P/daSL0XDtSscv
	 r3j7pA+PULs6GC+hbw8AgTMRBM6NmNSP65P+2ZtfrJdeRHYuR76MceZlnsBX5IKLRW+DS
	 eTDA70LvhLf1GQmk7TDLSL+Poj59w+dZ3ZmLceZ3wZVU+xDa1XzDqva3qoI0Aj6TmTfQk
	 VaprIEdgqN8t5YtLo3VZeRqE0S4hk7Ybzw6f83mK0ojQHZr26t5eG6bWCZQ/JXIlUaQCo
	 6awE+H3QgbpUdivdUdv+QlwT5ssoTwPtkMZeA53hTOPp3fl7CDndwMCdeIaCq8ugubw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=iZvJxHEF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.55
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011055.outbound.protection.outlook.com [52.101.65.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61174606A33A;
	Thu,  3 Dec 2026 21:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61174606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=iZvJxHEF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tiR3MuFkSSI8OY9XM08OEK75bYUkxNx7ayAsk9zi6c2EnSD735t/E+roUpStJPMzrWtPVj/jMjkxH4ar/bU28edNCT9aecvzUE4SzojzBQ/5gZGg7Q8CxouAOy1L95vynKwr7Uq+AyptOGEjph1DLDKIH4E9cQBJeHBYfxZ+MizQzjFL85Grn4XRWi+XDCEB6+ldmGMyiPiOobZ6KuwsmTahjffQFJ1MxE/mogm63BgKZPjspxknmVIqLvXCaQ1LUJYUWzdSmTVPpOyj0pRCvVInl6E+YGPVTs5OP1v6Lgzyu4IGgHCtyhQufMXrXzwqA9JB2IFjWCgktDqSRX2mfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HBpLM4PaopvP6TBZrf+fr7LRuhDosa7fhI29C02izO4=;
 b=Rakut0Uly2/y5tVSaRuV1VsMofhMdrOf8mB/yTdI0agyrSWXMQbgNXyRwkceozi1XHFfj2bSh8OPO1W4JZg/sWbxO7UK3zPCXquDcZk92v62jlpmPRnSL6u7lV1R5FMCjHO8xxiqSNfhUJ/HDCFe1iDQhlaDuUvKLtHomfZms0ltNXsv1c+TslhnL6BVYFrLRBBSof1zLPgq5SRAlamty/uMKlG60BWAPvYl+ZxTm15z/VKrnG7eIuS7i5F+Z+chR4WhZdU6OiMIqrxlGRl6ul//ffTkXA6HIYiK2kxKp5k2XFjIdwEGce1rnxw3GR25CeI7u1lxMXm73mMnyN0bRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HBpLM4PaopvP6TBZrf+fr7LRuhDosa7fhI29C02izO4=;
 b=iZvJxHEFTexZYP8vCUtOFihqoWUZmHpnwapcdZzejNFTqUtbaJluorjMHSEEsISfOK7ZZ8ixe7jZIkI4nTPiAP6rZ+GwY0VctipZdme/yyw/WQsex/5gJjjGLhq9lqj6kmGwPrdPTVB/j8hlFt6SkZRoN3c3/y1M5sgzyQm04QOnni6JTQrJD/Kfk/UGYeIaTwt8d0K+9O0o0u1UomiXx91dLIM48AzbEMHLevizkEXHas/slOAPZ+bS5iPIHsJJQdNIR3kjjQVZWs8W4j1InsC9tDerjkBy4Jqpf1le1rR9m30yztkOGgpX1hQnzijVMXw/7QvyCnO7DNtSS9Lw7g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB11482.eurprd04.prod.outlook.com (2603:10a6:800:2c9::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 3 Dec
 2026 21:54:00 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 21:54:00 +0000
Date: Thu, 3 Dec 2026 15:53:49 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: s-adivi@ti.com
Cc: Vignesh Raghavendra <vigneshr@ti.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Peter Ujfalusi <peter.ujfalusi@ti.com>, Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org, sebin.francis@ti.com
Subject: Re: [PATCH v13 08/20] dmaengine: ti: k3-udma: move udma utility
 functions to k3-udma-common.c
Message-ID: <axHk7c2-fwBjgNZa@SMW015318>
References: <20261124-dma-upstream-v13-v13-0-bd4251fdc6d4@ti.com>
 <20261124-dma-upstream-v13-v13-8-bd4251fdc6d4@ti.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-dma-upstream-v13-v13-8-bd4251fdc6d4@ti.com>
X-ClientProxiedBy: PH5P222CA0003.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:34b::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB11482:EE_
X-MS-Office365-Filtering-Correlation-Id: 22daf38c-8372-444c-a66e-08df5187f040
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|7416014|376014|23010399003|366016|4143699003|6133799003|5023799004|11063799006|22082099003|18002099003|3023799007|261026130827099003|10067099003|261026135527099003|261022113327099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261009223327099003|261021121427099003|261021135927099003|261009223027099003|261009220027099003|261009221227099003|261022115727099003|261022105027099003|261022075727099003|261102130727099003|261021123027099003|261102123227099003|261021130227099003|261009221727099003|261021133027099003;
X-Microsoft-Antispam-Message-Info:
	aumhSbZu7XvZk7yMLeLlbeSRxqgZDUv5CTcehO7iFKUSIPnyTNNZe/9q3OLGE4bR77VFLPLHCqFxQ89Emcrstbnbmty7JTY466qIO+jTJ3StUrM3JVKxpT0tKGQiH1UCSYF6ULFcG89BjSGbuAbA7OW0fda5yG85wuSqlPvHT8Dgm5lJJyoAgRMXyk0zT22HX73ocKgQ08Dji4gS7KFxAOVOrNOOearcvrGxpLyqhQd/vJA9/yV/DKIqQL1EtwJVe1eY3vTrnozsgcTXE3xrvayqMpTGyWu9ia5FPnQfSQYd7HeTwPlquPUIMjX33lWBd4Nk6bd/m1NtfiFFByxnVlnqROtX7R5Jre8CgswnJYwElxy1NRdDM8CsFDehFXZTPL0EJX2sWoVir9QeemKYLoz4vAcuGtZyhAarKOhjHhkCdAjiAZzdDlf62QLGUTBtEtoblQXprcj1tkayOzRa0BuqaewYqdrOpyBcvjwQPZoq+adX2XA0JnuTIisjUv6b29Fcn4X1fE7nL4wPgyOdySvpfNzOnrfhu3fzup1zgqb5DCxHVdSgdocTwwaKFzoQChE89I6Nkr25Z6APClH9ZZGpMQSH5gyv0D/PuEp9HQGXxBVV5cSNHqP/urf+iQ1Reblq1bFGxyg+OxkQnP50pDAPdSZK16gYzrqpbQ2o2LU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(7416014)(376014)(23010399003)(366016)(4143699003)(6133799003)(5023799004)(11063799006)(22082099003)(18002099003)(3023799007)(261026130827099003)(10067099003)(261026135527099003)(261022113327099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261009223327099003)(261021121427099003)(261021135927099003)(261009223027099003)(261009220027099003)(261009221227099003)(261022115727099003)(261022105027099003)(261022075727099003)(261102130727099003)(261021123027099003)(261102123227099003)(261021130227099003)(261009221727099003)(261021133027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SeY8E6f1pDmQXvIqaT1G+8O9Bl7WMppJ5wcNpOoguFmr05ZncyrlBAmsBPvX?=
 =?us-ascii?Q?LzzuGtjahOOlOq7/t+YzsmP2V1DTpYR2xmeX/TISDl8J71kh/EGqNv3RhTt3?=
 =?us-ascii?Q?XN+Vu9AoPZ0mLIZDDzbDpgPMP7m+BpBX9Ae7vK7k0q+W8YMqucEm/60mT3oN?=
 =?us-ascii?Q?n5RcvwqdWRsjoduTEAiQNlcZeN6AQ+Kq3g2NSiaudhfYKJRH3PgGgVMaYxBq?=
 =?us-ascii?Q?HkwK7P7ipuYCURHGphDpPiEhhGpa/uGCBbb/DCC6TVEAn1hAY4AnUuqWDF5h?=
 =?us-ascii?Q?j60gW1mU0+JZDJcR1PhIjXdmWo3/FKxsChbGWJgeyalyCNkrsTosXltDV0C6?=
 =?us-ascii?Q?mm8pfPukwviqcwFLTu+/ucrC9MLuQimX/NyHFqPicPiBlMHBNbqoC88OLnRL?=
 =?us-ascii?Q?JdZNGGEa5L4pP2VyK+awZjze+gzv55W/LleAH6e6qj39oGB8y+aXKemyOrSM?=
 =?us-ascii?Q?Ie60aeqOffkQXPH3mZSC4I7Z2Gm7KefDMBB0PPzftDcRdBnSvyDaUEnCzkRl?=
 =?us-ascii?Q?BgXDtWf10uoHDvSDuc+LmwZ2nOsnFQWqb5TnghSDuxDQxpcfoizck6Sp6FZO?=
 =?us-ascii?Q?O+lJbHUBrgYUu8JRQHcp9nVek7ZhVuQ37G+YzmeKhfsZORJ82Qf3jFv4saok?=
 =?us-ascii?Q?7o0bNN9gsU2ulxKZ/AhA3qrLWHPjgZ0mW1OTpupAeE4ZqmPlmHQnHW+UNqJE?=
 =?us-ascii?Q?pLRpmGYmv0M1nIy4P6LCc4npEr/3HjAzrDisWpzEM304XlTK7ydCSleZbddn?=
 =?us-ascii?Q?ZiEkJUyhEUnmqm0rMZr3nJbHd/V4XXVxDXtHb/3Ep6As0sUF3cUtAjuHLnid?=
 =?us-ascii?Q?6ycgxHdL+YI92Gx+BTOIUvlQGmyllyhf22azqK8YaKxkonjowLGSP7wTBU10?=
 =?us-ascii?Q?Xo3PuGPuQuwmF88NVwdGu4wkJSHDpaH4xbZxuvwqtgmH+EPAjZNxm+A1D0Uq?=
 =?us-ascii?Q?jfK++VUiYXdB3hfqygGf5TOvq8o6ogGVBuvJvGT+MFEkxG2rehGuHyUdbUZ8?=
 =?us-ascii?Q?cALWhSaP496SNlLBTvdYcTTKQY6Tuoe3Ig5sDfZsL7O+fEim++AX7Th/Th7s?=
 =?us-ascii?Q?iw+R0i77BQQ+oKQQKKSXs30Iiz4gCXS1+zge7GuiTcxkYV2GQ8CLJUSrSHOk?=
 =?us-ascii?Q?FsmnqZcmobPv9YL3y6cWxadciV7XhHICmu6KVeteS1f5q8vrnnWV0HL/tpYa?=
 =?us-ascii?Q?VTbhExdky2k9z+2Xfy6D7pAdXXWgPO2wJ96cRx53m2fFhSVdsGz4Q+ZmTlmN?=
 =?us-ascii?Q?TiVLjBGtOzg1E8fV2+byuhBlAubtkFny7rUMTjS9nVo51fzdoQ/hpMmerxvZ?=
 =?us-ascii?Q?8haMOPSuZOnxSJ07cu8azpXcJ7i7+pVAl3/UAfSBEUU8HRwRzEJu5q9LWJ7E?=
 =?us-ascii?Q?gVB5DoSEBRpuy08KfPN8HrQlr2GZygy4U36CIbn4YM5VrJtDoPU3Q5yhJvS9?=
 =?us-ascii?Q?WjhzqfybD6DC8p6jTnSSsLU4WDSNi/vKaBm5A1bHsNl9ya9XL3f/NYsEVZNZ?=
 =?us-ascii?Q?n0f6lCMiqMp3EmaNPBcREdUlL/WNn1hOe4EMFq0fwuf9ey0oqGFXFzjRlyNU?=
 =?us-ascii?Q?kAfBlMwJtWwJYov0IvM/RpUHxlHOhx/p9jk/3Hb/XCim1yrXBjyb5iOorcRv?=
 =?us-ascii?Q?BcSx/7q/3VyPJ3kQe/4OvNDayO+w1ixjpIJE+jrBNQRmA1xTj1SUfx6W3Clm?=
 =?us-ascii?Q?pf5/zrfZPyIpBmLaHwC6hNc996p+XoRH1m4YokBDfETFy+j3fgv0R7Snb35j?=
 =?us-ascii?Q?srg7QM4IV9ymH9BYG2Aayzr3A84rp+k7flPjRenx4g4/+fTrKPzJ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 22daf38c-8372-444c-a66e-08df5187f040
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:54:00.6165
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5yLucO+lwFkDWWFLJa0bvZyhZdABGQVfhoK9s8WU4/PoF8+JRy63TfFcQp8WNW3j6vWBSj+iBCMUJtFkrihz17bSdO2kmrDE+GO43gUC9Bo1vOr6+PZETqt0o9T26s1O
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11482

On Tue, Nov 24, 2026 at 05:15:10PM +0530, Sai Sree Kartheek Adivi via B4 Relay wrote:
> [You don't often get email from devnull+s-adivi.ti.com@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> From: Sai Sree Kartheek Adivi <s-adivi@ti.com>
>
> Relocate udma utility functions from k3-udma.c to k3-udma-common.c file.
>
> The implementation of these functions is largely shared between K3 UDMA
> and K3 UDMA v2. This refactor improves code reuse and maintainability
> across multiple variants.
>
> No functional changes intended.
>
> Signed-off-by: Sai Sree Kartheek Adivi <s-adivi@ti.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/ti/k3-udma-common.c | 556 +++++++++++++++++++++++++++++++++++++++-
>  drivers/dma/ti/k3-udma.c        | 531 --------------------------------------
>  drivers/dma/ti/k3-udma.h        |  31 ++-
>  3 files changed, 580 insertions(+), 538 deletions(-)
>
> diff --git a/drivers/dma/ti/k3-udma-common.c b/drivers/dma/ti/k3-udma-common.c
> index c9cbe93f2391d..54b95490a56a7 100644
> --- a/drivers/dma/ti/k3-udma-common.c
> +++ b/drivers/dma/ti/k3-udma-common.c
> @@ -4,6 +4,7 @@
>   *  Author: Peter Ujfalusi <peter.ujfalusi@ti.com>
>   */
>
> +#include <linux/delay.h>
>  #include <linux/dmaengine.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/dmapool.h>
> @@ -54,6 +55,28 @@ struct udma_desc *udma_udma_desc_from_paddr(struct udma_chan *uc,
>  }
>  EXPORT_SYMBOL_GPL(udma_udma_desc_from_paddr);
>
> +void udma_start_desc(struct udma_chan *uc)
> +{
> +       struct udma_chan_config *ucc = &uc->config;
> +
> +       if (uc->ud->match_data->type == DMA_TYPE_UDMA && ucc->pkt_mode &&
> +           (uc->cyclic || ucc->dir == DMA_DEV_TO_MEM)) {
> +               int i;
> +
> +               /*
> +                * UDMA only: Push all descriptors to ring for packet mode
> +                * cyclic or RX
> +                * PKTDMA supports pre-linked descriptor and cyclic is not
> +                * supported
> +                */
> +               for (i = 0; i < uc->desc->sglen; i++)
> +                       udma_push_to_ring(uc, i);
> +       } else {
> +               udma_push_to_ring(uc, 0);
> +       }
> +}
> +EXPORT_SYMBOL_GPL(udma_start_desc);
> +
>  static void udma_free_hwdesc(struct udma_chan *uc, struct udma_desc *d)
>  {
>         if (uc->use_dma_pool) {
> @@ -1205,9 +1228,9 @@ udma_prep_dma_memcpy(struct dma_chan *chan, dma_addr_t dest, dma_addr_t src,
>  }
>  EXPORT_SYMBOL_GPL(udma_prep_dma_memcpy);
>
> -void udma_desc_pre_callback(struct virt_dma_chan *vc,
> -                           struct virt_dma_desc *vd,
> -                           struct dmaengine_result *result)
> +static void udma_desc_pre_callback(struct virt_dma_chan *vc,
> +                                  struct virt_dma_desc *vd,
> +                                  struct dmaengine_result *result)
>  {
>         struct udma_chan *uc = to_udma_chan(&vc->chan);
>         struct udma_desc *d;
> @@ -1244,7 +1267,6 @@ void udma_desc_pre_callback(struct virt_dma_chan *vc,
>                 }
>         }
>  }
> -EXPORT_SYMBOL_GPL(udma_desc_pre_callback);
>
>  int udma_push_to_ring(struct udma_chan *uc, int idx)
>  {
> @@ -1349,5 +1371,531 @@ void udma_reset_rings(struct udma_chan *uc)
>  }
>  EXPORT_SYMBOL_GPL(udma_reset_rings);
>
> +u8 udma_get_chan_tpl_index(struct udma_tpl *tpl_map, int chan_id)
> +{
> +       int i;
> +
> +       for (i = 0; i < tpl_map->levels; i++) {
> +               if (chan_id >= tpl_map->start_idx[i])
> +                       return i;
> +       }
> +
> +       return 0;
> +}
> +EXPORT_SYMBOL_GPL(udma_get_chan_tpl_index);
> +
> +void k3_configure_chan_coherency(struct dma_chan *chan, u32 asel)
> +{
> +       struct device *chan_dev = dmaengine_chan_dev(chan);
> +
> +       if (asel == 0) {
> +               /* No special handling for the channel */
> +               chan->chan_dev->chan_dma_dev = false;
> +
> +               dev_clear_dma_coherent(chan_dev);
> +               chan_dev->dma_parms = NULL;
> +       } else if (asel == 14 || asel == 15) {
> +               chan->chan_dev->chan_dma_dev = true;
> +
> +               dev_set_dma_coherent(chan_dev);
> +               dma_coerce_mask_and_coherent(chan_dev, DMA_BIT_MASK(48));
> +               chan_dev->dma_parms = chan_dev->parent->dma_parms;
> +       } else {
> +               dev_warn(chan->device->dev, "Invalid ASEL value: %u\n", asel);
> +
> +               dev_clear_dma_coherent(chan_dev);
> +               chan_dev->dma_parms = NULL;
> +       }
> +}
> +EXPORT_SYMBOL_GPL(k3_configure_chan_coherency);
> +
> +void udma_reset_uchan(struct udma_chan *uc)
> +{
> +       memset(&uc->config, 0, sizeof(uc->config));
> +       uc->config.remote_thread_id = -1;
> +       uc->config.mapped_channel_id = -1;
> +       uc->config.default_flow_id = -1;
> +       uc->state = UDMA_CHAN_IS_IDLE;
> +}
> +EXPORT_SYMBOL_GPL(udma_reset_uchan);
> +
> +void udma_dump_chan_stdata(struct udma_chan *uc)
> +{
> +       struct device *dev = uc->ud->dev;
> +       u32 offset;
> +       int i;
> +
> +       if (uc->config.dir == DMA_MEM_TO_DEV || uc->config.dir == DMA_MEM_TO_MEM) {
> +               dev_dbg(dev, "TCHAN State data:\n");
> +               for (i = 0; i < 32; i++) {
> +                       offset = UDMA_CHAN_RT_STDATA_REG + i * 4;
> +                       dev_dbg(dev, "TRT_STDATA[%02d]: 0x%08x\n", i,
> +                               udma_tchanrt_read(uc, offset));
> +               }
> +       }
> +
> +       if (uc->config.dir == DMA_DEV_TO_MEM || uc->config.dir == DMA_MEM_TO_MEM) {
> +               dev_dbg(dev, "RCHAN State data:\n");
> +               for (i = 0; i < 32; i++) {
> +                       offset = UDMA_CHAN_RT_STDATA_REG + i * 4;
> +                       dev_dbg(dev, "RRT_STDATA[%02d]: 0x%08x\n", i,
> +                               udma_rchanrt_read(uc, offset));
> +               }
> +       }
> +}
> +
> +bool udma_is_chan_running(struct udma_chan *uc)
> +{
> +       u32 trt_ctl = 0;
> +       u32 rrt_ctl = 0;
> +
> +       if (uc->tchan)
> +               trt_ctl = udma_tchanrt_read(uc, UDMA_CHAN_RT_CTL_REG);
> +       if (uc->rchan)
> +               rrt_ctl = udma_rchanrt_read(uc, UDMA_CHAN_RT_CTL_REG);
> +
> +       if (trt_ctl & UDMA_CHAN_RT_CTL_EN || rrt_ctl & UDMA_CHAN_RT_CTL_EN)
> +               return true;
> +
> +       return false;
> +}
> +EXPORT_SYMBOL_GPL(udma_is_chan_running);
> +
> +bool udma_chan_needs_reconfiguration(struct udma_chan *uc)
> +{
> +       /* Only PDMAs have staticTR */
> +       if (uc->config.ep_type == PSIL_EP_NATIVE)
> +               return false;
> +
> +       /* Check if the staticTR configuration has changed for TX */
> +       if (memcmp(&uc->static_tr, &uc->desc->static_tr, sizeof(uc->static_tr)))
> +               return true;
> +
> +       return false;
> +}
> +EXPORT_SYMBOL_GPL(udma_chan_needs_reconfiguration);
> +
> +void udma_cyclic_packet_elapsed(struct udma_chan *uc)
> +{
> +       struct udma_desc *d = uc->desc;
> +       struct cppi5_host_desc_t *h_desc;
> +
> +       h_desc = d->hwdesc[d->desc_idx].cppi5_desc_vaddr;
> +       cppi5_hdesc_reset_to_original(h_desc);
> +       udma_push_to_ring(uc, d->desc_idx);
> +       d->desc_idx = (d->desc_idx + 1) % d->sglen;
> +}
> +EXPORT_SYMBOL_GPL(udma_cyclic_packet_elapsed);
> +
> +void udma_check_tx_completion(struct work_struct *work)
> +{
> +       struct udma_chan *uc = container_of(work, typeof(*uc),
> +                                           tx_drain.work.work);
> +       bool desc_done = true;
> +       u32 residue_diff;
> +       ktime_t time_diff;
> +       unsigned long delay;
> +       unsigned long flags;
> +
> +       while (1) {
> +               spin_lock_irqsave(&uc->vc.lock, flags);
> +
> +               if (uc->desc) {
> +                       /* Get previous residue and time stamp */
> +                       residue_diff = uc->tx_drain.residue;
> +                       time_diff = uc->tx_drain.tstamp;
> +                       /*
> +                        * Get current residue and time stamp or see if
> +                        * transfer is complete
> +                        */
> +                       desc_done = udma_is_desc_really_done(uc, uc->desc);
> +               }
> +
> +               if (!desc_done) {
> +                       /*
> +                        * Find the time delta and residue delta w.r.t
> +                        * previous poll
> +                        */
> +                       time_diff = ktime_sub(uc->tx_drain.tstamp,
> +                                             time_diff) + 1;
> +                       residue_diff -= uc->tx_drain.residue;
> +                       if (residue_diff) {
> +                               /*
> +                                * Try to guess when we should check
> +                                * next time by calculating rate at
> +                                * which data is being drained at the
> +                                * peer device
> +                                */
> +                               delay = (time_diff / residue_diff) *
> +                                       uc->tx_drain.residue;
> +                       } else {
> +                               /* No progress, check again in 1 second  */
> +                               schedule_delayed_work(&uc->tx_drain.work, HZ);
> +                               break;
> +                       }
> +
> +                       spin_unlock_irqrestore(&uc->vc.lock, flags);
> +
> +                       usleep_range(ktime_to_us(delay),
> +                                    ktime_to_us(delay) + 10);
> +                       continue;
> +               }
> +
> +               if (uc->desc) {
> +                       struct udma_desc *d = uc->desc;
> +
> +                       uc->ud->decrement_byte_counters(uc, d->residue);
> +                       uc->ud->start(uc);
> +                       vchan_cookie_complete(&d->vd);
> +                       break;
> +               }
> +
> +               break;
> +       }
> +
> +       spin_unlock_irqrestore(&uc->vc.lock, flags);
> +}
> +EXPORT_SYMBOL_GPL(udma_check_tx_completion);
> +
> +int udma_slave_config(struct dma_chan *chan,
> +                     struct dma_slave_config *cfg)
> +{
> +       struct udma_chan *uc = to_udma_chan(chan);
> +
> +       memcpy(&uc->cfg, cfg, sizeof(uc->cfg));
> +
> +       return 0;
> +}
> +EXPORT_SYMBOL_GPL(udma_slave_config);
> +
> +void udma_issue_pending(struct dma_chan *chan)
> +{
> +       struct udma_chan *uc = to_udma_chan(chan);
> +       unsigned long flags;
> +
> +       spin_lock_irqsave(&uc->vc.lock, flags);
> +
> +       /* If we have something pending and no active descriptor, then */
> +       if (vchan_issue_pending(&uc->vc) && !uc->desc) {
> +               /*
> +                * start a descriptor if the channel is NOT [marked as
> +                * terminating _and_ it is still running (teardown has not
> +                * completed yet)].
> +                */
> +               if (!(uc->state == UDMA_CHAN_IS_TERMINATING &&
> +                     udma_is_chan_running(uc)))
> +                       uc->ud->start(uc);
> +       }
> +
> +       spin_unlock_irqrestore(&uc->vc.lock, flags);
> +}
> +EXPORT_SYMBOL_GPL(udma_issue_pending);
> +
> +int udma_terminate_all(struct dma_chan *chan)
> +{
> +       struct udma_chan *uc = to_udma_chan(chan);
> +       unsigned long flags;
> +       LIST_HEAD(head);
> +
> +       spin_lock_irqsave(&uc->vc.lock, flags);
> +
> +       if (udma_is_chan_running(uc))
> +               uc->ud->stop(uc);
> +
> +       if (uc->desc) {
> +               uc->terminated_desc = uc->desc;
> +               uc->desc = NULL;
> +               uc->terminated_desc->terminated = true;
> +               cancel_delayed_work(&uc->tx_drain.work);
> +       }
> +
> +       uc->paused = false;
> +
> +       vchan_get_all_descriptors(&uc->vc, &head);
> +       spin_unlock_irqrestore(&uc->vc.lock, flags);
> +       vchan_dma_desc_free_list(&uc->vc, &head);
> +
> +       return 0;
> +}
> +EXPORT_SYMBOL_GPL(udma_terminate_all);
> +
> +void udma_synchronize(struct dma_chan *chan)
> +{
> +       struct udma_chan *uc = to_udma_chan(chan);
> +       unsigned long timeout = msecs_to_jiffies(1000);
> +
> +       vchan_synchronize(&uc->vc);
> +
> +       if (uc->state == UDMA_CHAN_IS_TERMINATING) {
> +               timeout = wait_for_completion_timeout(&uc->teardown_completed,
> +                                                     timeout);
> +               if (!timeout) {
> +                       dev_warn(uc->ud->dev, "chan%d teardown timeout!\n",
> +                                uc->id);
> +                       udma_dump_chan_stdata(uc);
> +                       uc->ud->reset_chan(uc, true);
> +               }
> +       }
> +
> +       uc->ud->reset_chan(uc, false);
> +       if (udma_is_chan_running(uc))
> +               dev_warn(uc->ud->dev, "chan%d refused to stop!\n", uc->id);
> +
> +       cancel_delayed_work_sync(&uc->tx_drain.work);
> +       udma_reset_rings(uc);
> +}
> +EXPORT_SYMBOL_GPL(udma_synchronize);
> +
> +/*
> + * This tasklet handles the completion of a DMA descriptor by
> + * calling its callback and freeing it.
> + */
> +void udma_vchan_complete(struct tasklet_struct *t)
> +{
> +       struct virt_dma_chan *vc = from_tasklet(vc, t, task);
> +       struct virt_dma_desc *vd, *_vd;
> +       struct dmaengine_desc_callback cb;
> +       LIST_HEAD(head);
> +
> +       spin_lock_irq(&vc->lock);
> +       list_splice_tail_init(&vc->desc_completed, &head);
> +       vd = vc->cyclic;
> +       if (vd) {
> +               vc->cyclic = NULL;
> +               dmaengine_desc_get_callback(&vd->tx, &cb);
> +       } else {
> +               memset(&cb, 0, sizeof(cb));
> +       }
> +       spin_unlock_irq(&vc->lock);
> +
> +       udma_desc_pre_callback(vc, vd, NULL);
> +       dmaengine_desc_callback_invoke(&cb, NULL);
> +
> +       list_for_each_entry_safe(vd, _vd, &head, node) {
> +               struct dmaengine_result result;
> +
> +               dmaengine_desc_get_callback(&vd->tx, &cb);
> +
> +               list_del(&vd->node);
> +
> +               udma_desc_pre_callback(vc, vd, &result);
> +               dmaengine_desc_callback_invoke(&cb, &result);
> +
> +               vchan_vdesc_fini(vd);
> +       }
> +}
> +EXPORT_SYMBOL_GPL(udma_vchan_complete);
> +
> +void udma_mark_resource_ranges(struct udma_dev *ud, unsigned long *map,
> +                              struct ti_sci_resource_desc *rm_desc,
> +                              char *name)
> +{
> +       bitmap_clear(map, rm_desc->start, rm_desc->num);
> +       bitmap_clear(map, rm_desc->start_sec, rm_desc->num_sec);
> +       dev_dbg(ud->dev, "ti_sci resource range for %s: %d:%d | %d:%d\n", name,
> +               rm_desc->start, rm_desc->num, rm_desc->start_sec,
> +               rm_desc->num_sec);
> +}
> +EXPORT_SYMBOL_GPL(udma_mark_resource_ranges);
> +
> +int udma_setup_rx_flush(struct udma_dev *ud)
> +{
> +       struct udma_rx_flush *rx_flush = &ud->rx_flush;
> +       struct cppi5_desc_hdr_t *tr_desc;
> +       struct cppi5_tr_type1_t *tr_req;
> +       struct cppi5_host_desc_t *desc;
> +       struct device *dev = ud->dev;
> +       struct udma_hwdesc *hwdesc;
> +       size_t tr_size;
> +
> +       /* Allocate 1K buffer for discarded data on RX channel teardown */
> +       rx_flush->buffer_size = SZ_1K;
> +       rx_flush->buffer_vaddr = devm_kzalloc(dev, rx_flush->buffer_size,
> +                                             GFP_KERNEL);
> +       if (!rx_flush->buffer_vaddr)
> +               return -ENOMEM;
> +
> +       rx_flush->buffer_paddr = dma_map_single(dev, rx_flush->buffer_vaddr,
> +                                               rx_flush->buffer_size,
> +                                               DMA_TO_DEVICE);
> +       if (dma_mapping_error(dev, rx_flush->buffer_paddr))
> +               return -ENOMEM;
> +
> +       /* Set up descriptor to be used for TR mode */
> +       hwdesc = &rx_flush->hwdescs[0];
> +       tr_size = sizeof(struct cppi5_tr_type1_t);
> +       hwdesc->cppi5_desc_size = cppi5_trdesc_calc_size(tr_size, 1);
> +       hwdesc->cppi5_desc_size = ALIGN(hwdesc->cppi5_desc_size,
> +                                       ud->desc_align);
> +
> +       hwdesc->cppi5_desc_vaddr = devm_kzalloc(dev, hwdesc->cppi5_desc_size,
> +                                               GFP_KERNEL);
> +       if (!hwdesc->cppi5_desc_vaddr)
> +               return -ENOMEM;
> +
> +       hwdesc->cppi5_desc_paddr = dma_map_single(dev, hwdesc->cppi5_desc_vaddr,
> +                                                 hwdesc->cppi5_desc_size,
> +                                                 DMA_TO_DEVICE);
> +       if (dma_mapping_error(dev, hwdesc->cppi5_desc_paddr))
> +               return -ENOMEM;
> +
> +       /* Start of the TR req records */
> +       hwdesc->tr_req_base = hwdesc->cppi5_desc_vaddr + tr_size;
> +       /* Start address of the TR response array */
> +       hwdesc->tr_resp_base = hwdesc->tr_req_base + tr_size;
> +
> +       tr_desc = hwdesc->cppi5_desc_vaddr;
> +       cppi5_trdesc_init(tr_desc, 1, tr_size, 0, 0);
> +       cppi5_desc_set_pktids(tr_desc, 0, CPPI5_INFO1_DESC_FLOWID_DEFAULT);
> +       cppi5_desc_set_retpolicy(tr_desc, 0, 0);
> +
> +       tr_req = hwdesc->tr_req_base;
> +       cppi5_tr_init(&tr_req->flags, CPPI5_TR_TYPE1, false, false,
> +                     CPPI5_TR_EVENT_SIZE_COMPLETION, 0);
> +       cppi5_tr_csf_set(&tr_req->flags, CPPI5_TR_CSF_SUPR_EVT);
> +
> +       tr_req->addr = rx_flush->buffer_paddr;
> +       tr_req->icnt0 = rx_flush->buffer_size;
> +       tr_req->icnt1 = 1;
> +
> +       dma_sync_single_for_device(dev, hwdesc->cppi5_desc_paddr,
> +                                  hwdesc->cppi5_desc_size, DMA_TO_DEVICE);
> +
> +       /* Set up descriptor to be used for packet mode */
> +       hwdesc = &rx_flush->hwdescs[1];
> +       hwdesc->cppi5_desc_size = ALIGN(sizeof(struct cppi5_host_desc_t) +
> +                                       CPPI5_INFO0_HDESC_EPIB_SIZE +
> +                                       CPPI5_INFO0_HDESC_PSDATA_MAX_SIZE,
> +                                       ud->desc_align);
> +
> +       hwdesc->cppi5_desc_vaddr = devm_kzalloc(dev, hwdesc->cppi5_desc_size,
> +                                               GFP_KERNEL);
> +       if (!hwdesc->cppi5_desc_vaddr)
> +               return -ENOMEM;
> +
> +       hwdesc->cppi5_desc_paddr = dma_map_single(dev, hwdesc->cppi5_desc_vaddr,
> +                                                 hwdesc->cppi5_desc_size,
> +                                                 DMA_TO_DEVICE);
> +       if (dma_mapping_error(dev, hwdesc->cppi5_desc_paddr))
> +               return -ENOMEM;
> +
> +       desc = hwdesc->cppi5_desc_vaddr;
> +       cppi5_hdesc_init(desc, 0, 0);
> +       cppi5_desc_set_pktids(&desc->hdr, 0, CPPI5_INFO1_DESC_FLOWID_DEFAULT);
> +       cppi5_desc_set_retpolicy(&desc->hdr, 0, 0);
> +
> +       cppi5_hdesc_attach_buf(desc,
> +                              rx_flush->buffer_paddr, rx_flush->buffer_size,
> +                              rx_flush->buffer_paddr, rx_flush->buffer_size);
> +
> +       dma_sync_single_for_device(dev, hwdesc->cppi5_desc_paddr,
> +                                  hwdesc->cppi5_desc_size, DMA_TO_DEVICE);
> +       return 0;
> +}
> +EXPORT_SYMBOL_GPL(udma_setup_rx_flush);
> +
> +#ifdef CONFIG_DEBUG_FS
> +void udma_dbg_summary_show_chan(struct seq_file *s,
> +                               struct dma_chan *chan)
> +{
> +       struct udma_chan *uc = to_udma_chan(chan);
> +       struct udma_chan_config *ucc = &uc->config;
> +
> +       seq_printf(s, " %-13s| %s", dma_chan_name(chan),
> +                  chan->dbg_client_name ?: "in-use");
> +       if (ucc->tr_trigger_type)
> +               seq_puts(s, " (triggered, ");
> +       else
> +               seq_printf(s, " (%s, ",
> +                          dmaengine_get_direction_text(uc->config.dir));
> +
> +       switch (uc->config.dir) {
> +       case DMA_MEM_TO_MEM:
> +               if (uc->ud->match_data->type == DMA_TYPE_BCDMA) {
> +                       seq_printf(s, "bchan%d)\n", uc->bchan->id);
> +                       return;
> +               }
> +
> +               seq_printf(s, "chan%d pair [0x%04x -> 0x%04x], ", uc->tchan->id,
> +                          ucc->src_thread, ucc->dst_thread);
> +               break;
> +       case DMA_DEV_TO_MEM:
> +               seq_printf(s, "rchan%d [0x%04x -> 0x%04x], ", uc->rchan->id,
> +                          ucc->src_thread, ucc->dst_thread);
> +               if (uc->ud->match_data->type == DMA_TYPE_PKTDMA)
> +                       seq_printf(s, "rflow%d, ", uc->rflow->id);
> +               break;
> +       case DMA_MEM_TO_DEV:
> +               seq_printf(s, "tchan%d [0x%04x -> 0x%04x], ", uc->tchan->id,
> +                          ucc->src_thread, ucc->dst_thread);
> +               if (uc->ud->match_data->type == DMA_TYPE_PKTDMA)
> +                       seq_printf(s, "tflow%d, ", uc->tchan->tflow_id);
> +               break;
> +       default:
> +               seq_printf(s, ")\n");
> +               return;
> +       }
> +
> +       if (ucc->ep_type == PSIL_EP_NATIVE) {
> +               seq_printf(s, "PSI-L Native");
> +               if (ucc->metadata_size) {
> +                       seq_printf(s, "[%s", ucc->needs_epib ? " EPIB" : "");
> +                       if (ucc->psd_size)
> +                               seq_printf(s, " PSDsize:%u", ucc->psd_size);
> +                       seq_printf(s, " ]");
> +               }
> +       } else {
> +               seq_printf(s, "PDMA");
> +               if (ucc->enable_acc32 || ucc->enable_burst)
> +                       seq_printf(s, "[%s%s ]",
> +                                  ucc->enable_acc32 ? " ACC32" : "",
> +                                  ucc->enable_burst ? " BURST" : "");
> +       }
> +
> +       seq_printf(s, ", %s)\n", ucc->pkt_mode ? "Packet mode" : "TR mode");
> +}
> +
> +void udma_dbg_summary_show(struct seq_file *s,
> +                          struct dma_device *dma_dev)
> +{
> +       struct dma_chan *chan;
> +
> +       list_for_each_entry(chan, &dma_dev->channels, device_node) {
> +               if (chan->client_count)
> +                       udma_dbg_summary_show_chan(s, chan);
> +       }
> +}
> +EXPORT_SYMBOL_GPL(udma_dbg_summary_show);
> +#endif /* CONFIG_DEBUG_FS */
> +
> +enum dmaengine_alignment udma_get_copy_align(struct udma_dev *ud)
> +{
> +       const struct udma_match_data *match_data = ud->match_data;
> +       u8 tpl;
> +
> +       if (!match_data->enable_memcpy_support)
> +               return DMAENGINE_ALIGN_8_BYTES;
> +
> +       /* Get the highest TPL level the device supports for memcpy */
> +       if (ud->bchan_cnt)
> +               tpl = udma_get_chan_tpl_index(&ud->bchan_tpl, 0);
> +       else if (ud->tchan_cnt)
> +               tpl = udma_get_chan_tpl_index(&ud->tchan_tpl, 0);
> +       else
> +               return DMAENGINE_ALIGN_8_BYTES;
> +
> +       switch (match_data->burst_size[tpl]) {
> +       case TI_SCI_RM_UDMAP_CHAN_BURST_SIZE_256_BYTES:
> +               return DMAENGINE_ALIGN_256_BYTES;
> +       case TI_SCI_RM_UDMAP_CHAN_BURST_SIZE_128_BYTES:
> +               return DMAENGINE_ALIGN_128_BYTES;
> +       case TI_SCI_RM_UDMAP_CHAN_BURST_SIZE_64_BYTES:
> +       fallthrough;
> +       default:
> +               return DMAENGINE_ALIGN_64_BYTES;
> +       }
> +}
> +EXPORT_SYMBOL_GPL(udma_get_copy_align);
> +
>  MODULE_DESCRIPTION("Texas Instruments K3 UDMA Common Library");
>  MODULE_LICENSE("GPL v2");
> diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
> index fbcf976d7a668..15a3de16f50f6 100644
> --- a/drivers/dma/ti/k3-udma.c
> +++ b/drivers/dma/ti/k3-udma.c
> @@ -61,92 +61,6 @@ int navss_psil_unpair(struct udma_dev *ud, u32 src_thread,
>                                                 src_thread, dst_thread);
>  }
>
> -static void k3_configure_chan_coherency(struct dma_chan *chan, u32 asel)
> -{
> -       struct device *chan_dev = dmaengine_chan_dev(chan);
> -
> -       if (asel == 0) {
> -               /* No special handling for the channel */
> -               chan->chan_dev->chan_dma_dev = false;
> -
> -               dev_clear_dma_coherent(chan_dev);
> -               chan_dev->dma_parms = NULL;
> -       } else if (asel == 14 || asel == 15) {
> -               chan->chan_dev->chan_dma_dev = true;
> -
> -               dev_set_dma_coherent(chan_dev);
> -               dma_coerce_mask_and_coherent(chan_dev, DMA_BIT_MASK(48));
> -               chan_dev->dma_parms = chan_dev->parent->dma_parms;
> -       } else {
> -               dev_warn(chan->device->dev, "Invalid ASEL value: %u\n", asel);
> -
> -               dev_clear_dma_coherent(chan_dev);
> -               chan_dev->dma_parms = NULL;
> -       }
> -}
> -
> -static u8 udma_get_chan_tpl_index(struct udma_tpl *tpl_map, int chan_id)
> -{
> -       int i;
> -
> -       for (i = 0; i < tpl_map->levels; i++) {
> -               if (chan_id >= tpl_map->start_idx[i])
> -                       return i;
> -       }
> -
> -       return 0;
> -}
> -
> -static void udma_reset_uchan(struct udma_chan *uc)
> -{
> -       memset(&uc->config, 0, sizeof(uc->config));
> -       uc->config.remote_thread_id = -1;
> -       uc->config.mapped_channel_id = -1;
> -       uc->config.default_flow_id = -1;
> -       uc->state = UDMA_CHAN_IS_IDLE;
> -}
> -
> -static void udma_dump_chan_stdata(struct udma_chan *uc)
> -{
> -       struct device *dev = uc->ud->dev;
> -       u32 offset;
> -       int i;
> -
> -       if (uc->config.dir == DMA_MEM_TO_DEV || uc->config.dir == DMA_MEM_TO_MEM) {
> -               dev_dbg(dev, "TCHAN State data:\n");
> -               for (i = 0; i < 32; i++) {
> -                       offset = UDMA_CHAN_RT_STDATA_REG + i * 4;
> -                       dev_dbg(dev, "TRT_STDATA[%02d]: 0x%08x\n", i,
> -                               udma_tchanrt_read(uc, offset));
> -               }
> -       }
> -
> -       if (uc->config.dir == DMA_DEV_TO_MEM || uc->config.dir == DMA_MEM_TO_MEM) {
> -               dev_dbg(dev, "RCHAN State data:\n");
> -               for (i = 0; i < 32; i++) {
> -                       offset = UDMA_CHAN_RT_STDATA_REG + i * 4;
> -                       dev_dbg(dev, "RRT_STDATA[%02d]: 0x%08x\n", i,
> -                               udma_rchanrt_read(uc, offset));
> -               }
> -       }
> -}
> -
> -static bool udma_is_chan_running(struct udma_chan *uc)
> -{
> -       u32 trt_ctl = 0;
> -       u32 rrt_ctl = 0;
> -
> -       if (uc->tchan)
> -               trt_ctl = udma_tchanrt_read(uc, UDMA_CHAN_RT_CTL_REG);
> -       if (uc->rchan)
> -               rrt_ctl = udma_rchanrt_read(uc, UDMA_CHAN_RT_CTL_REG);
> -
> -       if (trt_ctl & UDMA_CHAN_RT_CTL_EN || rrt_ctl & UDMA_CHAN_RT_CTL_EN)
> -               return true;
> -
> -       return false;
> -}
> -
>  static bool udma_is_chan_paused(struct udma_chan *uc)
>  {
>         u32 val, pause_mask;
> @@ -275,40 +189,6 @@ static int udma_reset_chan(struct udma_chan *uc, bool hard)
>         return 0;
>  }
>
> -static void udma_start_desc(struct udma_chan *uc)
> -{
> -       struct udma_chan_config *ucc = &uc->config;
> -
> -       if (uc->ud->match_data->type == DMA_TYPE_UDMA && ucc->pkt_mode &&
> -           (uc->cyclic || ucc->dir == DMA_DEV_TO_MEM)) {
> -               int i;
> -
> -               /*
> -                * UDMA only: Push all descriptors to ring for packet mode
> -                * cyclic or RX
> -                * PKTDMA supports pre-linked descriptor and cyclic is not
> -                * supported
> -                */
> -               for (i = 0; i < uc->desc->sglen; i++)
> -                       udma_push_to_ring(uc, i);
> -       } else {
> -               udma_push_to_ring(uc, 0);
> -       }
> -}
> -
> -static bool udma_chan_needs_reconfiguration(struct udma_chan *uc)
> -{
> -       /* Only PDMAs have staticTR */
> -       if (uc->config.ep_type == PSIL_EP_NATIVE)
> -               return false;
> -
> -       /* Check if the staticTR configuration has changed for TX */
> -       if (memcmp(&uc->static_tr, &uc->desc->static_tr, sizeof(uc->static_tr)))
> -               return true;
> -
> -       return false;
> -}
> -
>  static int udma_start(struct udma_chan *uc)
>  {
>         struct virt_dma_desc *vd = vchan_next_desc(&uc->vc);
> @@ -453,86 +333,6 @@ static int udma_stop(struct udma_chan *uc)
>         return 0;
>  }
>
> -static void udma_cyclic_packet_elapsed(struct udma_chan *uc)
> -{
> -       struct udma_desc *d = uc->desc;
> -       struct cppi5_host_desc_t *h_desc;
> -
> -       h_desc = d->hwdesc[d->desc_idx].cppi5_desc_vaddr;
> -       cppi5_hdesc_reset_to_original(h_desc);
> -       udma_push_to_ring(uc, d->desc_idx);
> -       d->desc_idx = (d->desc_idx + 1) % d->sglen;
> -}
> -
> -static void udma_check_tx_completion(struct work_struct *work)
> -{
> -       struct udma_chan *uc = container_of(work, typeof(*uc),
> -                                           tx_drain.work.work);
> -       bool desc_done = true;
> -       u32 residue_diff;
> -       ktime_t time_diff;
> -       unsigned long delay;
> -       unsigned long flags;
> -
> -       while (1) {
> -               spin_lock_irqsave(&uc->vc.lock, flags);
> -
> -               if (uc->desc) {
> -                       /* Get previous residue and time stamp */
> -                       residue_diff = uc->tx_drain.residue;
> -                       time_diff = uc->tx_drain.tstamp;
> -                       /*
> -                        * Get current residue and time stamp or see if
> -                        * transfer is complete
> -                        */
> -                       desc_done = udma_is_desc_really_done(uc, uc->desc);
> -               }
> -
> -               if (!desc_done) {
> -                       /*
> -                        * Find the time delta and residue delta w.r.t
> -                        * previous poll
> -                        */
> -                       time_diff = ktime_sub(uc->tx_drain.tstamp,
> -                                             time_diff) + 1;
> -                       residue_diff -= uc->tx_drain.residue;
> -                       if (residue_diff) {
> -                               /*
> -                                * Try to guess when we should check
> -                                * next time by calculating rate at
> -                                * which data is being drained at the
> -                                * peer device
> -                                */
> -                               delay = (time_diff / residue_diff) *
> -                                       uc->tx_drain.residue;
> -                       } else {
> -                               /* No progress, check again in 1 second  */
> -                               schedule_delayed_work(&uc->tx_drain.work, HZ);
> -                               break;
> -                       }
> -
> -                       spin_unlock_irqrestore(&uc->vc.lock, flags);
> -
> -                       usleep_range(ktime_to_us(delay),
> -                                    ktime_to_us(delay) + 10);
> -                       continue;
> -               }
> -
> -               if (uc->desc) {
> -                       struct udma_desc *d = uc->desc;
> -
> -                       uc->ud->decrement_byte_counters(uc, d->residue);
> -                       uc->ud->start(uc);
> -                       vchan_cookie_complete(&d->vd);
> -                       break;
> -               }
> -
> -               break;
> -       }
> -
> -       spin_unlock_irqrestore(&uc->vc.lock, flags);
> -}
> -
>  static irqreturn_t udma_ring_irq_handler(int irq, void *data)
>  {
>         struct udma_chan *uc = data;
> @@ -2097,38 +1897,6 @@ static int pktdma_alloc_chan_resources(struct dma_chan *chan)
>         return ret;
>  }
>
> -static int udma_slave_config(struct dma_chan *chan,
> -                            struct dma_slave_config *cfg)
> -{
> -       struct udma_chan *uc = to_udma_chan(chan);
> -
> -       memcpy(&uc->cfg, cfg, sizeof(uc->cfg));
> -
> -       return 0;
> -}
> -
> -static void udma_issue_pending(struct dma_chan *chan)
> -{
> -       struct udma_chan *uc = to_udma_chan(chan);
> -       unsigned long flags;
> -
> -       spin_lock_irqsave(&uc->vc.lock, flags);
> -
> -       /* If we have something pending and no active descriptor, then */
> -       if (vchan_issue_pending(&uc->vc) && !uc->desc) {
> -               /*
> -                * start a descriptor if the channel is NOT [marked as
> -                * terminating _and_ it is still running (teardown has not
> -                * completed yet)].
> -                */
> -               if (!(uc->state == UDMA_CHAN_IS_TERMINATING &&
> -                     udma_is_chan_running(uc)))
> -                       uc->ud->start(uc);
> -       }
> -
> -       spin_unlock_irqrestore(&uc->vc.lock, flags);
> -}
> -
>  static enum dma_status udma_tx_status(struct dma_chan *chan,
>                                       dma_cookie_t cookie,
>                                       struct dma_tx_state *txstate)
> @@ -2256,98 +2024,6 @@ static int udma_resume(struct dma_chan *chan)
>         return 0;
>  }
>
> -static int udma_terminate_all(struct dma_chan *chan)
> -{
> -       struct udma_chan *uc = to_udma_chan(chan);
> -       unsigned long flags;
> -       LIST_HEAD(head);
> -
> -       spin_lock_irqsave(&uc->vc.lock, flags);
> -
> -       if (udma_is_chan_running(uc))
> -               uc->ud->stop(uc);
> -
> -       if (uc->desc) {
> -               uc->terminated_desc = uc->desc;
> -               uc->desc = NULL;
> -               uc->terminated_desc->terminated = true;
> -               cancel_delayed_work(&uc->tx_drain.work);
> -       }
> -
> -       uc->paused = false;
> -
> -       vchan_get_all_descriptors(&uc->vc, &head);
> -       spin_unlock_irqrestore(&uc->vc.lock, flags);
> -       vchan_dma_desc_free_list(&uc->vc, &head);
> -
> -       return 0;
> -}
> -
> -static void udma_synchronize(struct dma_chan *chan)
> -{
> -       struct udma_chan *uc = to_udma_chan(chan);
> -       unsigned long timeout = msecs_to_jiffies(1000);
> -
> -       vchan_synchronize(&uc->vc);
> -
> -       if (uc->state == UDMA_CHAN_IS_TERMINATING) {
> -               timeout = wait_for_completion_timeout(&uc->teardown_completed,
> -                                                     timeout);
> -               if (!timeout) {
> -                       dev_warn(uc->ud->dev, "chan%d teardown timeout!\n",
> -                                uc->id);
> -                       udma_dump_chan_stdata(uc);
> -                       uc->ud->reset_chan(uc, true);
> -               }
> -       }
> -
> -       uc->ud->reset_chan(uc, false);
> -       if (udma_is_chan_running(uc))
> -               dev_warn(uc->ud->dev, "chan%d refused to stop!\n", uc->id);
> -
> -       cancel_delayed_work_sync(&uc->tx_drain.work);
> -       udma_reset_rings(uc);
> -}
> -
> -/*
> - * This tasklet handles the completion of a DMA descriptor by
> - * calling its callback and freeing it.
> - */
> -static void udma_vchan_complete(struct tasklet_struct *t)
> -{
> -       struct virt_dma_chan *vc = from_tasklet(vc, t, task);
> -       struct virt_dma_desc *vd, *_vd;
> -       struct dmaengine_desc_callback cb;
> -       LIST_HEAD(head);
> -
> -       spin_lock_irq(&vc->lock);
> -       list_splice_tail_init(&vc->desc_completed, &head);
> -       vd = vc->cyclic;
> -       if (vd) {
> -               vc->cyclic = NULL;
> -               dmaengine_desc_get_callback(&vd->tx, &cb);
> -       } else {
> -               memset(&cb, 0, sizeof(cb));
> -       }
> -       spin_unlock_irq(&vc->lock);
> -
> -       udma_desc_pre_callback(vc, vd, NULL);
> -       dmaengine_desc_callback_invoke(&cb, NULL);
> -
> -       list_for_each_entry_safe(vd, _vd, &head, node) {
> -               struct dmaengine_result result;
> -
> -               dmaengine_desc_get_callback(&vd->tx, &cb);
> -
> -               list_del(&vd->node);
> -
> -               udma_desc_pre_callback(vc, vd, &result);
> -               dmaengine_desc_callback_invoke(&cb, &result);
> -
> -               vchan_vdesc_fini(vd);
> -       }
> -}
> -
>  static void udma_free_chan_resources(struct dma_chan *chan)
>  {
>         struct udma_chan *uc = to_udma_chan(chan);
> @@ -2822,17 +2498,6 @@ static int udma_get_mmrs(struct platform_device *pdev, struct udma_dev *ud)
>         return 0;
>  }
>
> -static void udma_mark_resource_ranges(struct udma_dev *ud, unsigned long *map,
> -                                     struct ti_sci_resource_desc *rm_desc,
> -                                     char *name)
> -{
> -       bitmap_clear(map, rm_desc->start, rm_desc->num);
> -       bitmap_clear(map, rm_desc->start_sec, rm_desc->num_sec);
> -       dev_dbg(ud->dev, "ti_sci resource range for %s: %d:%d | %d:%d\n", name,
> -               rm_desc->start, rm_desc->num, rm_desc->start_sec,
> -               rm_desc->num_sec);
> -}
> -
>  static const char * const range_names[] = {
>         [RM_RANGE_BCHAN] = "ti,sci-rm-range-bchan",
>         [RM_RANGE_TCHAN] = "ti,sci-rm-range-tchan",
> @@ -3446,202 +3111,6 @@ static int setup_resources(struct udma_dev *ud)
>         return ch_count;
>  }
>
> -static int udma_setup_rx_flush(struct udma_dev *ud)
> -{
> -       struct udma_rx_flush *rx_flush = &ud->rx_flush;
> -       struct cppi5_desc_hdr_t *tr_desc;
> -       struct cppi5_tr_type1_t *tr_req;
> -       struct cppi5_host_desc_t *desc;
> -       struct device *dev = ud->dev;
> -       struct udma_hwdesc *hwdesc;
> -       size_t tr_size;
> -
> -       /* Allocate 1K buffer for discarded data on RX channel teardown */
> -       rx_flush->buffer_size = SZ_1K;
> -       rx_flush->buffer_vaddr = devm_kzalloc(dev, rx_flush->buffer_size,
> -                                             GFP_KERNEL);
> -       if (!rx_flush->buffer_vaddr)
> -               return -ENOMEM;
> -
> -       rx_flush->buffer_paddr = dma_map_single(dev, rx_flush->buffer_vaddr,
> -                                               rx_flush->buffer_size,
> -                                               DMA_TO_DEVICE);
> -       if (dma_mapping_error(dev, rx_flush->buffer_paddr))
> -               return -ENOMEM;
> -
> -       /* Set up descriptor to be used for TR mode */
> -       hwdesc = &rx_flush->hwdescs[0];
> -       tr_size = sizeof(struct cppi5_tr_type1_t);
> -       hwdesc->cppi5_desc_size = cppi5_trdesc_calc_size(tr_size, 1);
> -       hwdesc->cppi5_desc_size = ALIGN(hwdesc->cppi5_desc_size,
> -                                       ud->desc_align);
> -
> -       hwdesc->cppi5_desc_vaddr = devm_kzalloc(dev, hwdesc->cppi5_desc_size,
> -                                               GFP_KERNEL);
> -       if (!hwdesc->cppi5_desc_vaddr)
> -               return -ENOMEM;
> -
> -       hwdesc->cppi5_desc_paddr = dma_map_single(dev, hwdesc->cppi5_desc_vaddr,
> -                                                 hwdesc->cppi5_desc_size,
> -                                                 DMA_TO_DEVICE);
> -       if (dma_mapping_error(dev, hwdesc->cppi5_desc_paddr))
> -               return -ENOMEM;
> -
> -       /* Start of the TR req records */
> -       hwdesc->tr_req_base = hwdesc->cppi5_desc_vaddr + tr_size;
> -       /* Start address of the TR response array */
> -       hwdesc->tr_resp_base = hwdesc->tr_req_base + tr_size;
> -
> -       tr_desc = hwdesc->cppi5_desc_vaddr;
> -       cppi5_trdesc_init(tr_desc, 1, tr_size, 0, 0);
> -       cppi5_desc_set_pktids(tr_desc, 0, CPPI5_INFO1_DESC_FLOWID_DEFAULT);
> -       cppi5_desc_set_retpolicy(tr_desc, 0, 0);
> -
> -       tr_req = hwdesc->tr_req_base;
> -       cppi5_tr_init(&tr_req->flags, CPPI5_TR_TYPE1, false, false,
> -                     CPPI5_TR_EVENT_SIZE_COMPLETION, 0);
> -       cppi5_tr_csf_set(&tr_req->flags, CPPI5_TR_CSF_SUPR_EVT);
> -
> -       tr_req->addr = rx_flush->buffer_paddr;
> -       tr_req->icnt0 = rx_flush->buffer_size;
> -       tr_req->icnt1 = 1;
> -
> -       dma_sync_single_for_device(dev, hwdesc->cppi5_desc_paddr,
> -                                  hwdesc->cppi5_desc_size, DMA_TO_DEVICE);
> -
> -       /* Set up descriptor to be used for packet mode */
> -       hwdesc = &rx_flush->hwdescs[1];
> -       hwdesc->cppi5_desc_size = ALIGN(sizeof(struct cppi5_host_desc_t) +
> -                                       CPPI5_INFO0_HDESC_EPIB_SIZE +
> -                                       CPPI5_INFO0_HDESC_PSDATA_MAX_SIZE,
> -                                       ud->desc_align);
> -
> -       hwdesc->cppi5_desc_vaddr = devm_kzalloc(dev, hwdesc->cppi5_desc_size,
> -                                               GFP_KERNEL);
> -       if (!hwdesc->cppi5_desc_vaddr)
> -               return -ENOMEM;
> -
> -       hwdesc->cppi5_desc_paddr = dma_map_single(dev, hwdesc->cppi5_desc_vaddr,
> -                                                 hwdesc->cppi5_desc_size,
> -                                                 DMA_TO_DEVICE);
> -       if (dma_mapping_error(dev, hwdesc->cppi5_desc_paddr))
> -               return -ENOMEM;
> -
> -       desc = hwdesc->cppi5_desc_vaddr;
> -       cppi5_hdesc_init(desc, 0, 0);
> -       cppi5_desc_set_pktids(&desc->hdr, 0, CPPI5_INFO1_DESC_FLOWID_DEFAULT);
> -       cppi5_desc_set_retpolicy(&desc->hdr, 0, 0);
> -
> -       cppi5_hdesc_attach_buf(desc,
> -                              rx_flush->buffer_paddr, rx_flush->buffer_size,
> -                              rx_flush->buffer_paddr, rx_flush->buffer_size);
> -
> -       dma_sync_single_for_device(dev, hwdesc->cppi5_desc_paddr,
> -                                  hwdesc->cppi5_desc_size, DMA_TO_DEVICE);
> -       return 0;
> -}
> -
> -#ifdef CONFIG_DEBUG_FS
> -static void udma_dbg_summary_show_chan(struct seq_file *s,
> -                                      struct dma_chan *chan)
> -{
> -       struct udma_chan *uc = to_udma_chan(chan);
> -       struct udma_chan_config *ucc = &uc->config;
> -
> -       seq_printf(s, " %-13s| %s", dma_chan_name(chan),
> -                  chan->dbg_client_name ?: "in-use");
> -       if (ucc->tr_trigger_type)
> -               seq_puts(s, " (triggered, ");
> -       else
> -               seq_printf(s, " (%s, ",
> -                          dmaengine_get_direction_text(uc->config.dir));
> -
> -       switch (uc->config.dir) {
> -       case DMA_MEM_TO_MEM:
> -               if (uc->ud->match_data->type == DMA_TYPE_BCDMA) {
> -                       seq_printf(s, "bchan%d)\n", uc->bchan->id);
> -                       return;
> -               }
> -
> -               seq_printf(s, "chan%d pair [0x%04x -> 0x%04x], ", uc->tchan->id,
> -                          ucc->src_thread, ucc->dst_thread);
> -               break;
> -       case DMA_DEV_TO_MEM:
> -               seq_printf(s, "rchan%d [0x%04x -> 0x%04x], ", uc->rchan->id,
> -                          ucc->src_thread, ucc->dst_thread);
> -               if (uc->ud->match_data->type == DMA_TYPE_PKTDMA)
> -                       seq_printf(s, "rflow%d, ", uc->rflow->id);
> -               break;
> -       case DMA_MEM_TO_DEV:
> -               seq_printf(s, "tchan%d [0x%04x -> 0x%04x], ", uc->tchan->id,
> -                          ucc->src_thread, ucc->dst_thread);
> -               if (uc->ud->match_data->type == DMA_TYPE_PKTDMA)
> -                       seq_printf(s, "tflow%d, ", uc->tchan->tflow_id);
> -               break;
> -       default:
> -               seq_printf(s, ")\n");
> -               return;
> -       }
> -
> -       if (ucc->ep_type == PSIL_EP_NATIVE) {
> -               seq_printf(s, "PSI-L Native");
> -               if (ucc->metadata_size) {
> -                       seq_printf(s, "[%s", ucc->needs_epib ? " EPIB" : "");
> -                       if (ucc->psd_size)
> -                               seq_printf(s, " PSDsize:%u", ucc->psd_size);
> -                       seq_printf(s, " ]");
> -               }
> -       } else {
> -               seq_printf(s, "PDMA");
> -               if (ucc->enable_acc32 || ucc->enable_burst)
> -                       seq_printf(s, "[%s%s ]",
> -                                  ucc->enable_acc32 ? " ACC32" : "",
> -                                  ucc->enable_burst ? " BURST" : "");
> -       }
> -
> -       seq_printf(s, ", %s)\n", ucc->pkt_mode ? "Packet mode" : "TR mode");
> -}
> -
> -static void udma_dbg_summary_show(struct seq_file *s,
> -                                 struct dma_device *dma_dev)
> -{
> -       struct dma_chan *chan;
> -
> -       list_for_each_entry(chan, &dma_dev->channels, device_node) {
> -               if (chan->client_count)
> -                       udma_dbg_summary_show_chan(s, chan);
> -       }
> -}
> -#endif /* CONFIG_DEBUG_FS */
> -
> -static enum dmaengine_alignment udma_get_copy_align(struct udma_dev *ud)
> -{
> -       const struct udma_match_data *match_data = ud->match_data;
> -       u8 tpl;
> -
> -       if (!match_data->enable_memcpy_support)
> -               return DMAENGINE_ALIGN_8_BYTES;
> -
> -       /* Get the highest TPL level the device supports for memcpy */
> -       if (ud->bchan_cnt)
> -               tpl = udma_get_chan_tpl_index(&ud->bchan_tpl, 0);
> -       else if (ud->tchan_cnt)
> -               tpl = udma_get_chan_tpl_index(&ud->tchan_tpl, 0);
> -       else
> -               return DMAENGINE_ALIGN_8_BYTES;
> -
> -       switch (match_data->burst_size[tpl]) {
> -       case TI_SCI_RM_UDMAP_CHAN_BURST_SIZE_256_BYTES:
> -               return DMAENGINE_ALIGN_256_BYTES;
> -       case TI_SCI_RM_UDMAP_CHAN_BURST_SIZE_128_BYTES:
> -               return DMAENGINE_ALIGN_128_BYTES;
> -       case TI_SCI_RM_UDMAP_CHAN_BURST_SIZE_64_BYTES:
> -       fallthrough;
> -       default:
> -               return DMAENGINE_ALIGN_64_BYTES;
> -       }
> -}
> -
>  static int udma_probe(struct platform_device *pdev)
>  {
>         struct device_node *navss_node = pdev->dev.parent->of_node;
> diff --git a/drivers/dma/ti/k3-udma.h b/drivers/dma/ti/k3-udma.h
> index 59170714f53cc..a6d7aba83a09b 100644
> --- a/drivers/dma/ti/k3-udma.h
> +++ b/drivers/dma/ti/k3-udma.h
> @@ -587,9 +587,6 @@ struct dma_async_tx_descriptor *udma_prep_dma_cyclic(struct dma_chan *chan, dma_
>  struct dma_async_tx_descriptor *udma_prep_dma_memcpy(struct dma_chan *chan,
>                                                      dma_addr_t dest, dma_addr_t src,
>                                                      size_t len, unsigned long tx_flags);
> -void udma_desc_pre_callback(struct virt_dma_chan *vc,
> -                           struct virt_dma_desc *vd,
> -                           struct dmaengine_result *result);
>
>  int udma_push_to_ring(struct udma_chan *uc, int idx);
>  int udma_pop_from_ring(struct udma_chan *uc, dma_addr_t *addr);
> @@ -597,6 +594,34 @@ void udma_reset_rings(struct udma_chan *uc);
>
>  int navss_psil_pair(struct udma_dev *ud, u32 src_thread, u32 dst_thread);
>  int navss_psil_unpair(struct udma_dev *ud, u32 src_thread, u32 dst_thread);
> +void udma_start_desc(struct udma_chan *uc);
> +u8 udma_get_chan_tpl_index(struct udma_tpl *tpl_map, int chan_id);
> +void k3_configure_chan_coherency(struct dma_chan *chan, u32 asel);
> +void udma_reset_uchan(struct udma_chan *uc);
> +void udma_dump_chan_stdata(struct udma_chan *uc);
> +bool udma_is_chan_running(struct udma_chan *uc);
> +
> +bool udma_chan_needs_reconfiguration(struct udma_chan *uc);
> +void udma_cyclic_packet_elapsed(struct udma_chan *uc);
> +void udma_check_tx_completion(struct work_struct *work);
> +int udma_slave_config(struct dma_chan *chan,
> +                     struct dma_slave_config *cfg);
> +void udma_issue_pending(struct dma_chan *chan);
> +int udma_terminate_all(struct dma_chan *chan);
> +void udma_synchronize(struct dma_chan *chan);
> +void udma_vchan_complete(struct tasklet_struct *t);
> +void udma_mark_resource_ranges(struct udma_dev *ud, unsigned long *map,
> +                              struct ti_sci_resource_desc *rm_desc,
> +                              char *name);
> +int udma_setup_rx_flush(struct udma_dev *ud);
> +enum dmaengine_alignment udma_get_copy_align(struct udma_dev *ud);
> +
> +#ifdef CONFIG_DEBUG_FS
> +void udma_dbg_summary_show_chan(struct seq_file *s,
> +                               struct dma_chan *chan);
> +void udma_dbg_summary_show(struct seq_file *s,
> +                          struct dma_device *dma_dev);
> +#endif /* CONFIG_DEBUG_FS */
>
>  /* Direct access to UDMA low lever resources for the glue layer */
>  int xudma_navss_psil_pair(struct udma_dev *ud, u32 src_thread, u32 dst_thread);
>
> --
> 2.55.0
>
>
