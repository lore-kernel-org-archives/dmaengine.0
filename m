Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796332874;
	b=bBqWWiZQ0BvMzPRmg0RFMqR8wY0q8lF/g1FY+k26Tfo0apnGBDCXZFam6jj1FPxpdBfH
	 4vce2jqG4CpIzNWHQjle5LFXlveBEjsN3SQtkq1nC9/4slLjKTJnPwPVUT95UA1WLhPJd
	 X6Rpq4LCADZMcJ1cmEa2TYODZnhhBeCdMEJztl1bJ4qBc/55R2rw9YfTI9cDnx1B9zd8T
	 scfI3NkR39WcaqzxGdCsJ8RYAuHAWUXN9lXCIOSo31mbn4SXZBW/PTKfd8G7GR75wqtsC
	 LcPM2JhXAPoehzS6LqfGcFWWS4aZOrp6yddSnf3v4hE+l8LrBTufCgmeLiFquqCEhbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332874;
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
	bh=5qORIrtDiA0Gs8B2pfrqcQ6olhS08o9Orl4oBoz9RdQ=;
	b=MoUHRIL5YSL2rxRO6DO3b4x8KPpZb4GGvwsyZti9v/f2OxE19MkTWXzHL4N8SJZmv5fu
	 XBBaBz6Wb1f/5wY92x2gJt2Mc18Bbb/Y/PPOvhTuYZT+Uw/yS/xJjimtQNuQZfVRXEIUw
	 1HSbhJXgb/HaD2ROsyFfQBL9FuRhKkAMj5Vmmn7I6R3kOcxfyHVeWknK4BYNPB5iYjBxf
	 QvLwpytv0yidCqyl/DuH8c8aHJwCgmSUlERALDI/exmhBvqOMCmzDV+0vW5aQ0MkjhrU2
	 PmF9Va5Y/G93/HrWLncWj8OfpPxNW7My/IbPbVejethMDyifVOCy127ipsYm77mKsBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LMr2xPaA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.1
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013001.outbound.protection.outlook.com [52.101.83.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B2DD606A32C
	for <dmaengine@vger.kernel.org>; Thu,  3 Dec 2026 21:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B2DD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LMr2xPaA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H6TcN+MaB5iUX/NQTr4QzoyYIOguDnQe9R1e7NTqbX9xfBFvup0aMF1rfNttoIJNkJ8P236wlRqK5Mhho6K2fjSNFIQffziF4I7MAJ69Nw9mRaYMq7jUke0gq4o6PkSYP+SP138iis+K0F0ljQE+lHrVRsyQxLt+OzoeT1h0qAL6E+z7pzeDTlB0j0V2rvBiGmYR3g+hz90KkhZNM2Ruiilbfi+dHVIHVQLoyWLKcAFRHxSeXUFeVlYI3SC+h1DYbl22VoA0a6rNOC636+5fBEr+DTRBZxyK3RPy/r3UcN/1Cw8EEHg54nEulzZHL2cQg+IXnkEqvBG+hOQqdI0ISw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5qORIrtDiA0Gs8B2pfrqcQ6olhS08o9Orl4oBoz9RdQ=;
 b=PxuY/MmKocVA1vZrJGe3o3+KLAedKn6bC5O48TxQ54sN7Ueoe0QROMu1L0lK54L8NmbJus81Krm07qnob/whmNLRPArP2l+BEm7X9CW17e1eE3xaEaDyYEYS5hiqnRekaPEiVkaY6ZkWs56hAC2u7aB0Kqz3v/m8v7UX0MonpItSBcsKgjuhd4x2OcL2dMuWlDI1I5Zhfb0QozLHpzQZrwxizelLbAeUTVkVzl13AbTvs19OkoOEVuGNOHmhA3Q8DnwNnxZaj81YLfmn1iMXiKhSW0bFjA5D6w0nR1I3pFBhNOW5faWThUpK77qQ1+2oZl2UHJQKbT3jM8aftxk9kQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5qORIrtDiA0Gs8B2pfrqcQ6olhS08o9Orl4oBoz9RdQ=;
 b=LMr2xPaA9cqrxegpmQ2sumauyuSFGZ997gZvYeMIpFlRzdH3DWxtQtc11JS7MWl978ArsXXTbV9feGYz8w3e8EE+CaBz54guS18LuZ3NJOKVTcHPxj1Sls40rVAjy0U5qwTYvQGhpFfB2rbfUsaPPf3dAgflWjCB0NkQ6HphY+ZS8tDQjBcUTLDr0QGR4EusE5oRMm1YD2JD+SoxAm3dnJPvX5JCsyMk9k9df6E1w5F6ZAR9vnkG0x+rL41yP+KfxAjxeABtk7FBP/MqlaloOyB7JFbGPaG3O7e7l1e3R4zWjF1AcZwyRBpnWMXwv83/qYId3dtvLxHXTZVc1zLARA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU0PR04MB092130.eurprd04.prod.outlook.com (2603:10a6:10:322::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 3 Dec
 2026 21:21:08 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 21:21:08 +0000
Date: Thu, 3 Dec 2026 15:20:57 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Guodong Xu <guodong.xu@oss.qualcomm.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Yixun Lan <dlan@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	"Vincent Mailhol (Arm)" <mailhol@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>, Guo Ren <guoren@kernel.org>,
	linux-riscv@lists.infradead.org, dmaengine@vger.kernel.org,
	Guodong Xu <guodong.xu@linux.dev>
Subject: Re: [PATCH 3/8] dmaengine: mmp_pdma: enable by default for
 ARCH_SPACEMIT
Message-ID: <axHdOYVLRpzS_S70@SMW015318>
References: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
 <20261129-riscv-defconfig-cleanup-v1-3-a1499084d8bc@oss.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-riscv-defconfig-cleanup-v1-3-a1499084d8bc@oss.qualcomm.com>
X-ClientProxiedBy: PH7P223CA0009.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:510:338::25) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU0PR04MB092130:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ba96fee-1e31-4068-6df5-08df518358b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|7416014|22082099003|18002099003|56012099006|261026121527099003|261102123227099003|261021121427099003|261022075727099003|10067099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	GxqOugACh0cRc2x3tpNyDRq+bJe/PeeTwEn9xU5knItb+X1dMuBscc7PgERY8jQ/TC+dKE/5lNi9xhjbqQNYLwzJkwcoZK9MSQ++004Fg+feinBRPVRIEveirMKMrZ0BeyM6Q4AIDQjbZOS1FivUecPvmb6XM3jdZ9Tl9+6bpMvGjnvEjowvmy9UATbUXFO9gXtLasz2wOfhaerAfKy2RUD5frdRvfKktBLkFMDaJap5LqRVqgW/c/rxLvS8AHrZceE0ryev5VYxuWBX+B2PbLfyojbvdYWjYFF5h5s86cKCLixhsrIVtOqgfPDtq7DNdGmus9Q+aC+bIDZ0iJmJgV3p6vQuPpsRkzUPpW1aqCQGH/Iw97ZBbMgyC6fUBqowIP13R5ux5SERsG7G8+i+WKpQFZ3gcp4BN36t3scuZD8uazSQB3KOfrxOObQdtzXmfldzSuCMwfMCmcQs8BRgcaC6US/4ozx6VeRM0zfMjUoCmMmsbJ0NxqkvlRQc7WVZjQVLohX5XinBADNbEDo3mrm4dCRODog6dnb3DBHXq4cv5ULxr+QdZTr+aj9C8HqwHAvjy82c9JvqDDtIOrOrlliz6vGfBCGfM1HOyRlSgEK/mv1h7HC49KWii28W4sHCGDFaF+7HSlM+B5U16nvoPnAUkT2P7CLOMsxZNdvMphI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(7416014)(22082099003)(18002099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261022075727099003)(10067099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rHR2xHPLyHfbmqPlP3GpSvDBPGA8io+enZoAKq0uhoL4PIbv97MNvNnn+5sI?=
 =?us-ascii?Q?Q432kSJt1m4Jf1zfuZT7pARzNHGgi72IvzbC9sGfU0QtYMyZMw6LVgu4sdiR?=
 =?us-ascii?Q?fnGpZuKooMVqLfrYBZ1DIadgvYnVjNHiSgko+ZVj/NMgURXQDM/VR/lF1HoF?=
 =?us-ascii?Q?Wl3/bSyKBfE0lo7Q3PMwSaDK6CvRKSN6ty2zyxLqiPciFmNXw+Lrgx/E++Ib?=
 =?us-ascii?Q?37SIz6qpsb8dubNBhZG9RR+9pDFewZW4/VQsr7L6yUeuNt9sZxdJ6kW4zlsv?=
 =?us-ascii?Q?3WvZHvIqn0w3fp4OjEbz59yAuA3sfFZ5Wk6QRI9pz3Jrf9IpjsM/mrtbX/Us?=
 =?us-ascii?Q?qIPBoH5RZuEtaQ7QeQTGqgjDvo4HYZ7fBACltjk2ku0SMI8THn7Em6teSzpu?=
 =?us-ascii?Q?O10zMrgQ+WcM29bQKJMkcXJ9Ez/XC9SUDVAY7kePvg6hQA0kXPqnhQBLgPkG?=
 =?us-ascii?Q?Pt0+r+y+DyAili0WwlBCqlOHmiEqHPe+eaho87T6VVK94T66Dmu95SDYfuGD?=
 =?us-ascii?Q?BcUg10NfCQp9AfQ5MsmDXBNXvnUDBRA9Y5/fyNPlOw6Cr+38C3q/piw5v0Ze?=
 =?us-ascii?Q?vUDvA/wX/FMSxakw23Y3L+jf7VRmYAHTG80CaJ4oXT4B4ezNSZotcs4BrgaD?=
 =?us-ascii?Q?Jy1JR6bG6XHanSkLSmOn3bP6+KR4HZRk2ATEsboWJNJQfBTcqRfrkmYR8c4s?=
 =?us-ascii?Q?lt4ZUtETFor7c78VhB7oq2z652+Ateous1u7wTWuQH3SYGwpOWuxTAMxtp7Z?=
 =?us-ascii?Q?5TS1BTkMGhO0A+3KH0yAQrsieX2VtEhrnuoL5H/bAjJg3oWQRInfBTiKple5?=
 =?us-ascii?Q?kBWk2ZzLvBFqE3DCiHhpxa8dUd33wIfHiGAMBOY40MCnn5tE6oR+guHvzbak?=
 =?us-ascii?Q?tZVgFAl6SZfZ5nVCVBvCw6ecGYxK7In+6LK4IiuBTlySylO9nbV1TCKRo/+f?=
 =?us-ascii?Q?DGzCEyVgbrUB2C5vakIjjhPxYN3JJuXLaOueLkBeKoWfqB4RtskyT5UHtwdt?=
 =?us-ascii?Q?zp1vGfZnXBtLjA9BXoPUmLUt8Bf87Zt9ocpVXsDl2w7toNIdP+8ViwCyTUAV?=
 =?us-ascii?Q?Z0OoOpuPWSOWHbfFMap0LPRA3ciXytMwyA+Ds8TjeCzWliTNj/+Bwy7EKQ9Z?=
 =?us-ascii?Q?BEa9huGzxPDx7V5YQZveRexx/L0FdJWb/nZgLltQQgd24I9qLNTZIPqK+mlJ?=
 =?us-ascii?Q?qd3QQfMBahyQj6mep1VRei3XzeF2ckwMbOisW17SpTIdZkGQjMddmeCyh52i?=
 =?us-ascii?Q?KJ7WmXCJ+Qk9Iv2xPueAjRZk67Aqa1l9O2phpVPve7aQoHvgd1PSedCbuO7u?=
 =?us-ascii?Q?kUQjhH8MMkbnWsQQ+404M+KHf5oCRPP2bfStZp/8/FAiGfXtJwSAeqPk60bD?=
 =?us-ascii?Q?ZZraHJmh4OgWypp/ruRthkoeLtUOJHzyOFX4tQ+1jz9XpThNLL0IS3S6lRgt?=
 =?us-ascii?Q?UdKxbQbcF7wqExDVqsVsg4zSJCq/7D7q2qo9h/Gk8eqsz4shOoSG+OsO47Cp?=
 =?us-ascii?Q?xJoGX2jKX5wPLfTliMPRiiY6V5LH3864LSb0mVDgGyj3/4FNYaJkTQgqj8BN?=
 =?us-ascii?Q?ZtE4ErO+fDKPgMZzxBetCpyZJqz5L6K/KiGm1Cc6jiSlHoYcu7l+LhsbtMCQ?=
 =?us-ascii?Q?ccwNEVWTOg47u23t6mTmi7alxt4jGsRYYfnN9v2Mlsqcdvr08RyuTuDNmqRC?=
 =?us-ascii?Q?dbd7AUrR6gztOLSo/7f21zRnbNr/Dlvbd8yO/M+13aXbEFVKvtPzW1ra/mec?=
 =?us-ascii?Q?KbId3bjOf1LGLS0CS6yGfD2pNlnD7x+yg1e4+InQyU0Vp1KIPvTg?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ba96fee-1e31-4068-6df5-08df518358b6
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:21:08.2914
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RdFMnPgzvU/ZQRX1yD1k7ENfEdg9U2kocUsP7jjwQ7qdAxCxSSGLybG7C608BX1Ro5a4TT8oBXYOsAP20jZT3Dh9SJG8dohd28vFRWKQY2231TuU1osT9/MrWxxmbq+0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR04MB092130

On Sun, Nov 29, 2026 at 07:40:20AM -0500, Guodong Xu wrote:
>
> On SpacemiT K3 the PDMA controller serves the SPI and the I2S
> controllers, on K1 the SPI controller. For these platforms MMP_PDMA is
> only enabled through an "imply" in the Kconfig entry of the SPI driver,
> SPI_SPACEMIT_K1. A configuration without that SPI driver loses the DMA
> driver as well, although I2S needs it too.
>
> Give MMP_PDMA a default of its own for ARCH_SPACEMIT, as
> SPI_SPACEMIT_K1 and other SpacemiT drivers have.
>
> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> The imply in SPI_SPACEMIT_K1 is left as it is.
> ---
>  drivers/dma/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/dma/Kconfig b/drivers/dma/Kconfig
> index 01f96a8257e50..eef2147c10e5f 100644
> --- a/drivers/dma/Kconfig
> +++ b/drivers/dma/Kconfig
> @@ -438,6 +438,7 @@ config MILBEAUT_XDMAC
>  config MMP_PDMA
>         tristate "MMP PDMA support"
>         depends on ARCH_MMP || ARCH_PXA || ARCH_SPACEMIT || COMPILE_TEST
> +       default m if ARCH_SPACEMIT
>         select DMA_ENGINE
>         help
>           Support the MMP PDMA engine for PXA and MMP platform.
>
> --
> 2.43.0
>
