Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796334985;
	b=GW+zvslafuwSAJCTHs37lhxPADLHLY3XayplZ0eVCk/u+8m683mUgUJzSJWTwAF185UB
	 gzr/XRq4GoGK0YkCVsImhSYa0j7smHEyk/f6sOShml1DyxM70pMXistxf5I73tohKL36x
	 18ZJimFmVzclhMNgCvvDuTHImWiFGKo8aBvE8Jj5GI9/snAzW6qymBl1X22DtweNO9frc
	 2aoMYwDUPo4FblhlIsJvzSadUe9khNR5Jxo1AA9x2FQSdrRUIPz5yjFjVjnXro2vhdRU0
	 ONarrGtQmIHFdt3Si8p2SvuTvcC6c8RjMidGXfGHndiQrK5M/W/zF+erHjDZl7b4eFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334985;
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
	bh=uQjXl6gYbhDXjNuWlVuPTZb1tmP8RYvgLuGdlIEAg20=;
	b=qK9H5nAaRl0EZV4a/sa/GyxoIIk+GIStiyRrw4fXvMNnZXjbVQUOkDSfBxgNBg20Rvqg
	 fbodd6FRjGlsY3DKu2XUTSqwwk+/XagLFiT3airmwqsHywfGs/4q7z/D6p3tm2rCE0/Ev
	 RgoOwNdmUmcFwe+uTPTnHOuaZ84CZcWuxDlcAY7ij9fZHQ1uKFBKN7KYdO1GWdiy8XaTw
	 9R5mTT2MV3bi4p0MQNQRi0siTEp3dNZD4GUiGbbqRiIauRtnbr2s0PA26uYa2Sigjt8c6
	 tLTHS2a0CMSYzPLqwKWMapxgkLl5pePt4+h+zKS5rqBqm+knq6t9d9t+DGiSVHtwPfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="RVC8d/qb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.22
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013022.outbound.protection.outlook.com [40.107.159.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D597606A32C;
	Thu,  3 Dec 2026 21:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D597606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RVC8d/qb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dl/cyAsRQD50fdbW894tQdsdRBPxcjWbX1/dCa/D2Ts5WhjvhgQ8R8ONPO6hyoxuIsPh0rWoaTwr7iSMY6oilQaz/rEo0/eKvITfQ24sQNTbDgdgrKIaLlUv7r+x/x3ovyi3a/rHDUOnuPI1N90TFzprynykVqIqMW8EspNeoY660xXeJmkd/iy+ThisymClbdBtxyONF0tVga0muNvylqKV9MVrG242WFjem9vQ36/hEv9Tdj9XTnkyoAx6noY2Bm9B1w5D3HXhWv0ML+dEyh54Ppw7jWCqlTa3Vr44iqIMWd8V/4sVK97njMmge2sKqVy3v0LsykQ+TGGXdWabOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uQjXl6gYbhDXjNuWlVuPTZb1tmP8RYvgLuGdlIEAg20=;
 b=JDTRquJtXh9aC4ZwEe84m07Are1E3KC1HYrGheyGcex2vuh+m6dJ/zzsRTsvcvbl67GMAOUQNGR2l7gvkXXK7r9dFwq/y93M926VQyft0XUeUi8+TWwDEkim1XsmmRKM2+JDUQ6Yh1JLbd3xp7XTQxUqaOtUI+/MVojqM2MUspPbYEt6+V4G6KPw/1oTPIwP4ETcCZULzFtTuGPvqXJLNy6y6J2+SGNCRXUXRjNBwvHCpa81jTh5O8nf3Zo8qxum6gi8lQIoEDNZELe9xgT247cjKEPuoaNllxtsuM31pCz9KbPO1/AGTb8ueTktCsqJlLKaesot+ObLeOumV4v+8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uQjXl6gYbhDXjNuWlVuPTZb1tmP8RYvgLuGdlIEAg20=;
 b=RVC8d/qb/F6kSiuVHQjmlduqlU4M9x/9H7DtI780wZ8Q//zYuiCr05jXs0GHdIzWse4uKhe98s7pQwnMDbvg82dZaqe70qNADYg+Ai6Yp1JJYcWq68MTlhOAGXMEaZDjDVMB525gm64F9w/2S/txDYe2QxF2fp6KVvJiPxb+ZnnKfuKW8k9ESSqhbB/8mfwblDfBPRhv+tE5f77yqy1wop0Qfuxbv2cl06WyehCK7gIFxYWcaex+tnMsYlqbjLLSFc+R5fyFN4vdXi0qVJG2zJfk/AL5d7tNX3EAkccceZ0KIfQYnm8n+4QLzHlR0RK5zXSc+kMR+YYvIRymM2L2Qw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GVXPR04MB10082.eurprd04.prod.outlook.com (2603:10a6:150:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 21:56:19 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 21:56:19 +0000
Date: Thu, 3 Dec 2026 15:56:12 -0600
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
Subject: Re: [PATCH v13 11/20] dmaengine: ti: k3-udma: move inclusion of
 k3-udma-private.c to k3-udma-common.c
Message-ID: <axHlfKg30TN48S0T@SMW015318>
References: <20261124-dma-upstream-v13-v13-0-bd4251fdc6d4@ti.com>
 <20261124-dma-upstream-v13-v13-11-bd4251fdc6d4@ti.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-dma-upstream-v13-v13-11-bd4251fdc6d4@ti.com>
X-ClientProxiedBy: CPAP307CA0003.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:3::7)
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GVXPR04MB10082:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d0267a8-d0d7-40d9-c0ce-08df51884320
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|376014|7416014|1800799024|4143699003|6133799003|22082099003|18002099003|3023799007|261022075727099003|10067099003|56012099006|11063799006|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261102130727099003|261102123227099003|261009223027099003|261009221227099003;
X-Microsoft-Antispam-Message-Info:
	UvVhz49Il5/8rFSlEK8lFQ7HihEnLwKRfB0Fteu724dwU0F/e7klIHVGWAVySR4RKqxPNf/1vUa1M3NSnLozlzMZAqGi8b1SitNGZTm84bzhxiUus02+9wKIiXqsnDBsHWZcGv6EJR5bSuKmgR0Afia08ShY7HjtiOAwYr/lhePL/T86bxQ4iD8CuD+n8v68EprnoH13j9uARhGPC8Erq0cFgxwI/yJP+XH+TZrDU3eY8jPk0US/3ggzSADKPgXRmekCah7J6ED7mFvn5iksDtn+o5G2b60N5aSMd7qCCwDgcgyknsgOg1i3mjKLC4IS3UMKqJ0lTfk61oKutplRd0epmU4F0zR+9x/gPkRMIQXO55LEZb4WUf283kcwudMS7OnhTMYR88ld15BlfsYvnQdBhv6D+mBMCJDaVPLn2yHtuDa9ffdNOqVZC3h5E4vB0xnTvzKtce76SqB52WtrL0gpTKlT6hmUzJCVef7UBcP3MKxTB38NzL4zvdRuubIbcAe8WmSv0h8AOseXTJXwczZGUbYVc0MLSOUs96rRXkW/KCNB9X4skt8LKeD5ZDFesOTO38FIoNVr8CMD5s2Q/pLUwB9Q2dd6ey8/f9dHX9BVsAvTGAsNSBVGAQyDktAjT1ghnwOiO69/r0ErADSwHsw+RD0vHivLde+WQOUfq/A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(376014)(7416014)(1800799024)(4143699003)(6133799003)(22082099003)(18002099003)(3023799007)(261022075727099003)(10067099003)(56012099006)(11063799006)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102130727099003)(261102123227099003)(261009223027099003)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IVTjSUuW+XB0A5c5sPYnqf2XGh2+pecEY+j1PG6OdHIuwT4goIjhQ0Nc9kKj?=
 =?us-ascii?Q?3MUsciGJuh9cLDOWZgxbSJ0hD3hMzpgqGFBXQG0IqGyWn5zf10CZyhj4KSl3?=
 =?us-ascii?Q?ascvPgTqxb8lF7jCl35iI/CQ1ZUKS0+tfYF5BF0pbP1AEYmQGtl7utOPWXM8?=
 =?us-ascii?Q?pnuFK3Y7vSWzlXB4HLpGduqQgXe51N96OMNB/TOMA09heZ5B2AsS0Hh4pt4v?=
 =?us-ascii?Q?w2FTrjhgx0P2maRGfaPEMSkAP2sLewHM1EFv+HBUFbwiXVcCE+M4pImU4oxr?=
 =?us-ascii?Q?T2v/pd+PvbUv9r5lt0uO/bqUuru+3BZxIx29BtcjZLetDgZEKQ2Fz9s2tDLr?=
 =?us-ascii?Q?gkziZNNL/j0Zr0IxqIN5iahkZEjx5c5M81vzJxSvJk34odViPnQLZ6uq0q+Z?=
 =?us-ascii?Q?YqFbyKtUB54ow1P7uginR+PeJBgDumMu1CEUM/En9X96zsQh/fCksk0dDLiu?=
 =?us-ascii?Q?AqYVOV8eY9IKKCqXEMs2QMPWjAHscXDNJI3nhrZBAMZbs+RZDJv/BekVhTZG?=
 =?us-ascii?Q?Fp46Qe5FAQ44zQS4WFUoK/YX9SSSsj9GtedGy8anfZiDWSpoHabORBpTJRpP?=
 =?us-ascii?Q?4KmaBQ1WE5nqsVCBmdW3r2u4feU2De/tKleqf17SJiOlWjKCo71OTfimS4Sh?=
 =?us-ascii?Q?ONFohM6naDg3Dzmhcpsqcx0os8ybPS+5UTlXYfYCpQKUAsxGkIe6VM4eWBAu?=
 =?us-ascii?Q?fokm4HCCL1H/p+FD97HDUCC17Z90x1vpf9hb1x9rdib6BfEi+bPdNQ6WOTtK?=
 =?us-ascii?Q?4pxzFz7nqnlTuQVk5zA3K7rngC/12upqJ6SHRgwakjT8wZWTiROY67jplPKF?=
 =?us-ascii?Q?fT+U1MuBsgeTowwAYhNLp1xJzkcIASCjIw3BYiEVONLNE1uRpgRun+8Gssf/?=
 =?us-ascii?Q?2BIhIzYUSBh0JKnhkIymIoGR3DQ0yfRvSXWliEZEzTNYRl6khTAJL7n2FLhv?=
 =?us-ascii?Q?QYiJko05hmT7UN7VJyEbRQ2MVymw1NCZ+7nITkWGqMQAOeZbdsdayX93QH7w?=
 =?us-ascii?Q?c+YMpgXTeHoSf+rxXu+JfZfyoMj7wydCEGvQJ/PvC/ezwH/RpqCYIHEVmHdz?=
 =?us-ascii?Q?rDy/eDkkbuVYdNjBxutJQELURoGRTLvheP9a/D3C5aB+T4/LftZeZIaRsbZF?=
 =?us-ascii?Q?hdA5yaWMMw1osPB3nSkZXXRFJspGdQG3XT8bV11BFH46MX+/mU3G+UOddHAS?=
 =?us-ascii?Q?70nHuTLLv3N/w7DhvYwQGbmLkjm7S7YQtQq2hFhv/N3itsDW8+o8/X5HzgNk?=
 =?us-ascii?Q?qPEkR/OxWLstngTZgTikzvea9pEZ8jLJELj5YZ3utwOan9tJ6bRFIU3BZF8M?=
 =?us-ascii?Q?87U3oikptUKuQbEsShCh2anbYX3drjy4xBOp7148hCs4E9aefAjXGaR/OYYX?=
 =?us-ascii?Q?xt7pVPA1HHUHVK6ThKBj3LFWaNgj8rKbLJSzujAWNRs7iJAPWvCmkWp9Bw/D?=
 =?us-ascii?Q?mGd0BPWW7ou9NOEyjl+TkTd558L/ztp06KnTRIPpMQ+iLez59EzFaWXTO0LK?=
 =?us-ascii?Q?6JuvBztPaQ8EVCJkytmw/XmLuAO48ghEaTOcBfbUjHEI9oMQt5FSRIls8IYo?=
 =?us-ascii?Q?+AcngtM9vxSjVFmpY7/yxcVBR1EOfZJJs5dpdDy7pVmClMw1273UIBAc2dq9?=
 =?us-ascii?Q?22mZQnJ7EgJpGtXhTlN3tJxl4hOPGtlqHT9k9WlRGqIk1mqjWQlIIJovLzY3?=
 =?us-ascii?Q?o+KzAlOAoDvStNqItkhz3pxX1kYf2xIOOKtfbqyNjgP6653PiwwIay/LeLNw?=
 =?us-ascii?Q?gG//mkpeilA4vYjT3faZqUuTWm7Mno2LjSxLbV4SZQxhpur1WcG7?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d0267a8-d0d7-40d9-c0ce-08df51884320
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:56:19.5662
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ss+T/eKJqRd+MFo8KaZnkK/sWV2fdB+vFQscHgQEaKuczRzQFn0YHmFmpXvkKYKRzL+dAho+dFi/IoTPL85OQvyglBrVb4sRTi03FFxhoW8DDUpDCmrVuG/f65Wr29dN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10082

