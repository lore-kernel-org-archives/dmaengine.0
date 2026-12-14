Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797264470;
	b=DrqoDgjCgd8n+kQ79CM9eq6sr9tNTRSWP5UG8/WMZ/nBJ3xr/9KS7Dy9Ps4kVMZ545I2
	 tyX7QjpHiDc9pD4J+HETlGngJbaqaSyjiVB/xvYnTurGR73LVoYrX0SxS3ao4Bhm2A9Wo
	 PRHPA/o0xJbstO/Wjo5rQ+P1kaYDg0ppC/aK2wPd07MfPmvY6QRGNAB12lCxG7JRSPM9p
	 c9AN7A84UHzwsjv8lXTYmrATJ7DmVNgZ/yNjBlwhGVA32ahr+rDyQaK1v8u1IhuxAfbwn
	 ETlbdOn1LDxLkK/NDsTDab0N1WJbZLI3OVqPbUjAMdlTP4OHfK8QdsBWk/uQ3o+tiTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264470;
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
	bh=m107W5+DIDhTFoMr/wxZ1BOfxeIiiMPsNBTUk/MobWM=;
	b=R40xVChQ2c7X2zUPmk0aAUarwd0Swv3prXc1UYYRVUxLnvkbiWyXs4qZplr/lrKBt3Ym
	 HxkGsrEBPyqHvJLt9JCv0XKdlicoukbVg1j+5eBd6AVMwTVE31by1M30Hv7eKe/eRteuz
	 /zVfCOsJaKtbKJ336GT1qlI8wj2S7B00OrkU4zEdC0NswI/ZM26XEiyncBq7wv6SXkSJM
	 SNCPmTXSr5y4/dpiGeb1WmF+80pjrvFM2s6MBVePg3OxWQDei6rv/NYHpks98J7fidCkv
	 06dNu09tfXOjK8k7XVHxI4gh2B372YjqmmJ5dxj0OZHjkKAcIw7Hb0nkwO0ji85mISg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=srbFZXuk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.37
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013037.outbound.protection.outlook.com [52.101.72.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E474F606A69B
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 16:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E474F606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=srbFZXuk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=csYMbF2TeOniCgV4geR0FPLcTssarMO2UjgpKdWlF0MOJOPHdtmrCv/hXFye+kwwsVdZExQxEwrtPWipaWbbCdtB1t39DePllRDV1lwojvMtUvtD6w2spod6UL60vRDA4qkXMC1CivHrRbhh5SgAdbr6Je3vWGRwAvT2zTGOe3X32ih2bYuiZ2P8JRQ/zXhVcVjXnSaOchdY/VdYzRjf8pay/Oh5dvo3G+8rHu7FmdquSwENPf+/wEV86/imPR5NnvIBkFX+R7dNtlsFopFXSPhFv7SpzTKiARDudquOp5oFpGu57n4dHeFe5IM14UIe1dFj9L+o0RitAL/uYqjRNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m107W5+DIDhTFoMr/wxZ1BOfxeIiiMPsNBTUk/MobWM=;
 b=ufPrH0e5ENpjFCjOV6kow5HSIL7/1n5aeS11FboZbvRYIcXle5lXqG48x4g2BZHlIpsERMXw8bW6eobVO5jzci0nIj7Xl9dI/QeqxfmD5Ow3JT5W6+4yojoPOrZgbQ23ktREXSv/qLhrMalLnvP43U0yBY5NfrS6Z4bavJgx8mA2OwiHKfC/qhhjpc61g5PIDGLxhNWOAHQvx8Jbe5zItjh0vCpCynucddJj1hLe0XXCU+PAYQsvSpkBPizthpo9td2OF8qPG1Qv2r5HoY85jexHoZ4jitLLS5stzIR3jHxin3XaRDWpWq4l/F/im4VPrT3DhyiaED+cfU7IAaOOoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m107W5+DIDhTFoMr/wxZ1BOfxeIiiMPsNBTUk/MobWM=;
 b=srbFZXukano49jv3nG1GnXQveO5yVjN1NX5lJG2L1NtgS+iyLoebEWL8w2iRXD198ftNJuu6V6iSu0y4kudGxH0VML7NEk47L6CnONBF6Bm9VYjQBacpd+p4u25rzDh86jE7CI01hg7xqPPV5XjXQGIbZW+UvELJD1jikCqgAEy3j1ArYfcRK0eNB2jYej8TuB2JRPSxUtPepKVl8WiNFNostFoGB105mPmsklCk4D/2C0yQOH72lprcA+AambEwHJ05CNcZ9skM6iXjb2pSkboT75eHNs1DpS4tk+wzCfBuQ6L/tUQoqT84b/eQMa11Tujl1++h/0y0StZawFzulg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB9498.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 16:07:46 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:07:44 +0000
Date: Mon, 14 Dec 2026 10:07:37 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: shengjiu.wang@oss.nxp.com
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Robin Gong <yibin.gong@nxp.com>,
	Lucas Stach <l.stach@pengutronix.de>, dmaengine@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: Re: [PATCH v2] dmaengine: imx-sdma: Reclaim descriptors on idle
 channel termination
Message-ID: <ayAUSa4VGG1L0MF5@SMW015318>
References: <20261214101810.2913059-1-shengjiu.wang@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214101810.2913059-1-shengjiu.wang@oss.nxp.com>
X-ClientProxiedBy: CPCP307CA0011.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::6)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB9498:EE_
X-MS-PublicTrafficType: Email
client-request-id: 25a4ae2d-53d4-4eea-ab4e-06f09f9e85e7
request-id: 75d5182d-8f5a-464a-246e-08df59fc6332
X-MS-Office365-Filtering-Correlation-Id: 75d5182d-8f5a-464a-246e-08df59fc6332
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261009223327099003|261009223027099003|261009221227099003|261009220027099003|261009221727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	AZ9VGKwOcuKCz3kWre+OZ5kTHRJ443S5KXuqGGUiYm7/pFDtqNqtIoMpcATBGDdabuHjwS5vg08qLuE4p3xjR6OvD3b3goJXQcjrFMCqhvkMOpjpHXtZPx03YY45GgX1dJ+TagyjCeI135UvpWcwvaqrfgV35OhiwE5IW1X690dcdoE8rseNVP2hT3sMeZEm+mtsCe6lqy3KK6RekepotnXDwsL1uLoMHmQSON/0G/iN5EUdfJZg0CBBrihGveYpX/mOtB3UGBYNaY9VFNJPW9AvUI5hGk9C6bMMZb4yi9bahM2Lw/zIvRTCvF+cTVG4IJ2o9yADMsvlvz9U+fEBp/DQC5gWHHvo9OB2mITZG4g3QyltrivcuHYUENbvjkpO6oivKWiBBMaNnBgVdV4kyju8gZJDUadWeOACGVeECPUOhbwQUHvC7AIlmARSDIIu1MSlVX6623TIVz/EP+YCnqISN+2+SjZhd1ZYLcLbgYPNFv9aEUs3JSt+g1NQwxZAlbUTxzZ7Bh+NtWbvqZbH3MZi63xv9H2qM230/tA2A90eyG8AJ4nQixoOt7X24OyROd5fstX6hclFPYWXu3jBQaZqBma5pE1ioN5HqIWvMlmgELjCW4NfL38V7OvVXmYs
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223327099003)(261009223027099003)(261009221227099003)(261009220027099003)(261009221727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?X+cSiqXjyef85uGVj7Y4NT6UrkCN/asvakdxO3m8iFgV+AYLTL/aK+lRLJQQ?=
 =?us-ascii?Q?iFMBP+edRtgbmpiYXPlM1tcN7MxqF5/w0xLt6sR+9Cvq6uIlBMX7+wh1GAYI?=
 =?us-ascii?Q?dlsSNOrW+rh+hyOuH3/Lo5LNt9v/MAZ//C6oLGTYgc0LoaV1Q0PDWlHH9f+3?=
 =?us-ascii?Q?ANdt2DwktT9HEZkLZNYi1TEBOvvwu1t9cAVItjeEp/gSxWUZywi0zneBEXVX?=
 =?us-ascii?Q?RIwjTLBUimUeMoNrGrzYP/oeoF1LUH6/nJkFrupA1mtLAP7LU4JK7BbfNgxP?=
 =?us-ascii?Q?TBt+Fy5UCBqZqWo8rRPFGybkJSL2c5HvXJZxWaAUdY0t/rvEKogrTit6oNir?=
 =?us-ascii?Q?oYJBaAi8GYt9fRj77HVz6CVkJWylByHXSvw+1ZimDpMtP4XrScq6fD1FjbVa?=
 =?us-ascii?Q?MHn3l/SowTfS6tgaHlAQIzB9hau6PSFHBokw/8Cq3Ero2rCVxjoSwt4Lq9K5?=
 =?us-ascii?Q?ssKofgCmsFaIk7SPU0sg8rwT5M90HTdW4yaepCmbhRR1eeV3nXFkZTThfqhv?=
 =?us-ascii?Q?LrTVhmEoGObJsI2iQo1N0eUglXw6C0wU2H0IwSDXfsnlw2Rf64Q9JKWXlyE7?=
 =?us-ascii?Q?j+tZTEkl2w93XzrAZV2h+BGyId4gJKvj33WCdmWDKbFqIjlx2+URt8MXM5TX?=
 =?us-ascii?Q?zT20MsPp/y6D/K1NjFNecbcbHHnB9hU3VO+2EN6tGO9SYZMsBnjcWK24s8EA?=
 =?us-ascii?Q?BvNORCSXSNQfzKYrGULOvX1EaVx5mqZDberEvmEAFO/g3RMmm9xCB3L7Tksy?=
 =?us-ascii?Q?RSy/mIMLT2pGEfzU6AGw0XVwVFkC2nGlEH6As0tpapOxf/sE4XlrEwfSJU8+?=
 =?us-ascii?Q?BeLFgQ2fVy7k+yXC/txj+y9lOt5BmfkPncJFSj+AU/4MP9t20p5VNb3XtZZz?=
 =?us-ascii?Q?QUcwMDo17A9Q+RHx7Doe0Fy4QDyeiExop29lGAFiNySMgoH/oDr0QkLrccLd?=
 =?us-ascii?Q?3s0sde0yKPCQ4127fmGo6IBQWX4aSJxF3mCFD+4XYcIO1ZtozrNPTC2XEL1g?=
 =?us-ascii?Q?g+u7pov7OoDGojKQrWLLtl1K1FkVHtydwV14DZlDAMGUEuFOJwS25GRPy8ft?=
 =?us-ascii?Q?h4/eSLDJefvaikDx351YNiWbX2cA1gTP9dunEw9ZnSH/Ujaq6TIdIs9iqm44?=
 =?us-ascii?Q?Xq/CGSIgAiW0GVgmR21f4DqpYX22ZsCaeKZ+AaK19IRPkFBL6xTy/JmJL6qw?=
 =?us-ascii?Q?PeGPGmvpd8n4xDeixhyxrF+4Pm9zXtrG/sVikGs+sWk6mCPgNPvuFXd6+K9P?=
 =?us-ascii?Q?XvZsiWG7q4e4w8O6hLM0zXI26tfTAQwvHfUiTPgNeQXy6/DUIz2ztE0RaEnT?=
 =?us-ascii?Q?0M0B5lRPciq6dI5ea0A4S2WSidnyi7ByF1C2w/6uJ4g8rHTa+oiqUlkF3pzx?=
 =?us-ascii?Q?2fFOnKla04nTTagYDQhmtWXjK8EmPz/YQiHSR7BRI+lxPTOEsIk+WE7DJx0b?=
 =?us-ascii?Q?vw3I6bqwlDtl8e/nvtFc+63e6m+tUSUwkW9c9B8x3JnxyCSy+t0/fYWLg0Dk?=
 =?us-ascii?Q?Z0NAZ6zPGhrfeQkKgqt8hdZdJN5huReupY77Fd+BSB83+c3XiZUceszsTIIm?=
 =?us-ascii?Q?nU8Kj0MydUVZ33xRSh5QxVPsT+9TNcYAnuhJvR5FXrDwXK/taNHQrkDSJu4p?=
 =?us-ascii?Q?i086mPmO6J86MzRqwYk64CVIcnH3A0ZnNlpecxRuDpk5tniZ4qnDxmuRJeIZ?=
 =?us-ascii?Q?E6eIdkk8gw6Y8qypaeGkkFyrx4W3C49HdByqm9Ij8aIwNWIU4LXe/NKgXPWF?=
 =?us-ascii?Q?Cv4DR664ksZo+aDi7bVXt4JLvxMohXLytSqywcNkHP+r3vN96Iug?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75d5182d-8f5a-464a-246e-08df59fc6332
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:07:44.3029
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yjt3K4Hb4QCtunaR2SYXCW86FG47H6W87JrYKOhHJgkUfnqt2OTafTq4T3d+HQuqJ4j85twYOvXHHgUBY1l5Mp7BeKODFTurKJQw98HRI+pgMVtRQZnQlltQHNb+H6Nt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB9498

On Mon, Dec 14, 2026 at 06:18:09PM +0800, shengjiu.wang@oss.nxp.com wrote:
> From: Shengjiu Wang <shengjiu.wang@nxp.com>
>
> sdma_terminate_all() only collects descriptors when a transfer is
> active. This leaves submitted descriptors queued if the client
> terminates the channel before issuing them. When a transfer is active,
> vchan_get_all_descriptors() also collects descriptors that the client
> has prepared but has not submitted, leaving the client with stale
> descriptor pointers.
>
> Collect submitted work regardless of whether a transfer is active.
> Leave prepared descriptors available to the client and reclaim any
> remaining ones when freeing channel resources, after synchronizing the
> termination worker. Detach each worker batch under the channel lock
> and wait for hardware only if the batch includes an active transfer
> that was stopped.
>
> Fixes: 57b772b86871 ("dmaengine: imx-sdma: add virt-dma support")
> Fixes: b8603d2a5795 ("dmaengine: imx-sdma: implement channel termination via worker")
> Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
> ---
> Changes in v2:
>   - Preserve prepared but unsubmitted descriptors across termination, as
>     pointed out by Frank Li. They remain client-owned until submission.
>   - Reclaim any remaining prepared descriptors at channel release, after
>     synchronizing the termination worker and callbacks.
>   - Clarify that idle-channel termination cancels submitted-but-not-issued
>     descriptors. The worker batching and hardware stop delay are unchanged
>     from v1.
>   - Add a Fixes tag for the original virt-dma conversion.
>
>   v1: https://lore.kernel.org/dmaengine/20261211080043.2727148-1-shengjiu.wang@oss.nxp.com/
>
>  drivers/dma/imx-sdma.c | 44 ++++++++++++++++++++++++++++++++----------
>  1 file changed, 34 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/dma/imx-sdma.c b/drivers/dma/imx-sdma.c
> index 049d08ee9dce..c785e5b7af0c 100644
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
> @@ -1200,15 +1214,24 @@ static int sdma_terminate_all(struct dma_chan *chan)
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
> +	/*
> +	 * Collect submitted work even if none is active. Leave prepared
> +	 * descriptors on desc_allocated until submission or channel release.
> +	 */
> +	list_splice_tail_init(&sdmac->vc.desc_submitted, &head);
> +	list_splice_tail_init(&sdmac->vc.desc_issued, &head);
> +	list_splice_tail_init(&sdmac->vc.desc_completed, &head);
> +	list_splice_tail_init(&sdmac->vc.desc_terminated, &head);

Can you add helper function in virtal-dma.h

vchan_get_engine_owned_descriptors()
{
	....
}

then

vchan_get_all_descritptors()
{
	...

	list_splice_tail_init(&vc->desc_allocated, head);

	vchan_get_engine_owned_descriptors();
}

Frank

> +	if (!list_empty(&head)) {
> +		bool queue = list_empty(&sdmac->terminated);
> +
> +		list_splice_tail_init(&head, &sdmac->terminated);
> +		if (queue)
> +			schedule_work(&sdmac->terminate_worker);
>  	}
>
>  	spin_unlock_irqrestore(&sdmac->vc.lock, flags);
> @@ -1511,6 +1534,7 @@ static void sdma_free_chan_resources(struct dma_chan *chan)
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
