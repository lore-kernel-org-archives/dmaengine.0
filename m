Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797011030;
	b=Vaaeo3gUhxEhA4uIUHBA5NFGz0mw6uRShdCgM6B7ehkcWDGxnkGd55hh45OBmflvJwkX
	 8c2XmCtmxxRwPPxy7qi+//COrNAJDOLpx1SvpeRQ/hNEMJy9AbeHZ4WHpBtB0AZAA/yMc
	 fJgUtfX/23YPQbgujsqZiBgDERtA0fxZ8JOIDDE09UkvHexgWk1D1Wqw//r1ygHOmDX9p
	 AAtt9Yww72z6rJJOJC0Yp0CWWJ/YbYmB5pcTmN3OCIpl94JNoAhs35bL3qOxp3u4jNKDS
	 dBDYMqM9egVOJikEkpMRZPLupchbEK0/yfe9qWPVjEpbX70hFgdicmB9EdzrYnEBSmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011030;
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
	bh=qu0gElMD9pR6SSr1RhYkVfmWS+37tHSn4xHWuGo73nA=;
	b=EWIdqgRjW+qmkNW2+ePvnDuLIuV2zw1ol8EzdpQuxqyToGmACpwnncdSD8yIW6kJ21vt
	 Fec5YN4q21X8slLLqwcMehfZ/K2vuSEwo+x1CBPw6m8uVItq3f2bFHhlinGzAVHCp3fca
	 JF0boydv+BlOqjLC5svWv/j6IxtE/sQfeLy/UQOQbN6KCYm2kNRduedVw0ZTxx6sYVO7H
	 f9Mus5m6hG6wPtrkty0C9DKkS5UNGqqGpBZagBBIMsFaFYN75S6gQv7BcUAE4KikDAsvi
	 AWrx/gNxWMhDeW/jCBT5TmwGDKJsbWe8Sirw+57Xpm//+k/Y48cRa8J1h7XTQwzre8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mnvHfuue;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.25
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010025.outbound.protection.outlook.com [52.101.84.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00C5606A329
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 17:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E00C5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mnvHfuue
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WRmB7K0l0J1o3Kii5MaKFz9sHEndo4jesiugP10Gz7y2MM7/QkC0M9uOHwrqkI1CUgsK2B/D05q5nLuQRX8xBZ2VwjcvYKjGpIyGqSUmVFIqvv7XjZKvVgJu0MAEt0djOs3WXKkgnUNsY32h+1tVsdtZlT9A8ay38j+H5WoeqNOhgueG+vPOcH0ZaCZmarg3iUEPhZpzqNWxlQEYXihXXN0zrsi8d3wz/lZyqRxsRgBgaUdl89pKvEPKvncXUYczX9jlAIEWeSV08I/K0XyNHafAkbwfeOFJZnZDrNlnOYADcPNOMrexZXTZkURCGSv2DQ5/q8d1VHjXpiN5OlQRXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qu0gElMD9pR6SSr1RhYkVfmWS+37tHSn4xHWuGo73nA=;
 b=GmTLtzhJSfsdGZzLRoGXwp7AuLrLOORY/HSqzevF96djh8o/T0YZKX7p5Uwy+HzigBTratlml8o5DvaXBMBJwwHl1WuDJK70ibYiZRij2AKxeO4ygbvoMeDMY7DDj8CwtCWU9zu1qVEB76eH8pK4FL4rVeSH3DA5//XQmU3EnpnIuc7nNu7KnFqCYe8mI7FEcTzmyvw4v6xT8XOIfRERSwt0pbYTED4aBQED2DoOJF1W0M74SkVKZKAzDp+IUAswv/ZDSL6BWIUySePiNBd2c6Lrvhiws7SEGpqNVGoGCCPyI+0ktaNg9OJdsg3vholOT5Gf4iDS9W7C24QuKmql4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qu0gElMD9pR6SSr1RhYkVfmWS+37tHSn4xHWuGo73nA=;
 b=mnvHfuueAm7ZlsWXBZS4Lqkp+WaPAv4f6rU7Wv36aHeXaRxGOxd+BQnkZiRM8+6OuvzWYNp2841X710djAbMlOtiGZ1MZzviO9QZNHzWKmkwRbvdHlT9HrEoinJLArCto8jNVvZTnHnQi1aHDItIrNq8vMV1LPZsgtHW0ZweKJCvY1Kkvyk77AJxGlQqjJcv55DJvPHWmEN2NYpNc+J0xIvj9IICxrhwGvPg20eqP24/UMlU5v1m+JQI49aMYhFHEB+OQ+tSS5+VRRfMVqu8mPLwdXlBxLtPr9+Sy3gWYmN4bcrvUA1qJh2DbqjWjGy9CE11BuZqIODDN5eVGPTIZw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI1PR04MB7088.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 17:43:47 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 17:43:47 +0000
Date: Fri, 11 Dec 2026 11:43:37 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Angelo Dureghello <angelo@kernel-space.org>
Cc: Frank Li <Frank.Li@nxp.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, imx@lists.linux.dev,
	dmaengine@vger.kernel.org
Subject: Re: [PATCH v2] dmaengine: edma: update email address
Message-ID: <axw2SbmbiTHwuu5T@SMW015318>
References: <20261211-master-v2-1-75a3a23e856d@kernel-space.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-master-v2-1-75a3a23e856d@kernel-space.org>
X-ClientProxiedBy: PH8P223CA0027.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:510:2db::22) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI1PR04MB7088:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5b935f07-8a73-460d-9e05-db84ab726742
request-id: 406e7e55-bbac-46fe-f49b-08df57ae4edd
X-MS-Office365-Filtering-Correlation-Id: 406e7e55-bbac-46fe-f49b-08df57ae4edd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|19092799006|22082099003|18002099003|10067099003|56012099006|261021121427099003|261028144727099003|261021123027099003|261022075727099003|261102123227099003|261022105027099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	y+RCKtVLiozW5dQ1BE88lpmiY14EamZ9Zirbebj01OEbZPFYItFam5pzBlVxzXCqP2dZFfkGAgBYghFC8JMx+WZ77+YoMwyISfOMHIt7rtWkTNdjhFlE5bLckg5YSKMMzrST9pBq3VJVaCnXL/844i7+iR5faSx9ilI8Vo5/vN/nsJNdo6PrRcrnoPtlKGOiC0yzfj7eXpUrOuiil3+8NF2W0p9VyiuLbc4IYhTdwqnRcT0NJj2S2JWXS6A8yaEqB+u6+dEV/iMjp0GH7Cb2BB0aukwsfmsZ5K9tzHmTAwdJkjh8wH5KPQEOUT9TadEYB1QvFQ8PqMqMztPBRmWytSvrT4Qy0UUZjwzusundHMPfhk6WaNwJguueiEeICVmNCGpV6lDSToZoDvIWLsCJ6V4mvilPM8ebNQBBMBhglKL9jN1hnCwmWFmpYNBGTabsKW5BqwEMHC8ehmEseFffCZ2eXAsGaV7+hK0ZxCAX+EzHviY65AwHzvlWWsvIFDTD47epAxTgjbqQBRFQiMrvnVJzeqqs8EBD1k+TSl+rcHffYTedVsGQ87FPjbNidOuCxSdDbzn9Ae7mO3eWoikRZvi50FsURHOGr3N65SPS4YWjViiIgZ2tUuJ78Yb7xFIA
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(19092799006)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261028144727099003)(261021123027099003)(261022075727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hRcOOtPlgSeKrOb9A3myJo6Wamzue2nVxnKeS0WJJpxLGsRpa990DCIm2ajh?=
 =?us-ascii?Q?6qU1zpWyZTBqtTTiKwyNEmd1BySIBp5EnJyYBMRd5F8KEr+IZ6uG7tFDn03L?=
 =?us-ascii?Q?a4tpwBHIKeac2JHl2UD9Mo9KELElBtFaafd6maOPJDV14J90/+twMhxH7Z6Y?=
 =?us-ascii?Q?zOYD0B6c38nC9ZJTgslgBAuWFtdMfc9dSVuoAkkZ77Prxd5MMRUS/tsscxJs?=
 =?us-ascii?Q?5NG1AU4M7lBrN2ddhlCMPJADa4YH2sEKqT0OykV5rkSAMHqM/NP8xuoVHljR?=
 =?us-ascii?Q?FxxwbPkXtx7ZoYSc213vQZpWf0b+4mgkBX90gOe2+1Hqz/+1zV9jghZPul1K?=
 =?us-ascii?Q?hA8H2wJzlENX0YUA5TFCqWiouH1sWJiBkd4y4sAfzNWCmA9Y0tanC5XYw1u2?=
 =?us-ascii?Q?/kt3/Air05RNNkU+bn2Cqs/iB46kZag8uIP/PxxCOZlQmQsoKvNlVOeoHSle?=
 =?us-ascii?Q?HkWe0aHFG/upWfIPpGXRbUYDvjsHlw+03oJCDsKzOu++XqhbCyLe8ThYTQSH?=
 =?us-ascii?Q?xANeYJ7iXuYCTTEXBrtxX7tAfsWF68G8/1Vpn/ycqOV0LtJ3DokXO8Ti7n55?=
 =?us-ascii?Q?C4izvPAQU/61abkT5hEIbdXg5fRsnF0sEgtFjaJpRBRuxoTbCW2E5ZWiZRLm?=
 =?us-ascii?Q?U7cF53J3C3JGQwgklkS7snBwtkBfJFl+oUL/0GWgR3hb1OeRTJXP5CBKHJok?=
 =?us-ascii?Q?492G0s7UulowGngtqa09YnlHTAQMH118GD3iSstGTGzprBdVpOR+BUZLwGru?=
 =?us-ascii?Q?JaJ2LVYgD/PWZwAAAWp+lb6el4laMmXiyKEpkV+I0TDN0pGzFhwuQ+p8jFYo?=
 =?us-ascii?Q?aKT2SiWHh0pbMMmwgGL0rAop4Sy4uCFEcjyaUtQbFYvu92IVf/jG9AsrB1HZ?=
 =?us-ascii?Q?0sqR8caK0LRgPiEoWd40T39Kqkk7evWdAYfG7Opoqa2TZf0UUd/WgFsDCuat?=
 =?us-ascii?Q?rT5nUU9z5GHqot4AqAveYCVDh9/Ui84Gv4SFl9z1K0IINdrSAfCm0i0K9Mpa?=
 =?us-ascii?Q?tP30wWcG7WE6OMzu/9kQq3cSEfWqhSVae4ERlKipItktzmAiqrskmHgh5lS1?=
 =?us-ascii?Q?s3fOHw/B5lEBjhQOjzvSHPJzXkZdvi4yr7cyy1Id7gN0KV0oHH+ulkMkjbNa?=
 =?us-ascii?Q?wv+6YRh1aOX4xrddcEBTcSLL2oURG4U/uxeRN8RBjEHvKjQlg9ow4j63gr7f?=
 =?us-ascii?Q?EfupO9PzuoyIp9/6o97tJphEm14vyj7PjlZZsTp+EtFXwELS46R3binFXoX/?=
 =?us-ascii?Q?sLHY7VmmijePjpTl7/D2Saf+9BuXkoBBmR8PhyjwE5dSS7OaljQ9+yHi3ON+?=
 =?us-ascii?Q?kqP/SodKKCayTMgr7huXlWZb4QJfwvjp//99/PQODrI6Qoir6+ZM5wGbxPfW?=
 =?us-ascii?Q?IE77qtqPU9e1O2yIXTI1D4/68zVvLBZmlPLx7Ltj95y7vay/F7Y68w2SLQxm?=
 =?us-ascii?Q?VwnKG9tji3ZF57LLpFVKS5X6h+y8xOKmNrgjm2N5vBmrsqwHPhloz8tK4uVk?=
 =?us-ascii?Q?nBx+IglReYgolF2MosVnp6jZ5L+g+b+4ZcIlNCNKZmlO1H1/rycwl1GbeB93?=
 =?us-ascii?Q?eFYekgG7abUK80ymnR2B5Qsh1+6duyLOXeiSNsmrXetnrUJ/EcETlOWStBGN?=
 =?us-ascii?Q?MNRlPHPCzh0lMkVBeAQMlSlt2sgD31Bu/BbxGuR7ORyqaTm9hloC/9gQvrgG?=
 =?us-ascii?Q?oEgj8xAU1/gqm1gEs4DAiUSTy7JgbmrSIL3lFL4hOYFXpSaCoq+nXYpDF6VP?=
 =?us-ascii?Q?lLSImucLFLc3bQiHHYjCOwz9/j5dn8hCnUkLw31wDGGRUxP36FHo?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 406e7e55-bbac-46fe-f49b-08df57ae4edd
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:43:47.1281
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5vYzUekh0c+OlkSz1A6jIDdJ5zhhVt88hW3f4mVbl4x6M8sefUQedj2scfakj56FZPeK98ZLg1iWIn3/CLackDjywjGIu9TTqVPrJyu26LtQ/qaXYJkOQPj2GXJOc0vs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB7088

On Fri, Dec 11, 2026 at 06:40:58PM +0100, Angelo Dureghello wrote:
> Company name changed from Sysam to kernelspace (all minor). Updating email
> address too.
>
> Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Update company name and email in same lines.
> ---
> Changes in v2:
> - Copyright reverted, no relevant code changed.
> - Link to v1: https://patch.msgid.link/20261211-master-v1-1-b489f1181e50@kernel-space.org
> ---
>  drivers/dma/fsl-edma-common.c | 2 +-
>  drivers/dma/fsl-edma-common.h | 2 +-
>  drivers/dma/mcf-edma-main.c   | 2 +-
>  3 files changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/dma/fsl-edma-common.c b/drivers/dma/fsl-edma-common.c
> index 513b0f4e5be2..a5565846b5dd 100644
> --- a/drivers/dma/fsl-edma-common.c
> +++ b/drivers/dma/fsl-edma-common.c
> @@ -1,7 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0+
>  //
>  // Copyright (c) 2013-2014 Freescale Semiconductor, Inc
> -// Copyright (c) 2017 Sysam, Angelo Dureghello  <angelo@sysam.it>
> +// Copyright (c) 2017 kernelspace, Angelo Dureghello <angelo@kernel-space.org>
>
>  #include <linux/bitfield.h>
>  #include <linux/cleanup.h>
> diff --git a/drivers/dma/fsl-edma-common.h b/drivers/dma/fsl-edma-common.h
> index cbb077e98f55..64ee450bd7a3 100644
> --- a/drivers/dma/fsl-edma-common.h
> +++ b/drivers/dma/fsl-edma-common.h
> @@ -1,7 +1,7 @@
>  /* SPDX-License-Identifier: GPL-2.0+ */
>  /*
>   * Copyright 2013-2014 Freescale Semiconductor, Inc.
> - * Copyright 2018 Angelo Dureghello <angelo@sysam.it>
> + * Copyright 2018 Angelo Dureghello <angelo@kernel-space.org>
>   */
>  #ifndef _FSL_EDMA_COMMON_H_
>  #define _FSL_EDMA_COMMON_H_
> diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
> index 77a73cf679e1..3d961cd52132 100644
> --- a/drivers/dma/mcf-edma-main.c
> +++ b/drivers/dma/mcf-edma-main.c
> @@ -1,7 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0+
>  //
>  // Copyright (c) 2013-2014 Freescale Semiconductor, Inc
> -// Copyright (c) 2017 Sysam, Angelo Dureghello  <angelo@sysam.it>
> +// Copyright (c) 2017 kernelspace, Angelo Dureghello  <angelo@kernel-space.org>
>
>  #include <linux/module.h>
>  #include <linux/interrupt.h>
>
> ---
> base-commit: c283b6cbdd9cc1c8e658d629297abf7a8a309273
> change-id: 20261211-master-d2cde3996407
>
> Best regards,
> --
> Angelo Dureghello <angelo@kernel-space.org>
>
