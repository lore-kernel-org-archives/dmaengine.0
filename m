Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796269782;
	b=RzX1zQZyvHoj1OT26QyHP6gAcjPj0fgKnyUBcod9f2vPl2jf5xeWxvigX93S1oJNpmYL
	 BL4+qE7L4XybWs6p3QaAePysN4xRL1wtE+zql/cSPzhFv0nN7Kv4RE1PCx/VYlPiY6Sel
	 ASnmKDUFMul35HlYtCmOyhSvGDVdulpswjPciGvLQEC66lmY5qjVKdqW/OK8QethCel/Q
	 FexAQXPcV3Cc6OWAFLaUpFqkYjnEmRK+yv06z/5x/688ebUe+MBASe9abw04EcejEWr+G
	 GpB8dRlJvGvXHvH/scyJy+Kak+OT7aCK/pIXMHkpm3MfD6eQMGnlgEeIi/VyjZgYgTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269782;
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
	bh=rggWyjDJuv+4Tmj6cO5CUy+g2iHQnGQOM+PVKeWNiTA=;
	b=jn0552W4gaXjmC6veTctz3a6PezImOiA3aotX+nt+qDRNBAMx746HEo4VmBNUd11DZ4R
	 iaj+MiqNtUx9sbQ9GKWmqOCxVcP38bitFbNQIJeYXB70LL3zTmgKLaOZTe3e/AYjemynV
	 u4z45jVMp3FkaZ6vDnECyBJ5ItdfE/kAk1Nfd6Xdg4dmYAX+N3dlwXdTmPoSGT2GsmWN9
	 meyeoudvWuJS7TvVvupJxhwKkxavn5KgfgGCrTxPcLTgFT/Y+wXqTGdN69dtmGMgrwUbM
	 dMhH28rWFdaQwABmYJNom/Uizh0RMcvzpBHmUOn1IaOecml9u86rnCireDoN5a23Jew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Q4Z3gy35;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.41
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013041.outbound.protection.outlook.com [40.107.162.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB78D606A32D;
	Thu,  3 Dec 2026 03:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB78D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Q4Z3gy35
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X6MHKu/YswwfoR94/yqOu8o+7WJuENmmo4hagPfmFpa4Wg+R6ExvgdDRE1gsgyoCLYjRzmfBJ1hnAWy2Yufs47YQgalYC8ICpqNgZBL/SEHHNmaHywbfKUwDRNUAgzDo/o4LbLz3rfzR+EdeModSpdrZZA6S4F6CwZM+LUu7aYUbhvrhGa05IhsOPbDdAzpq9syEOBaUTXQMyBO64EQP6Z9mJn0hFI/n26LGDGkiWns+VA5l2lkDnOjcwq9ohgI+OPvbNtl8Mg6V3Mq5U8KHYIgWZAIF4E2nIBeLuCD9XHAaEFScncRe69yJ1yRPnJE4Poxir29/XotS+/gkt/U9CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rggWyjDJuv+4Tmj6cO5CUy+g2iHQnGQOM+PVKeWNiTA=;
 b=E3m4YqlSVKAfBcahb5R2mkeSd5htRClCfswtkWlCtv257mRb0/A8amvSvoUqQm2h9KJOoG+Mfmv4bWYTG3dlDfyPN6Z20umH+v69ZgcOVUTHtGBXWYoEddKMH/uWauOGXXarsrNlo7NmSKK1a6iucr3dli2bIWNSfnfboxh6eDVl40CiLA6lOEI76cBe8jHLtJuA3pWNQRcClelHFBMOfgfBM8LSRPa1ELPDQeiGhYG6eDP9jQw3SnkUktWbS2J43vB8mBIEA1kkptif4OwtA0G5hKljU3VIzdVxMlG68vz/EtOMKGD0BTIOCJaQ04cP8mP3KmJi+8l3L5Og2j9Qlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rggWyjDJuv+4Tmj6cO5CUy+g2iHQnGQOM+PVKeWNiTA=;
 b=Q4Z3gy35Sl0+MQZsqhpLFQW8djNQQ9wkVOkgVDkzvQma3nxcl+KoV0X4z/fic58LeRe3WNe/Kf/VyJdE+W9cYl+D9Z7Jt996KDZswY1UP7DIXGS5ySC5NKE6nFMOvgbl38YwOI8rYIEIf4sTG+ahJTnuqZcsc9ayxHIy2Ha3ELyuDv4M2w77ODhBs2n7lx40ZLEkWLX0nJC+KXPMRrRQ8S5/US2sR23yaz3UHCQWYBZh7jEMgqiXHuRqOQj/Ys07maPBufmIvhSaZmz0my2K6ly+egLbCaNvEmcWBao3z4DOGKSaXWBt7aWkj1xUlR0mR9rXIllyVxp887O5VA2SZg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by WA4PR04MB537598.eurprd04.prod.outlook.com (2603:10a6:1d0:36::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 03:49:26 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:49:26 +0000
Date: Wed, 2 Dec 2026 21:49:15 -0600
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
Subject: Re: [PATCH v4 14/28] dmaengine: bcm2835: Use dma_map_resource() to
 translate slave addresses
Message-ID: <axDmu8dLF1wQoSMi@SMW015318>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-15-andrea.porta@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-15-andrea.porta@suse.com>
X-ClientProxiedBy: CPAP307CA0006.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::14) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|WA4PR04MB537598:EE_
X-MS-Office365-Filtering-Correlation-Id: d04ea8e5-2b19-490a-e619-08df50f06d35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|376014|7416014|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|18002099003|22082099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	OvQyQPpk0fOK/rq4ByTTrrZqE4jHxBz+Ua3k5CtA2PoltN90VX4od8+Lfl7BPoVjF2Aouht7WRga3jasPvAQJ5IIhtiQgM2TLqdQ1ClBRvq+tC1WeDC9Bf6YSlDFB1UiMZS7KLVlLDKHGJdu/dppQyoMaTylC4d6SU2ceGxJ/p1vhI8X9U8NnJ0IXKhbKO+JLjR4jXul7dVTx413LLSbfnJhRBN4z8bv41UMhd002Szt6oEa0PpT7WsCDs+mtAf3Bn4WBHlm4eYwAlxC+vGHdLxQOV5ZSdCVLebP6kKprW7Mu+/aAKanjbmATFt1FoQdJdO6ULrein3jNV3stJ2Et9BER0q2xIawNLQwdkcShTXbj4K5boJMV/pRwu0YVFdNgwVbs2OLcIlVU8Nr567WWDgmr8qqCCH2CQPWACWcfamqmXv90sIjpAlvlBfRlOWpcGBoZc3Zq9f35M5cqCWIa4LE4ZiN9RHrQV5D6jAEcPP8dFkmcEdiM8L8a6sZklNiF8Y86gQoPVomeSB9W2BUQBHg5EzuPgVDtQNNohFe9aOe6z6U93d7YUCckbmidFj0MIxAHDfE8Vhc2qeal7YsWgbfXh0XgsL4TEc93zNcGZiwnYmpgbq3qbWA8dZwm7sv
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(7416014)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QgVLrcUwAG547aSEWbCaX1wyTqrWCoKiy0/suPaMmcGAVCmtBQd3tIhSaSWR?=
 =?us-ascii?Q?NSrMV1t8k7IYUlXQwWLCN5VI/HfRsM62Y3sxzhT3OhKCqwfwSgPuiiFokwPV?=
 =?us-ascii?Q?wTTnv2t9A6lcje5scjZ0Rz5GOVUxO1LHxI7xU6oK3YfabMiSztQDJenVTgAR?=
 =?us-ascii?Q?ncAAHxdRBGeVsfZSmxCAhrvhGbbf0A2tNnh18nlyT7Vy+5YzCfBuFNixYyQ1?=
 =?us-ascii?Q?vVFF1sdJAxP34JT1xfZDY/sgTNyt8kI8K09diQ3yGJNU+NYHVr1SRD9A59Mh?=
 =?us-ascii?Q?QxD8FUi0PaZNPNtYGzr9ODTpecoeEInLkL30t9e5DEjIzcwv5WeZAyQ5y6c3?=
 =?us-ascii?Q?wT9lXKvYSZte5bGYEw+IttLT4iQ8lUdu9lIsTF4NEyolhwvG/CjI4GbmM6hZ?=
 =?us-ascii?Q?1xMGL+oQ5ujDz55+4Lq3XShjr0Eh1xgYtL/GQ/0/7kB0qO/snJhXlQRQNq//?=
 =?us-ascii?Q?Fj05bOvIX/70mbM4hvoYHnYSa6OrFSsxmS9IVnKGoE3uSBslE80BbJ+N4M22?=
 =?us-ascii?Q?bfBrfJmj1+m7SfXjAzPjHCrewAV1ysHaV7ZY9CU64c5JXTVmoGe150Z1xIbW?=
 =?us-ascii?Q?MQEIpww9KpFnC6/CjsS7++L6gsaJWCXOvaVMKDtlGQrguFFchTFseM4GL0Ks?=
 =?us-ascii?Q?8CDYgoIeF/0khWYOMMGPupxC03trxnkgWKbOtwhTnMXbY7wFiGp0F+US1/48?=
 =?us-ascii?Q?Fbq1hxA8gNf4ryZqsPwcy+xN8kkoXWM3KJcdDiHBuDzlMgiSbxHvBM8DoAaF?=
 =?us-ascii?Q?hZgSiA588af+5NM5k2OjJCn+365OxGw+krdaakUUdRtL3houZanppjUvv3Ow?=
 =?us-ascii?Q?YMLTF5QTjQuV1KVzBsBkRUHLvYcJoMBPVCbi2MK6C1Kq+DFzOlTGJ3u819Zy?=
 =?us-ascii?Q?FHYrNDYd5wEOro4gcsDTvFGZZWnSahEOQJairjn41vqPFjHrR+MP24UQ1eMl?=
 =?us-ascii?Q?PtdOU6RRLfugYvBmJDcCARFhYU1u5r/jbgzdq7ooSfs9U3i+iBFkcrkEJHah?=
 =?us-ascii?Q?QROWE2xd/pNS5HiwBJK4JtRgZyBOoywlqqD+W0v2VSWijCCS4JxTa5RZ37YV?=
 =?us-ascii?Q?yXJAuCrsw4Qt9mruyyHAtHLN6k8Y1Kb+Ul97XERowUhZQNHc8xJMY6u/IOx/?=
 =?us-ascii?Q?EOtvsneQhRgbl06ejM4m7aFJVhBpXboBDuKkKn/tKFKOesyTAV6vCFs1qoqV?=
 =?us-ascii?Q?2Cxt0ysEXmk4rdbBfQUDZaICuDSDeS+7KyBAn55FrsRO+bndk89C6OjIPF/l?=
 =?us-ascii?Q?O0Uh6VEkEiypltAULblTUq2AYc0RbmHFxwNTw4GluI43bf0zQF457lstJmxe?=
 =?us-ascii?Q?j2btDLqk1saD5Ee50BXD2FGnmZ/9rckJzsRsNjcsbvg6lK7R0Aj+DnRHTITc?=
 =?us-ascii?Q?7l41lxyCAqh/V3QQVKFqUTKpONMy5Bje4LlwoBgGoAZUjqmF4VDd+u9jH1xf?=
 =?us-ascii?Q?YYK1OcszAD280hOlLtetQ227iz8JmEnlKdY8wZBjSC9fkvYbRnRAhPBReEAA?=
 =?us-ascii?Q?NmfMojgjVoiACSVJoRra9deD2xO5DSD3k+9zfWhnI30E+G7Es2QvJRKdVpXr?=
 =?us-ascii?Q?Wze4lde5r0S+VXEl63/WjmtMi3R6ZuId/r4OE5MCHkFS0siP3U+mz5YFveiC?=
 =?us-ascii?Q?pI4qggFUFbvyPWInwhLHLFu1OLnekUAOc8IUowyEEvecVUAvLdLie7kE+Z1+?=
 =?us-ascii?Q?VdYDSNlYpYmCCYjuSImv5fRiX1zVyMiRYf+CiZWAEVZ7eKanu5Tkou9PEwS/?=
 =?us-ascii?Q?cdg2KJVwchp6Fwet01+FPXIzFOPr/oUD6Fdly35ijQuKXatbYbni?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d04ea8e5-2b19-490a-e619-08df50f06d35
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:49:26.7378
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dRaY/NZWSV8hbNVY/J86miNAAo75L/CNfbK+6Mp+tNIDxy3eW7zBPdnnT2Cv1kTtPbRs2A0HEInfks15mzWMUyYI5Eo1tIWmlPAOJyMzNFO7fTEivDe3OSU0pDdpi4Qs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR04MB537598

On Fri, Nov 27, 2026 at 01:22:04PM +0100, Andrea della Porta wrote:
> Slave addresses in struct dma_slave_config are CPU physical addresses
> and it is up to the DMA controller driver to translate them into the
> addresses it has to program into the hardware. The BCM2835 DMA driver
> instead uses them verbatim, which only works because its clients pass
> pre-translated bus addresses read straight from their DT node, bypassing
> the bus translations described there.
>
> Translate the addresses with dma_map_resource(), which applies the
> dma-ranges of the DMA controller since the conversion of
> dma_map_resource() to dma_map_phys() with DMA_ATTR_MMIO, and map them
> once in device_config() instead of at every prep call. Since the mapping
> is done on behalf of the DMA controller, the source FIFO, which the
> controller reads, is mapped DMA_TO_DEVICE and the destination FIFO,
> which it writes, DMA_FROM_DEVICE. Clients such as the MMC driver
> reconfigure the channel before every request, so the translation is kept
> as long as the address does not change, and released when it does or
> when the channel is freed.
>
> Existing device trees only describe the RAM in dma-ranges, so
> dma_map_resource() would fail for any peripheral. Detect this case at
> probe time, by looking for the controller registers themselves in the
> dma-ranges of the closest ancestor bus, and fall back to reverting the
> translation given by the ranges property of the parent bus, which is
> how the VideoCore bus addresses of the peripherals have been derived so
> far. Addresses not covered by those ranges are passed through, so that
> clients still providing bus addresses keep working.
>
> The fallback translation is a platform callback, as different kinds of
> channels see the peripherals at different addresses; implement the one
> of the legacy channels.
>
> Link: https://lore.kernel.org/linux-arm-kernel/ee19a95d-fe1e-4f3f-bc81-bdef38475469@arm.com/
> Link: https://lore.kernel.org/all/CAPY8ntByJYzSv0kTAc1kY0Dp=vwrzcA0oWiPpyg7x7_BQwGSnA@mail.gmail.com/
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  drivers/dma/bcm2835-dma.c | 192 +++++++++++++++++++++++++++++++++++++-
>  1 file changed, 187 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> index 44dab42d94c6..42ec9be7a8f7 100644
> --- a/drivers/dma/bcm2835-dma.c
> +++ b/drivers/dma/bcm2835-dma.c
> @@ -31,6 +31,7 @@
>  #include <linux/io.h>
>  #include <linux/spinlock.h>
>  #include <linux/of.h>
> +#include <linux/of_address.h>
>  #include <linux/of_dma.h>
>
>  #include <dt-bindings/dma/brcm,bcm2835-dma.h>
> @@ -47,12 +48,15 @@
>   * @zero_page: bus address of zero page (to detect transactions copying from
>   *	zero page and avoid accessing memory if so)
>   * @cfg: platform specific description of the DMA channels
> + * @map_resource: the peripheral window is described by dma-ranges, so slave
> + *	addresses can be translated with dma_map_resource()
>   */
>  struct bcm2835_dmadev {
>  	struct dma_device ddev;
>  	void __iomem *base;
>  	dma_addr_t zero_page;
>  	const struct bcm2835_dma_cfg *cfg;
> +	bool map_resource;
>  };
>
>  struct bcm_dma_cb {
> @@ -74,10 +78,26 @@ struct bcm2835_cb_entry {
>  	dma_addr_t paddr;
>  };
>
> +/**
> + * struct bcm2835_slave_addr - bus address of a slave FIFO
> + * @phys: CPU physical address provided by the client
> + * @addr: address as seen by the DMA controller
> + * @size: size of the mapping
> + * @mapped: @addr has been obtained from dma_map_resource()
> + */
> +struct bcm2835_slave_addr {
> +	phys_addr_t phys;
> +	dma_addr_t addr;
> +	size_t size;
> +	bool mapped;
> +};
> +
>  struct bcm2835_chan {
>  	struct virt_dma_chan vc;
>
>  	struct dma_slave_config	cfg;
> +	struct bcm2835_slave_addr slave_src;
> +	struct bcm2835_slave_addr slave_dst;
>  	unsigned int dreq;
>
>  	int ch;
> @@ -110,6 +130,8 @@ struct bcm2835_chan {
>   * @read_addr: read the current memory side address of a channel
>   * @cs_flags: per-channel flags for the CS register
>   * @abort: stop and reset a channel
> + * @legacy_bus_addr: translate a slave address for device trees which do not
> + *	describe the peripheral window in dma-ranges
>   */
>  struct bcm2835_dma_cfg {
>  	u32 cs_reg;
> @@ -142,6 +164,8 @@ struct bcm2835_dma_cfg {
>  				enum dma_transfer_direction direction);
>  	u32 (*cs_flags)(struct bcm2835_chan *c);
>  	void (*abort)(struct bcm2835_chan *c);
> +
> +	u64 (*legacy_bus_addr)(struct device *dev, phys_addr_t phys);
>  };
>
>  struct bcm2835_desc {
> @@ -783,11 +807,35 @@ static int bcm2835_dma_alloc_chan_resources(struct dma_chan *chan)
>  			   c->irq_flags, "DMA IRQ", chan);
>  }
>
> +static void bcm2835_dma_unmap_slave_addr(struct dma_chan *chan,
> +					 struct bcm2835_slave_addr *sa,
> +					 enum dma_data_direction dir)
> +{
> +	if (sa->mapped)
> +		dma_unmap_resource(chan->device->dev, sa->addr, sa->size, dir, 0);
> +
> +	memset(sa, 0, sizeof(*sa));
> +}
> +
> +/*
> + * The slave FIFOs are mapped for the DMA controller, which reads from the
> + * source FIFO (DMA_TO_DEVICE) and writes to the destination one
> + * (DMA_FROM_DEVICE).
> + */
> +static void bcm2835_dma_unmap_slave_addrs(struct dma_chan *chan)
> +{
> +	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> +
> +	bcm2835_dma_unmap_slave_addr(chan, &c->slave_src, DMA_TO_DEVICE);
> +	bcm2835_dma_unmap_slave_addr(chan, &c->slave_dst, DMA_FROM_DEVICE);
> +}
> +
>  static void bcm2835_dma_free_chan_resources(struct dma_chan *chan)
>  {
>  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
>
>  	vchan_free_chan_resources(&c->vc);
> +	bcm2835_dma_unmap_slave_addrs(chan);
>  	free_irq(c->irq_number, chan);
>  	dma_pool_destroy(c->cb_pool);
>
> @@ -913,11 +961,11 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_slave_sg(
>  	if (direction == DMA_DEV_TO_MEM) {
>  		if (c->cfg.src_addr_width != DMA_SLAVE_BUSWIDTH_4_BYTES)
>  			return NULL;
> -		src = c->cfg.src_addr;
> +		src = c->slave_src.addr;
>  	} else {
>  		if (c->cfg.dst_addr_width != DMA_SLAVE_BUSWIDTH_4_BYTES)
>  			return NULL;
> -		dst = c->cfg.dst_addr;
> +		dst = c->slave_dst.addr;
>  	}
>
>  	/* count frames in sg list */
> @@ -975,12 +1023,12 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
>  	if (direction == DMA_DEV_TO_MEM) {
>  		if (c->cfg.src_addr_width != DMA_SLAVE_BUSWIDTH_4_BYTES)
>  			return NULL;
> -		src = c->cfg.src_addr;
> +		src = c->slave_src.addr;
>  		dst = buf_addr;
>  	} else {
>  		if (c->cfg.dst_addr_width != DMA_SLAVE_BUSWIDTH_4_BYTES)
>  			return NULL;
> -		dst = c->cfg.dst_addr;
> +		dst = c->slave_dst.addr;
>  		src = buf_addr;
>  	}
>
> @@ -1007,10 +1055,93 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
>  	return vchan_tx_prep(&c->vc, &d->vd, flags);
>  }
>
> +/*
> + * Device trees which do not describe the peripheral window in dma-ranges
> + * are handled by assuming that the legacy DMA channels see the peripherals
> + * at the same address as the bus they sit on, i.e. by reverting the
> + * translation described by the ranges property of the parent bus. This is
> + * how the VideoCore bus addresses have always been derived. Addresses which
> + * are not CPU physical addresses of that bus are passed through unchanged,
> + * as legacy clients used to provide bus addresses.
> + */
> +static u64 bcm2835_dma_legacy_bus_addr(struct device *dev, phys_addr_t phys)
> +{
> +	struct device_node *bus = of_get_parent(dev->of_node);
> +	struct of_range_parser parser;
> +	struct of_range range;
> +	u64 addr = phys;
> +
> +	if (bus && !of_range_parser_init(&parser, bus)) {
> +		for_each_of_range(&parser, &range) {
> +			if (phys >= range.cpu_addr &&
> +			    phys - range.cpu_addr < range.size) {
> +				addr = range.bus_addr + (phys - range.cpu_addr);
> +				break;
> +			}
> +		}
> +	}
> +
> +	of_node_put(bus);
> +
> +	return addr;
> +}
> +
> +static int bcm2835_dma_map_slave_addr(struct dma_chan *chan,
> +				      struct bcm2835_slave_addr *sa,
> +				      phys_addr_t phys,
> +				      enum dma_slave_buswidth width,
> +				      enum dma_data_direction dir)
> +{
> +	struct bcm2835_dmadev *od = to_bcm2835_dma_dev(chan->device);
> +	struct device *dev = chan->device->dev;
> +	size_t size = width ? width : DMA_SLAVE_BUSWIDTH_4_BYTES;
> +
> +	/*
> +	 * Clients may reconfigure the channel before every transfer (e.g. the
> +	 * MMC driver, which alternates between the configurations of the two
> +	 * directions on a single channel, leaving the address of the unused
> +	 * direction at 0): keep the current translation if the address did
> +	 * not change, or if no address is given for this direction.
> +	 */
> +	if (!phys || (phys == sa->phys && size == sa->size))
> +		return 0;
> +
> +	bcm2835_dma_unmap_slave_addr(chan, sa, dir);
> +
> +	if (!od->map_resource) {
> +		sa->addr = od->cfg->legacy_bus_addr(dev, phys);
> +	} else {
> +		sa->addr = dma_map_resource(dev, phys, size, dir, 0);
> +		if (dma_mapping_error(dev, sa->addr)) {
> +			dev_err(dev, "failed to map slave address %pa\n", &phys);
> +			sa->addr = 0;
> +			return -EINVAL;
> +		}
> +
> +		sa->mapped = true;
> +	}
> +
> +	sa->phys = phys;
> +	sa->size = size;
> +
> +	return 0;
> +}
> +
>  static int bcm2835_dma_slave_config(struct dma_chan *chan,
>  				    struct dma_slave_config *cfg)
>  {
>  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> +	int ret;
> +
> +	ret = bcm2835_dma_map_slave_addr(chan, &c->slave_src, cfg->src_addr,
> +					 cfg->src_addr_width, DMA_TO_DEVICE);
> +	if (ret)
> +		return ret;
> +
> +	ret = bcm2835_dma_map_slave_addr(chan, &c->slave_dst, cfg->dst_addr,
> +					 cfg->dst_addr_width, DMA_FROM_DEVICE);
> +	if (ret)
> +		return ret;
>
>  	c->cfg = *cfg;
>
> @@ -1104,6 +1235,8 @@ static const struct bcm2835_dma_cfg bcm2835_data = {
>  	.read_addr = bcm2835_dma_read_addr,
>  	.cs_flags = bcm2835_dma_cs_flags,
>  	.abort = bcm2835_dma_abort_chan,
> +
> +	.legacy_bus_addr = bcm2835_dma_legacy_bus_addr,
>  };
>
>  static const struct of_device_id bcm2835_dma_of_match[] = {
> @@ -1145,6 +1278,48 @@ static int bcm2835_dma_suspend_late(struct device *dev)
>  	return 0;
>  }
>
> +/*
> + * The DMA controller registers sit in the same peripheral window as the
> + * FIFOs of its clients, so the window is described by dma-ranges if and
> + * only if the controller registers are.
> + */
> +static bool bcm2835_dma_mmio_in_dma_ranges(struct device *dev,
> +					   phys_addr_t mmio)
> +{
> +	struct of_range_parser parser;
> +	struct of_range range;
> +	struct device_node *np;
> +	bool found = false;
> +
> +	for (np = of_get_parent(dev->of_node); np; np = of_get_next_parent(np))
> +		if (of_property_present(np, "dma-ranges"))
> +			break;

Don't parse this standard property. suppose of_translate_dma_address() can
match your require.

Frank
