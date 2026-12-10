Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796870741;
	b=zZlj/Vv6BHujOypnvytHIX2uHtNJd8UOqtj7SXspThERnlCQRPj8UgvO64iiX2LXGC6K
	 vmCLei03tRSfIW+BNLBtKp1dkkzosgnxtM5A4nZHpyknyGnVx8JSX2T4aKsWlrtjCeHr+
	 UjPr/DPippUqR9Xr7C7/pT3APC6XbNCkbilKXiBMD3aFwBhaQy5O6d/+LjqDUZU8HUBpg
	 jVr30EBoBSxwkb0vD8IvpQa40AYWSD6//A5uYSMXutL2jdnH7qbfzJa4C1ojnJFVZ9mLa
	 T9+OJbKNeMmZ1xZHcabEBjPRg/MF4A9MF6QzkeRBlUoLruBCzYkdtZ7Pf+hm+jCQn0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870741;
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
	bh=O3L3pj4nS59iK/AFAceqDBQSpR4zJvWYxWJHR/9xU5c=;
	b=TUFv+mj61kV1zHCE4ishPBnwUiPT2y6hmr1RSWiI+F37inL8ZhanmQ3ZIrrzan2tFMba
	 xFbnsfRhP2R8wKjvWd/G52dO1nNHqNrjtdOQ8694cUPIwYFLSmWOMJh53nnvniSl4gNEX
	 7u8QRgVGJNvSV19X8QNs9M0Skevhro/GzV7KMVfMqFfG76egC8q1lAzEb1V2p81DtPpfT
	 YckVqaTxJ6Z3W/+qRB0g95PU771Nx2cQp0nEMVCIL6XnnA3RKKxaMTM0uqh3Ug/hXdx2u
	 3r/4ZultzodAfL8eWcQT8fiMwKPrRk+c2EJavTcIcFB8iTHTd7tojnLptP/eS1Cb92Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=IfAxSi2m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.7
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011007.outbound.protection.outlook.com [40.107.130.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9E9606A31D;
	Thu, 10 Dec 2026 02:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E9E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=IfAxSi2m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bIchno2ZXXUUlAFV28PkyUL6Po24UW51JG7de1L4icNviofmDs7mJesNY7bvDAAwud/J2wu4Ruloj0wl/pwyhnMjerQYhjSOtoCmEee6H4t5JVN8VV0FVLDvjd0BooAMLqCg95BzixjW8TKRysAVMopOooxuZHIr37FQBwWAJVFyKR2RT+Z/teJIzeIE9mKVUNrgXF02lF12f9nr7dVgEQkYbMs2MX+N7fK4PlYIxWkchIVvGnxaxGjH7ajSk7bheZCdlRfzKQ4NSOQYk9xHmK2fqb0xTVEyVPRrbG1Zqtmj0UVcHqpW6Fi1MpO6byDcvdLOEEZ1teFyRpe0BUZs6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O3L3pj4nS59iK/AFAceqDBQSpR4zJvWYxWJHR/9xU5c=;
 b=DztUUHhTFPg9Sscgwc86q9BAJ7/AawZsIhJzVTd4rYRfHwW5Vt9gwQZrvCMW+JxxAl8drnSESoT6aJw0wrRJdQmXOZTPUvc/FsHZo8lMx6YOdKwg5CPxxjLvZU+kR2YXJkwLsg6WRAVzyMpAPRD67lvEUpXTLAi4ZZItDTCEI/6dFuq15lEF+Pkka4E4dj22I2c5UKO1TO3A5io/n1X+5Ef2TA3U1xJ9w1lJ354XiJaXjvpRZLCdv+fr9PIDGlvFl9xIcXjfDdYmNhe9OZpNzySdbF6dCZA/nMCmoGvadTXa5KIj8zqSW/ySQQcqHGpowm7hwpogiUs2gRpFkH1i8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O3L3pj4nS59iK/AFAceqDBQSpR4zJvWYxWJHR/9xU5c=;
 b=IfAxSi2mE9pcpdwF/7N4LH9SI+F023L0gVpJ2OoIGZQ+tth93HY+C3BpQ0n50CyKrwq0N8pBAS9BeqAbBWoqjNz0cCvgc9rbapzMl8C2rWSdIPA0tniT1cn49+7xE3yxgl4bQp68PCou/vX90lbjrrAWKhDWCSSQrZqwgM5WmNszrfLNNy756Ao5CEE6LUsNUsT/XOY1l9B4heOAkTQWjtrjtFEkbH3iLofqh43Qpyj1zfIZilWiusviHMsXmjz8TXXvdrxZ/vja8gG6Z9b3XqJvZvCqxEbVjKKVKeJh2h6tf/V3R//0Vn7xHd230JxPBdEHr+foJNvmmjwRIzTYhw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8605.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 02:45:38 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 02:45:38 +0000
Date: Wed, 9 Dec 2026 20:45:29 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Baineng Shou <shoubaineng@gmail.com>
Cc: vkoul@kernel.org, Eugeniy.Paltsev@synopsys.com, Frank.Li@kernel.org,
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] dmaengine: dw-axi-dmac: configure memcpy outstanding
 requests
