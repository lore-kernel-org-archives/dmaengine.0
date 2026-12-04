Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796407011;
	b=MyodwCcelBuq8yL+49QbxfsWzsNW3N2A0K/2/VaYjlMf2BNbmYJKLSMX0ymIjnvB/lUu
	 uM+Dbjw5R6nOKG+u8PHAHpbHvbRayTHgl9Qi7iiHRCu2735iQxy7Nya2ryTkLmtHbLCGu
	 ZglUJcUyUhBx9he/gKJYk5QiJdufoSCdmC2NXCo9Gep30mUVzgMMMQe6F1UFb1px2oGi2
	 RsYT5cNhMD+c4AHmpsd0k7kHrnN4tTj6DTQdIH05G/ZO9KGN4gkLRdLzs25kd8A+wWlzQ
	 IB2eTHzKHkQLNl2GQzm07wiShv3dgzymsa6t7x3PzDxb7Nspw4OanGTpk7rLxsnd4uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407011;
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
	bh=2WR7f7hlsgm50+eCCo6eHqdw3a5fByQMxto/MT8E0FM=;
	b=ENCqUUjmYtaMe/KmP9Ps5WHp2qI6MnHsC3D1MzZ+UWT5LZJdk+tLS4mOmcWLZMIo6iCK
	 900AO9QSh5yuRISNbmzU0IAlkcbmoJAoAURgWsr5s92U7JRuROLu2rNEHxSoyZV4NvALa
	 X9a1XnC7UODddkOc3E6/gtDqHHqHCkuhm7QrG0eSWsYInRjMIZIuUkZbt2lDjZ8fqLQAX
	 SGhLVRg5aVP9q0eQIfRSI7yATzyEHz1f0WZZByIKCRSvQ2LlYpPHtQXm7FJ2i27zmWPf9
	 uOGjZmkoN/rE75J2OnwqQ3TIECkKrqbucHi4bOvZ5jtRBHo4TuM1C1rtUMiej4KaTwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KEOlKMuU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.32
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013032.outbound.protection.outlook.com [52.101.83.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DD9606A32C
	for <dmaengine@vger.kernel.org>; Fri,  4 Dec 2026 17:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1DD9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KEOlKMuU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J8ylM3wSefEc+TIiaz9DKrzl0OFZkQTUlndXaW1rXH+YWl+Zyx+RB70/cx6tHqvMuN4gdFS1sxU8GSgvnDP5rmt/9qmVU+hX5xM80JlfdFceLPCIeXLmHNHkS0EME0aVdoDUlonJtfAtC0buaqkLyDT2Ed3KMjCizA3wRKIvQzvk7EEyIRk6ztX/uFcMgjl7jJEjnVFv4DFnY99RpAw9K/LTWLdyBgKWUTJZQv3XveicwbtF4spNV+tGWVrePb36mgoe+jLeyId+EqvNcRfccPSPWDGFRYYcsmisfGBSK7hjuQ+9tRr/ilXdeQknKmV+MUVskKvXDko5vuYQiaftdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2WR7f7hlsgm50+eCCo6eHqdw3a5fByQMxto/MT8E0FM=;
 b=nXnvNkrnWeoHVGKbN8DKYjopiMM3//rgGloNmI8WOO83SeuMNXcw+U6Hp9Zw8Pe7kIqlUWscGdeL6Z0bKiRXJBtFJOd66+3ZjhK58yqPHL3Aljx1QuGrjXA+56A/4pazoWD3/ZRN5BYV7xmGWLx1E7UrYB8NIjVjdBqCNPgGLSYUnZwpr0s0F/JZ62ZJRkBb+WFj++2b3iO6dFr7ZueVtqlFny73IBApoFgEl7Oz6SSuOEQa1u9c+2l2SbyCXnVprQQfaD3hvvcJTzH7tEA4qVE34FCppU+NOnDMwcgVFrbwkAelSqq52jh6Seif2Qv9lWULuioDrqSzB7ztBPKgEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2WR7f7hlsgm50+eCCo6eHqdw3a5fByQMxto/MT8E0FM=;
 b=KEOlKMuUZJemExOqHviESziyxq1vNzYdBwwC6xln35vAuuwcL963BQIJmfcsF42EZiFVBsEImA3nv57q3E+cxdD8MoBclOW5e+CyhV+OUKz3pE09IhsYqEyheV2cVdiicBM+dECUJoKmAZu1DE6RqL75nvY9TODd4OAk7djfel47h95WpXgoTMv+p/mMjy85YTiYZ2kXKDwniF42ujn8gI47v+760d/7/fok9CfUqzyNn1kxC4/E+61MTYdhqGG073ZcKv77wzrEz+HcjsU54idKK1XiY+CaVyB8peTHYtb9pVmGshfF706YpgkHqbzWiupSt7KP4OOpVEzwpquqmA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB9555.eurprd04.prod.outlook.com (2603:10a6:10:303::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 17:56:48 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 17:56:47 +0000
Date: Fri, 4 Dec 2026 11:56:37 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, dmaengine@vger.kernel.org,
	amelie.delaunay@foss.st.com, mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com, cedric.madianga@gmail.com,
	pierre-yves.mordret@st.com,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 5/7] dmaengine: stm32: Disable manual bind and unbind
Message-ID: <axL-1Vi6ze3ZM5K1@SMW015318>
References: <20261204121630.1720746-1-202300460064@mail.sdu.edu.cn>
 <20261204121630.1720746-6-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204121630.1720746-6-202300460064@mail.sdu.edu.cn>
X-ClientProxiedBy: PH8P220CA0032.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:348::10) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB9555:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d7385d2-6516-44fd-f942-08df522ff757
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|366016|7416014|1800799024|23010399003|4143699003|261009223027099003|18002099003|22082099003|261022075727099003|56012099006|10067099003|261102123227099003|261028144727099003|261021123027099003|261022105027099003|11063799006|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	RCa0+MTv4VI9KlllPHmK0t0MrtXGNX8OtoflkNWbYnU4im/1PWdI5bxbZJpIZVUH4kuSvSFznUT+ZtG9R6Gy3q31oJQMCLUWZ1w7TsS7zI9QahxhrUO5nlcOzZahqkdHaWIPR78Sy2dgcJIxMqgC2xLjq1e9bkCd2rnXI+Bj8+WF35TTG8A65N5/iSn++ih8Th+gXlWK2kF9Sb/aq7zm9LqQk0W2mv6FQpHWMRgIhAt0iaaTl0WtV3QbPTlTxrEfHcpRGNLKQuJ+y7NFGQxldOMMUwEmQ3yW1+H1enR0Kh9wo+0LQWNQcpf7o+X49QnaruyC9rinVnftmyWKnY/gZXD99IXnhQT3aiyApRG8t5RwKujag5gYzUOm8B+oB5ZZbIDmNa8U55AYMUC6S91ufotzzaBUqAtbUR45jpRC/AZ9c7MZ6pnI5y4Mk/dABYbpI2rW/VU5t1xmzDZol4ZOvo68WE9AjSJ2MNYWFN0PHowsjWjujVKBjWNvCEnpoeLGpsdio3qCb40qXuSxLl2LjNDo78SS5Ou8tvBfgWHGMlNQu/ZwvqlZrVVawyZMB1AGv210us9DOYnMEMbSJ015aR9unqjIxBluJg/4YZqrCyAPR+gWaTX0wd11GJGL+YYo
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(366016)(7416014)(1800799024)(23010399003)(4143699003)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261021123027099003)(261022105027099003)(11063799006)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?eYZhmz8s2iG2nUbS9SvVQ0EjBbhIH1vJnEhkF31pSrucj8InN4D1ij0wAO85?=
 =?us-ascii?Q?NnH5vbvYtn4pe4S+XFywLndwU+eN8OvdlmnryssHT46fL44gc7Jg6mQkgKkT?=
 =?us-ascii?Q?/Ucj8voMNtwB7AIzl/r6WmSzjdsqkbLDTJpM3krrluxI0r4BXmpUbkPVZESH?=
 =?us-ascii?Q?f+dhF/IZOXZd5eSmGon9vHvIRdh3YrS6NQk0PcJgcDBhu66j+misJJdKBu5z?=
 =?us-ascii?Q?cKurLj8quhmLbShQLKFypWvqsXraVAL6gVxnjr2ORCFBP7SugFZzkEje5pZv?=
 =?us-ascii?Q?V0KGgiC32STW4qzK6pB353GagkYV8quOI5d5LakY0T0b0aILeFPWxPrMXyTq?=
 =?us-ascii?Q?++YAOSIpSRz6n2aiddMlJPWzgtHpm5v78Ia93CL7BSU6qEBTXWNFHvwKh5fB?=
 =?us-ascii?Q?eIaU1vSSRwWxLjh1NQdaRMV6J0EOEv5lz1hg22dBRv1JB6rxdoGlujOW/q/z?=
 =?us-ascii?Q?TPzHFe0JTLSxu5rG/qp14PF+UMOeUggC5sVlD015xu0nH+E/XtrRt6pLRv1k?=
 =?us-ascii?Q?R+arlcF7dqEP9d+BwJV4zd0Mc66MbkuMcS0Ua1CrAGpV+ULFhOsBQF8B3QMQ?=
 =?us-ascii?Q?yWHad2NoJjsQ4QEj1LlAOMZ5UtG8AHILPNpZrOZ30FrWTj5wtvQpmIBvGFWP?=
 =?us-ascii?Q?7vRZ/wbaIEGpEqlXQJsUkaUr/Gt65qrnDrgkdWr+xsQGW0swUYLFh4kS2Zjz?=
 =?us-ascii?Q?vWRMXw1TOzzVc6wL0GLoswc+MBH38lhExbnoQyPeEiG2QHKNvJJ7oo2bU5ft?=
 =?us-ascii?Q?LNg7eAAnaU0q6Tig4C1nC71ViykTb1lU3O+BLVX0/6d8dEVTCTEac314Saxs?=
 =?us-ascii?Q?YntcQ1dgyJr/92Oi4p0ICZIqJ1kOwFzt83pXiCOzIH9CxZypbGGjdm37bxEx?=
 =?us-ascii?Q?10EAAerm07uuFTr7XFM0MKcaJERmFDNkBtOHFwG6LPQbQ6fjZDxK6m49T07L?=
 =?us-ascii?Q?wVl3hEuI2nlsaeN/cnfgXAJc82g2wYJ1+0/kw8aFQIb661T3i7gs1lTbtgsK?=
 =?us-ascii?Q?B6mai53EVpjLq22UGgwabTHtOtiElZ0UaeZWh5W5VHX5dL8ppBJi0EU7K7uU?=
 =?us-ascii?Q?woytECo1JUAb0oOKYBdNItnYY4A8iYcIhWVX/ksX73gM3PAeC7H+X7qLmwpv?=
 =?us-ascii?Q?T+EAjRT5dqSfiYlEdWvgWeE2IwvKcbEG4J6bZq0zrKyJa0K64L50vndJVg+g?=
 =?us-ascii?Q?CVWOq5X3Pu6Uyv5aInhryo8NfqiwYiHE5XWyRwI/fhEvdPJNo9xaDqugBEf+?=
 =?us-ascii?Q?gloK6GUygaFAB1Vcb5XuPSgLXNVpXZrtEMwTWgyXqMqJxvKKtoKYsb86UaBw?=
 =?us-ascii?Q?Q2fNFib4kB4Y9KQxToh3bMm9HsveL0yOUeteFK1EBl+DkwxRk+S/5vSIXGUu?=
 =?us-ascii?Q?h85l02oMjvg+VQ6M9Aj/4Cbh6FJngIakhrKnMsyYMjlygp/IBDHGibiMWZO5?=
 =?us-ascii?Q?Xpll0q7O1W6jtx+c0wOj5a8mrMtnMM48G9AUvnuRIRPv3asTu1Kz7Dpdh1jE?=
 =?us-ascii?Q?D878MqexNSqnzprLe1vDNseo8JkVCI8fQYlyKMg2DfGJoyBXe2mVhRXhjUcS?=
 =?us-ascii?Q?uhmkKI1KOto+mK43n5sboOAuykCh1BaoVBd37uWSJERa/qpJXmXDpeCWt8vu?=
 =?us-ascii?Q?zfI632H81j8OpoX1+jLXQhhzSxd8l0vDlawUhKBofO2j3aJO0+23U0tBU8VT?=
 =?us-ascii?Q?Q45XmBjqzImCcYu64gStLVHV5S6HIt9GIq+Pj5Cvc8mphgChLxTEbly4QP1W?=
 =?us-ascii?Q?EI9q03V8OjWRg6oewxwD86wAkDrWEsHnDpFgfl6RxN3vtO6t/5wQ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d7385d2-6516-44fd-f942-08df522ff757
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:56:47.8637
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kMvuNavi4d01K3YT3Yuw5xP9mc7UK0QJUqL/UHdCwXf/C5ii5UvR3eCG9O+tE2WolZUrzzjewE2HdLl4MJdk6dX8nEpPsh2fp97dABRpSCzRtG8ZbDmpJEXR2yxaBvcY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB9555

