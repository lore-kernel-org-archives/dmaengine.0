Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347505;
	b=TTCaDlsnxYn2N2cp46FtxpNd74HH+FVOCKsTWv9gd2mK/7Kx5xJnv4MN7uWQXhBlmMIu
	 UCduIY0YLlJc0mTMm/zHCek7lCSGffYyDsb+nd+aRH84fYsMghyJUv2fGTZ7foxy8SZkJ
	 J2ufoDXrNy6xV6Bf+fQs3jAGVlWWxkTTP7AX4ClLXoZsDAbECzKrRUwOhaXXsuuAmlVW5
	 aX5pTqCFsXvKg13ofZ/6d3tzNevhhL0PJYkceIHvuJEpymfxhF55s4HYSEBCAXna6ZXg0
	 uqGmjkScz5mFP6SzR3AV+k63EseeX3+exicKHpdkWtZ1EIAAr81MpdN870Gt5RH2PqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347505;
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
	bh=4S0WZguUnlrCjtHT06AzQNdBQOCwKm5sd0bLJWvCaRE=;
	b=zfyLvvyxbnNPqiKf6qQQmX7t8H8sHcSat2ZtanOzRutEiokViM/eb7lUlqrgzCVQABKc
	 f5oWQlO4ElB/DvlyYuxa6P71KacjFR4muAqJgXlHx3oTnvI3vcTbVM9plaVJ0yp/UCi1s
	 UPdEQaik5S6QqGy7FBUXV9SPGFbPg2fO+l5gVJRGSwhVyI+cQ/y8dhxujAMCXxndvAMPF
	 Msk/FHLCLBq6WqmF8EJqAlR905ipSLSvzi8KpMbZIV9HmPCoTs0vX3h+9KfhXcSJ34qjA
	 2twaunCca7WFL4xY31HftITwuqX1urkmFn9C0nXrczyhX09pk7ovYE7voMjhQupVo7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BZt8fP6O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.28
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010028.outbound.protection.outlook.com [52.101.69.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BC8606A31F
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 15:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2BC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BZt8fP6O
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bI/c0SqeVVlxSXffKxACaJuFZMIuS/0b2L4s+1qIcc9xijwnXhhiIc0+Uc4VFHwypHSY05guIUav7DzpMYnxEkIpQ8+FQgsWFsmhhKdry1zs/wqZ/dTYESJs99cdat4VDdalp2Hpad9uXEHwouNsvz4Jn3Gn9oI51PX5bIOjpVhUgNmDGNl5CBCmu93XdRejpYPSNaFTZfjS00tMu2bHO6FwapaEfT43Idb0RbqWw6FBm6OmTaPMRKFhXKRjBOTpvSsbBdB98C7Cl6fOi/GHluh0zWjCkOS2bewHe0J5evOo+DUimKiiez3Ln1kcp2+cLkL4a8Fj4c/2VIvasO8U1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4S0WZguUnlrCjtHT06AzQNdBQOCwKm5sd0bLJWvCaRE=;
 b=XPUv52PmSxSzKl99peEFKinKLqDWm1OwsdXOEL61fq7e8vz+vziKn3eGPG601s6p65zRMOIsw1ugDhxRWyG/OjywcUoN14ZcgagWM5Hm2Rar/pZZ1jzeUg8Dcryj5Syl/rJEwFNWLkOgWg7MHjkA3MPsqJDCyQLJzdk20ZGdplDAcuaMszF8cMbqwzekjow1gjoWaVSv3ViF5bls7pWTlzWwqCQ9vAIfMYXm0H2XaiuqSbOckV5jDjSyMyFvN2VBOFhBGXx4d0A7G0extM685tNcFExCvvF4xpx4gSuXDlX7InTFwznfZkMG8lKybbZvEpcBUXnPBTwWcv+fgHLiXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4S0WZguUnlrCjtHT06AzQNdBQOCwKm5sd0bLJWvCaRE=;
 b=BZt8fP6OL088NURK+cFMB8nuJch8ZLE4jFli+XX7zonqWKmNAdvnYqweM/lLII1aLQh1LT6ZQcCiY39noyZ9htgsDiJKmt+pmO/aMpqFCHbKd7ZUss4xYqtgsxsoMlwJgs955aW3KW4pf9bZqJPEo+LDEn5DeUN34h4E+Y8EaOMywy44CNq/Cds8OLYwW+6f2kLcqo6hP0rti+8kneYlmASR/fdZJK6PTmhJHNnxoHVKwiB9Wn6KcmgdcCZZetRKUVtsVRZyAAfkW27hxu4FsGnLabmMSLDZDxRb5PQF3in9ivbwF6buuxPz2f8jfW8rdpSWHneZkCgBbIadJJQrdw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU2PR04MB8774.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 15:11:41 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 15:11:41 +0000
Date: Tue, 15 Dec 2026 09:11:31 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: shengjiu.wang@oss.nxp.com
Cc: vkoul@kernel.org, dmaengine@vger.kernel.org, Frank.Li@kernel.org,
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
	yibin.gong@nxp.com, l.stach@pengutronix.de, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 3/3] dmaengine: imx-sdma: Set transfer status when
 starting a descriptor