On Tue, Nov 24, 2026 at 05:15:13PM +0530, Sai Sree Kartheek Adivi via B4 Relay wrote:
> [You don't often get email from devnull+s-adivi.ti.com@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> From: Sai Sree Kartheek Adivi <s-adivi@ti.com>
>
> Relocate the #include directive for k3-udma-private.c from k3-udma.c to
> k3-udma-common.c so that the code can be shared between other UDMA
> variants (like k3-udma-v2). This change improves modularity and
> prepares for variant-specific implementations.
>
> No functional changes intended.
>
> Signed-off-by: Sai Sree Kartheek Adivi <s-adivi@ti.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/ti/k3-udma-common.c | 3 +++
>  drivers/dma/ti/k3-udma.c        | 2 --
>  2 files changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/dma/ti/k3-udma-common.c b/drivers/dma/ti/k3-udma-common.c
> index 7c44f5dcb117c..ff5c9aedaecf3 100644
> --- a/drivers/dma/ti/k3-udma-common.c
> +++ b/drivers/dma/ti/k3-udma-common.c
> @@ -2538,3 +2538,6 @@ EXPORT_SYMBOL_GPL(k3_udma_setup_resources);
>
>  MODULE_DESCRIPTION("Texas Instruments K3 UDMA Common Library");
>  MODULE_LICENSE("GPL v2");
> +
> +/* Private interfaces to UDMA */
> +#include "k3-udma-private.c"
> diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
> index c5de54d2a24a6..8a8e2b5e0f473 100644
> --- a/drivers/dma/ti/k3-udma.c
> +++ b/drivers/dma/ti/k3-udma.c
> @@ -2850,5 +2850,3 @@ module_platform_driver(udma_driver);
>  MODULE_DESCRIPTION("Texas Instruments UDMA support");
>  MODULE_LICENSE("GPL v2");
>
> -/* Private interfaces to UDMA */
> -#include "k3-udma-private.c"
>
> --
> 2.55.0
>
>
