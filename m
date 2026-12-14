Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266565;
	b=hWcwkKMW8sGRXt8fv8QvHt5y2Elz78QKm+AiSb5103tjKkd28ehlrNy43TcP+VxP9r1E
	 byJP0wFFqPqc+nCc2Mu7wGS3F9OUjb7jbIz4jKBZlaN4k4ev/LdooKt6n9fjgxmIOrHOE
	 3D5mSLlH5BP294QaIXIbirYatwRlMCoM93jyVOeDiO+B5izuhOTf6r/mhC8TTbd7YY6Rm
	 oC/h5obf+kEcJ9SH/lxvLxejkmB9chxAmQc1pLZHbBxr2uSV74OIQDb1bJPKyONTh6lhI
	 Rkshki147BjIy3mhxAU3ttUiKIT03VDHQj7mqo3goBUFqkfZm9BOs+2GLfIli7zUqGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266565;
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
	bh=Z+sEp4WXNKWsH5gpmvVv9i0990kCE1HCjzoizUx4ZP0=;
	b=PQO+40nFfB8JvNfzukXY/yBgocLrC8xnBebxdgdD/hKwnySZbcSeYMpIPr/Qm04nDxY0
	 2+cuZqzn2YFhwqy40MgyuNfhXqcJU2u765CSlAVz1T2/7NusD0xnT76p/mtgnkGSHNsn+
	 Jr/t4St/Yn68wHM0ORFeBWOytOD7pHApcfH6EdslUn+IdLHZOKSoA8CC2opGUBbuLSSzF
	 IROHmOfO5ez77o1rk8DD6ehGkfEET6UXYFFZd4o3SkL/m3Zxe9pOizRcXD+D4SF5Pl6mB
	 wFK+kbH2V0TdmFn6Se3PAexWL138okc8yBzC+nAyU+0cRnxYiyA1nsDuTUMub4maKBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xI7NyH4q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.17
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012017.outbound.protection.outlook.com [52.101.66.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070EC606A699;
	Mon, 14 Dec 2026 16:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 070EC606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xI7NyH4q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HRYIsJdQzAoW38jDBzkBMUafx3Ix7c5ouW2nFQyyE38ZIbsoMSV68j3HE2jroBJsQFMdzv/Z9HxwrKgNDlvtz5agXFgpJN3lALoQ0btjLxMmVVHiLPvfWybeicoNKO6FiaHOIH3Npg9hvecBt2B1JadpvG52k8i5RA3lyEX0TJaRbN0rDKD/lmRoxIUlmLGONMipEKS14s0ZRSAzejBm4mFzW07cWqaMTC/3VLdmtFp1wHNEqQU64I+JNh1lwnx11K/kNdxaevQG+NpPki9WBiqNKUOKUyvuMKGDoAw9iOh4/gtu3SzVpu2BG2rAqWg4f+00Xkmtzt7ei1g6QaEtWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z+sEp4WXNKWsH5gpmvVv9i0990kCE1HCjzoizUx4ZP0=;
 b=Ht2nSXMW+MbKECGjq/C1Z3r36Cr35ivTtQDcUnYIKlAcKXdBHNS8kfGSv+oGfTJE4WwZlUhQCD5IjJqITlx6bfIE1+Du/9menxm6AZVOEkvGavGleq0IA4roatKRVN6v5G8G2we3bYDDDXoHdsJOY/Utc6BBDts3pfv+Uiw9swBxAYGOmozBuShutQLOxvHYjJWiNZKAx40EvToaBdcSjN0tJgh+UXrv9BnfNclKXw1zka/yWbHN0zYOzMU8Ftr6rRM5htSCPjNRAA/vwuhakGDw7zFuoI2GT9eTqpR3Rmy+OKbkkFbvfV9mqEfj0czxQx4BFIfgEctyKxR4x6OEHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z+sEp4WXNKWsH5gpmvVv9i0990kCE1HCjzoizUx4ZP0=;
 b=xI7NyH4qZD4nvkpgl5wAq5N429zUXsq/v8Bbp+EsqqI+Qbt9kB2A49ay+pJRRl8siy6pvQH7vZGwcfnT/lPlBkDAI8r+pcyjAbj6svWlkyY+b0Bji+B6xvq1ejrVH8STJUyEk0ATMqXkiK9QBeQ5TbyJf3w+70m+5+L43To2MDEi6sHLYwk0jnqRpWBduNhw6CKzltkv00kDZPyy46LVWC1UAgJr3U3fd3nD3fM31jOxKYaGnY7pUqtajw1occCje8v4nP4YZK608Z8Fa/ADojSfq9uPpZk3eMMEQ5VSsGLNkXpeFKB+1okWbvRjk7bZy1VIZhh3tAMULobjYK1dQg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB7506.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 16:42:38 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:42:38 +0000
Date: Mon, 14 Dec 2026 10:42:28 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jelly Jia <jelly.jia@cixtech.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
	devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 12/15] dmaengine: arm-dma350: Add slave scatter-gather
 transfers