Message-ID: <ayFYo9UV4Usy3Szi@SMW015318>
References: <20261215101838.3028132-1-shengjiu.wang@oss.nxp.com>
 <20261215101838.3028132-4-shengjiu.wang@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215101838.3028132-4-shengjiu.wang@oss.nxp.com>
X-ClientProxiedBy: PH7PR17CA0031.namprd17.prod.outlook.com
 (2603:10b6:510:323::14) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU2PR04MB8774:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1257ed84-7804-43fd-b3bc-7b778c4ed420
request-id: a6699c14-bf30-4484-aaac-08df5abdb944
X-MS-Office365-Filtering-Correlation-Id: a6699c14-bf30-4484-aaac-08df5abdb944
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	/QDPsFLY2OgDzziN8p4W5EF4BYcaPWHyZieLsfU44SoSj4T+o7W33p9NbA7HGNtELsWPz3X8hHRLjjrE5jWxdJxSlrsom2/YHUSdvPZy3x8l92vyV+IeC4nGFq3qr71MW05hW+M+layamBU8I+wN58qq3Sdj4c7ZkI6J9pMqFvbqLZOqoTARY74a/sJsZvDzN6/8ef5+tZMKXOIK354EGS/kDeuttaSUaZW+I1iGEiK0mZym0tMYYE+sp78sHo+eQYUeJzdwWcbD405/ZIYBolf/vZMjjXIy7hTzUQIEis3yAKjLHQoCmmu5ttM7Z+DQEneX2kzMnCj2SKaHwvX/+/FBHN9ctB+8GZBgbEpmHNpLE9ubd/e6kZ16SkSqR9UyoZzfJ/VSRoylWwDLumWMQOBj4JbSReFbSJkY4r6SpwbXn5PG1I515zCsB9IjiJnmVjyOQAQIAF8SPk2ZFRMIgsBXUjAp087z9lQCRH74CRRAtDgDhZSOl6CxYsNKP4j/RgHDpSIlDygAXPY4LlnRTzpjsYb0/bOqIWUyOUIj4myd44rJ9UhrpYOlQJ0nio82We0oUEUgjeUzeZ3xIvtPFBHeuApiNW3g1csk0woECGjTkInMJr1DnrYXO+xFD2Br8d65OtMzmPCkebyK4ffIdvJl8xLj9V8hBMn4knN+VM4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?GDKCus0iJvy5iH+MI6Ms8kjRtZmjR1yficp5W6lsFadvTzrlXliV9lA3iNh5?=
 =?us-ascii?Q?Yyh6DdiEkpHx2RiOe/IKTieA9/E4LHnu5ym/e6NesQy1pfzk/KFIhl2trxfn?=
 =?us-ascii?Q?EFnLd6itqknyP8rXCmNztNMDo6n89zVT7pDKk7rl0f2AKeFfGoCm9UWcOCEx?=
 =?us-ascii?Q?Aq8q4ksfVlikP6Z+BvRS8NUWgKU7D0WALDt3sd09OuiFbsyHfnsx0fLiPbri?=
 =?us-ascii?Q?WrTQ/QSYAnittHxAfhLegEd+ul+bzNHazztBYqRZoFMpqPptS1TjlC9MUSzN?=
 =?us-ascii?Q?p/8IKc06SSttXL3w0izHIT7zEdMxMV0+h4N6FXEXy952B2dMkLCMlBEBpdgu?=
 =?us-ascii?Q?OZNvAr3GvF5XhXJ1v5Qh9Vq7kb9L61dM0VtAnVMsxjwFXwCSKtXacKgFK/88?=
 =?us-ascii?Q?hqu0+taAoCSCbgMFUMx3kQq8lTPxQ5iefq8B8sqwOHDcyc8WtPLYz6hMHACS?=
 =?us-ascii?Q?AEOk0Jq0XFTtTCrYzqenCfVUJ4phgAzMJIMXRW1s0Yv99+c5jtGxBk3fzVQL?=
 =?us-ascii?Q?iZ3J1r+gawv7cNNZv+Xlb3gFZ446iokfxFBf4xqqDX40A1TF8Oslih1gZ0LS?=
 =?us-ascii?Q?h+Mg7mlUBWbvI9GcFZxSapNrqq5YByxdBeBYRkcmUSpvvw3XTXMT9hVKsEs7?=
 =?us-ascii?Q?K3WkZElEseuGFdUBPHYNYLYqrMn/XbeF5Z+nA65GSWmqwu8OEaOETUDP1OLv?=
 =?us-ascii?Q?1iRUQCQRC7mB+Y3dJRXG+rIZlA5OnWJbCKt4N3AOJxvSkhsI7e66y4fcboGB?=
 =?us-ascii?Q?NOvkRwMVTYNtd1ecanGd61PF2I/CeldpBYgMG9PyLPJDpHJjrc1bQYVbmALH?=
 =?us-ascii?Q?lI6FXM+Dt63DirYEaqmCgwtUkL8qKIHVbmKdildFijjhY/JwdmcpSVM8nE7J?=
 =?us-ascii?Q?cn38xpc8PFFjA9wQj7oOOGqyiFNAldMrQbcsJKMBU4UexWSW5huhH8RMXLgR?=
 =?us-ascii?Q?OSq4VBtpeBZuSTQgZ1E6bN+hhIk0NVlFBm1fi+utCWv3gQHTLgT0jIGtkm1t?=
 =?us-ascii?Q?H5B5f4E3Mqs3nz35s2p1STASMd9QEZ9FccQydNzHayNUYqoK1JMERdUTTQj6?=
 =?us-ascii?Q?G+948udQr/IkR5Rrfc8hsEjSl0Sp5sA/IxkSUrWwc/nXnad5Dy21K0vKpQdH?=
 =?us-ascii?Q?mBsB0PlYDUoHPMQvbsuDHJ4iKAV+BizvuP+ZmmAgJeWhyPkRSYE+dmJkugRp?=
 =?us-ascii?Q?9eDKCOASwaxoiqEGC0bQiG72Y4ScttH2zIlKojsV12AHYlli+y6cGh1FpZ/X?=
 =?us-ascii?Q?+QIZc5MCT3sq8s6VADaqPJsh2eYuuvHlg1Ign5TK9Gj8ZGaybeYqIxIcTGxI?=
 =?us-ascii?Q?w0ESRPUzBNlekGDip+pcoTm/X+ucOGZIJ86crXQHNi99J+KEFN/sDRKr4ZE3?=
 =?us-ascii?Q?0/OfrmGKHCVLGDEHCxgSaF4YFM4kGANPVf3z161OofCT4gX2zzPEdfkHBJbK?=
 =?us-ascii?Q?a3tGPzQ9m4zWdevHBFkMOtdus/DhjW061TBvnvcbFvSlsCj/cyRSP93aqED2?=
 =?us-ascii?Q?TDvnKwj8pmKVoJm98mT8NL+K8wAHvjoomhE2FtVBY4r5Wo5j2WIYpmYAlRPh?=
 =?us-ascii?Q?NZipST89CC9zUF2FMCO3MmrXIKOYINwkjejbSFLEMEJf6fnmRwogvxXiTbd2?=
 =?us-ascii?Q?QUsrmSRKIqUpf/Ndt17pDk522C0Ch3B2pj6nHPeV03xIV6rTGXBaF4p6U4Lz?=
 =?us-ascii?Q?MQoUxOpobEW4ncDTvJZdvLNDfk7OpTkkS+gzp4UYQifXnG95nMoG08FDh609?=
 =?us-ascii?Q?hlTtbKbK67DeP2rVMcKIeFzPkmqve7FHORo7Hl1IQ3VIrkprGg+t?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a6699c14-bf30-4484-aaac-08df5abdb944
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:11:41.6120
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S/0NXbi+QqZW1u6TFpqSrRxxMDOPs8TUht9bUQPKjI/J8RogGzuYCdcxokDCULT/jOah4OHWCYnwdhhf8ERtgTNhmNG7xdZqtNnq26lvdXr8QKVoH4iq4fY/D2HuIMdz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8774

