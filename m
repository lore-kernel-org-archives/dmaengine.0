Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796335367;
	b=CfsL7nd3v9QU69mj2bv0lFCUiUzkV3VVifVmNpKyT/WD8KJYKMOFSQKnXLLQJhxEp9Nx
	 ZcC+ljQ4oAKZcRxJ+yV3EoHtDgqOPMmHHBKGCgNVcLTw1m9U6OGKpg8GHdviSKCuXUAw0
	 2cYoyBUlwCgQ4UwrLWBLNXd9Qx2n+OUVHHx1IQcLDE4L9MSxRGToQow7WSOg0Mw2JEt1f
	 hO9b2IALDyw9PMJo/Nz/2CvajZZAnMHsI8k64VOUaYbUsIDoiWcOMr4y1/6Vzv+c+2U+u
	 1FUEApkG0/xc03z7pSwo+3u7jLYa7g/ORvHW9HxZ+VW5OMoku9mtAhHjXRi6UyjUvnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335367;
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
	bh=UPkftE1FB16dCHWgcyaptePPOa7jXVvYh+CwGOLpoNc=;
	b=sRE1rW1VqAbhC6IuSbfwYfzGS2EybZbVMQpuQB1E7Rj0iBfWWrc36Ei0yBaSWTRR32IY
	 PxEg41fJwxp1nFPx/QanE2y5IHOKenGzCAMKXx11nyG+K5wbfaYepNHmYGeDBKDpA5eQu
	 V6sj5y1cruvHJe80rVAr2aOzq44S/TAs2DrQNH6NOoDlLgmlRP2lZWgae2hA0An5j/m8q
	 ImAcv4gidr0AD/oF0easCjoKEJBNSAKI/dvT9YwAeIYjCqIHDzohNyQfaeJ4afKZnA4iS
	 bKxD0+L7HJPcjYeot+JSbamV+gXMPxxdnUOXz1J6KdDf+RTQx5AMbrueZ1HyHYf77Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=x3ohcnxx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.36
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012036.outbound.protection.outlook.com [52.101.66.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D64A606A32F;
	Thu,  3 Dec 2026 22:02:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D64A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=x3ohcnxx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JL/meUIhry2K11epHp+oQerF0rZzfqtmu5tfC4OgpFAWUt8QVocOREHj1lLXa+CkJCEXJK/C3NvpYscigEGBJBjxWLqCMQn/v+f3u8QHxDySsN4QHB8aF8amGyYmjRLPrSjeeo+y7xd1EZDXfBYRlZ8hz95p4psLMBOgnkZi5t3oBRD/XAXQM8OjP5Q670+wKMLCz1/kv0PIRIRwWcyp3xBtfVFz1f9xyd9eyjsiWzP2dg3OWNl5ynt+fIyAGBC4wKxMEO4mB28nFxzgK1tMj46HliqOiFFFai7rVQIlM/8RRFitQnorxB0rVy1zL1EsocQNTjuieaFYZIw2kV/dow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UPkftE1FB16dCHWgcyaptePPOa7jXVvYh+CwGOLpoNc=;
 b=MBBoLCHAW6ygeXv8M0a1HaM2JYRDhp9YU2qisKPZreHdkDDshf/qJPWFpwzDNz6/NopqQtMVNc5npNmRTMmK9sqvDtQQngvaFmNFzLw01QYnUDmPLoWy4gpHUM1h7Gxc67OstvhPEcX6V+aLI4AE9tS5F9HwjeIAv+gn3eLVlCrJoNx3sUDzxwMckD9SLme2BVxXYMJi5Okicg8KFqKzcJr2o2CVFTRvBYmYoxXqIBRT94pJ9+GEG5JlnvWaw4M5HPZ05HdovVIQiAxo5GJtlgLFPazUqv3uNSL/RYcSGwPleZ7HOAr1+oMu3jcAAQBsuepgSIX159EwXRxkdx0zew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UPkftE1FB16dCHWgcyaptePPOa7jXVvYh+CwGOLpoNc=;
 b=x3ohcnxxtou+4h9waTjWa14vHBfr5fVIaDNnJj8/klT/QuaocnSmMVJJD3HvtQmSoxKfL8pmMGJT7Fm989gjhTtjH7YyQSjscyRRmDItN3Vf0RpvrzYZbb8PEAs5oVCNP5kUKLRZgaqguyvLwASe9MkWw1tB6PoRA7P7yVYnnQFgR4cdTHa0GkHRnbd77WNcQTHcpOnL4eVAzrTu2JN2K0vDqLDAELF+frFbbmgTZG1rBbv8oPVSgTs+xvl0hp5gaD1SyOECqsNH9MzecVYPVxRReRTwWF5mTF+5mS9v7DUBhmwbQ1Q8IYuj8oa+kBqgIKNeLlUam7jW2F/MI6EzFQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV1PR04MB9086.eurprd04.prod.outlook.com (2603:10a6:150:21::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 22:02:43 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 22:02:43 +0000
Date: Thu, 3 Dec 2026 16:02:35 -0600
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
Subject: Re: [PATCH v13 13/20] drivers: soc: ti: k3-ringacc: handle absence
 of tisci
Message-ID: <axHm-xX8sMQVw4rR@SMW015318>
References: <20261124-dma-upstream-v13-v13-0-bd4251fdc6d4@ti.com>
 <20261124-dma-upstream-v13-v13-13-bd4251fdc6d4@ti.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-dma-upstream-v13-v13-13-bd4251fdc6d4@ti.com>
X-ClientProxiedBy: CPAP307CA0012.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::11) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV1PR04MB9086:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ff75812-d491-46c8-a6c4-08df518927d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|23010399003|376014|7416014|366016|18002099003|22082099003|261021121427099003|261021123027099003|261102123227099003|261102130727099003|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|56012099006|11063799006|4143699003|10067099003|6133799003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	fbbZK7vx/v1YPhIwP4QHrBFYJXpNgNUyBq+goz5DCJNP6vagOykYwT0mG00MPBQBOMVod8Xdlb0cyrw2tO/vZJP4xrsku1U3O2mY0pwczzz7xi/djxWcfgROWsa0WxNiJI47crInApPLyqgpcXc4iuZv36c9HrYUUmsC6h2VdjZChi4IeH0mTP+ICduQrpzWk15rQ04iaPS1GcLSOV1Lm0n3bOqtdGMk+tEr5ZpREwXUWlouO7Ru5BXt4t6s0MO+zE/ivBeC902bKARKrl4S8I5dwrQJpe3nzjx4sFtXLQLkeVXsSseSbKvqiGsYeU5QwrE5aH/pnA9XauY4bJnr+3XyUmIX9476xitpN8EmvYo0F439q4dLvmeueS7z5J6AyWyrBu80mAud0kpOqv4YihzBk07FB+mtVDfiBP/+6Jxk8TpS5KG5uzgKim4HbXXs2Txtf2MQ/LuuMmXg2dGl6gdB/7nri8usH0Np9d77B3MG/2TvrDAw0/jnr7Hcs7DANp7ob+caOj0zxh1Pyf26J3aOSK+mGA8FcDcMOkcqAhb86XNnf3WK79oX4LnbG8eTACPIrU45ljesvwGYyBUMFIHHSf+ybGarB/2wLKP+7E6G7mHAaPKYv7qBf0jXgUMLzTtRqVJIN6mODJ47cw9/wDN14oBXog13ctLI1JVacws=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(23010399003)(376014)(7416014)(366016)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261102123227099003)(261102130727099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006)(4143699003)(10067099003)(6133799003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?csK6rjmb66zMA3OkDIn/nAP5wMnIKFo5TwQ/0X8OHl9y7oYekeJ2GpyT0LfY?=
 =?us-ascii?Q?dxKXSGR4WB4a23ff8UK18lEhOrMH6xP8hZbOZylRlPxqdKfBAQuruxHaWJ8b?=
 =?us-ascii?Q?chgQsH1DMsjc8TP76N4hfLd/UzjkEWzKBkGGe54tNWZwJokZtEEm37f4G267?=
 =?us-ascii?Q?f7oRHUZ5p574tJr8q1x3/IJETxatzx/B7DlzcLaPjcerw8uiZz9Rzc3nIhGR?=
 =?us-ascii?Q?59EbrZOfhdwzNK1q+nZ2EAYKBYCSsC5oZwQVi+9/QJBckSvxSJDUx8F5y/8E?=
 =?us-ascii?Q?qX28FvDSF2iUk83RRE2MGwfv3wRfiQwHKfI1Xw+qDM11f4Qdln3KkXWW0eT5?=
 =?us-ascii?Q?0Od9b/k+it4je7ZjucQ+LhFwgV3xPvDEIO3+ipF7zKELgAKt7jQchML4R//S?=
 =?us-ascii?Q?vk5ZCvkCKR9oddlR/kHJ5cZnTnvxDT02k+wGLcmK9WWWBPPq9psMjWZlPK6z?=
 =?us-ascii?Q?WP+AzEim0YWTyj/eTJRR4nUsJp114C9kTtiQ5Yyv79MklvnZV5VYOzoLZDIp?=
 =?us-ascii?Q?BncTe9GJTyuJ6qnskgXqNfmVq+O46ezvnaBZsigxQl6TuAQnOXwTlZljmyj0?=
 =?us-ascii?Q?WTm9SZfjUrAfoCK47F0ffgE0Fnm6fUkdmMnP8Tj9nuBrV3NnZS/dhqC+5mu4?=
 =?us-ascii?Q?QVxyD6kIuE6rgt8vy2mCxsqz0UuiwTH6jonPKA3kAeZgfprmB2+dcb3ikuo5?=
 =?us-ascii?Q?826Hj1dATasLx4Zahi3FNaPJTKpotoDX8yVfRZz7tgwl6MpsyWM56lxhJusx?=
 =?us-ascii?Q?auvw1ee1Yv+sDWQquc8z4CmcKJcgvhkBbVVp07J9IXUfg8TemCECLx/NnSyb?=
 =?us-ascii?Q?YGb1eQgLnEYO8NLauylnvrmIKGcBCYwR6WIWPxwW+l2xVoJDFti+elbix9Yb?=
 =?us-ascii?Q?DST4YbR+B2Pnee6CZrK5jKIgofU7meZxUmhk2X5+iv10WWfewvEtn4aTsqPN?=
 =?us-ascii?Q?aayEnlTTXOkuVa7mpUF8QfEDTsmObblTlArZe7is++2sWvr8uvfY3rLpVaRb?=
 =?us-ascii?Q?kJjWgkZIHSKmqCDIuwjITN3C99Q/oyW0VgTDr68T6WRgT6KDsZuBrH4VEoml?=
 =?us-ascii?Q?gSNriYF95aCb3ogy8ZEK+M3lAg/dTgdrih2gzVmdIpZakIkLtoGiPWf2uv9l?=
 =?us-ascii?Q?UvXmk43OWPU0UHxGO3aPzLGULXwlt/dyBzHcZ3vDtxCC57K8rLXe7qGyb9Yk?=
 =?us-ascii?Q?6iwBnWFLmDbVhAt/4dXYPCO4pAeJ5d2/WhCbvK7KEj9bgOAlPqUYXrVl1eBC?=
 =?us-ascii?Q?owAwtInUwunx4R6Rrl40+12WbqWhtOQ9agDpjxNT1z/atKDLlotoUC7r8LGg?=
 =?us-ascii?Q?R3JGICcXQ6IiNXkG299UpH36XflCk4CdmjBhPybyEg4b/YQ1TLCNH+pqOHJb?=
 =?us-ascii?Q?TyLmjjYiyFkEx/GdcUpsrXPzkAxSc2l92CMF1LpU8jzyN6bzt0/Gya8fUZx5?=
 =?us-ascii?Q?F8Pn+hWdSU3OA3YVuDUIcyfVWpI69bFVsPGtEOQAopb0ikCCtwhPd4VUo5+Z?=
 =?us-ascii?Q?oSPtf1hMmmwXW3V3Tfrd7vXe1vu9NJSPIP67M4VwRgsTiD8A+XMGdwsPJ3fX?=
 =?us-ascii?Q?Y5ZOoWV3s14sfp3UwtNO2yBZEV/aqJFFGs/6N/oJeZg4drm2Fq8oEZlmljxO?=
 =?us-ascii?Q?taqLmqF4PiGGMyNI4iiAyJRCjW9t8b2EAp/AKFAyTm9eCvIzZg/oLVmiFZA6?=
 =?us-ascii?Q?YmkKoaKDWgwd42CK4/eOKw3Wf+hiWiz+299/4SJv5B5a41m1P/E+2Tzn4CUZ?=
 =?us-ascii?Q?UtYnkVpXgJbIPx5i/mOsJeR/OKuus5XZQU0dfLrIKGJ+GxKd77W3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ff75812-d491-46c8-a6c4-08df518927d4
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 22:02:43.2933
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0o1pniPNGfMNu2QlmTXu/H7zk2JB6qH2KUs/54D2z4EV+zKU3F0VfSuTDD/WaHtf2kuSYelw8Z565i3uyg8mXZG9htNnw3x4V15xHhHP184Oy0TFumLSaOYcyCHqO4Tk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB9086

On Tue, Nov 24, 2026 at 05:15:15PM +0530, Sai Sree Kartheek Adivi via B4 Relay wrote:
> [You don't often get email from devnull+s-adivi.ti.com@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> From: Sai Sree Kartheek Adivi <s-adivi@ti.com>
>
> Handle absence of tisci with direct register writes. This will support
> platforms that do not have tisci firmware like AM62L.
>
> Reviewed-by: Vignesh Raghavendra <vigneshr@ti.com>
> Signed-off-by: Sai Sree Kartheek Adivi <s-adivi@ti.com>
> ---
>  drivers/soc/ti/k3-ringacc.c       | 209 ++++++++++++++++++++++++++++++++++----
>  include/linux/soc/ti/k3-ringacc.h |  18 ++++
>  2 files changed, 208 insertions(+), 19 deletions(-)
>
> diff --git a/drivers/soc/ti/k3-ringacc.c b/drivers/soc/ti/k3-ringacc.c
> index 8c5f685e10f68..8094bb821f5f9 100644
> --- a/drivers/soc/ti/k3-ringacc.c
> +++ b/drivers/soc/ti/k3-ringacc.c
> @@ -7,6 +7,7 @@
>
>  #include <linux/dma-mapping.h>
>  #include <linux/io.h>
> +#include <linux/iopoll.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
> @@ -46,6 +47,53 @@ struct k3_ring_rt_regs {
>         u32     hwindx;
>  };
>
> +#define K3_RINGACC_RT_CFG_REGS_OFS     0x40
> +#define K3_DMARING_CFG_ADDR_HI_MASK    GENMASK(3, 0)
> +#define K3_DMARING_CFG_ASEL_SHIFT      16
> +#define K3_DMARING_CFG_SIZE_MASK       GENMASK(15, 0)
> +
> +/**
> + * struct k3_ring_cfg_regs - The RA Configuration Registers region
> + *
> + * @ba_lo: Ring Base Address Low Register
> + * @ba_hi: Ring Base Address High Register
> + * @size: Ring Size Register
> + */
> +struct k3_ring_cfg_regs {
> +       u32     ba_lo;
> +       u32     ba_hi;
> +       u32     size;
> +};
> +
> +#define K3_RINGACC_RT_INT_REGS_OFS             0x140
> +#define K3_RINGACC_RT_INT_ENABLE_SET_COMPLETE  BIT(0)
> +#define K3_RINGACC_RT_INT_ENABLE_SET_TR                        BIT(2)
> +
> +/**
> + * struct k3_ring_intr_regs {
> + *
> + * @enable_set: Ring Interrupt Enable Register
> + * @resv_1: Reserved
> + * @clr: Ring Interrupt Clear Register
> + * @resv_2: Reserved
> + * @status_set: Ring Interrupt Status Set Register
> + * @resv_3: Reserved
> + * @status: Ring Interrupt Status Register
> + * @resv_4: Reserved
> + * @status_masked: Ring Interrupt Status Masked Register
> + */
> +struct k3_ring_intr_regs {
> +       u32     enable_set;
> +       u32     resv_1;
> +       u32     clr;
> +       u32     resv_2;
> +       u32     status_set;
> +       u32     resv_3;
> +       u32     status;
> +       u32     resv_4;
> +       u32     status_masked;
> +};
> +
>  #define K3_RINGACC_RT_REGS_STEP                        0x1000
>  #define K3_DMARING_RT_REGS_STEP                        0x2000
>  #define K3_DMARING_RT_REGS_REVERSE_OFS         0x1000
> @@ -139,6 +187,8 @@ struct k3_ring_state {
>   * struct k3_ring - RA Ring descriptor
>   *
>   * @rt: Ring control/status registers
> + * @cfg: Ring config registers
> + * @intr: Ring interrupt registers
>   * @fifos: Ring queues registers
>   * @proxy: Ring Proxy Datapath registers
>   * @ring_mem_dma: Ring buffer dma address
> @@ -158,6 +208,8 @@ struct k3_ring_state {
>   */
>  struct k3_ring {
>         struct k3_ring_rt_regs __iomem *rt;
> +       struct k3_ring_cfg_regs __iomem *cfg;
> +       struct k3_ring_intr_regs __iomem *intr;
>         struct k3_ring_fifo_regs __iomem *fifos;
>         struct k3_ringacc_proxy_target_regs  __iomem *proxy;
>         dma_addr_t      ring_mem_dma;
> @@ -467,15 +519,49 @@ static void k3_ringacc_ring_reset_sci(struct k3_ring *ring)
>         struct k3_ringacc *ringacc = ring->parent;
>         int ret;
>
> -       ring_cfg.nav_id = ringacc->tisci_dev_id;
> -       ring_cfg.index = ring->ring_id;
> -       ring_cfg.valid_params = TI_SCI_MSG_VALUE_RM_RING_COUNT_VALID;
> -       ring_cfg.count = ring->size;
> +       /*
> +        * The register-poll path below uses the atomic poll variant because
> +        * this function can be called from atomic context (e.g. K3 UDMA V2's
> +        * autopair-timeout cleanup, which runs under uc->vc.lock, including
> +        * from hardirq context). This is only safe because K3 UDMA V2 never
> +        * sets ringacc->tisci, so this function always takes this branch for
> +        * V2 callers. If V2 ever gains TI SCI firmware-managed ring support,
> +        * the branch below will need an atomic-safe path as well, since a
> +        * TI SCI mailbox RPC cannot be made non-sleeping.
> +        */
> +       if (!ringacc->tisci) {
> +               u32 reg;
> +
> +               if (!ring->cfg)
> +                       return;
> +
> +               reg = readl(&ring->cfg->size);
> +               reg &= ~K3_DMARING_CFG_SIZE_MASK;
> +               writel(reg, &ring->cfg->size);
> +
> +               ret = readl_poll_timeout_atomic(&ring->cfg->size, reg,
> +                                                !(reg & K3_DMARING_CFG_SIZE_MASK),
> +                                                1, 100);
> +               if (ret) {
> +                       dev_err(ringacc->dev, "ring %d size clear timeout\n",
> +                               ring->ring_id);
> +                       return;
> +               }
>
> -       ret = ringacc->tisci_ring_ops->set_cfg(ringacc->tisci, &ring_cfg);
> -       if (ret)
> -               dev_err(ringacc->dev, "TISCI reset ring fail (%d) ring_idx %d\n",
> -                       ret, ring->ring_id);
> +               reg = readl(&ring->cfg->size);
> +               reg |= ring->size;
> +               writel(reg, &ring->cfg->size);
> +       } else {
> +               ring_cfg.nav_id = ringacc->tisci_dev_id;
> +               ring_cfg.index = ring->ring_id;
> +               ring_cfg.valid_params = TI_SCI_MSG_VALUE_RM_RING_COUNT_VALID;
> +               ring_cfg.count = ring->size;
> +
> +               ret = ringacc->tisci_ring_ops->set_cfg(ringacc->tisci, &ring_cfg);

Is it possilbe to implement special set_cfg for direct register read/write?

So needn't these check branch

Frank

> +               if (ret)
> +                       dev_err(ringacc->dev, "TISCI reset ring fail (%d) ring_idx %d\n",
> +                               ret, ring->ring_id);
> +       }
>  }
>
>  void k3_ringacc_ring_reset(struct k3_ring *ring)
> @@ -501,6 +587,9 @@ static void k3_ringacc_ring_reconfig_qmode_sci(struct k3_ring *ring,
>         ring_cfg.valid_params = TI_SCI_MSG_VALUE_RM_RING_MODE_VALID;
>         ring_cfg.mode = mode;
>
> +       if (!ringacc->tisci)
> +               return;
> +
>         ret = ringacc->tisci_ring_ops->set_cfg(ringacc->tisci, &ring_cfg);
>         if (ret)
>                 dev_err(ringacc->dev, "TISCI reconf qmode fail (%d) ring_idx %d\n",
> @@ -576,10 +665,40 @@ static void k3_ringacc_ring_free_sci(struct k3_ring *ring)
>         ring_cfg.index = ring->ring_id;
>         ring_cfg.valid_params = TI_SCI_MSG_VALUE_RM_ALL_NO_ORDER;
>
> -       ret = ringacc->tisci_ring_ops->set_cfg(ringacc->tisci, &ring_cfg);
> -       if (ret)
> -               dev_err(ringacc->dev, "TISCI ring free fail (%d) ring_idx %d\n",
> -                       ret, ring->ring_id);
> +       if (!ringacc->tisci) {
> +               u32 reg;
> +
> +               writel(K3_RINGACC_RT_INT_ENABLE_SET_COMPLETE | K3_RINGACC_RT_INT_ENABLE_SET_TR,
> +                      &ring->intr->clr);
> +
> +               reg = readl(&ring->cfg->size);
> +               reg &= ~K3_DMARING_CFG_SIZE_MASK;
> +               writel(reg, &ring->cfg->size);
> +
> +               ret = readl_poll_timeout(&ring->cfg->size, reg,
> +                                         !(reg & K3_DMARING_CFG_SIZE_MASK),
> +                                         1, 100);
> +               if (ret) {
> +                       dev_err(ringacc->dev, "ring %d size clear timeout\n",
> +                               ring->ring_id);
> +                       return;
> +               }
> +
> +               reg = readl(&ring->cfg->size);
> +               reg |= ring_cfg.count & K3_DMARING_CFG_SIZE_MASK;
> +
> +               writel(reg, &ring->cfg->size);
> +
> +               writel(ring_cfg.addr_lo, &ring->cfg->ba_lo);
> +               writel((ring_cfg.addr_hi & K3_DMARING_CFG_ADDR_HI_MASK) +
> +                               (ring_cfg.asel << K3_DMARING_CFG_ASEL_SHIFT),
> +                               &ring->cfg->ba_hi);
> +       } else {
> +               ret = ringacc->tisci_ring_ops->set_cfg(ringacc->tisci, &ring_cfg);
> +               if (ret)
> +                       dev_err(ringacc->dev, "TISCI ring free fail (%d) ring_idx %d\n",
> +                               ret, ring->ring_id);
> +       }
>  }
>
>  int k3_ringacc_ring_free(struct k3_ring *ring)
> @@ -670,15 +789,36 @@ int k3_ringacc_get_ring_irq_num(struct k3_ring *ring)
>  }
>  EXPORT_SYMBOL_GPL(k3_ringacc_get_ring_irq_num);
>
> +u32 k3_ringacc_ring_get_irq_status(struct k3_ring *ring)
> +{
> +       struct k3_ringacc *ringacc = ring->parent;
> +       struct k3_ring *fwd_ring = &ringacc->rings[ring->ring_id];
> +
> +       if (!fwd_ring->intr)
> +               return 0;
> +
> +       return readl(&fwd_ring->intr->status);
> +}
> +EXPORT_SYMBOL_GPL(k3_ringacc_ring_get_irq_status);
> +
> +void k3_ringacc_ring_clear_irq(struct k3_ring *ring, u32 status)
> +{
> +       struct k3_ringacc *ringacc = ring->parent;
> +       struct k3_ring *fwd_ring = &ringacc->rings[ring->ring_id];
> +
> +       if (!fwd_ring->intr)
> +               return;
> +
> +       writel(status, &fwd_ring->intr->status);
> +}
> +EXPORT_SYMBOL_GPL(k3_ringacc_ring_clear_irq);
> +
>  static int k3_ringacc_ring_cfg_sci(struct k3_ring *ring)
>  {
>         struct ti_sci_msg_rm_ring_cfg ring_cfg = { 0 };
>         struct k3_ringacc *ringacc = ring->parent;
>         int ret;
>
> -       if (!ringacc->tisci)
> -               return -EINVAL;
> -
>         ring_cfg.nav_id = ringacc->tisci_dev_id;
>         ring_cfg.index = ring->ring_id;
>         ring_cfg.valid_params = TI_SCI_MSG_VALUE_RM_ALL_NO_ORDER;
> @@ -689,6 +829,24 @@ static int k3_ringacc_ring_cfg_sci(struct k3_ring *ring)
>         ring_cfg.size = ring->elm_size;
>         ring_cfg.asel = ring->asel;
>
> +       if (!ringacc->tisci) {
> +               u32 reg;
> +
> +               writel(ring_cfg.addr_lo, &ring->cfg->ba_lo);
> +               writel((ring_cfg.addr_hi & K3_DMARING_CFG_ADDR_HI_MASK) +
> +                               (ring_cfg.asel << K3_DMARING_CFG_ASEL_SHIFT),
> +                               &ring->cfg->ba_hi);
> +
> +               reg = readl(&ring->cfg->size);
> +               reg &= ~K3_DMARING_CFG_SIZE_MASK;
> +               reg |= ring_cfg.count & K3_DMARING_CFG_SIZE_MASK;
> +
> +               writel(reg, &ring->cfg->size);
> +               writel(K3_RINGACC_RT_INT_ENABLE_SET_COMPLETE | K3_RINGACC_RT_INT_ENABLE_SET_TR,
> +                      &ring->intr->enable_set);
> +               return 0;
> +       }
> +
>         ret = ringacc->tisci_ring_ops->set_cfg(ringacc->tisci, &ring_cfg);
>         if (ret)
>                 dev_err(ringacc->dev, "TISCI config ring fail (%d) ring_idx %d\n",
> @@ -1347,6 +1505,11 @@ static int k3_ringacc_probe_dt(struct k3_ringacc *ringacc)
>                 return PTR_ERR(ringacc->rm_gp_range);
>         }
>
> +       if (!IS_ENABLED(CONFIG_TI_SCI_INTA_MSI_DOMAIN)) {
> +               dev_err(dev, "TI_SCI_INTA_MSI_DOMAIN is required for a DT-probed ringacc with ti,sci\n");
> +               return -ENODEV;
> +       }
> +
>         return ti_sci_inta_msi_domain_alloc_irqs(ringacc->dev,
>                                                  ringacc->rm_gp_range);
>  }
> @@ -1481,9 +1644,12 @@ struct k3_ringacc *k3_ringacc_dmarings_init(struct platform_device *pdev,
>
>         mutex_init(&ringacc->req_lock);
>
> -       base_rt = devm_platform_ioremap_resource_byname(pdev, "ringrt");
> -       if (IS_ERR(base_rt))
> -               return ERR_CAST(base_rt);
> +       base_rt = data->base_rt;
> +       if (!base_rt) {
> +               base_rt = devm_platform_ioremap_resource_byname(pdev, "ringrt");
> +               if (IS_ERR(base_rt))
> +                       return ERR_CAST(base_rt);
> +       }
>
>         ringacc->rings = devm_kzalloc(dev,
>                                       sizeof(*ringacc->rings) *
> @@ -1499,6 +1665,10 @@ struct k3_ringacc *k3_ringacc_dmarings_init(struct platform_device *pdev,
>                 struct k3_ring *ring = &ringacc->rings[i];
>
>                 ring->rt = base_rt + K3_DMARING_RT_REGS_STEP * i;
> +               ring->cfg = base_rt + K3_RINGACC_RT_CFG_REGS_OFS +
> +                           K3_DMARING_RT_REGS_STEP * i;
> +               ring->intr = base_rt + K3_RINGACC_RT_INT_REGS_OFS +
> +                            K3_DMARING_RT_REGS_STEP * i;
>                 ring->parent = ringacc;
>                 ring->ring_id = i;
>                 ring->proxy_id = K3_RINGACC_PROXY_NOT_USED;
> @@ -1512,7 +1682,8 @@ struct k3_ringacc *k3_ringacc_dmarings_init(struct platform_device *pdev,
>                 ring->flags = K3_RING_FLAG_REVERSE;
>         }
>
> -       ringacc->tisci_ring_ops = &ringacc->tisci->ops.rm_ring_ops;
> +       if (ringacc->tisci)
> +               ringacc->tisci_ring_ops = &ringacc->tisci->ops.rm_ring_ops;
>
>         dev_info(dev, "Number of rings: %u\n", ringacc->num_rings);
>
> diff --git a/include/linux/soc/ti/k3-ringacc.h b/include/linux/soc/ti/k3-ringacc.h
> index 7b7fc237c08f5..2a9b7834bc430 100644
> --- a/include/linux/soc/ti/k3-ringacc.h
> +++ b/include/linux/soc/ti/k3-ringacc.h
> @@ -156,6 +156,23 @@ u32 k3_ringacc_get_ring_id(struct k3_ring *ring);
>   */
>  int k3_ringacc_get_ring_irq_num(struct k3_ring *ring);
>
> +/**
> + * k3_ringacc_ring_get_irq_status - Get the irq status for the ring
> + * @ring: pointer on ring
> + *
> + * Returns the interrupt status
> + */
> +u32 k3_ringacc_ring_get_irq_status(struct k3_ring *ring);
> +
> +/**
> + * k3_ringacc_ring_clear_irq - Clear the given interrupts
> + * @ring: pointer on ring
> + * @status: mask of interrupt status bits to clear
> + *
> + * Clears only the interrupt status bits set in @status on the ring
> + */
> +void k3_ringacc_ring_clear_irq(struct k3_ring *ring, u32 status);
> +
>  /**
>   * k3_ringacc_ring_cfg - ring configure
>   * @ring: pointer on ring
> @@ -263,6 +280,7 @@ struct k3_ringacc_init_data {
>         const struct ti_sci_handle *tisci;
>         u32 tisci_dev_id;
>         u32 num_rings;
> +       void __iomem *base_rt;
>  };
>
>  struct k3_ringacc *k3_ringacc_dmarings_init(struct platform_device *pdev,
>
> --
> 2.55.0
>
>