Message-ID: <axoSSTpBUoM1S0sA@SMW015318>
References: <20261210023150.2809716-1-shoubaineng@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210023150.2809716-1-shoubaineng@gmail.com>
X-ClientProxiedBy: CPCP307CA0001.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::11)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8605:EE_
X-MS-PublicTrafficType: Email
client-request-id: dd8235d0-c2d9-49a9-affc-c5c77bd7ea8f
request-id: aca1a246-b27b-4fcb-7258-08df5667ac04
X-MS-Office365-Filtering-Correlation-Id: aca1a246-b27b-4fcb-7258-08df5667ac04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|56012099006|11063799006|261009223027099003|3023799007|18002099003|22082099003|261021133027099003|10067099003|261102123227099003|261022105027099003|261022113327099003|261022075727099003|261026140227099003|261026121527099003|261022115727099003|261028144727099003|261026130827099003|261026135527099003|261021135927099003|261021121427099003|261021130227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	A4D48YmPWmNnNXtfRwUQ4heqkhZxFU8b6wF8yTAK49cRJTyA9bj5wydKeyqFAmVc1BlM3AEY9LczYiKmIJdPoHqexzPWHk+q0TQ1xB3G7n7jp5Ky9FQ1zuwMoJowOT1s7L2QxWO6ArRQRhX2+THvrhBTqKRvaiRoNdYxbYtsgBxWX/8bYpY8AmF/+sFJ2dJ8Xr5Jjw3o6N0zJb+xoqnry5DENtv1sssUhLyy6m2ChjpOiVse34bCU4Rb2fT2GZfvDOXS2uEaYao0hMR9vesh5aT9gT5ejkHf95h7PDA5ZBgqqQHXgaQ5/eZ8aRNMCVqh8GoxsETde5SwwKW+usPdralXOHRCifQnx60Ry8S+EY0Orqfc8h5tNGFEAcZZuoDBJTmiL2SGGI/5h5WOjN5ILus58NHcvg2WCM2W6558tuCdGIuq5N+blXEKPF9b5p272KF+6kH90VgTCit7BrFGkTqomf5OGiOfwI4z9+JdFqQDCkpLGXAVP/40ev6KMJnWLHfc1F4gG7mKjv78CLnogEpveEEIfg3nEYsfAR+9XA8QPtJLHcKBIe+L0LImLi7MG8Xz1q+GWKZM1vKanPdbMVqvO90sdl8EKTeiKCnGmYaBDSBPj9IkhUdxjZxqxGqNqMRwikqukQ95HVXViV1x9kwRN1RCnqNZmbluHBzq3Wc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261021133027099003)(10067099003)(261102123227099003)(261022105027099003)(261022113327099003)(261022075727099003)(261026140227099003)(261026121527099003)(261022115727099003)(261028144727099003)(261026130827099003)(261026135527099003)(261021135927099003)(261021121427099003)(261021130227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?AMC4iVgmnya1Kh+ueC3ZjFK8jmXq2BIyT6uVDuVl63yzEfx5FgxB96V/SoVt?=
 =?us-ascii?Q?KDjicyUvRCU0fyg9wHLo2Dpa5R4w0i0cX/g6ToWzYujbvkClkkQvKgqO63rI?=
 =?us-ascii?Q?kbdTxGKbwWU5lS52UBJ27mrhVFOLFgWFI0echal9Zo+T1KKSO0YxONvMp9f2?=
 =?us-ascii?Q?6a3Qt8uZVm1KxoZP+o9ZVK6zczH2YfVTLI49bvNLhV2kJxIH7sF31b2sOjEU?=
 =?us-ascii?Q?Uswykh7gymJw4H7SWZvA1mNnl8/WnCw3IY4NXCbkV2nh6N7+CJ6qQ6sgfgpY?=
 =?us-ascii?Q?RZYJL9eNBrh/6Cg5l8Qro2uELMes0Ea20LesWb2GYWndv2zNMR4xYxpZHJyC?=
 =?us-ascii?Q?rLPz5g4j51amEiXOf6pRHAGQrbgVfZmyBu9QAwKBoxKBLJexra+uN3zjDe/r?=
 =?us-ascii?Q?8dLZHef1xMMOAcxw+xsf0wVcrnIiHTDZ6FdlYa5hP6WwJmpIS0+ZdEEMsD8T?=
 =?us-ascii?Q?yAHcD0B5645CCDl76ifbYILexUQvplGe0kVdf7N+BhegXB3urHsaDJfbCuZu?=
 =?us-ascii?Q?RUSJNRBySyLlDyIksmJzonSx6S02sMySjsi0NN9y6xGai3ew4MMxNnHSAlNH?=
 =?us-ascii?Q?kMTqMrYcH2N27BDN7Uf+fXQLmMZ3mZyMz/I8V6W+IBaCKJ30kqeQsosRy4G4?=
 =?us-ascii?Q?Ipt/j/e1o9oydDXJohpRYcjxBNAz+SFaQXih8vrZ5nO97GdYkbtRfHj5joeO?=
 =?us-ascii?Q?jfMSANxIZekvtWOid/bFCn6BnXgwWbbLMblOV6GFbsuc32hRtSxtmv1h5i4+?=
 =?us-ascii?Q?yLB8GcnVyKTmFgunWKVOImrqaIde6Yy7khr05c9b0XpdGMbyGaUSh0Jp308G?=
 =?us-ascii?Q?ore6OgOLW6hzsLXp7By96cD3hAS5RCBYmxU0g6LtMXmaX1NRCbdeXWU3GfBd?=
 =?us-ascii?Q?WZm1SP6DcOyfuQrjaeK7B6hxjcwjn1AB0fnn5beSyn6vfMoMvLeLHR81Yp5O?=
 =?us-ascii?Q?lPaQNpCB1/1dFl9HQUZHse/nKZJRmTIR8zoRA67ekmoNKigDBq8atkBqXcS5?=
 =?us-ascii?Q?thAemuxJo1z/nqr6na4N3kkUn6wKr5aONSvayvmucp971PyHStyxFR+ikiFC?=
 =?us-ascii?Q?sDcNwru7B1wfLUpByuuYx0E46hCYd2AmmaBcZxtmXHU6pJ9cGOCJ+CX901rg?=
 =?us-ascii?Q?ydhMYLixX+DCbo4gM14Vx7DBzc1+pJBC9vXWKaVBHlCQ1QxmMn4/GuSjuQyK?=
 =?us-ascii?Q?Nf7gh+XSwwJb40c3Nier9qzKEobncTRdh0DHK73cUi0wwAHFSrfqY+ph7+69?=
 =?us-ascii?Q?ie8obI2z/d+ICu91A1iGQQE3g6JN32wZVwV3Uw8tfselE4Dc13r2iGVIbZs+?=
 =?us-ascii?Q?ofmiU+mIso1zkTgRd+lVMytsTJvsUjWoNkEOwE/H32dg/OeNhK8d5wxNElLy?=
 =?us-ascii?Q?Z5vtUHalVdibb6+q/iKZJavuivZV7Gv5in5SWjUVXG6KkRLnoNIsY8eyelxT?=
 =?us-ascii?Q?T5LKhyD2xCKTg2qCr1b2Okp4fx0y7kQN7XLVD/Bmk8wf2zl+JwrYGjILWVTN?=
 =?us-ascii?Q?gPMFkvj9LyBRbL6KwWqNxTY044JIMORlmA2jp5P9OgRx2zv6UEHt7L1VYwkZ?=
 =?us-ascii?Q?NeDvqyWZEqOrP3TX61Ry/P6nHYJMiSvM55779z5VpMtRUihimPYJr4idZTvV?=
 =?us-ascii?Q?u6c3caJeZaTlSp8/nBQaxSr5nIt4SBKAByuRMlHipwoW1tL70cO1BIWdppYa?=
 =?us-ascii?Q?1cECbiN8De7Y4PbBpN9ojyemBXeftxspRscLRqbQ+XgXghThNm5Fa47yzcm8?=
 =?us-ascii?Q?5XSr80YLNRtV8crt4/0kwwxmha3QOjYI4S//UKRADMZ2Jz7y7T/r?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aca1a246-b27b-4fcb-7258-08df5667ac04
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 02:45:38.0525
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8fnYHs5G8ArObgtikPMGOErVdxcXkuCZchW/qhLP5NNgkfGiWvQVdaUDiRQxwtJSd/jLR7GvplrnLtL9H+yfGHtJjvnlOvHoCUAgaOB/LvE79ug8HqOpLBFOznVR7eVj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8605

On Thu, Dec 10, 2026 at 10:31:50AM +0800, Baineng Shou wrote:
> Add a per-instance outstanding-request limit for memory-to-memory
> transfers, programmed through the CHx_CFG SRC/DST_OSR_LMT fields
> (count-1 encoding) for both read and write directions. Peripheral
> transfers keep the reset limit of one.
>
> The reset-equivalent limit of one outstanding request remains the
> default for the generic SNPS platforms, with a slot for SoC teams to
> raise it on their specific compatible.
>
> X5 DSP DMA (405 MHz, 128-bit), 4,096,000-byte copies on channel 1:
>   outstanding=1: 1175.693 MB/s
>   outstanding=8: 2960.436 MB/s (+151.8%)
>
> Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
> ---
>  .../dma/dw-axi-dmac/dw-axi-dmac-platform.c    |  9 +++++++
>  drivers/dma/dw-axi-dmac/dw-axi-dmac.h         | 24 +++++++++++++++++++
>  2 files changed, 33 insertions(+)
>
> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> index 940b196b69d1..5cfaf7adbf08 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> @@ -122,6 +122,12 @@ static inline void axi_chan_config_write(struct axi_dma_chan *chan,
>  			 FIELD_PREP(CH_CFG2_H_HS_SEL_DST, config->hs_sel_dst) |
>  			 FIELD_PREP(CH_CFG2_H_PRIORITY, config->prior);
>  	}
> +	if (chan->direction == DMA_MEM_TO_MEM) {
> +		u32 osr = chan->chip->dw->hdata->axi_rw_osr_lmt;
> +
> +		cfg_hi |= FIELD_PREP(CH_CFG_H_SRC_OSR_LMT, osr) |
> +			  FIELD_PREP(CH_CFG_H_DST_OSR_LMT, osr);
> +	}
>  	axi_chan_iowrite32(chan, CH_CFG_L, cfg_lo);
>  	axi_chan_iowrite32(chan, CH_CFG_H, cfg_hi);
>  }
> @@ -1518,6 +1524,9 @@ static int dw_probe(struct platform_device *pdev)
>
>  	chip->dw->hdata->use_cfg2 = !!(flags & AXI_DMA_FLAG_USE_CFG2);
>
> +	/* memcpy outstanding request limit, encoded as count minus one */
> +	chip->dw->hdata->axi_rw_osr_lmt = DWAXIDMAC_OSR_LMT_1;
> +

