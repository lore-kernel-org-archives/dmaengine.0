Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796335576;
	b=5ZFZM22F0xUuQR9+fWAIY+NChH6E5YD/WcvbspHEVJ34UPA8ejkmbcmQhHyewYlrhVxB
	 4iOj2yFxW0HwluhWPSWfFzs4wi47r3vui9T3cQwBHJoPBfDBF5i7N7TO9NX9/oqvuXAmB
	 G4YjThmUZiHKvl1EA3dFUzD9aBUQR5LxE/gXZrXVNl7Xx9Rhu2GsUilUpQ8uGWT8HDJKC
	 9xlAAFC1Pb+5L51cEn+TBkyVQpqH3X4VaQEGP5G8QbQIhoHgk8yiu6u9Z2+bV3hnHZelS
	 8/fSudDA3rOjIUZpFjseSKxJ3Eu4GJ1yiBAWxiU9BGRPxnfLC1jkjwfFyJZQiotUBpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335576;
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
	bh=F0PdtN95tHRBOhXZRrnhKHphHfk3pnoCMp9h4V4y8hA=;
	b=lpAxHIrMfsFgI/su/ZjqTty+Hz4kC61RGELrjeaBURTq/JH8eB9XLcg88Ru5ptK3OOCX
	 eLJpXq6ugFGMAWyhrFeaY6GB90gAOIocGNqwXFbHpAXa4e7fhSa8b5arEyhXZgNheLtta
	 xC0NJrqQ2VfQIk/i+qEYIGOw6N15lsQ5VQvJ28pX8PYnEjNrGJEN/1aUulK05Z6B8REs6
	 7/walc+JEMUHEx2uboR2R6l1MjDO6P5op49AmjoDo9Tpb6SRmhMEOEcSHKY+MW2HvrEva
	 iQMzUuFZc84zTcY4N0e7WReuegOOq8GMjf5Zwou3eQc+I9UVtoN03APzo1bL8+4K0fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=i8X7E6si;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.34
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013034.outbound.protection.outlook.com [52.101.72.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC83606A32D;
	Thu,  3 Dec 2026 22:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC83606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=i8X7E6si
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HlkB+qPqhOkQbSWYv5MCVQEggxo6e1HoOUb9x1g5aDQglP0hOQ8VBcLmTnVPs3NCNNw5V2GSSK0dkj0ydcc/LS/JUPxud99wjLX4ScaznUBAb3v14yok0SMrLjAxq2G0WdzHsbxZhcCwFfEibxviCAShUMzPVMn+gCT/BN1/+WqzjLlthV2Cvy8FqE/bEXGJ98g6BqVCNg452pxOq8EbQmv8JwoxnYflhC/GypSsyHB465LBzH3knpNJlwvNc/pTpu0VDPFLEdbC/WWjwIQ+52iB1ezJU+85Sojv0gSYrnproafwCKPKv19u4fkO13WYut+yqKWkCad5PhvFwWG34Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F0PdtN95tHRBOhXZRrnhKHphHfk3pnoCMp9h4V4y8hA=;
 b=sHSkTA9/MaW9RZM0z2kfsFGfYAmBLXJ2iel4YBsDJzyzqSLYLKOQkGTy6MCXxwM+Fy7fIkakesfEte1HgIMh6nHZe/bfppxCAHp6PMZQP0NbmEpzZs8wmfs0iXIfa+aVlaNGo9PqPWxoeFVFMpsNbVY+lAdJqiUBYUdBaIV2mf4vTFOTGx3+Phpq9YMzwjvgOautit5Hfx/eWflyMhu7ITs0s/4kKG6Vau+vOQ7rmgq2lKRXft63DQrPYko6j04SdP8KrVt+wYvjdT2uFruz6q/dJg8ru99UBAZl7vXXmgfE4Qz456X13Mp6rYmusuoVDBB9cE8TH/1XU6q98BHERg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F0PdtN95tHRBOhXZRrnhKHphHfk3pnoCMp9h4V4y8hA=;
 b=i8X7E6siAuPaWmz8Z2kh2pPJ+CcekFxxVNbEikRDiYFnkN66iLZM24Q9Vgxdp/Uy1ZzqWJHBbdUmylnET8VoeYHQ5JEE26K3XhCcbzgyamFBK/5/P6/LEBHBjhi6Sz6m65+3wvtnO78bViRM2ChqueooXjJWjnPsuw6Sz89ujR+8M9LcAvW9UcPfCshZ5c10ELfGEe/Mz/VVLq3LUM+3x9ewOgkA6fuqxMvjcpkRr6wt0zNHyKTq6V3EQEv1u6XzOli9Ridh9pVUR8nvZ3DwwIpx7bzCfqY+Her73B7Of5CKJbt4JswLl6WiIYObFcH31gAqWpc9fnmmm1xkXxRHLA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV1PR04MB9086.eurprd04.prod.outlook.com (2603:10a6:150:21::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 22:06:12 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 22:06:12 +0000
Date: Thu, 3 Dec 2026 16:06:04 -0600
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
Subject: Re: [PATCH v13 16/20] dmaengine: ti: k3-psil-am62l: Add AM62Lx PSIL
 and PDMA data
Message-ID: <axHnzKlrZqOtwH3B@SMW015318>
References: <20261124-dma-upstream-v13-v13-0-bd4251fdc6d4@ti.com>
 <20261124-dma-upstream-v13-v13-16-bd4251fdc6d4@ti.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-dma-upstream-v13-v13-16-bd4251fdc6d4@ti.com>
X-ClientProxiedBy: CPCP307CA0010.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::9)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV1PR04MB9086:EE_
X-MS-Office365-Filtering-Correlation-Id: 4fd7225b-5734-4fbf-0fff-08df5189a435
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|23010399003|376014|7416014|366016|18002099003|22082099003|261021135927099003|261021133027099003|261021130227099003|261021121427099003|261021123027099003|261102123227099003|261102130727099003|261028144727099003|261022075727099003|261022105027099003|261022113327099003|261022115727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|3023799007|56012099006|11063799006|4143699003|10067099003|6133799003|261009220027099003|261009221227099003|261009221727099003|261009223327099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	VQwaNmzuGRahvEclV5GV81O+eHG1H4cyukdEjOGsguenSM8I2cWdAxe238rxqMiZ7nNoRECkZFIzsNn5B+QY/LrURRAcWj6jwPNNeotr/k+U4WkMwOaDTUByXrrUaP7iZo615G+30fWtURS7EjCWkfvVv5krE7g6Newjb3t4qdCQt5uBJUacseB9hab/asHUdDz+2Ob4jwgpcGb4hs+AeDIAPURyBXRdlbSy0oLGyS3xLf3STzuIHl3GT4Da4Wn3g5899O+65ky4R4Eah3Qx+NBublcyMzcO06iWQxZzkYmCH+E24p4HBiOnhwIke0b77vd/vMpNlui1lBvesbZf6SLu+Cmv5GqZvnbRFwd0gJvygX6epkGiVJe0KeQ6OSfhuF7JrzoDz4QtSFzIFIeIhCLE3BYAtib7Wqj0zxosHrPtHIWFzd96K0XvkFsrfhAD2CSoeUFnzMiHFQBRZikO4QDpRTEysvYpou3zNz5+TrgbwfGCWodC9Oh/QRGC1s1dUfP8ZIBfW6t6oJGkjf/V8xunN/YmURoOK1KckS3xLvm5rH9aWYS40pRYwGLaLkRuhaKfzQR10c7Y7jl8ft4rte5WQUTqY8nfZxk7MQ62EaU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(23010399003)(376014)(7416014)(366016)(18002099003)(22082099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261102130727099003)(261028144727099003)(261022075727099003)(261022105027099003)(261022113327099003)(261022115727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(3023799007)(56012099006)(11063799006)(4143699003)(10067099003)(6133799003)(261009220027099003)(261009221227099003)(261009221727099003)(261009223327099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UvhvPf6aCTpvHgLvWlmChsr9jtCBaI4EerMWEzH1qj1bPPL3EWi73onF3dNc?=
 =?us-ascii?Q?Th8aD7LJHkgBjl94whaltY4cVqYAkzSoBHIbUr4nFMdE26xAHcozW7oMnDRD?=
 =?us-ascii?Q?9JrF+1q3ckF+e06T+IhXaDpgNW5mLp4rQ6iSWxoVkDoZfF5OTyfXx8V6wAo2?=
 =?us-ascii?Q?gVaZZElBaDU0km0wdERN6CtI9feyqtluuh3nyQZaqv6KkX3igS9CdgAcJplE?=
 =?us-ascii?Q?IFzzUcb8MKbaLwrX1lSxv4DJtKdeMiwHmAJ3O4meMndJx5UM0ixDFDQseVtk?=
 =?us-ascii?Q?sY3T9Ipfrdwz3R4502KE3FstpK9msqDhIVOtIreBglKS9F4IvTpS2xI6h/Lg?=
 =?us-ascii?Q?3pUDps4L7qiCNCTHIXINv68tjWHTTddRR7yYlDe89SFO0b8WucmbjT1+d02E?=
 =?us-ascii?Q?5kRJqMi14VXaCEFQcZjwq2PloFLVT2J1Vz5R3/gveaJ/xgms/XapNxyLDQPM?=
 =?us-ascii?Q?pXlDFvlFd0MekgTYLJfqKF5rKld6mVNnLeBwjQ67jZDjY36bM95dcY4BkOvN?=
 =?us-ascii?Q?STLz4i1bxXYwgcn9xLh/1Uo7bqEIhfr70q/5JKCY35y3cB1gKHRLsTdjnWTT?=
 =?us-ascii?Q?bS97dPk/5Z+fqbaRSImDOiPGSOef779+xHW89PPej+bTsAcvj1eNmOsURQ8i?=
 =?us-ascii?Q?X0waL2DnbGJWSgLlcFtzmzKGJZK+YyrjcBPmNBzaxiTYn2dw0IEaC3DAaFTM?=
 =?us-ascii?Q?upZj1KmHcnpoxDrJ0PyLrgy72DhNvTb7F6g/bqcIde+hdGav/tweB2FJz78d?=
 =?us-ascii?Q?nasjcQM1BOLDwAQIVDBhCMT5u/0sK99V5yjKxmP3tFD16NOM8LY1l1m+7XQd?=
 =?us-ascii?Q?1k8LkeJIc7Zkc7r1y06VGp5QzDJvZH9flGMJ4k5nJJodDwUrsqgjwL+pLTjz?=
 =?us-ascii?Q?QUekyRsVSGy61tX6tpsgWiwX06mv3Ht9hfvFozXt3sqHdmtTnFyomI+Th4db?=
 =?us-ascii?Q?CF08aFA0YPp6wjEBFJ3n/IU0FKiUQof6RYJ6LnrMEeNLJ7THgqJGkPdpCM+4?=
 =?us-ascii?Q?EbGejnzzK1PjoU3CBn4e3EKBAiHNwannbLbbSCIp5n3kSfI0RRRqTwrKvV5Z?=
 =?us-ascii?Q?ec3ytaCbbye4GxczmpWDwpMvUti3j19LC2gEUODHlyXqV6Gpa7QOokYjmfNL?=
 =?us-ascii?Q?FA2nI/jw7+D1n9m2rf98Oj53pq43hpIpBB+WmBCkwwxTFAg15ztrvWSbbDBC?=
 =?us-ascii?Q?ZbbqudCrvQ2D+udTKCz64GzShTS9P3g9/Al+vrGDmUEPPxiXkcOBnXWiGVvC?=
 =?us-ascii?Q?o3UiTycpIAEQwdXu7aOoSfU8Fxn4jIECFDGe6OVI7JZAeNP1KjPe7qyF7t2Q?=
 =?us-ascii?Q?2kPm2yMm8U+m3NFrIcf8TBi8cLu/G681//OiHD6EooeH936/H6oUMa719mxk?=
 =?us-ascii?Q?vSugws+A1vki/a9UhaVlnt8TtalMhvxjsNdmG3vjkR5axsLP+Axj83Yb5f46?=
 =?us-ascii?Q?Mz7hJV2bO9HrXsRaGL3OtFq74S7v+6vb1RGa+KI4Y2xINcnA/VTXfVj8/5xJ?=
 =?us-ascii?Q?v4i8EFP4daiqFDdC4FRzzXme16gq8Hue8kqipYpMnyy87EZXiVS08slevdrP?=
 =?us-ascii?Q?inm39CAZaah09Y/ryKV2Y7lOAsYBszXxInSLNBYfUY/cOiixWm+nvN/5cuBf?=
 =?us-ascii?Q?t44Jtg5FPnq56ROjNujbb1JyPN+oB/zfUi8l3rMqRSLSGxn2RlPf5S88p+so?=
 =?us-ascii?Q?wHESNe6ExZvS5oHatKZEz3oXjHmQ+FXF1Z8ZfbBxPSATTKDPiImW0p5Y230L?=
 =?us-ascii?Q?SZekPzkqadPAlrv5OZH492QXAAzW81Jm7p4BDKSuQH2/v8H/URp4?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fd7225b-5734-4fbf-0fff-08df5189a435
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 22:06:11.9752
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nb6UgcZ4dTHGfCzilfV6+PtOJIq9/dcDnTOy5ydm9aZNOSlcE5egPC2s2f7AM9raDwgw6lcRK29mCfdjzo4EmCFYOdJz2FzYKpurfM1tEX91qQx5l/NNKyjAWxafTfAw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB9086

On Tue, Nov 24, 2026 at 05:15:18PM +0530, Sai Sree Kartheek Adivi via B4 Relay wrote:
> [You don't often get email from devnull+s-adivi.ti.com@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> From: Sai Sree Kartheek Adivi <s-adivi@ti.com>
>
> Add PSIL and PDMA data for AM62Lx SoC.
>
> Introduce new PSIL_EP_PDMA_XYMF type for channels that have multiple
> selectable fifos. Also add a new fifo_id field to psil_endpoint_config
> to specify the selectable fifo_id.
>
> Reviewed-by: Vignesh Raghavendra <vigneshr@ti.com>
> Signed-off-by: Sai Sree Kartheek Adivi <s-adivi@ti.com>
> ---
>  drivers/dma/ti/Makefile        |   3 +-
>  drivers/dma/ti/k3-psil-am62l.c | 169 +++++++++++++++++++++++++++++++++++++++++
>  drivers/dma/ti/k3-psil-priv.h  |   5 ++
>  drivers/dma/ti/k3-psil.c       | 106 ++++++++++++++++++++++++--
>  include/linux/dma/k3-psil.h    |   3 +
>  5 files changed, 279 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/dma/ti/Makefile b/drivers/dma/ti/Makefile
> index 3b91c02e55eaf..41bfba944dc6c 100644
> --- a/drivers/dma/ti/Makefile
> +++ b/drivers/dma/ti/Makefile
> @@ -14,6 +14,7 @@ k3-psil-lib-objs := k3-psil.o \
>                     k3-psil-am62.o \
>                     k3-psil-am62a.o \
>                     k3-psil-j784s4.o \
> -                   k3-psil-am62p.o
> +                   k3-psil-am62p.o \
> +                   k3-psil-am62l.o
>  obj-$(CONFIG_TI_K3_PSIL) += k3-psil-lib.o
>  obj-$(CONFIG_TI_DMA_CROSSBAR) += dma-crossbar.o
> diff --git a/drivers/dma/ti/k3-psil-am62l.c b/drivers/dma/ti/k3-psil-am62l.c
> new file mode 100644
> index 0000000000000..ee77fae3787a4
> --- /dev/null
> +++ b/drivers/dma/ti/k3-psil-am62l.c
> @@ -0,0 +1,169 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + *  Copyright (C) 2024-2025 Texas Instruments Incorporated - https://www.ti.com
> + */
> +
> +#include <linux/kernel.h>
> +
> +#include "k3-psil-priv.h"
> +
> +#define PSIL_PDMA_XY_TR(x, ch)                                 \
> +       {                                                       \
> +               .thread_id = x,                                 \
> +               .ep_config = {                                  \
> +                       .ep_type = PSIL_EP_PDMA_XY,             \
> +                       .mapped_channel_id = ch,                \
> +                       .default_flow_id = -1,                  \
> +               },                                              \
> +       }
> +
> +#define PSIL_PDMA_XYMF_TR(x, ch, fifo)                         \
> +       {                                                       \
> +               .thread_id = x,                                 \
> +               .ep_config = {                                  \
> +                       .ep_type = PSIL_EP_PDMA_XYMF,           \
> +                       .mapped_channel_id = ch,                \
> +                       .default_flow_id = -1,                  \
> +                       .fifo_id = fifo,                        \
> +               },                                              \
> +       }
> +
> +#define PSIL_PDMA_XY_PKT(x, ch)                                        \
> +       {                                                       \
> +               .thread_id = x,                                 \
> +               .ep_config = {                                  \
> +                       .ep_type = PSIL_EP_PDMA_XY,             \
> +                       .mapped_channel_id = ch,                \
> +                       .pkt_mode = 1,                          \
> +                       .default_flow_id = -1                   \
> +               },                                              \
> +       }
> +
> +#define PSIL_ETHERNET(x, ch, flow_base, flow_cnt)              \
> +       {                                                       \
> +               .thread_id = x,                                 \
> +               .ep_config = {                                  \
> +                       .ep_type = PSIL_EP_NATIVE,              \
> +                       .pkt_mode = 1,                          \
> +                       .needs_epib = 1,                        \
> +                       .psd_size = 16,                         \
> +                       .mapped_channel_id = ch,                \
> +                       .flow_start = flow_base,                \
> +                       .flow_num = flow_cnt,                   \
> +                       .default_flow_id = flow_base,           \
> +               },                                              \
> +       }
> +
> +#define PSIL_PDMA_MCASP(x, ch)                         \
> +       {                                               \
> +               .thread_id = x,                         \
> +               .ep_config = {                          \
> +                       .ep_type = PSIL_EP_PDMA_XY,     \
> +                       .pdma_acc32 = 1,                \
> +                       .pdma_burst = 1,                \
> +                       .mapped_channel_id = ch,        \
> +                       .default_flow_id = -1           \
> +               },                                      \
> +       }
> +
> +/* PSI-L source thread IDs, used for RX (DMA_DEV_TO_MEM) */
> +static struct psil_ep am62l_src_ep_map[] = {
> +       /* PDMA_MAIN1 - UART0-6 */
> +       PSIL_PDMA_XY_PKT(0x4400, 0),
> +       PSIL_PDMA_XY_PKT(0x4401, 2),
> +       PSIL_PDMA_XY_PKT(0x4402, 4),
> +       PSIL_PDMA_XY_PKT(0x4403, 6),
> +       PSIL_PDMA_XY_PKT(0x4404, 8),
> +       PSIL_PDMA_XY_PKT(0x4405, 10),
> +       PSIL_PDMA_XY_PKT(0x4406, 12),
> +       /* PDMA_MAIN0 - SPI0 - CH0-3 */
> +       PSIL_PDMA_XYMF_TR(0x4300, 16, 0),
> +       PSIL_PDMA_XYMF_TR(0x4300, 18, 1),
> +       PSIL_PDMA_XYMF_TR(0x4300, 20, 2),
> +       PSIL_PDMA_XYMF_TR(0x4300, 22, 3),
> +       /* PDMA_MAIN0 - SPI1 - CH0-3 */
> +       PSIL_PDMA_XYMF_TR(0x4301, 24, 0),
> +       PSIL_PDMA_XYMF_TR(0x4301, 26, 1),
> +       PSIL_PDMA_XYMF_TR(0x4301, 28, 2),
> +       PSIL_PDMA_XYMF_TR(0x4301, 30, 3),
> +       /* PDMA_MAIN0 - SPI2 - CH0-3 */
> +       PSIL_PDMA_XYMF_TR(0x4302, 32, 0),
> +       PSIL_PDMA_XYMF_TR(0x4302, 34, 1),
> +       PSIL_PDMA_XYMF_TR(0x4302, 36, 2),
> +       PSIL_PDMA_XYMF_TR(0x4302, 38, 3),
> +       /* PDMA_MAIN0 - SPI3 - CH0-3 */
> +       PSIL_PDMA_XYMF_TR(0x4303, 40, 0),
> +       PSIL_PDMA_XYMF_TR(0x4303, 42, 1),
> +       PSIL_PDMA_XYMF_TR(0x4303, 44, 2),
> +       PSIL_PDMA_XYMF_TR(0x4303, 46, 3),
> +       /* PDMA_MAIN2 - MCASP0-2 */
> +       PSIL_PDMA_MCASP(0x4500, 48),
> +       PSIL_PDMA_MCASP(0x4501, 50),
> +       PSIL_PDMA_MCASP(0x4502, 52),
> +       /* PDMA_MAIN0 - AES */
> +       PSIL_PDMA_XY_TR(0x4700, 65),
> +       /* PDMA_MAIN0 - ADC */
> +       PSIL_PDMA_XY_TR(0x4503, 80),
> +       PSIL_PDMA_XY_TR(0x4504, 81),
> +       PSIL_ETHERNET(0x4600, 96, 96, 16),
> +};
> +
> +/* PSI-L destination thread IDs, used for TX (DMA_MEM_TO_DEV) */
> +static struct psil_ep am62l_dst_ep_map[] = {
> +       /* PDMA_MAIN1 - UART0-6 */
> +       PSIL_PDMA_XY_PKT(0xC400, 1),
> +       PSIL_PDMA_XY_PKT(0xC401, 3),
> +       PSIL_PDMA_XY_PKT(0xC402, 5),
> +       PSIL_PDMA_XY_PKT(0xC403, 7),
> +       PSIL_PDMA_XY_PKT(0xC404, 9),
> +       PSIL_PDMA_XY_PKT(0xC405, 11),
> +       PSIL_PDMA_XY_PKT(0xC406, 13),
> +       /* PDMA_MAIN0 - SPI0 - CH0-3 */
> +       PSIL_PDMA_XYMF_TR(0xC300, 17, 0),
> +       PSIL_PDMA_XYMF_TR(0xC300, 19, 1),
> +       PSIL_PDMA_XYMF_TR(0xC300, 21, 2),
> +       PSIL_PDMA_XYMF_TR(0xC300, 23, 3),
> +       /* PDMA_MAIN0 - SPI1 - CH0-3 */
> +       PSIL_PDMA_XYMF_TR(0xC301, 25, 0),
> +       PSIL_PDMA_XYMF_TR(0xC301, 27, 1),
> +       PSIL_PDMA_XYMF_TR(0xC301, 29, 2),
> +       PSIL_PDMA_XYMF_TR(0xC301, 31, 3),
> +       /* PDMA_MAIN0 - SPI2 - CH0-3 */
> +       PSIL_PDMA_XYMF_TR(0xC302, 33, 0),
> +       PSIL_PDMA_XYMF_TR(0xC302, 35, 1),
> +       PSIL_PDMA_XYMF_TR(0xC302, 37, 2),
> +       PSIL_PDMA_XYMF_TR(0xC302, 39, 3),
> +       /* PDMA_MAIN0 - SPI3 - CH0-3 */
> +       PSIL_PDMA_XYMF_TR(0xC303, 41, 0),
> +       PSIL_PDMA_XYMF_TR(0xC303, 43, 1),
> +       PSIL_PDMA_XYMF_TR(0xC303, 45, 2),
> +       PSIL_PDMA_XYMF_TR(0xC303, 47, 3),
> +       /* PDMA_MAIN2 - MCASP0-2 */
> +       PSIL_PDMA_MCASP(0xC500, 49),
> +       PSIL_PDMA_MCASP(0xC501, 51),
> +       PSIL_PDMA_MCASP(0xC502, 53),
> +       /* PDMA_MAIN0 - SHA */
> +       PSIL_PDMA_XY_TR(0xC700, 64),
> +       /* PDMA_MAIN0 - AES */
> +       PSIL_PDMA_XY_TR(0xC701, 66),
> +       /* PDMA_MAIN0 - CRC32 - CH0-1 */
> +       PSIL_PDMA_XYMF_TR(0xC702, 67, 0),
> +       PSIL_PDMA_XYMF_TR(0xC702, 68, 1),
> +       /* CPSW3G */
> +       PSIL_ETHERNET(0xc600, 64, 64, 2),
> +       PSIL_ETHERNET(0xc601, 66, 66, 2),
> +       PSIL_ETHERNET(0xc602, 68, 68, 2),
> +       PSIL_ETHERNET(0xc603, 70, 70, 2),
> +       PSIL_ETHERNET(0xc604, 72, 72, 2),
> +       PSIL_ETHERNET(0xc605, 74, 74, 2),
> +       PSIL_ETHERNET(0xc606, 76, 76, 2),
> +       PSIL_ETHERNET(0xc607, 78, 78, 2),
> +};
> +
> +struct psil_ep_map am62l_ep_map = {
> +       .name = "am62l",
> +       .src = am62l_src_ep_map,
> +       .src_count = ARRAY_SIZE(am62l_src_ep_map),
> +       .dst = am62l_dst_ep_map,
> +       .dst_count = ARRAY_SIZE(am62l_dst_ep_map),
> +};
> diff --git a/drivers/dma/ti/k3-psil-priv.h b/drivers/dma/ti/k3-psil-priv.h
> index a577be97e3447..970afd46a79e6 100644
> --- a/drivers/dma/ti/k3-psil-priv.h
> +++ b/drivers/dma/ti/k3-psil-priv.h
> @@ -35,6 +35,10 @@ struct psil_ep_map {
>  };
>
>  struct psil_endpoint_config *psil_get_ep_config(u32 thread_id);
> +struct psil_endpoint_config *psil_get_ep_config_by_id(u32 channel_id,
> +                                                     bool is_pktdma,
> +                                                     u32 *thread_id,
> +                                                     bool *dev_to_mem);
>
>  /* SoC PSI-L endpoint maps */
>  extern struct psil_ep_map am654_ep_map;
> @@ -46,5 +50,6 @@ extern struct psil_ep_map am62_ep_map;
>  extern struct psil_ep_map am62a_ep_map;
>  extern struct psil_ep_map j784s4_ep_map;
>  extern struct psil_ep_map am62p_ep_map;
> +extern struct psil_ep_map am62l_ep_map;
>
>  #endif /* K3_PSIL_PRIV_H_ */
> diff --git a/drivers/dma/ti/k3-psil.c b/drivers/dma/ti/k3-psil.c
> index c4b6f0df46861..1c4ae124d172d 100644
> --- a/drivers/dma/ti/k3-psil.c
> +++ b/drivers/dma/ti/k3-psil.c
> @@ -28,6 +28,7 @@ static const struct soc_device_attribute k3_soc_devices[] = {
>         { .family = "J784S4", .data = &j784s4_ep_map },
>         { .family = "AM62PX", .data = &am62p_ep_map },
>         { .family = "J722S", .data = &am62p_ep_map },
> +       { .family = "AM62LX", .data = &am62l_ep_map },
>         { /* sentinel */ }
>  };
>
> @@ -71,12 +72,70 @@ struct psil_endpoint_config *psil_get_ep_config(u32 thread_id)
>  }
>  EXPORT_SYMBOL_GPL(psil_get_ep_config);
>
> +struct psil_endpoint_config *psil_get_ep_config_by_id(u32 channel_id,
> +                                                      bool is_pktdma,
> +                                                      u32 *thread_id,
> +                                                      bool *dev_to_mem)
> +{
> +       int i;
> +
> +       mutex_lock(&ep_map_mutex);
> +       if (!soc_ep_map) {
> +               const struct soc_device_attribute *soc;
> +
> +               soc = soc_device_match(k3_soc_devices);
> +               if (soc) {
> +                       soc_ep_map = soc->data;
> +               } else {
> +                       pr_err("PSIL: No compatible machine found for map\n");
> +                       mutex_unlock(&ep_map_mutex);
> +                       return ERR_PTR(-ENOTSUPP);
> +               }
> +       }
> +
> +       if (soc_ep_map->src) {
> +               for (i = 0; i < soc_ep_map->src_count; i++) {
> +                       struct psil_ep *ep = &soc_ep_map->src[i];
> +
> +                       if (ep->ep_config.mapped_channel_id != (s16)channel_id)
> +                               continue;
> +                       if ((bool)ep->ep_config.pkt_mode != is_pktdma)
> +                               continue;
> +                       *thread_id = ep->thread_id;
> +                       *dev_to_mem = true;
> +                       mutex_unlock(&ep_map_mutex);
> +                       return &ep->ep_config;
> +               }
> +       }
> +
> +       if (soc_ep_map->dst) {
> +               for (i = 0; i < soc_ep_map->dst_count; i++) {
> +                       struct psil_ep *ep = &soc_ep_map->dst[i];
> +
> +                       if (ep->ep_config.mapped_channel_id != (s16)channel_id)
> +                               continue;
> +                       if ((bool)ep->ep_config.pkt_mode != is_pktdma)
> +                               continue;
> +                       *thread_id = ep->thread_id;
> +                       *dev_to_mem = false;
> +                       mutex_unlock(&ep_map_mutex);
> +                       return &ep->ep_config;
> +               }
> +       }
> +
> +       mutex_unlock(&ep_map_mutex);
> +       return ERR_PTR(-ENOENT);
> +}
> +EXPORT_SYMBOL_GPL(psil_get_ep_config_by_id);
> +
>  int psil_set_new_ep_config(struct device *dev, const char *name,
>                            struct psil_endpoint_config *ep_config)
>  {
>         struct psil_endpoint_config *dst_ep_config;
> -       struct of_phandle_args dma_spec;
> -       u32 thread_id;
> +       struct of_phandle_args dma_spec = { 0 };
> +       u32 thread_id = 0;
> +       u32 channel_id = 0;
> +       bool by_channel_id = false;
>         int index;
>
>         if (!dev || !dev->of_node)
> @@ -90,17 +149,52 @@ int psil_set_new_ep_config(struct device *dev, const char *name,
>                                        index, &dma_spec))
>                 return -ENOENT;
>
> -       thread_id = dma_spec.args[0];
> +       if (of_device_is_compatible(dma_spec.np, "ti,am62l-dmss-pktdma")) {
> +               bool dev_to_mem;
>
> -       dst_ep_config = psil_get_ep_config(thread_id);
> +               if (dma_spec.args_count < 1) {
> +                       of_node_put(dma_spec.np);
> +                       return -EINVAL;
> +               }
> +
> +               by_channel_id = true;
> +               channel_id = dma_spec.args[0];
> +               thread_id = dma_spec.args[0];
> +               dst_ep_config = psil_get_ep_config_by_id(dma_spec.args[0],
> +                                                         true,
> +                                                         &thread_id, &dev_to_mem);
> +       } else if (of_device_is_compatible(dma_spec.np, "ti,am62l-dmss-bcdma")) {

Can you use drv data ?

Frank

> +               bool dev_to_mem;
> +
> +               if (dma_spec.args_count < 3) {
> +                       of_node_put(dma_spec.np);
> +                       return -EINVAL;
> +               }
> +
> +               by_channel_id = true;
> +               channel_id = dma_spec.args[2];
> +               thread_id = dma_spec.args[2];
> +               dst_ep_config = psil_get_ep_config_by_id(dma_spec.args[2],
> +                                                         false,
> +                                                         &thread_id, &dev_to_mem);
> +       } else {
> +               thread_id = dma_spec.args[0];
> +               dst_ep_config = psil_get_ep_config(thread_id);
> +       }
>         if (IS_ERR(dst_ep_config)) {
> -               pr_err("PSIL: thread ID 0x%04x not defined in map\n",
> -                      thread_id);
> +               if (by_channel_id)
> +                       pr_err("PSIL: channel ID 0x%04x not defined in map\n",
> +                              channel_id);
> +               else
> +                       pr_err("PSIL: thread ID 0x%04x not defined in map\n",
> +                              thread_id);
>                 of_node_put(dma_spec.np);
>                 return PTR_ERR(dst_ep_config);
>         }
>
> +       mutex_lock(&ep_map_mutex);
>         memcpy(dst_ep_config, ep_config, sizeof(*dst_ep_config));
> +       mutex_unlock(&ep_map_mutex);
>
>         of_node_put(dma_spec.np);
>         return 0;
> diff --git a/include/linux/dma/k3-psil.h b/include/linux/dma/k3-psil.h
> index 5f106d852f1cf..36e347311f8b2 100644
> --- a/include/linux/dma/k3-psil.h
> +++ b/include/linux/dma/k3-psil.h
> @@ -35,6 +35,7 @@ enum udma_tp_level {
>  enum psil_endpoint_type {
>         PSIL_EP_NATIVE = 0,
>         PSIL_EP_PDMA_XY,
> +       PSIL_EP_PDMA_XYMF,
>         PSIL_EP_PDMA_MCAN,
>         PSIL_EP_PDMA_AASRC,
>  };
> @@ -78,6 +79,8 @@ struct psil_endpoint_config {
>         u16 flow_start;
>         u16 flow_num;
>         s16 default_flow_id;
> +       /* XYMF FIFO index (0-3 for CS0-CS3), Only for PSIL_EP_PDMA_XYMF */
> +       u8 fifo_id;
>  };
>
>  int psil_set_new_ep_config(struct device *dev, const char *name,
>
> --
> 2.55.0
>
>