On Tue, Dec 15, 2026 at 06:18:38PM +0800, shengjiu.wang@oss.nxp.com wrote:
> From: Shengjiu Wang <shengjiu.wang@nxp.com>
>
> Terminating an idle channel sets its status to DMA_ERROR even when a
> prepared descriptor remains available for submission. If the client
> then submits and issues that descriptor, starting it does not reset
> its status. A running cyclic transfer can therefore report DMA_ERROR
> and cause snd_dmaengine_pcm_pointer() to ignore its residue.
>
> Set the channel status to DMA_IN_PROGRESS before enabling hardware in
> sdma_start_desc(), where the next descriptor becomes active.
>
> Fixes: b8603d2a5795 ("dmaengine: imx-sdma: implement channel termination via worker")
> Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/imx-sdma.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/dma/imx-sdma.c b/drivers/dma/imx-sdma.c
> index 8bc35b9a9fc9..0074e5ead2f9 100644
> --- a/drivers/dma/imx-sdma.c
> +++ b/drivers/dma/imx-sdma.c
> @@ -843,6 +843,7 @@ static void sdma_start_desc(struct sdma_channel *sdmac)
>  	sdmac->desc = desc = to_sdma_desc(&vd->tx);
>
>  	list_del(&vd->node);
> +	sdmac->status = DMA_IN_PROGRESS;
>
>  	sdma->channel_control[channel].base_bd_ptr = desc->bd_phys;
>  	sdma->channel_control[channel].current_bd_ptr = desc->bd_phys;
> --
> 2.34.1
>
>
