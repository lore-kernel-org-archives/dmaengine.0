Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347456;
	b=roDiBXKeK8hRQ4bdHHm7q4g1w7vwRxjWb+3lOrbzLNgPjEaeD06VabqSpgrEFVHVPg7n
	 9b+55fghubq5acOxx5xi3g3gCH+cUxbGRE0AT07kJT8+ggBeenwlnNIADhhw3YTsHnPV6
	 dwL6PPzgmkTWqyWxKbfRfUvTjtjXlR11xitzefnUAcdJlBaEgRMx+P/9eSb+mQMleP6j7
	 WWEmLpSHzbaoVEbbnOqMinQ8wI6gXjxaTAAq5seonPWQES3LVsWhfoN+J2hbO6BWtr15O
	 NbTZqUSVDZt/JmnhQMYHXnpujQd6sXPEO2q/twYiDjSvYVox7667P4zBol9YSquI95A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347456;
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
	bh=EOG7SejHEgJm4VZTaNabb03Rgu/ywn4YieBNpG1Aj7Q=;
	b=je/C/j6Oxn0Z9mAJyZG9kBeyELSyGL0PmG9fFCbFtNuzt7cg24DLP/PjGBHE1ub+iNv+
	 J+DQB4oC8IKeAJTkjtR6IyVddPEUxQBM9Q8aC2DvQY2pTH8bN9YOqS4uU9XUBJQvY/Ilp
	 yRH3UI2XE91EbmCgddIsALqcEyptrI7uCsQSLDas8nfE/7XRiiUCdgumsUzRVkNMOYudf
	 JB39C7dJfHd6qSLx4FJ69X7vmDNcBgbuYuk3MGOeHzt7NA3LYzwFTrfEBtFk5HhaYLdqy
	 y+tnKmTa6yUeYOr3pZCSskDiYYAzsZ5xOBetwsyz9e+U1xHcvZA1PE/jnoaiaE1UFdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="ArS/6FbC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.35
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012035.outbound.protection.outlook.com [52.101.66.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2492F606A31D
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 15:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2492F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ArS/6FbC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bkE4+sx8G1mbDCAdWcHp1Ql9MsOTnYBXw2yQeJLhx/9JbaPBi9e1KLzZhhz40J5i7yl6f3cltBKwKezHA+WzaqwWhqG4SR8mxAEIu0dphuq2kvCo4HvhC8b0E1RPOTJ375JsoMSQ5hl0UaFnxFb3N4u+n/DXZlK2wnyCOFIF3LV7DZRvwxAqnEF7F6+LHDFGmKL5XLCKM433Q4EauaBFgvplFpvkE0hy+kN8jk+Fo5b82s50VVpOK2Db7Iu/FsLws1boTGWKy/0TlymG097NwfQ2U1GO/RRtTm6dP1dH3NUiDopHSArU9e3WkTmCpohp/eDTGUb26/Z+OqdeyYjUkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EOG7SejHEgJm4VZTaNabb03Rgu/ywn4YieBNpG1Aj7Q=;
 b=Qye7/n4O5jxs/6NEJ6qK2GswbFdJIUocyYCGLyzTGM4E5krAi6ZpJv2N+D3E84HBAMnP16jlZYYZHtc3xMLloginjzGWExu6NMpoJOhlGo9ers/hJIAwBh031KSdXPRQKA/eEKwdLMW14YeAyonpH7bsybCWnbKQKOJ29jr5MCj+lE1jI+Fpu/xmPNugutLNS3/bm7wYIu/2GM2CNmHRInkpMF0oN13MmHaJtprjs8lvKpPLfi8L+hTyHHzUdgK+qlCSzxIxnSeNGInpXSgcGwRxAY68vOW1d13NfNZDxLoAe5RTWUfbr6UEP6RsXtVbf3mnNeujtEktZFh9ozHNLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EOG7SejHEgJm4VZTaNabb03Rgu/ywn4YieBNpG1Aj7Q=;
 b=ArS/6FbCynCYhENUFZaROBpjafmAmQtCQwJrLhrYlxanBToA2OjrMoKyplBE6dB+epSCl4oP3Fu3YOPaPsKMaYx7PcTS5NZRjSsvWTUWwVBwYddpErkR8pnqHWPQRxF93/Defgb5Baj8ZCaK/TTK7q+rfSJOFuhDJURMMA5UlcluSoBChd6+4SiPa4XPCfmGkn7N37fcqw/s5cJzB1pe6pjiCcI1WAdYHqdVn73aQZZonHq2PaIvL8W6Ipmtby5//aErAPQZ78sfK12hiD7aH3r17xfb8w56jcH+3HEzgh17RAeR9+9rO3sCIywFTIKph6RkixgGtCmlF9pP1NeDnw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8719.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 15:10:52 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 15:10:52 +0000
Date: Tue, 15 Dec 2026 09:10:42 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: shengjiu.wang@oss.nxp.com
Cc: vkoul@kernel.org, dmaengine@vger.kernel.org, Frank.Li@kernel.org,
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
	yibin.gong@nxp.com, l.stach@pengutronix.de, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 2/3] dmaengine: imx-sdma: Reclaim descriptors on idle
 channel termination