It is default 0. where set it 8?

>  	chip->clks[0].id = "core-clk";
>  	chip->clks[1].id = "cfgr-clk";
>  	ret = devm_clk_bulk_get(chip->dev, ARRAY_SIZE(chip->clks), chip->clks);
> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
> index d8dd07efe60f..3907d0f5ef80 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
> @@ -30,6 +30,8 @@ struct dw_axi_dma_hcfg {
>  	u32	priority[DMAC_MAX_CHANNELS];
>  	/* maximum supported axi burst length */
>  	u32	axi_rw_burst_len;
> +	/* memcpy outstanding request limit, encoded as count minus one */
> +	u32	axi_rw_osr_lmt;
>  	/* Register map for DMAX_NUM_CHANNELS <= 8 */
>  	bool	reg_map_8_channels;
>  	bool	restrict_axi_burst_len;
> @@ -287,6 +289,28 @@ enum {
>  	DWAXIDMAC_HS_SEL_SW
>  };
>
> +/* CH_CFG SRC/DST_OSR_LMT fields: outstanding requests = field value + 1 */
> +#define CH_CFG_H_SRC_OSR_LMT		GENMASK(26, 23)
> +#define CH_CFG_H_DST_OSR_LMT		GENMASK(30, 27)
> +enum {
> +	DWAXIDMAC_OSR_LMT_1		= 0,
> +	DWAXIDMAC_OSR_LMT_2,
> +	DWAXIDMAC_OSR_LMT_3,
> +	DWAXIDMAC_OSR_LMT_4,
> +	DWAXIDMAC_OSR_LMT_5,
> +	DWAXIDMAC_OSR_LMT_6,
> +	DWAXIDMAC_OSR_LMT_7,
> +	DWAXIDMAC_OSR_LMT_8,
> +	DWAXIDMAC_OSR_LMT_9,
> +	DWAXIDMAC_OSR_LMT_10,
> +	DWAXIDMAC_OSR_LMT_11,
> +	DWAXIDMAC_OSR_LMT_12,
> +	DWAXIDMAC_OSR_LMT_13,
> +	DWAXIDMAC_OSR_LMT_14,
> +	DWAXIDMAC_OSR_LMT_15,
> +	DWAXIDMAC_OSR_LMT_16,
> +};
> +

Needn't this enum, not additional information by enum.

>  #define CH_CFG_H_TT_FC			GENMASK(2, 0)
>  enum {
>  	DWAXIDMAC_TT_FC_MEM_TO_MEM_DMAC	= 0,
> --
> 2.34.1
>