On Fri, Dec 04, 2026 at 08:16:28PM +0800, Tian Xuechen wrote:
> STM32 DMAMUX routes peripheral requests to the STM32 DMA controller,
> and STM32 DMA and MDMA channels can be chained. The three built-in
> drivers are not designed to be unbound while those paths are in use.
>
> Set suppress_bind_attrs on all three platform drivers to disable
> manual bind and unbind through sysfs.
>
> Suggested-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
> Link: https://lore.kernel.org/r/f2a156ee-55d4-4a00-ac75-bb51f1785a9d@foss.st.com
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---

This difference purpose patch. You'd better send seperately.

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/stm32/stm32-dma.c    | 1 +
>  drivers/dma/stm32/stm32-dmamux.c | 1 +
>  drivers/dma/stm32/stm32-mdma.c   | 1 +
>  3 files changed, 3 insertions(+)
>
> diff --git a/drivers/dma/stm32/stm32-dma.c b/drivers/dma/stm32/stm32-dma.c
> index 4688cebaf..f34e5e36f 100644
> --- a/drivers/dma/stm32/stm32-dma.c
> +++ b/drivers/dma/stm32/stm32-dma.c
> @@ -1764,6 +1764,7 @@ static const struct dev_pm_ops stm32_dma_pm_ops = {
>  static struct platform_driver stm32_dma_driver = {
>  	.driver = {
>  		.name = "stm32-dma",
> +		.suppress_bind_attrs = true,
>  		.of_match_table = stm32_dma_of_match,
>  		.pm = &stm32_dma_pm_ops,
>  	},
> diff --git a/drivers/dma/stm32/stm32-dmamux.c b/drivers/dma/stm32/stm32-dmamux.c
> index 57318715d..b3cacd57b 100644
> --- a/drivers/dma/stm32/stm32-dmamux.c
> +++ b/drivers/dma/stm32/stm32-dmamux.c
> @@ -393,6 +393,7 @@ static struct platform_driver stm32_dmamux_driver = {
>  	.probe	= stm32_dmamux_probe,
>  	.driver = {
>  		.name = "stm32-dmamux",
> +		.suppress_bind_attrs = true,
>  		.of_match_table = stm32_dmamux_match,
>  		.pm = &stm32_dmamux_pm_ops,
>  	},
> diff --git a/drivers/dma/stm32/stm32-mdma.c b/drivers/dma/stm32/stm32-mdma.c
> index 04639e4b5..e2e638a1f 100644
> --- a/drivers/dma/stm32/stm32-mdma.c
> +++ b/drivers/dma/stm32/stm32-mdma.c
> @@ -1806,6 +1806,7 @@ static struct platform_driver stm32_mdma_driver = {
>  	.probe = stm32_mdma_probe,
>  	.driver = {
>  		.name = "stm32-mdma",
> +		.suppress_bind_attrs = true,
>  		.of_match_table = stm32_mdma_of_match,
>  		.pm = &stm32_mdma_pm_ops,
>  	},