Message-ID: <ayFYctiHzv2nDvhw@SMW015318>
References: <20261215101838.3028132-1-shengjiu.wang@oss.nxp.com>
 <20261215101838.3028132-3-shengjiu.wang@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215101838.3028132-3-shengjiu.wang@oss.nxp.com>
X-ClientProxiedBy: PH8PR07CA0005.namprd07.prod.outlook.com
 (2603:10b6:510:2cd::29) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8719:EE_
X-MS-PublicTrafficType: Email
client-request-id: 89de4262-a56e-4a5b-98f6-f7b5e78cce98
request-id: 0ca179c9-d057-4856-0591-08df5abd9be0
X-MS-Office365-Filtering-Correlation-Id: 0ca179c9-d057-4856-0591-08df5abd9be0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|11063799006|4143699003|56012099006|261009223027099003|18002099003|22082099003|261022075727099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	XlBxueCtFuh6w7zAFYlqmx8YuZUvqptKI2xRJ5/oCdeXTh1MCQdf/mY8XdBr8edDBudTKYzFEonP+iN5GlbSp8717NOSRJDcJEHCglCNtUiEXUy4IQWntBPxYEXMFenz5lBZvVWkjhmuRYApOlJgShpS5ZQhl7lvDDWAVa8epts3X8trBrBFOBSYdszRvYLIkZ3pTpQL8kbQnr+BITji4eBNhmz6hWbY5v5KtIC7ksV7uVuk4dSyFJs6b+fMgDSDxjjgmZZXBPszoVBeoWUrNzXa3vQDSM4nc1jDAXdLP4HXzQxSWrQHhV1c8QsLYWSv/KKFYU9rTwRtc7QkJxrE/930B+dFD7rzn8fsBzO1Ul04srzj0dT1F9A0c77S1/QksA4784MwV8KFBOFCrpzLrhzbNI5QOKcam4ckTI0E0GEaEFoW/WeBSCM0MD4/QOk9XKA6V6hDQ70A4uSxWby0qfPHtb4yQzSmRaI4s0190UcVTpyE2TVsNqBd+n2L2Ykr1jcJMZlf8bCovsSBfE7rsOEFi8nupKIfstlLw3IyxKz6p4IrOBG9Li1p9jbccwY/FXf260kYrPpn35H2uVaW2hzfxNQ7Z5JYAIYomklysWfzg9KJmZOA+22zUofz9cdiJ076ORlOYuloqQxDLKX5cOuTs8wgZZEMNVVm/ShgP2U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(11063799006)(4143699003)(56012099006)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OsfgKr24GvQL7RqJooHPody0gMueNWplyqBZrZQWFczHWbcHGx8ttypVF7xY?=
 =?us-ascii?Q?KtwFDEZFZX78Nqa0GuW5felXkbvnDQZMcRokZqsnu3d0m35ILR2nsroxSsye?=
 =?us-ascii?Q?vIX4OCwWLdrgN9QXrYwlKP8OX6jm7ClRx7IQV55RRVKYZSYw4SslfNaZMnyG?=
 =?us-ascii?Q?4rN3o7gxmTqKrX81IBVU+46MkbCG0uc2kl4WSqwagYNtFAFQi6CfAa0HGsfx?=
 =?us-ascii?Q?MKaBs+VILom0UbmsBQquNphCUpjcXNQBFZp9bXucFycAG2+79VyO8k1Zbajj?=
 =?us-ascii?Q?xU3tkSNxOroQrBXoH4OqqBONAH35cnSufn/l6OfajCLDFcpyBuqb0gjo7y3g?=
 =?us-ascii?Q?E7VNXyWT4BKZQOroARY+qwuJiOeD+mZemSaqMeUXeEocug46ggnS0WVmWlfJ?=
 =?us-ascii?Q?BCmGA9i/iYOc8FkAK8+PdfU0ibYFuBnbUpPhptE/ZFmKJ7TVi5jNTFL6Ot88?=
 =?us-ascii?Q?3DCMco+Am7G/Qw24QUd4Ey77vTuClMqHWZSutgIzY6kR57kIVouTvDWvgHIy?=
 =?us-ascii?Q?0FnyAmXezKQdcpjUgbGryhjx2XoPswQ/D27hXXnys5PxIlL9rPF1z/SY2CcA?=
 =?us-ascii?Q?Urm0UOnBUI3e5S0IdSQC6ve70aa6awb0vw7dOHVTTFP72cDdbW7Lb4QYPygh?=
 =?us-ascii?Q?4xiS7FvYJ+tO5bXd4axf8j6ybQr1ICvvYqIFBsAJytgi59bdKin+2gR/mACL?=
 =?us-ascii?Q?l3npe0FGlDPLQceIt7kA0OyopWQcvwkkYa2E6s6EUBXbH99Dvf2/zms/Ef0x?=
 =?us-ascii?Q?PnpWiy0v5LdIzqY0XZFSE/v787es8ZrKULV1T2BLib388/aoFpKoYke3cCFl?=
 =?us-ascii?Q?dBxT+S75l7otnAV1xG7nTtYhRfQJm7GKJ5ZDZvYvvdIbJ0r+YQW8q6hYzPLA?=
 =?us-ascii?Q?ANu8XCfRwbyvi7Q66TOi1wd/ZX6hw26rkQVj3OtXHvRdrbwmtXrC9OFL2By6?=
 =?us-ascii?Q?tdaNty+QWvWDwA29z4KShRE4+0AyE1CFecRugcH1mWs9qPdpZu5Li+IxmGkJ?=
 =?us-ascii?Q?G0LsAYIrI5O9LretHDFkh/0KcIvnizOym95pWmjMNE4vwnlqBgaRVLpwwmyH?=
 =?us-ascii?Q?M66G11FTum+3kHbI8Jrjr/iCfZjvUAGmLKkUTQ04MEL/wGPIQ9ZBNZ1jW1nb?=
 =?us-ascii?Q?YgsKwWCsT9aPWNQhYIUWjehlXXqtVsSyCHkSpikm3G5lXKIF5eF7CSZlzS1v?=
 =?us-ascii?Q?4LnaWaIbgK9E21eql6iWYSi3FT2PMR3GXtFrRm/mVB2x1nWaXCb1Gaf9cRfL?=
 =?us-ascii?Q?MWKinGvrVFcu7D59Z5NwT+F8KU2AqreZGNeFZgCWzMm9F6JurMT5Y1JchHVL?=
 =?us-ascii?Q?qNfPP4vo201kWNp+iJNX9VH8YQfx2MxFQn0K/i9ywYBW4E0Nq2mwIL1iozu1?=
 =?us-ascii?Q?1mXwXDeRAuMsjUMSuRe6wDtUDNViBiSgRIV4cbSCuf8FCABUvP1b0tdVnZWk?=
 =?us-ascii?Q?vJAk9FcAZ4aTecuSi45XDjifDrg8KyL2MDiS6JfRe0+/FsxtrTzBVRGda2zD?=
 =?us-ascii?Q?9TAazF1D/K2CDjzQ01FXHmHd23m1QVQgihcO7Ecnjj4w4JvSJv6/KTXCSDPb?=
 =?us-ascii?Q?yqc6fHaUN6HMkTlFkgO7nZdrOTETX4r1OF2vrr8sT2Fis2/c4PVHFmzG9Bfa?=
 =?us-ascii?Q?JmKyf/vACxKAzplRpiU94t6w90Y0dzqxPukLK06/FJnsutMaD/zNgLKrEz57?=
 =?us-ascii?Q?RQS6uVkkM7FE3KoQutvQxX7fjPt4T4Th1EPNWWYnIqnWoMVrxfjH6YHPBoIz?=
 =?us-ascii?Q?26iE6tqT8rrz4Vui4MCUz2irF29wRU1lS5mm7dCBsvScNe03fYnu?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ca179c9-d057-4856-0591-08df5abd9be0
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:10:52.2477
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OmWrszuFIRgWF/LK5g8IQjIc+IR6rzWfmop4rB3LeqVk1FsBgw+99OxqXum7aRB8jhBWphfQCZaytgNiIennLkPRfx+wYxD5dEwA+awgcyNfQFRXjTPwTtOVeVxIZfJT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8719

