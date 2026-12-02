Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796252338;
	b=R07IBRv2j8frUMOlwfgrVFrl3ZmlVwy3tM2Qn588CPn6FnWODyq2MQ/6bN/qUULl5Qm4
	 F7MTA3Usfn6GsfwelPdKQSOPq9xRHx8kV6tK5MrXOPm/HNpN/SvHa38bQ/QcCblCtl9w6
	 b670/7OMRLwdLLZZ3ZTXIPU+kClHg+gpW9RYTIWc2PIi4SYlP78/Ucpwr93r6nrWUv+ws
	 npPseBmcn3OgFI0WPTWxNQzllk8pRVPDtHh+Vxizewo7g0fSINvAzKGrKuQfF/6qI7GVv
	 R6IbkS+rVU3MuxUcMu0W5FrsXkOnoVKHFjRuQinZqMvbckd3Sa6xbsrPk6IbtJCvLOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252338;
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
	bh=OTjUohRkiijBbjl+U06qN/PA97uDZSpK8TNExLTJkPY=;
	b=AJROIdPy3zSuJilTTNIqfDY9Jx6Qd5mHMVOBqpBNUrUlJE5UN0S6Urj0rvV8GVd/awT7
	 so8PweLe1eMnmz3PJumOY+fsdDAGT+I4chodc2nCDmndBeOBJCfwJ2l8kgxYjp/Pgcy+H
	 O7bO05ngBA8eZOAaX3qcrxNwp1WZLSSN/GBzm1KRAADeoU156ayLcLduhnmSzGP5wGb45
	 a9bjw69PBfzSFXbFz0YhvsLJk6zse49YeEIzLTomfbJ3Tte5lMLRlv191Fev59UsXrs/F
	 VLlE+3FgRq+uA5hMIOOUDfMhY0WRuadq3jcQGfEojk7x9G5SzQhXGnwDZFFyvjMy8ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VKhIab4p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.68
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013068.outbound.protection.outlook.com [40.107.159.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B46606A322;
	Wed,  2 Dec 2026 22:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B46606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VKhIab4p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EW1r93JotU3WkgRoE/9d7PVFbfksVecPlrrElrYbHTCO0Q/P7vSWevK6HaGHzqHFOfKpBld7mXHPXI9hl42aXd7XUtWN8kkNjQNuDeI970GgRIJY5V8VrgooigkmkMKSKUJxRDul5kg3hLm+qAcIJJlhkbW98HZVUa3iUbUUAVP45MFuNz0g3PvCoY/Bweq87ETY5ooP4yHXhS3Ydka/MI5sA4C50D7FE+g54OIIhiXcHndWB61GPWJxMCSUBkxMFUPNaLH26oacc1GCJxUqxi7aoPy+e7vpcl21qu5hppm3hyrlM+vHVNT6u9iymKgVEUtdNlKZ2mrSqs2Jaz1TGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OTjUohRkiijBbjl+U06qN/PA97uDZSpK8TNExLTJkPY=;
 b=tiKBMHPF00vfzsWM+7tiw66809dPTIEatmg/x/WvB19oPvOwHN8UUAdFcsiK0A/Zd7TemrUN25TtfP1uGvg8zl5umSRciBtWBYyRkYHcxfU+E2gV8LS55wK+vMrIfa3ADOBI4+JDWAfKw2NKHQUv3/rkEs9S/75VKmoNsnrnJomsTZrQg70LWug0gdLXIK28Ac6XmIdCqrLF0EQamY7OBq8Mh3Ao7WSn7xkEHB8lkTh5PQCKkTYRwufknZtPtrK9bD5zftqHonq5tAgaBVGvodit2cysRxnJxieYiqU94dLQZ/5W2/vN0dZ+X6cGfHWnxGm9b3djUcZMWENx0/ChWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OTjUohRkiijBbjl+U06qN/PA97uDZSpK8TNExLTJkPY=;
 b=VKhIab4pjcqF/WJ4JFd4ddevaLj2MUARCa7dWjFt3jABbxuHnfqPzdRA9NRukhhW/7uRrrxIaZtzVQvdFCE3yedF8HWMy5Z6rJL3qnmohH4P3czml7TbmBlrzPREFjPvqQHl5VlsleP08lx4DxqqHfFEFmu3M2uQdLZ1oizyqhIYSMzU0AcV3ZtW268Rfv0WQTaUrX88QU19AH2sY9ig7jF5hKFjiaMVEtoJoXWjfCM6+DGcx9tB1FyVQWfLIDAW/hDbqJdeVosfkEuR3DtmoWyKS6qfzFLTrkbGLXSg0TEJ8KIyU0OZBoD9VEXu1IaCW0eRHMzEAWUvaS14SqZfxQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MA9PR04MB240464.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 2 Dec
 2026 22:58:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:58:54 +0000
Date: Wed, 2 Dec 2026 16:58:41 -0600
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
Subject: Re: [PATCH v4 05/28] dmaengine: bcm2835: Support dma flags for
 multi-beat burst
Message-ID: <axCioYSJjW4EAXd8@SMW015318>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-6-andrea.porta@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-6-andrea.porta@suse.com>
X-ClientProxiedBy: PH8PR21CA0011.namprd21.prod.outlook.com
 (2603:10b6:510:2ce::19) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MA9PR04MB240464:EE_
X-MS-PublicTrafficType: Email
client-request-id: da1f69f5-e80d-48bc-828e-985bd86f025e
request-id: ab58371a-6802-470d-c8c5-08df50c7d693
X-MS-Office365-Filtering-Correlation-Id: ab58371a-6802-470d-c8c5-08df50c7d693
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|7416014|376014|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022115727099003|261026140227099003|261022113327099003|261026135527099003|261026130827099003|261021130227099003|261026121527099003|261021133027099003|261022075727099003|261021135927099003|261022105027099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	0/sRoD+EfIwwVeBp/NGmXUEXhx2VpeEPrJeZItbeOshl5BmszG0tZSMExSXl2tqVV4/lmVWOEQKnoQlHlYApF68PDssbnD7sxTRrTL4Fk489rfYVpM+kt1pjR6kwdnk1guEZd9aOClPsPJnnhMtMAUW95bino8rdwn2QKNIz/7VTV9oxshsoSEgEOeflc7I6h5/lUdLwByr2v5VYXQCpjx1hYFKntylo7yJY4pe6xLeVUHAqVSjm0ebVvDPjCzCL/q+nJGaXqzYYCB4WwQn3UXb0OnXo6jYpL3AAZ8ycIZ6hn8x99cama5Vs3wZ+AVZHbztNjDV9TIxbGPlnRUcWvHZXRXpr+x38ZNXoCOWIGYAiWJBNkD1F38XV1GFBATssW7ujNV/BgJR95TaKC9HLY19/iSVj3yxzaTigJ9K1udB+dqdg7snqRjH6CPM/YveuhgjqlNKZAnf3990chWbHKl9Ac5AqvYklSSvWxLJdn8LXeUWFIsGTrIbtY7PlDEjmgA2cwCW9wkdqBrjdT8iXkJDJyF1T5dy+S+gitr4L+UJB3gsSBKyCVRs+mhtnQ2RmP87wUyhXEMXk90jNPr+bPz/kHMHWmxaKLOA56G95F65LImFcXk5/83ebw/m/rJTmCsxlIRUPeGpx2V87KCf4JjuPhzjQOLP5bYnZ4oItxPQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(7416014)(376014)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022115727099003)(261026140227099003)(261022113327099003)(261026135527099003)(261026130827099003)(261021130227099003)(261026121527099003)(261021133027099003)(261022075727099003)(261021135927099003)(261022105027099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?AWnaq9HHKneo9Rhli9rec2SAlvrlYrcrPmq3t9Rra3qTeafCVC1ZjkZrYxSG?=
 =?us-ascii?Q?T6Ty3M/I1gaGDeYgUOmGwInZjrLxL8FkmLey3K0RQnBh/LpuTlyjcv+8A+9Q?=
 =?us-ascii?Q?/xtaijVlV5zwkJ/VqiT0DZsvaLNQZgb5SXw5CSv8jdSu2Ebozmynx3Fjst8h?=
 =?us-ascii?Q?OPhGNKlZVk+KB3MHamuZ1NvGbUutyjsFEGY+aUp/d7Ph6iXifHVJPu9uc2WC?=
 =?us-ascii?Q?pR9fhbM7F7+ymp54bmrayjFoPwnJXUnUVFH9udSC+JDBmWcs7j62TPLv+UBj?=
 =?us-ascii?Q?vSdam6tR0ths94htCQoAAPrw13uAUw23/O6eacTyohvpTHXMOX2EUf0syVB6?=
 =?us-ascii?Q?4DSlIp+3dDIjVAm/M4/PHndO3IuOGWZJVn0jl+d8xKqHMsVPcXNCn/thz7Ss?=
 =?us-ascii?Q?Q5NJeviIW6z79pIz9EOI04NzfYt4d1svUk4qLVRiKBa1y98aeETpaZoDPBFR?=
 =?us-ascii?Q?HeIQuPqkEPmL7vE2ZMewuDIcoRHEEb3/ytpoM51bo0puzVTZeAHx4qWA8coo?=
 =?us-ascii?Q?bJYKCh2FyPslwmL2AMpV5j57KxZzCEfrxmA4bp10LKuZsh5iVt+viIv9xB3r?=
 =?us-ascii?Q?/tR1aopgPBba0N9dBbMK8ipE5oAE6il3Vf6y+WxVa46LK7tZ9PLtGZOwaE8U?=
 =?us-ascii?Q?hI7/XU2jri1jnWqX/awhQKGRQQkVE/Ni4CcQqaSSc+TIVo8FBJQ/QWyhc+FS?=
 =?us-ascii?Q?MnOzil2t7eKfcDeax2PYDdAALzYbkc9OjJoF/Iwk3MNhflPgO8LBvjCfWZHk?=
 =?us-ascii?Q?ZTU4jVYLEk//XYhCJn45QTNKGZQciwn7MC6fgnJZ1RZGHPXHrUGeDl0XOGsZ?=
 =?us-ascii?Q?a4mXcPDPYhHX6HuplElCkhvUFNqwmVqVw2hRU5vIjN9GaPYRbrIadnTK/LhM?=
 =?us-ascii?Q?rxD5vKMQZLB3Rr+xgEz92thlTnPkpD1b5W0u2WND/NqAmVlv9rRKRvfF+aoD?=
 =?us-ascii?Q?UQHAlLkXnWkkG9rbgwL2QHgs25kKDPcsb3tp5Qg1x7/1EBea6TA+KPtgFe6r?=
 =?us-ascii?Q?F8qUjIdhVdJuyo6KeZeGFPgu+jWrIcFaxXrauJDvFUaFA5yRTZak4gA5tcJT?=
 =?us-ascii?Q?krgMwuBSkASCmPpiWgjxkR0svy2vmK+jh2G5C9Z07+VcZHdyllhJZ70urgIq?=
 =?us-ascii?Q?8OPHgnFlQtSdJz4CymutP6QIkNQkwJTJNS1v+eW8k8kAaWlfBEu420Xvlmi5?=
 =?us-ascii?Q?fOGxEGIhmSdABaYEsGtDtc30KqToVytR6A7lIzdgYuYwH8Zi3XBgm0aFxs1f?=
 =?us-ascii?Q?EHMKZlr9srSAMcfH3U6wyZ7cTqwu2OkbDZNBYiTUg7G3V0UUEyivI5CDLMOa?=
 =?us-ascii?Q?eNyInJLENjBQlKQ7t9g/P0D66prsT90uGyyFk+PPTveSPPIDJ29A8j+hJ+nL?=
 =?us-ascii?Q?qqC8J7mWDEU6fIAbPe/YiRvI3BYRzC+NQ7JPcUsGrDQC1sScq6mpi15eGFyS?=
 =?us-ascii?Q?QnoQ7WjQGFEHYrYEEvwIZd4hdVde18W5uunx7SYC3KVZ6iD/gJaqdP4z6ozR?=
 =?us-ascii?Q?J/BGnOX/i8SIs65YaJGTy9deQIjrxdqpBE71SVIk5mdITLlfuVD7mhTY6yQP?=
 =?us-ascii?Q?qGEf3HqLuwfy38GKPsSkrj+FciawBqy91I2K0Zqr+4kRu0VLnS62zp9kKSL0?=
 =?us-ascii?Q?Z39tmKeoCM1zoDZJythaPQXn3T3O4N7FIc5jY+nBeZzMqBcA7Z15s7VrfTx/?=
 =?us-ascii?Q?HElAcxLj6rcc3PD1qmF84Fo8l7rqLRZFJXxpr5pFaOkpQhJhrDDqabKHT3zv?=
 =?us-ascii?Q?Wb0KqF0F1EWNPaOFjPbszIfCCA79/dm7RKS9ljXgMEZM7c19jNgl?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ab58371a-6802-470d-c8c5-08df50c7d693
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:58:54.0706
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jXFUd7t+DvRMFkk4h81ZvQtyOU1MauJ3FziQurSGkYIySb4/Zuy/npMX+lnz9qQHwBbYjtnxDooxDEfaJq2ChmNwKI14SrdPYJVGIHvTVj6NIfCG0AzXPwppWz4FEXKA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR04MB240464

On Fri, Nov 27, 2026 at 01:21:55PM +0100, Andrea della Porta wrote:
> From: Dom Cobley <popcornmix@gmail.com>
>
> Use bit 30 of the dreq value to enable multi-beat bursts on a channel.
> This improves DMA performance and is required for HDMI audio.
>
> Signed-off-by: Dom Cobley <popcornmix@gmail.com>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  drivers/dma/bcm2835-dma.c | 12 ++++++++----
>  1 file changed, 8 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> index 7bd1fbb2c36d..d65a93be5fa1 100644
> --- a/drivers/dma/bcm2835-dma.c
> +++ b/drivers/dma/bcm2835-dma.c
> @@ -165,6 +165,8 @@ struct bcm2835_desc {
>  			BCM2835_DMA_S_WIDTH : 0)
>  #define WIDE_DEST(x) (((x) & BCM2835_DMA_FLAG_WIDE_DEST) ? \
>  		      BCM2835_DMA_D_WIDTH : 0)
> +#define BURST_LENGTH(x) (((x) & BCM2835_DMA_FLAG_BURST) ? \
> +			 BCM2835_DMA_BURST_LENGTH(3) : 0)

look like burst length is 2bit, why only use at bit30 to controller it?

why not use dma_slave_config to set burst length?

Frank

>
>  /* debug register bits */
>  #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
> @@ -630,7 +632,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
>  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
>  	struct bcm2835_desc *d;
>  	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> -		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> +		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
>  	u32 extra = BCM2835_DMA_INT_EN;
>  	size_t max_len = bcm2835_dma_max_frame_length(c);
>  	size_t frames;
> @@ -661,8 +664,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_slave_sg(
>  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
>  	struct bcm2835_desc *d;
>  	dma_addr_t src = 0, dst = 0;
> -	u32 info = WAIT_RESP(c->dreq) |
> -		   WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
>  	u32 extra = BCM2835_DMA_INT_EN;
>  	size_t frames;
>
> @@ -714,7 +717,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
>  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
>  	struct bcm2835_desc *d;
>  	dma_addr_t src, dst;
> -	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
>  	u32 extra = 0;
>  	size_t max_len = bcm2835_dma_max_frame_length(c);
>  	size_t frames;
> --
> 2.51.0
>