Message-ID: <ayAcdP_i_ti9_6cn@SMW015318>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
 <20261214105632.1938335-13-jelly.jia@cixtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214105632.1938335-13-jelly.jia@cixtech.com>
X-ClientProxiedBy: SJ0PR03CA0196.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::21) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB7506:EE_
X-MS-PublicTrafficType: Email
client-request-id: 11847a2b-ad47-4f56-9765-88e7967a7c16
request-id: 7c161817-38d3-4509-b48b-08df5a014398
X-MS-Office365-Filtering-Correlation-Id: 7c161817-38d3-4509-b48b-08df5a014398
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|376014|7416014|1800799024|56012099006|11063799006|4143699003|261009223027099003|6133799003|3023799007|18002099003|22082099003|261022075727099003|261028144727099003|261022115727099003|261102123227099003|261021133027099003|261021130227099003|261026135527099003|261026121527099003|261022113327099003|261021135927099003|261021123027099003|261022105027099003|261026140227099003|261026130827099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	pBoAT/DAME0A04iWPK0zLXEopraUGrIFYk4YK6lM6W+cd+pynSWOOI6t3tLs4b/g5V7hF+yxJAPpT5zSxT0ijvsr54ULulO/omHT2NSg7y2MvuF3DXd5gk+DMrlQfIjUGK71QXmWrzszQ9+xpiykgoVbcCRZcX72uBiwPVJBnuEAp6vlJ9CV1oA28oky/oihpQjzBKLaF5Uc94MJvYnKUSEcEonrVdu33H73osgjwg83Gn1thc4EwnMlAyw32NL6W5ciJNV9CFIzReJCIih2wjvpaAJbOpppuBVlKbejWJCJ/B95Sllf3DSA5GzerBP0xHJ30VpuNVsFqfG4HJeYv3Zkc9c9yFZn6myM4tCuKXwujS2+qWQ3bZLMCKztGxyOycT7K8xX1qZ9aVKveDecqXtMH/ct9MR/y9wPbqbHVVmuDeF8W3KJmEXVE6ljiDQQVsd9s43DyjOYCBDXC998Gi4z6fFCFjSC1G79lEIUe72X/ygxCmKK61pPZBWIAwvHXBgcPZNjQdUKIiSaExDydfg9VCWyPiviAzGHtlJVLU2vUl98GkdKhGfafRGWjlkMmNWP1wZan/W9QNA40cr+6ff0caBBaNHtlSizsCs49RC8fEUaUYjRY65EWZ4eH2Na
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(376014)(7416014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261022115727099003)(261102123227099003)(261021133027099003)(261021130227099003)(261026135527099003)(261026121527099003)(261022113327099003)(261021135927099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026130827099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?GWTlvtrzDmpRU83E6etG3g3dIUEgIGxYKxoVf2fNnROlH8XN40VuR/azHSKn?=
 =?us-ascii?Q?vNXxVK262FefBB86HXcTKxrbpYDdRvmDnG/IFytPMB6qj/HM4WyaNPEYMxgd?=
 =?us-ascii?Q?9HBmSH8GkJOUDlkIZOCrigrl92mfvrI99w2NH3IMXRbAPcKnM0XHgclAAUGO?=
 =?us-ascii?Q?BhSnU1TnC6Abyxs9xn5SLHfusQWxUqgqRQxvZUWh1y8PUGkTc1ubTSABJbBJ?=
 =?us-ascii?Q?ncNx8Y0DzDed/FYpcBzqgvap80YON5u9xzVspmKjqkQCuUGlQw25ElumZWxy?=
 =?us-ascii?Q?vxQwa/82RX1jTl3sOshcz226wIQ1k5VXL19hqPNV5zmJFVYuU7nE+eOVpTur?=
 =?us-ascii?Q?FKZqvgTznD9Ztha/Tn+BYufZu4SH+fKQybQobF5gCM0GsXvSSOnyNk4hwb02?=
 =?us-ascii?Q?B9g9p4JZknI98tNrTJA1BJTl6XS9aD9WIsQuY1Ut6cPjnOrk+eT4m0YqI5WD?=
 =?us-ascii?Q?yG1/x7qv/D+YKVvEgY/r+f29eqI3Vp7ZczdxC25D6qyYlQ60kgfD0/wVarzP?=
 =?us-ascii?Q?j9G6PT5ewrml2StQ0BIdyQS2Uei5sKTYZrpzk18cglFUXz6+u5NI+PkbYEgJ?=
 =?us-ascii?Q?NBkoA+AwYSK+WyTi81Qwv1kNiIZzC2aOdry+ugspLHwaFgF6xf2ZTzEFBskv?=
 =?us-ascii?Q?VbrGgNjpyRB00ghhmY/kWfIpG7AFjKU9ZYGIazJHS5p/KgXZz776iHomqdJz?=
 =?us-ascii?Q?QplGkqn8GZxzLuLf0HyxE81T4q2+35YDxwC3J4Ggnu/RQpkZ663UZHxy1khM?=
 =?us-ascii?Q?HDh6QAmSW8mGiYNd0tWK4xpAj6p5Qk5joHq0Xc0JLVWQt6OuKdEG7RH1esKI?=
 =?us-ascii?Q?OixkCXzssfRnlhSCNpa4Siyh/pAHhF51nB3W7YbLyt0mX/1VvA/uphnYRXxQ?=
 =?us-ascii?Q?5+Oy41gs/Fg3Uw8fKrRiPTynljUh/EdWILgmuv42oj8pu7EVBKSep3Tl8Ts3?=
 =?us-ascii?Q?CRR9S1pdoMJEyP2iM3Ra3dxgGtiU62UWAINHxquExflsKloaqenK5UzDGAL4?=
 =?us-ascii?Q?PILiKeDbWKKw8sIFu2zH04WaRDUbEBYn5U9vS5hknXGjVFZYwJp1b5S7vFWQ?=
 =?us-ascii?Q?VsVwvkap6Hwrzkw7FM9c7kami9bwvYaP74SlV2IhVnqeRzTuu1v9VAqBUWsU?=
 =?us-ascii?Q?IyUZgmU4DIPwcgJkCqmsyOrl+zsHpZBssoHFP7D3cgWV+RTmzEOkrqesX/D3?=
 =?us-ascii?Q?eVQkDBKpQlJwVc6s08n1Lm557g2xKIYT1XYmxSwH9Ch6uXiPfXYXQ5ydcAyS?=
 =?us-ascii?Q?+pUunrRX4y219WIw4PJczdx5u9U2hdzJMMrgXggAmSKMZCTzId3wiUCaXE0D?=
 =?us-ascii?Q?r65Q3sCOFQMCvKwzOVVu8jIRRTCtTongGSdtAcddKdBTglLZK9g3zJluGxQv?=
 =?us-ascii?Q?2+7I9PygB1kNdIUXoYwAhRIsc1m24iQpRLK86IM8/PA+9aRAEd4WRKRys6Yd?=
 =?us-ascii?Q?7Im4Fm0P0yxe+a4J0TfsgPIp9qe6vpcJRa/sB4RdWc+bYUVZ35mQxhycXINu?=
 =?us-ascii?Q?wYvtA2L8PsUaq+1BJgcLiq3FAUjEYintZUnMmoKtrmEkOlzGD8KqYNFFkxrB?=
 =?us-ascii?Q?prC/8GStMv67tV1be2eXSNp+e7hpxpyE2HCwW/zomlKE10QxgweplqZfONtf?=
 =?us-ascii?Q?gHkOO3887ZCD5H7f2efmg2hrRe7orTZsh9rJIO2uvuVw5eV0F9NBjoasYjp8?=
 =?us-ascii?Q?FOs2CynQody8i+xzBQDde5+YAUZyX2B4mFN7/cq3z+v3KnoOVbvktgpmmCbw?=
 =?us-ascii?Q?yKeHR4a89ZlD/X5eJsomGhC+kBLL+O/1CgI1znJUhb0Z3JNZbxAB?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c161817-38d3-4509-b48b-08df5a014398
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:42:38.6911
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: R9vthmE4XdtCVubYFR4ussvarwtttUBI7RVcHE1fEfWBbJOJFqGoHzJk/GIHyCoD0ijjazzjCvfhmYYMSJ7XNkdHPMmhryc4O/XAm1afzcVRG24dS4vIZdLLvyK8PmW3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7506

On Mon, Dec 14, 2026 at 06:56:29PM +0800, Jelly Jia wrote:
> From: Jelly Jia <Jelly.Jia@cixtech.com>
>
> Add peripheral scatter-gather commands using the configured request,
> bus width and burst length. Keep the first single-entry command embedded
> in the descriptor and allocate linked commands from the coherent pool
> for multi-entry transfers.
>
> Retain the mapped configuration for each descriptor, validate alignment
> and representable command lengths, and calculate residue from the
> hardware link pointer and remaining transfer size. Load the initial
> command through MMIO and publish links with the channel-enable writel.
>
> Link: https://lore.kernel.org/axMZG43wX_tu2Qu7@SMW015318/
> Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
> ---
>  drivers/dma/arm-dma350.c | 349 +++++++++++++++++++++++++++++++++++++--
>  1 file changed, 332 insertions(+), 17 deletions(-)
>
> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index 67a101bed236..dea89099aa3f 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -116,6 +116,10 @@
>  #define CH_FILLVAL		0x38
>  #define CH_SRCTRIGINCFG		0x4c
>  #define CH_DESTRIGINCFG		0x50
> +#define CH_TRIGINCFG_BLKSIZE	GENMASK(23, 16)
> +#define CH_TRIGINCFG_MODE	GENMASK(11, 10)
> +#define CH_TRIGINCFG_TYPE	GENMASK(9, 8)
> +#define CH_TRIGINCFG_SEL	GENMASK(7, 0)
>  #define CH_LINKATTR		0x70
>  #define CH_LINK_SHAREATTR	GENMASK(9, 8)
>  #define CH_LINK_MEMATTR		GENMASK(7, 0)
> @@ -175,6 +179,18 @@ enum ch_ctrl_xtype {
>  	CH_CTRL_XTYPE_FILL = 3
>  };
>
> +enum ch_trigincfg_mode {
> +	CH_TRIGINCFG_MODE_COMMAND = 0,
> +	CH_TRIGINCFG_MODE_DMA_FC = 2,
> +	CH_TRIGINCFG_MODE_PERIPH_FC = 3
> +};
> +
> +enum ch_trigincfg_type {
> +	CH_TRIGINCFG_TYPE_SW = 0,
> +	CH_TRIGINCFG_TYPE_HW = 2,
> +	CH_TRIGINCFG_TYPE_INTERNAL = 3
> +};
> +
>  enum ch_cfg_shareattr {
>  	SHAREATTR_NSH = 0,
>  	SHAREATTR_OSH = 2,
> @@ -221,6 +237,7 @@ struct d350_desc {
>  		u32 command[16];
>  		struct d350_slave_cmd slave;
>  	};
> +	enum dma_transfer_direction direction;
>  	struct d350_peripheral_config *config;
>  	size_t ncmds;
>  	size_t bytes;
> @@ -310,6 +327,26 @@ static void d350_desc_free(struct virt_dma_desc *vd)
>  	kfree(desc);
>  }
>
> +static int d350_alloc_cmds(struct dma_chan *dchan, struct d350_desc *desc,
> +			   size_t ncmds)
> +{
> +	struct d350 *dmac = d350_chan_to_dmac(to_d350_chan(dchan));
> +	size_t i;
> +
> +	desc->ncmds = ncmds;
> +	for (i = 0; i < ncmds; i++) {
> +		desc->cmds[i].cmd = dma_pool_alloc(dmac->cmd_pool, GFP_NOWAIT,
> +						   &desc->cmds[i].dma);
> +		if (!desc->cmds[i].cmd) {
> +			d350_free_cmds(dmac, desc);
> +			desc->ncmds = 0;
> +			return -ENOMEM;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
>  static bool d350_buswidth_supported(u32 widths, enum dma_slave_buswidth width)
>  {
>  	return width < BITS_PER_TYPE(widths) && (widths & BIT(width));
> @@ -459,6 +496,172 @@ static struct dma_chan *d350_of_xlate(struct of_phandle_args *dma_spec,
>  	return NULL;
>  }
>
> +static u32 d350_device_transcfg(u32 maxburst)
> +{
> +	return FIELD_PREP(CH_CFG_MAXBURSTLEN, maxburst - 1) |
> +	       FIELD_PREP(CH_CFG_SHAREATTR, SHAREATTR_OSH) |
> +	       FIELD_PREP(CH_CFG_MEMATTR, MEMATTR_DEVICE);
> +}
> +
> +static int d350_slave_params(struct d350_chan *dch,
> +			     struct d350_desc *desc, dma_addr_t *dev_dma_addr,
> +			     enum dma_slave_buswidth *width, u32 *maxburst)
> +{
> +	struct dma_slave_config *config;
> +
> +	scoped_guard(spinlock_irqsave, &dch->vc.lock) {
> +		desc->config = dch->config;
> +		if (desc->config)
> +			kref_get(&desc->config->ref);
> +	}
> +
> +	if (!desc->config || dch->req >= d350_chan_to_dmac(dch)->nreq)
> +		return -EINVAL;
> +	config = &desc->config->slave;
> +
> +	if (desc->direction == DMA_MEM_TO_DEV) {
> +		*dev_dma_addr = desc->config->dst_dma;
> +		*width = config->dst_addr_width;
> +		*maxburst = config->dst_maxburst;
> +	} else if (desc->direction == DMA_DEV_TO_MEM) {
> +		*dev_dma_addr = desc->config->src_dma;
> +		*width = config->src_addr_width;
> +		*maxburst = config->src_maxburst;
> +	} else {
> +		return -EINVAL;
> +	}
> +
> +	return *width && *maxburst ? 0 : -EINVAL;
> +}
> +
> +static void d350_fill_slave_cmd(struct d350_chan *dch, struct d350_desc *desc,
> +				struct d350_slave_cmd *cmd,
> +				dma_addr_t mem, dma_addr_t dev_dma_addr,
> +				size_t len, bool link, dma_addr_t link_addr,
> +				enum dma_transfer_direction direction,
> +				enum dma_slave_buswidth width, u32 maxburst,
> +				enum ch_ctrl_donetype donetype)
> +{
> +	bool mem_to_dev = direction == DMA_MEM_TO_DEV;
> +	dma_addr_t src_addr = mem_to_dev ? mem : dev_dma_addr;
> +	dma_addr_t dst_addr = mem_to_dev ? dev_dma_addr : mem;
> +	u16 xsize;
> +	u16 xsizehi;
> +	u32 devcfg;
> +	u32 memcfg;
> +	u32 trigcfg;
> +	u32 header;
> +	u32 ctrl;
> +
> +	desc->tsz = __ffs(width);
> +	xsize = lower_16_bits(len >> desc->tsz);
> +	xsizehi = upper_16_bits(len >> desc->tsz);
> +	devcfg = d350_device_transcfg(maxburst);
> +	memcfg = dch->coherent ? TRANSCFG_WB : TRANSCFG_NC;
> +
> +	trigcfg = FIELD_PREP(CH_TRIGINCFG_BLKSIZE, maxburst - 1) |
> +		  FIELD_PREP(CH_TRIGINCFG_MODE, CH_TRIGINCFG_MODE_PERIPH_FC) |
> +		  FIELD_PREP(CH_TRIGINCFG_TYPE, CH_TRIGINCFG_TYPE_HW) |
> +		  FIELD_PREP(CH_TRIGINCFG_SEL, dch->req);
> +
> +	header = LINK_CTRL | LINK_SRCADDR | LINK_SRCADDRHI | LINK_DESADDR |
> +		 LINK_DESADDRHI | LINK_XSIZE | LINK_XSIZEHI | LINK_SRCTRANSCFG |
> +		 LINK_DESTRANSCFG | LINK_XADDRINC | LINK_LINKADDR |
> +		 LINK_LINKADDRHI |
> +		 (mem_to_dev ? LINK_DESTRIGINCFG : LINK_SRCTRIGINCFG);
> +	ctrl = (mem_to_dev ? CH_CTRL_USEDESTRIGIN : CH_CTRL_USESRCTRIGIN) |
> +	       FIELD_PREP(CH_CTRL_TRANSIZE, desc->tsz) |
> +	       FIELD_PREP(CH_CTRL_XTYPE, CH_CTRL_XTYPE_CONTINUE) |
> +	       FIELD_PREP(CH_CTRL_DONETYPE, donetype);
> +
> +	cmd->header = cpu_to_le32(header);
> +	cmd->ctrl = cpu_to_le32(ctrl);
> +	cmd->src_addr = cpu_to_le64(src_addr);
> +	cmd->dst_addr = cpu_to_le64(dst_addr);
> +	cmd->xsize = cpu_to_le32(FIELD_PREP(CH_XY_SRC, xsize) |
> +			       FIELD_PREP(CH_XY_DES, xsize));
> +	cmd->xsizehi = cpu_to_le32(FIELD_PREP(CH_XY_SRC, xsizehi) |
> +				 FIELD_PREP(CH_XY_DES, xsizehi));
> +	cmd->src_transcfg = cpu_to_le32(mem_to_dev ? memcfg : devcfg);
> +	cmd->dst_transcfg = cpu_to_le32(mem_to_dev ? devcfg : memcfg);
> +	cmd->xaddrinc = cpu_to_le32(mem_to_dev ?
> +		FIELD_PREP(CH_XY_SRC, 1) : FIELD_PREP(CH_XY_DES, 1));
> +	cmd->trigincfg = cpu_to_le32(trigcfg);
> +	cmd->link_addr = cpu_to_le64(link_addr | (link ? CH_LINKADDR_EN : 0));
> +}
> +
> +static struct dma_async_tx_descriptor *
> +d350_prep_slave_sg(struct dma_chan *dchan, struct scatterlist *sgl,
> +		   unsigned int sg_len,
> +		   enum dma_transfer_direction direction,
> +		   unsigned long flags, void *context)
> +{
> +	struct d350_chan *dch = to_d350_chan(dchan);
> +	enum dma_slave_buswidth width;
> +	struct d350_desc *desc;
> +	dma_addr_t dev_dma_addr;
> +	dma_addr_t mem;
> +	struct scatterlist *sg;
> +	u32 maxburst;
> +	size_t len;
> +	int i;
> +
> +	if (unlikely(!is_slave_direction(direction) || !sg_len))
> +		return NULL;
> +
> +	desc = kzalloc(struct_size(desc, cmds, sg_len > 1 ? sg_len : 0),
> +		       GFP_NOWAIT);

kzalloc_flex()

> +	if (!desc)
> +		return NULL;
> +
> +	desc->direction = direction;
> +	if (d350_slave_params(dch, desc, &dev_dma_addr, &width, &maxburst))
> +		goto err_free_desc;
> +
> +	if (sg_len > 1 && d350_alloc_cmds(dchan, desc, sg_len))
> +		goto err_free_desc;
> +
> +	for_each_sg(sgl, sg, sg_len, i) {
> +		enum ch_ctrl_donetype donetype = CH_CTRL_DONETYPE_CMD;
> +		dma_addr_t link_addr = 0;
> +		bool link = false;
> +		struct d350_slave_cmd *cmd = &desc->slave;
> +
> +		mem = sg_dma_address(sg);
> +		len = sg_dma_len(sg);
> +		if (!len || (len >> __ffs(width)) > U32_MAX ||
> +		    !IS_ALIGNED(len | mem | dev_dma_addr, width))
> +			goto err_free_cmds;
> +
> +		if (sg_len > 1) {
> +			cmd = desc->cmds[i].cmd;
> +			if (i < sg_len - 1) {
> +				link = true;
> +				link_addr = desc->cmds[i + 1].dma;
> +				donetype = CH_CTRL_DONETYPE_NONE;
> +			}
> +		}
> +
> +		if (check_add_overflow(desc->bytes, len, &desc->bytes) ||
> +		    desc->bytes > U32_MAX)
> +			goto err_free_cmds;
> +
> +		d350_fill_slave_cmd(dch, desc, cmd, mem, dev_dma_addr, len,
> +				    link, link_addr, direction, width, maxburst,
> +				    donetype);
> +	}
> +
> +	return vchan_tx_prep(&dch->vc, &desc->vd, flags);
> +
> +err_free_cmds:
> +	d350_free_cmds(d350_chan_to_dmac(dch), desc);
> +err_free_desc:
> +	d350_config_put(desc->config);
> +	kfree(desc);
> +
> +	return NULL;
> +}
> +
>  static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
>  		dma_addr_t dest, dma_addr_t src, size_t len, unsigned long flags)
>  {
> @@ -585,6 +788,75 @@ static u32 d350_get_residue(struct d350_chan *dch)
>  	return res << dch->desc->tsz;
>  }
>
> +static u32 d350_get_sg_residue(struct d350_chan *dch)
> +{
> +	struct d350_desc *desc = dch->desc;
> +	size_t cmd = 0;
> +	size_t i;
> +	u32 linkaddr;
> +	u32 linkaddrhi;
> +	u32 hi_new;
> +	u32 lo_new;
> +	u32 residue;
> +	u64 next_cmd;
> +	int retries = 3;
> +
> +	if (!desc->ncmds)
> +		return d350_get_residue(dch);
> +
> +	/*
> +	 * CH_LINKADDR points at the next command. Match it against the command
> +	 * array to find the command currently executing, then add every later
> +	 * command which has not started yet.
> +	 */
> +	/* The channel may step the link pointer between the two reads */
> +	hi_new = readl_relaxed(dch->base + CH_LINKADDRHI);
> +	do {
> +		linkaddrhi = hi_new;
> +		linkaddr = readl_relaxed(dch->base + CH_LINKADDR);
> +		hi_new = readl_relaxed(dch->base + CH_LINKADDRHI);
> +	} while (linkaddrhi != hi_new && --retries);
> +
> +	next_cmd = (linkaddr & ~CH_LINKADDR_EN) | ((u64)linkaddrhi << 32);
> +
> +	if (!next_cmd) {
> +		cmd = desc->ncmds - 1;
> +	} else {
> +		for (i = 1; i < desc->ncmds; i++) {
> +			if (next_cmd == desc->cmds[i].dma) {
> +				cmd = i - 1;
> +				break;
> +			}
> +		}
> +		if (i == desc->ncmds)
> +			return dch->residue;
> +	}
> +
> +	residue = d350_get_residue(dch);
> +
> +	/*
> +	 * If the channel stepped to the next command while CH_XSIZE was read,
> +	 * the size belongs to the command which just finished and the sum below
> +	 * would count the bytes left in it twice. Keep the residue from the last
> +	 * completion in that case.
> +	 */
> +	hi_new = readl_relaxed(dch->base + CH_LINKADDRHI);
> +	lo_new = readl_relaxed(dch->base + CH_LINKADDR);
> +	if (hi_new != linkaddrhi || lo_new != linkaddr)
> +		return dch->residue;
> +
> +	for (i = cmd + 1; i < desc->ncmds; i++) {
> +		const struct d350_slave_cmd *cmd = desc->cmds[i].cmd;
> +		u32 count;
> +
> +		count = FIELD_GET(CH_XY_DES, le32_to_cpu(cmd->xsize));
> +		count |= FIELD_GET(CH_XY_DES, le32_to_cpu(cmd->xsizehi)) << 16;
> +		residue += (u64)count << desc->tsz;
> +	}
> +
> +	return residue;
> +}
> +
>  static int d350_terminate_all(struct dma_chan *chan)
>  {
>  	struct d350_chan *dch = to_d350_chan(chan);
> @@ -650,7 +922,7 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
>  		if (cookie == dch->cookie) {
>  			status = dch->status;
>  			if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
> -				dch->residue = d350_get_residue(dch);
> +				dch->residue = d350_get_sg_residue(dch);
>  			residue = dch->residue;
>  		} else {
>  			vd = vchan_find_desc(&dch->vc, cookie);
> @@ -667,22 +939,10 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
>  	return status;
>  }
>
> -static void d350_start_next(struct d350_chan *dch)
> +static void d350_load_mem_cmd(struct d350_chan *dch)
>  {
> -	u32 hdr, *reg;
> -
> -	/* Preserve the failed cookie's status until the channel is terminated. */
> -	if (dch->status == DMA_ERROR)
> -		return;
> -
> -	dch->desc = to_d350_desc(vchan_next_desc(&dch->vc));
> -	if (!dch->desc)
> -		return;
> -
> -	list_del(&dch->desc->vd.node);
> -	dch->status = DMA_IN_PROGRESS;
> -	dch->cookie = dch->desc->vd.tx.cookie;
> -	dch->residue = d350_desc_bytes(dch->desc);
> +	u32 *reg;
> +	u32 hdr;
>
>  	hdr = dch->desc->command[0];
>  	reg = &dch->desc->command[1];
> @@ -721,6 +981,55 @@ static void d350_start_next(struct d350_chan *dch)
>  		writel_relaxed(*reg++, dch->base + CH_LINKADDR);
>  	if (hdr & LINK_LINKADDRHI)
>  		writel_relaxed(*reg++, dch->base + CH_LINKADDRHI);
> +}
> +
> +static void d350_write_addr(struct d350_chan *dch, u32 reg, u64 addr)
> +{
> +	writel_relaxed(lower_32_bits(addr), dch->base + reg);
> +	writel_relaxed(upper_32_bits(addr), dch->base + reg + sizeof(u32));
> +}
> +
> +static void d350_load_slave_cmd(struct d350_chan *dch)
> +{
> +	struct d350_desc *desc = dch->desc;
> +	const struct d350_slave_cmd *cmd;
> +	u32 trig_reg;
> +
> +	cmd = desc->ncmds ? desc->cmds[0].cmd : &desc->slave;
> +	trig_reg = desc->direction == DMA_MEM_TO_DEV ?
> +		   CH_DESTRIGINCFG : CH_SRCTRIGINCFG;
> +
> +	writel_relaxed(le32_to_cpu(cmd->ctrl), dch->base + CH_CTRL);
> +	d350_write_addr(dch, CH_SRCADDR, le64_to_cpu(cmd->src_addr));
> +	d350_write_addr(dch, CH_DESADDR, le64_to_cpu(cmd->dst_addr));
> +	writel_relaxed(le32_to_cpu(cmd->xsize), dch->base + CH_XSIZE);
> +	writel_relaxed(le32_to_cpu(cmd->xsizehi), dch->base + CH_XSIZEHI);
> +	writel_relaxed(le32_to_cpu(cmd->src_transcfg), dch->base + CH_SRCTRANSCFG);
> +	writel_relaxed(le32_to_cpu(cmd->dst_transcfg), dch->base + CH_DESTRANSCFG);
> +	writel_relaxed(le32_to_cpu(cmd->xaddrinc), dch->base + CH_XADDRINC);
> +	writel_relaxed(le32_to_cpu(cmd->trigincfg), dch->base + trig_reg);
> +	d350_write_addr(dch, CH_LINKADDR, le64_to_cpu(cmd->link_addr));

Not sure if your dma engine support dymatic add new desc during running.

I suppose enable channel should be last one, But I don't know which bit to
control it at above registers.

> +}
> +
> +static void d350_start_next(struct d350_chan *dch)
> +{
> +	/* Preserve the failed cookie's status until the channel is terminated. */
> +	if (dch->status == DMA_ERROR)
> +		return;
> +
> +	dch->desc = to_d350_desc(vchan_next_desc(&dch->vc));
> +	if (!dch->desc)
> +		return;
> +
> +	list_del(&dch->desc->vd.node);
> +	dch->status = DMA_IN_PROGRESS;
> +	dch->cookie = dch->desc->vd.tx.cookie;
> +	dch->residue = d350_desc_bytes(dch->desc);
> +
> +	if (is_slave_direction(dch->desc->direction))
> +		d350_load_slave_cmd(dch);
> +	else
> +		d350_load_mem_cmd(dch);
>
>  	writel(CH_CMD_ENABLE, dch->base + CH_CMD);
>  }
> @@ -773,7 +1082,7 @@ static irqreturn_t d350_irq(int irq, void *data)
>  		else
>  			vd->tx_result.result = DMA_TRANS_ABORTED;
>
> -		residue = d350_get_residue(dch);
> +		residue = d350_get_sg_residue(dch);
>  		vd->tx_result.residue = residue;
>  		dch->status = DMA_ERROR;
>  		dch->residue = residue;
> @@ -881,6 +1190,7 @@ static int d350_probe(struct platform_device *pdev)
>  	dmac->dma.device_free_chan_resources = d350_free_chan_resources;
>  	dma_cap_set(DMA_MEMCPY, dmac->dma.cap_mask);
>  	dmac->dma.device_prep_dma_memcpy = d350_prep_memcpy;
> +	dmac->dma.device_prep_slave_sg = d350_prep_slave_sg;

If support dymatic adjust burst len for each transfer, you can simple
implement device_prep_config_sg()

If not, it is also okay for now.

Frank
>  	dmac->dma.device_pause = d350_pause;
>  	dmac->dma.device_resume = d350_resume;
>  	dmac->dma.device_terminate_all = d350_terminate_all;
> @@ -933,6 +1243,11 @@ static int d350_probe(struct platform_device *pdev)
>  		dch->vc.desc_free = d350_desc_free;
>  		vchan_init(&dch->vc, &dmac->dma);
>
> +		if (d350_slave_supported(dch)) {
> +			dma_cap_set(DMA_SLAVE, dmac->dma.cap_mask);
> +			dmac->dma.directions |= BIT(DMA_MEM_TO_DEV) |
> +						BIT(DMA_DEV_TO_MEM);
> +		}
>  	}
>
>  	if (memset) {
> --
> 2.54.0
>