On Tue, Dec 15, 2026 at 06:18:37PM +0800, shengjiu.wang@oss.nxp.com wrote:
> From: Shengjiu Wang <shengjiu.wang@nxp.com>
>
> sdma_terminate_all() only collects descriptors when a transfer is
> active. This leaves submitted descriptors queued if the client
> terminates the channel before issuing them. When a transfer is active,
> vchan_get_all_descriptors() also collects descriptors that the client
> has prepared but has not submitted, leaving the client with stale
> pointers.
>
> Use vchan_get_engine_owned_descriptors() to cancel submitted work even
> when no transfer is active. At channel release, synchronize the
> termination worker and reclaim any remaining prepared descriptors.
>
> Detach each worker batch under the channel lock and wait for hardware
> only if the batch includes an active transfer that was stopped.
>
> Fixes: 57b772b86871 ("dmaengine: imx-sdma: add virt-dma support")
> Fixes: b8603d2a5795 ("dmaengine: imx-sdma: implement channel termination via worker")
> Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/imx-sdma.c | 38 ++++++++++++++++++++++++++++----------
>  1 file changed, 28 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/dma/imx-sdma.c b/drivers/dma/imx-sdma.c
> index 049d08ee9dce..8bc35b9a9fc9 100644
> --- a/drivers/dma/imx-sdma.c
> +++ b/drivers/dma/imx-sdma.c
> @@ -435,6 +435,7 @@ struct sdma_desc {
>   * @data:		specific sdma interface structure
>   * @terminate_worker:	used to call back into terminate work function
>   * @terminated:		terminated list
> + * @terminate_wait:	pending descriptors include a stopped active transfer
>   * @is_ram_script:	flag for script in ram
>   * @n_fifos_src:	number of source device fifos
>   * @n_fifos_dst:	number of destination device fifos
> @@ -466,6 +467,7 @@ struct sdma_channel {
>  	struct imx_dma_data		data;
>  	struct work_struct		terminate_worker;
>  	struct list_head                terminated;
> +	bool				terminate_wait;
>  	bool				is_ram_script;
>  	unsigned int			n_fifos_src;
>  	unsigned int			n_fifos_dst;
> @@ -1178,21 +1180,33 @@ static void sdma_channel_terminate_work(struct work_struct *work)
>  {
>  	struct sdma_channel *sdmac = container_of(work, struct sdma_channel,
>  						  terminate_worker);
> +	unsigned long flags;
> +	LIST_HEAD(head);
> +	bool wait;
> +
> +	spin_lock_irqsave(&sdmac->vc.lock, flags);
> +	list_splice_init(&sdmac->terminated, &head);
> +	wait = sdmac->terminate_wait;
> +	sdmac->terminate_wait = false;
> +	spin_unlock_irqrestore(&sdmac->vc.lock, flags);
> +
>  	/*
>  	 * According to NXP R&D team a delay of one BD SDMA cost time
>  	 * (maximum is 1ms) should be added after disable of the channel
>  	 * bit, to ensure SDMA core has really been stopped after SDMA
>  	 * clients call .device_terminate_all.
>  	 */
> -	usleep_range(1000, 2000);
> +	if (wait)
> +		usleep_range(1000, 2000);
>
> -	vchan_dma_desc_free_list(&sdmac->vc, &sdmac->terminated);
> +	vchan_dma_desc_free_list(&sdmac->vc, &head);
>  }
>
>  static int sdma_terminate_all(struct dma_chan *chan)
>  {
>  	struct sdma_channel *sdmac = to_sdma_chan(chan);
>  	unsigned long flags;
> +	LIST_HEAD(head);
>
>  	spin_lock_irqsave(&sdmac->vc.lock, flags);
>
> @@ -1200,15 +1214,18 @@ static int sdma_terminate_all(struct dma_chan *chan)
>
>  	if (sdmac->desc) {
>  		vchan_terminate_vdesc(&sdmac->desc->vd);
> -		/*
> -		 * move out current descriptor into terminated list so that
> -		 * it could be free in sdma_channel_terminate_work alone
> -		 * later without potential involving next descriptor raised
> -		 * up before the last descriptor terminated.
> -		 */
> -		vchan_get_all_descriptors(&sdmac->vc, &sdmac->terminated);
>  		sdmac->desc = NULL;
> -		schedule_work(&sdmac->terminate_worker);
> +		sdmac->terminate_wait = true;
> +	}
> +
> +	/* Collect submitted work even if none is active. */
> +	vchan_get_engine_owned_descriptors(&sdmac->vc, &head);
> +	if (!list_empty(&head)) {
> +		bool queue = list_empty(&sdmac->terminated);
> +
> +		list_splice_tail_init(&head, &sdmac->terminated);
> +		if (queue)
> +			schedule_work(&sdmac->terminate_worker);
>  	}
>
>  	spin_unlock_irqrestore(&sdmac->vc.lock, flags);
> @@ -1511,6 +1528,7 @@ static void sdma_free_chan_resources(struct dma_chan *chan)
>  	sdma_terminate_all(chan);
>
>  	sdma_channel_synchronize(chan);
> +	vchan_free_chan_resources(&sdmac->vc);
>
>  	sdma_event_disable(sdmac, sdmac->event_id0);
>  	if (sdmac->event_id1)
> --
> 2.34.1
>
