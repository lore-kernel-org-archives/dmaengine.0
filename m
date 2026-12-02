Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796244223;
	b=re+ZMOCE7Lj1haC/GoZbMqVkCKSnKTaqpOfiz51t9YCeg9Yqpvnn3u2/bbGPK4bdxXlT
	 8ueFtKiz2N3cWNfTCRYU2vcnzXBfuniueLOliYIOBuRN9YDEouSiHcVU+lwjFtLqqDTas
	 MQUfhH5JdES4l+9zR3vo+K2dKXc8S0d4Y6rKr5oE6L9jfhcOiEJO/BMJTj9dmmLxNHB6b
	 kWuTpkO43x7vdiX9F6KJpvYgu5n1Dl4eGZvBwocVnWXkkjK83D/Vs8V7P8M+ex6ZTIxxj
	 VXm3EBU31KFsdQewCbb1F1bdPOdjSs85Pa49XqYAirjZ0qhXIeZwKWaQqy62pBmYvcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244223;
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
	bh=bEo3kcAWzlAKWeBEAPwlNf1bkblze1XQyAYQ+sKfNCc=;
	b=Yj1S0/OJVSJQMPLUrGn8tNGAyzQia6h3r5DFK2EHdoXv09WOWvFaTP3oAYvdgm6GL+/9
	 4fWIrIQJYbPcXsrnXoBEj6TUiBmX8ZwVK05FINdrbrnX3Cbka5C8pPEYEHrOlHZWwG/If
	 qN6SIGxWtDfOjhh4SqT/jXCxZnp7wkvOQ85viueARiTxTqKhmuNuYwt01WDLqL2u/e9Ei
	 ve/fQ4DWPPlOHMxz2CSpyBVbanHBIv8a79BYuW4NYGcGCe/1joZMN2hQPlxNxtXyeOpCl
	 b73LYc6gTsvfkFQ8e4nvfp1KCgmdRLU+oy2pE+OYiUm9fU57y4JuqjRSTftSpKZIZCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=laiSpp36;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.8
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013008.outbound.protection.outlook.com [40.107.159.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00C8606A322;
	Wed,  2 Dec 2026 20:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A00C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=laiSpp36
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g9D2jgrUod+xlmlt9W75920lSyKTZiGv7c8xaUtOVPmF5lCEu2ttK1hya9CPwzbzmJVKa14MWKp4Orzl1vHP2qfUU8ew0LWrXc4d94V2ykrSj6xw/cWmZyChLAUUIxsRyl22YsaqPGwIMU0kOiW/MYt/BXgdrDYD4ouo75K2GRjB/u6q8Fjv0taDQRBGdsH5LgEx169cveoaYL4r+CiIKcyW9q8nGTNdVUJUTHkgR/dn7CpEV/IFalX29CsQ7wLCjsZhxOoT7Yt4S9X0Gv1llAghNkwP3Y3PbNmgG3YkdZjqhUQ9lE3+anU0aVVMHha8Wrp9opRC3QCuhvygh5sXsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bEo3kcAWzlAKWeBEAPwlNf1bkblze1XQyAYQ+sKfNCc=;
 b=BqtfPKyA2eYD0ykRap2Ktzlp3ZApkW8zyq3x3NXqcKSCdYK9RUlrn2jJBRPtAuGwP0BX1KS3YQWYB/RVdiUFKh7m+gM4MI/cxjewB/iPK5DG4u8dyEENHZwyLpaCfC5MrmbEP/hDL1xCDciKR1z+JUvUzKDwryyUAVDRgc34qtBwunHXiGdUejRHx5eGln1tu6ryviITl4aHn21szTqcrFn265NVepHDrxRP7ctq7z/lb2wqEjDSXtW23kB02j34esC9KIVJh4to9oL8rvZC6mRVhJiQm8yuQG8Fsc5NL7XYaKABvrY+TUlu4Kcg+jC0AIajoc+4tFAoQUn/ScLWeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bEo3kcAWzlAKWeBEAPwlNf1bkblze1XQyAYQ+sKfNCc=;
 b=laiSpp36jWhc/Fxn0GSCM8H/mtAVjoRhwTxH0uLh9BbSrKKCAn6LfnW2+VgJoZ6uQZkvc3GJrbWgPyw7AOzJrh5oBK4NSDSouc5PLk45VmlGW1lhGVx0DHYItwCO1iFkqrYysNK/sulg8dh++DQwqnbdxr1egPB2co1Xu4u13rJ3mEXs4fJVbXwk6rrOSvWuvR73w0rFnKmzoR9Xo5B2WszZmlDeyaj8RWwdV8XTu0wZIpYumnwvpGEFikPCogyDFvjfXzfsz1ZwGVZlOXEjVTQi1Ke3d3+lZs+ukVy4Q7e7N3z7U54m4LN/h4j12o3ITfRhqEt0ybfrj5L5ObfAmg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB10284.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 2 Dec
 2026 20:43:37 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:43:37 +0000
Date: Wed, 2 Dec 2026 14:43:28 -0600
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
Subject: Re: [PATCH v4 02/28] dt-bindings: dma: brcm,bcm2835-dma: Document
 the flags of the DREQ cell
Message-ID: <axCC8IA5o39w1Xej@SMW015318>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-3-andrea.porta@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-3-andrea.porta@suse.com>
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB10284:EE_
X-MS-PublicTrafficType: Email
client-request-id: fa20f62b-f3f9-4708-a6df-5a82a2d238fb
request-id: 88c395b0-ec55-4de9-d2cc-08df50b4f0e5
X-MS-Office365-Filtering-Correlation-Id: 88c395b0-ec55-4de9-d2cc-08df50b4f0e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|7416014|376014|1800799024|4143699003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261021123027099003|261028144727099003|261021135927099003|261026121527099003|261022105027099003|261026140227099003|261022113327099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	J7ywJNsrzWUtapGNodHr0MhvHRkTaFyYF6WFXa0XpQhQG5+G6u3JZlV4/l9dCXt22hy7RfPcvBfxFs/3SlRktNCC4GuwEbOIA4uYSyYgkn4vsDC+TslMh/MvBxfiDM8m5psKFI2RkGhGEmtLTw0tb1SGLYkx78uRd6ynjc2vftKPNtosdVa9axEzEoo5Fjs+/7jFjaevBs9QgBx1wKiTLFD0DyA1M/kn2z0rmsdx9vSwqYPSJ5jXg9/ru8tU6UU/A2WxjCgdQWiPNHyyR4L0X90XMBfH7wRfra8cDAhOqvekxxEvMPaD6qqmE0YysOIFJl3dpDJ+vqlzON9yQvXsWrVrJoVLR7D5sWlH1MRmeeoWR6RLhbyjAWfUM8cOIXxNx0C/pQdVueC25KCAHXHgYZ6vtvi61UT0Phb5u5zkvfTcBDE65g3ZuyKuOU7hE2a+2jRObwY178+z3ozTD0Ww9Wrxk5O/6FelR1GzMe6KfczAaKT4URhaZWJvyJLl3sOtqKtCMVUG3EbZyQU83JROPY4vMgsEwCyPRjXsUq+j5wHeJsMbQ8dIx4L5qJfkr0LZEHQs9NJOQ6PKAgc3ULoyxjVQPcd6SS5fi52eCw3z6CxIB/vjHCWcPhQ+JkOqHxsPRT9WrJ+SGYNL4IcjVpIk26ZOwju6r1vuVcgRC4AL0VE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(7416014)(376014)(1800799024)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261021123027099003)(261028144727099003)(261021135927099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022113327099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3YXN9ip3HsEYxOZhwZ6vBAmKMV785Pw15i0+BKf+ec0vd5dEy+bVQbU7Wnkf?=
 =?us-ascii?Q?+iiAve/DS0CApqIYrzMQrg5khRhs//ch9+7R5FR5Q62J/pPBMjCAmFteBwbZ?=
 =?us-ascii?Q?s6XB0JXvvVEJvVGk7cRP0f4Yyfce+C6hf+i+g+R8nAf1pMhQ3h1vzzWGpStm?=
 =?us-ascii?Q?G7Za2dwXmAK1ftTNX6wkveABv1j2dRBbWHdksOpgoMKXwPHKtEtJEATCjWQP?=
 =?us-ascii?Q?QERbpUZPjHok8yYjQ1y15pe1p0ibABO8cgoiPcSSj6Cn+qPYoxRwcFxOej7D?=
 =?us-ascii?Q?i+95Fg/0nTai/PwN3dwofmwx6XVZ1jWE6Tms+xgDmzQ3BVZnY0KgH8ZL5D2D?=
 =?us-ascii?Q?69tz4ETnsM927/e/bLQiL3T/Epj1B2G5DMoqm4MjZ0QBPlarzsutqWei6Pvt?=
 =?us-ascii?Q?UnQYhWN3yHWfAnMGOSRmU7ENLxQpczG1z8L8j6oJ62WrwNBBJC6AdvDAr3iP?=
 =?us-ascii?Q?n+cfF1UH9Q/ofSeYs14pe+Qnv/wXKaBwFD8lAi6lj6XWtqxpbazkzFH4XI+n?=
 =?us-ascii?Q?cX1fseuBAJyI5rgUEwCQOxM9TfnQh88kdErEMnKhr8+RJSsVUW9aLXsxZEOH?=
 =?us-ascii?Q?qU4otYJdIUfgG/hbCNJ1iNRoecofXMUaaXPlxjjZQOCiXO9zGlHr2z5ElFam?=
 =?us-ascii?Q?pAp4qa8f8LPcsLI3ZJrOXn31eYAp2mlQ/BICipYTEPs7jZ1ZXtxwYdpY4Wbh?=
 =?us-ascii?Q?IijXUpLT0EEPz2G6qrkC5iudOidurg9vXjJbeTH0/AE0gxQ8YqloSXf6LMmw?=
 =?us-ascii?Q?H65A+QDmuCEeqHFiuPoDn0tuKL9l6xF16eQFy0zsXLj7UdRBoh5oClD7tEZe?=
 =?us-ascii?Q?zdHMzmc9cn9GfmqNCew0f1CL1PPUmHRmM3Fqx5fxfTEvQ/dVGulcibmnG+mA?=
 =?us-ascii?Q?4KxW3N5d4jEFou7yo1LFsYCJ/s22DLYxvoP9YAtgwmpKwvwcMiDf5I3fVCm7?=
 =?us-ascii?Q?/9371FnG7NODgFDq2D9JN4Wpu6Mc+F6xCuIZo49O/Q/BTdp77lmgveatW+WT?=
 =?us-ascii?Q?tUbJGuRAPuMTJI/3BY0xuntJbN3nj49/kLuox+xaWVV6NvMawEbS68p+Al5P?=
 =?us-ascii?Q?1E0s5k8Fl1gK05bY24Fb7wpsAT2WRbsCCz9CSW3PAHXpqf+2U7z+WSjr+fAH?=
 =?us-ascii?Q?lTGJInrkTi26BQi2iyNnqEjIdNwwySSxXtrlv7zVs7dMOH563ROtrHjCq0GN?=
 =?us-ascii?Q?xNn8ZEvGdetANc2i6rH5MG2+EKGDBYtjyKcfp3sjz6ECP0Gjq+hXzE2GYCXT?=
 =?us-ascii?Q?Y5nV4Ap/GDMmrqq9SaJU32JPy2XXcSGz70ckVVIQjqOQUfvceYG+Trafmg9e?=
 =?us-ascii?Q?eA//wCi0iE4qB8sFnLs+azIX0xCbQeqdb47z9xoHD6icSNocqMVdnE9SmcCA?=
 =?us-ascii?Q?srup7A58IcRyxY3Ejek975Hc4P7KL2tnTgkSAoNDJDUJi/vCZT5rnPR5qsrb?=
 =?us-ascii?Q?kW+z+gqWobI8wiSuGu4oIPR8enStJ0Yu23kRCGeyP7Pk7gcLxFuER7sNdbrn?=
 =?us-ascii?Q?t3nOImOlBMzWJzcwCvCRv/rEyT/+GeuJn3DdBxMSIjE2Wz5cP5ijs4HGgFg2?=
 =?us-ascii?Q?FW3v9WR+52eDxJNC9ItXzCn10Tqw/LhQ0TU+qDQKTaA9iFRDYi7tqctwiKTV?=
 =?us-ascii?Q?TTXmDXJYPuZ+Z+ch+HpWSJiAx4+npBAQ/JfvAxaSfJNGg3j9rukzB0OFcYPK?=
 =?us-ascii?Q?Dy+daDs7zSpy07G37ktQZzxX8iuov6mhljSb0EnrY1GD1KjV2JhkKns+hadw?=
 =?us-ascii?Q?GCVtOR+kLH69NwOWSV9XJW8eQ34sEi8W9o/xyeJORaHGDbScDpW7?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 88c395b0-ec55-4de9-d2cc-08df50b4f0e5
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:43:37.8083
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eMKUhT3rNr0YCi+CFtunhOdF+1/yS58W1cGWwSce1MDippPN5qb1YojU9tnr+bzMoMBHt2y4KnkD8mqAq3NnnIr4wKD0H98vbytDVI3YYft8iZKLqOM2LXDts8CwB8tG
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10284

On Fri, Nov 27, 2026 at 01:21:52PM +0100, Andrea della Porta wrote:
> The single specifier cell is not limited to the DREQ number: the upper
> bits carry per-channel flags (AXI priorities, wide accesses, burst and
> write-response handling), which the downstream Raspberry Pi device trees
> have been using for years and which the driver is going to support.
>
> Document the meaning of those bits and add a header defining them, so
> that device trees do not need to open code them.
>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  .../bindings/dma/brcm,bcm2835-dma.yaml        | 13 ++++++++-
>  include/dt-bindings/dma/brcm,bcm2835-dma.h    | 27 +++++++++++++++++++
>  2 files changed, 39 insertions(+), 1 deletion(-)
>  create mode 100644 include/dt-bindings/dma/brcm,bcm2835-dma.h
>
> diff --git a/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml b/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> index c9b9a5490826..f81740e49301 100644
> --- a/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> +++ b/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> @@ -37,7 +37,18 @@ properties:
>      maxItems: 16
>
>    '#dma-cells':
> -    description: The single cell represents the DREQ number.
> +    description: |
> +      The single cell contains the DREQ number in bits 0-4, optionally
> +      combined with the following per-channel flags, which are defined in
> +      include/dt-bindings/dma/brcm,bcm2835-dma.h:
> +        bits 16-19: AXI priority
> +        bits 20-23: AXI panic priority
> +        bit 24: use wide (128-bit) source reads
> +        bit 25: use wide (128-bit) destination writes
> +        bit 27: do not wait for AXI write responses
> +        bit 28: wait for outstanding writes before signalling completion
> +        bit 29: do not pause the channel when the debug signal is asserted
> +        bit 30: use multi-beat bursts
>      const: 1
>
>    brcm,dma-channel-mask:
> diff --git a/include/dt-bindings/dma/brcm,bcm2835-dma.h b/include/dt-bindings/dma/brcm,bcm2835-dma.h
> new file mode 100644
> index 000000000000..ace34c32a860
> --- /dev/null
> +++ b/include/dt-bindings/dma/brcm,bcm2835-dma.h
> @@ -0,0 +1,27 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +/*
> + * Flags of the DMA specifier of the BCM2835 DMA controller. They are ORed
> + * with the DREQ number in the single cell of the specifier.
> + */
> +
> +#ifndef _DT_BINDINGS_DMA_BRCM_BCM2835_DMA_H
> +#define _DT_BINDINGS_DMA_BRCM_BCM2835_DMA_H
> +
> +/* AXI priority (0-15) of the channel */
> +#define BCM2835_DMA_FLAG_PRIORITY(x)		(((x) & 0xf) << 16)
> +/* AXI panic priority (0-15) of the channel */
> +#define BCM2835_DMA_FLAG_PANIC_PRIORITY(x)	(((x) & 0xf) << 20)
> +/* Use wide (128-bit) source reads */
> +#define BCM2835_DMA_FLAG_WIDE_SOURCE		(1 << 24)
> +/* Use wide (128-bit) destination writes */
> +#define BCM2835_DMA_FLAG_WIDE_DEST		(1 << 25)
> +/* Do not wait for the AXI write responses */
> +#define BCM2835_DMA_FLAG_NO_WAIT_RESP		(1 << 27)
> +/* Wait for the outstanding writes before signalling completion */
> +#define BCM2835_DMA_FLAG_WAIT_FOR_WRITES	(1 << 28)
> +/* Do not pause the channel when the debug signal is asserted */
> +#define BCM2835_DMA_FLAG_DIS_DEBUG		(1 << 29)
> +/* Use multi-beat bursts */
> +#define BCM2835_DMA_FLAG_BURST			(1 << 30)
> +
> +#endif /* _DT_BINDINGS_DMA_BRCM_BCM2835_DMA_H */
> --
> 2.51.0
>
