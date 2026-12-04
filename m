Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796411973;
	b=h7Yu7N8JtmG99MLB29H5IqwFpqnH1ZdH35YGK6E4KN4UFbbfoiHZmSxqb24DxginDtin
	 Wm2okHpg2iUdXQ97cut3/Mj7aobPW2lanY8PcQ7IWO7oHmHj+WVLGlNVzJf2ptNfUOMtJ
	 qerfNquUu1gf4wt+EOvgZ+ddLUPbMnXhbLXRY0anHvi3cRX4yC8177FNRYgRTHT2a1e/+
	 gh/dJpAbFotFCTjPpMKanm2tv+PLfjEsHb9W3lJWZEBxzzMSa9+TqpZL09fMp1Eh2BpS2
	 PWgO5i7afh2HD2JQW2Qo4Kn9dHGWx4Il6JNZefOBYHIv7E53uzTMvFGphuQdg8p7xzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411973;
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
	bh=ZDPacD8vxFmD3rHHC/uDha9njMTssEurX1s+maEvhGQ=;
	b=H3J2x8cVJsFbwmBdPWi0+09wGuy9cCSupnVJ0XH571zLLmBE9uwHfSoNZSu5MZ6NPQrW
	 dRoTyTIxihho/yz4bq7WhW0oI0PTUVIeSQv83KG0FPQ8pzgxm3nQtKqPIUsNqnEGtLFzB
	 Kz91BTlND0JvPdtTmpW2XRSdzdeCVbMS/pp4ASDjTCUhhr1QtCZK5cTJcnjFpLINM+JQv
	 4h8KkwZ3YmyzBRJbRF1r6PzYT14FdbNV7jVbvnh4Xo0+zFpzfYutaQ2OANFeP9G3pRDXX
	 TXthX51SffHFPCRAiZoHbEc91bmim4d1XxpNinutkbqYszb3gfS1EoBn1JO6I3q/6Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=iFeKSb65;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.54
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011054.outbound.protection.outlook.com [40.107.130.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96764606A322;
	Fri,  4 Dec 2026 19:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96764606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=iFeKSb65
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LWgLVsyV4n0Bcxc2cta3KgfbOlVtUwvdXXKncwtfyDNV3C8GA3U2RWh/dDIZGjNmi0k9hRPzxdIOxcxgYgie1j9cW9d6q63KfNuRhfk3XJSFQvYYbr7OYMWTPXG14zUPrVVCAO3aU4U3WBQd/Sh0tuhyQ9eNsDDCdon/Nd+KPRqpf4dXQ+hM7jwyn3nsCtTd8hrYxUO/xmBRO9aa6r/DWel/EnCKJTEM7g6mla6rw0P7IwooixtnxR2UDDbcLgCJ6DEf4UFAVdXLwa2I1KVElkucV377n7w70K/0dLGA6KlU+xFZYDzy9P38KpTG48gaFU1PAYH/QbJN4XSyMC6Qfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZDPacD8vxFmD3rHHC/uDha9njMTssEurX1s+maEvhGQ=;
 b=YE5HjPGstw3CMGTIQcYmK3E2VG6nlF3LTX6PrHx+dRsxcPKrzFQPbrWmrNrpG4tU62VorCEuaYlJNUXJwhGJQPrve7AaPAIPmuoBju02kvgL5zdgiIqOS/i/OkcUI77j8wrS0zll/iUgSdlqIryJ/gAUDdFJNRolPaNAXVl01YvoJI0vsECXMKoN5k6jVTGixu63WcxBogEfAypCcBoFm/eFB6jCKhrJ+a2gJipBwMdq5UdmxNKkv2srku6IbfL74GhHU6+9ZknJSfyGs6pZPCaE/TtqJPVcPFqwk+HJiuVD9otAgrZaV63v0pzAKny+XQ75ngKOznhfCm8VszbBEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZDPacD8vxFmD3rHHC/uDha9njMTssEurX1s+maEvhGQ=;
 b=iFeKSb65mrMfZxMupEBuQlan47lFub0FkH5bEYPf8GSXAWliGD+ZN/Cji1lReazqRXGiEc9WTeThVFOPdxb+UGX/8qWaCLcH2+1xz4Sv53CwzBX2+/5jdJm2x8UrCtaxxtKp+Iazq/SzOskvNYXC51nJUhfW0YADxAgpoguNXGr6q7P9/JcvXYMExcIBCZ6Xk/Vzw8RcOEaQfARuECMLcYsIss1vQ2VM0xl6JrLsBhdoJxQ6YObKOV48A7RNiOwiXWEKRgHbFUg1YNfjKnY+RkqzAFoBEPCh4magMKNHd27cNq3awilT+1NlsV9aBN0qti3DsjaoWqcy2ayT/GDjBw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB10615.eurprd04.prod.outlook.com (2603:10a6:800:26a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 19:19:29 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 19:19:29 +0000
Date: Fri, 4 Dec 2026 13:19:20 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jelly Jia <Jelly.Jia@cixtech.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
	devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 05/10] dmaengine: arm-dma350: Report submitted
 descriptor status
Message-ID: <axMSOE878y14TYUM@SMW015318>
References: <20261117094335.1393735-1-Jelly.Jia@cixtech.com>
 <20261117094335.1393735-6-Jelly.Jia@cixtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117094335.1393735-6-Jelly.Jia@cixtech.com>
X-ClientProxiedBy: CPBP307CA0021.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::14) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB10615:EE_
X-MS-Office365-Filtering-Correlation-Id: b28c0643-803e-4d59-c785-08df523b84c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|23010399003|366016|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	VQhdyqtcKs/eAOZ6gErcL69/x5H7u/ocqAG+doUtSKI/hHGKuDrDZNzs0AJZMyi62X2xfjWK836ZGF+lxT9D3THTzKnDAnSz0qtcctdNjbfLyGcVd7P3IZ8l3eu1jyVrme+AY6hgmb0XKCQAQCFRkicmFo1wm7X0eHl+HeseJpgFLnsM/yct29sQscAyA86K2/vMBBrVfo/Db1Fz4KXuFcW5toBGb3mqFZBYPZyX4cPfT4rg5UxUjsUB2SK+aWC7iaUvbfKHap/nMtWgV8hhBqys4evesgmulsC43GXKnCLyZP6NkZNebc3Xeys5tIFVqzwsMtE28sPtNxMmqjnDG3vGbOdmVTr97dS9N/7swKRC/8gyeSYeOgafjkWRm3FcP4WOD9+0C517ov+7WcQkO0skquDyMM9X5CqZN4bxkf1Tbv50W/vq5RxdvUwp+jNXm8hunkt6f6NfNXxPihnFqwafCHBLOwqKt5rN+LxuKieQ74yYj9ZneV0hpZkge61jvt1f7Rv0s+QBmj+QjhEzLvdbMSmwRDaC8UCwxVNTzi98PARSNDmpiqcP5kN8pZTLPbNCu8CDRTa03stC/93+XbXoBagZZ3g9cGk2b5zMaeBsz277YFa8T3oBCglFJPS+XEnFjVhYuNSL0DVWxFnCBLcvBKVkgbn8Ry3Bv1Jhd6o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?elAj4ZnXEbGiCny448S8h1u4/fGmSq2a+NPThZBl2OyTJB9bK0+CEpfr6I0K?=
 =?us-ascii?Q?g0yUqOUjrGlmgyqT/FjQioHzCj04QiE4+ASAdGesZ7/aLj6spN67bAVZPhbP?=
 =?us-ascii?Q?8V0AlvOCgKhguDY3CgdjhbXTZ2HpuNb1hZHyTTBAc8IBhG1YGNtHHWPXYv9B?=
 =?us-ascii?Q?e6qN85vzT+pOOKhcIw9LfIwuSczNN5h8o3ClBzcEhPT5XWuE2Wd88fn0EvIo?=
 =?us-ascii?Q?RYITxYdlvMWgansgPJ/BqtS9l78DtTZEStaxsHE/JuAfq0Zmwdhk93qHSrqY?=
 =?us-ascii?Q?JAR5RXiZ8+crLQPul8PwI7sT3Wy3Wi8x9TsxoSJ+v+zs5WUuecftWrMTbydP?=
 =?us-ascii?Q?8ZPuS8z4RTz8cSJt14waHmfU4IDa7C0KKxxAs3RMdrU+D1bv5MOi3XktQkYb?=
 =?us-ascii?Q?LLHJG92Euz9jDwyYGPpfGp0vHsYkJzs+7nqIdAAMeS3Oq1L4Ik4ly+F4WxOT?=
 =?us-ascii?Q?bmH0ayweNcidM801C7h3Ilkzwphq0Q8MjoPUWPOTWGfyMsezQznZ8liDmGiP?=
 =?us-ascii?Q?ICn9lVcg7rVf7VRMgZYp5Tkph9kqgNQCMM7izvW937wbhIcHVktJTj/A8zLb?=
 =?us-ascii?Q?9mrPdNNl2VK6TAHwkI/Tf1bTHSh0cKm9sfBDBxlefSiMhR8yBKfbp3nAAibI?=
 =?us-ascii?Q?fyK4qjXquXbEgOWGftMLipfe28CkXMGpLgDa67gAZjCNBBDYSmu8sH8r2Yk7?=
 =?us-ascii?Q?fCsyjIzo9oaIxxBtwgET50u/6uyueHHp23rorODbOni772Uuc80t6MofZ+IA?=
 =?us-ascii?Q?1XddOXkrEysv9bPhYYzYYxiAK4V0s+nS6fymJU4J+JPySQsWwe5duS84yi9b?=
 =?us-ascii?Q?Erw3gl9CEfKw+O3z1Yf6E54qxi2d/EZUusioimeoxAsBkwzQhFIYpkRxIs+g?=
 =?us-ascii?Q?gIlCsWMdLg27x9BU3POZBZv4fRkR6ELwGIf4l9L7uRFiKX6oYzhyY46SiBZ0?=
 =?us-ascii?Q?A2XdPsSAQTj/b9yWJkCJ64VjBBFEO/PHiFyqtoIV+fN8bNHi4Bvi4CskHOzU?=
 =?us-ascii?Q?wZ54iYbX6qSNb7vOuv4ourmKYuCaNZjvyYWUy5s9Sy6yUQluQDfChwXEIq9x?=
 =?us-ascii?Q?2HsMHH8QQR2TkRf8xGOfQf27Q7KCj2dulR9lyEGfladFOXKQd8Lk5aSQ/WjX?=
 =?us-ascii?Q?dsohsXWXEcYGT572Ku7iQ3hZp0tP7s2XeLfmHpT3JYPTJt6ChmN9LvctzmcU?=
 =?us-ascii?Q?d8Exh2dBd3QK3GnV2mNS0FrESoCnxyvGsA2p96nicMrbq3GsbexpK9y86kUk?=
 =?us-ascii?Q?A26kFUfZGKfzgXzmjm5pXs26I0IcPKmzsMxLxQJ4SeZ0SUL9G4ZI0pV9g+kT?=
 =?us-ascii?Q?DKdH4HMi+Ijh+IHg6nkyTIRw1r8tX6BKCssIG3htF2uIGLLA7GUyKRGvtxuG?=
 =?us-ascii?Q?vVuVIgSLkWBxZA14PyxgPDPfBphz3pma2EDOPsbqFdOk0wJrG6XN56tshEk+?=
 =?us-ascii?Q?jbMGtN9ECLPE0HDgcDBHBjGVZq0rx+BfDDDD6YyHt83+EIG3gPKTisDvkfy9?=
 =?us-ascii?Q?WVt/1N5+bWp/qibz5yuUSojG6xviheh1/6ITIqozhLVzdRAz/bgrU+hpjDsp?=
 =?us-ascii?Q?ybsfUeFK4E4RYSRVQPekivo7f5fS26SODum+SQwxhJMdX4x24leF9TPTmlDk?=
 =?us-ascii?Q?ufwhE8aWn3jLEvV2Vx/c9YcYjx63ziqL+1oScttAb7QU1nLAZelYhFjiQ2jG?=
 =?us-ascii?Q?zZIF+HdpJvtiT7+fe/w+eamCaKXYGN1Mot7QmP8Hs/AdsszlylhL7spuh0K7?=
 =?us-ascii?Q?ZSjvOM3trlw3M0DYn+0PwH76QCkhRjDMA3v4LHa3tW5+sV64p3g0?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b28c0643-803e-4d59-c785-08df523b84c8
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:19:29.6825
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Qt/UgOgNKK6e4SiIkOMwb3lYw/CeAryeYZWirXgDn3BWi5jcsyWPW789YjwukOkfvMNRCHl1k/913wDH7A16WwapAbedx5UKygyEFl1e3a7Rospj1/7JR/RWo8J2J6UK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10615

On Tue, Nov 17, 2026 at 05:43:30PM +0800, Jelly Jia wrote:
> A submitted descriptor can still be on desc_submitted before issue_pending
> moves it to desc_issued. Searching only the issued list misreports such a
> cookie as failed.
>
> Search both submitted and issued descriptors when reporting queued work.
>
> Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
> Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
> ---
>  drivers/dma/arm-dma350.c | 14 +++++++++++++-
>  1 file changed, 13 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index af1b030b955f..f785251935f4 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -390,6 +390,18 @@ static u32 d350_desc_bytes(struct d350_desc *desc)
>  	return ((u32)desc->xsizehi << 16 | desc->xsize) << desc->tsz;
>  }
>
> +static struct virt_dma_desc *d350_find_queued_desc(struct d350_chan *dch,
> +						   dma_cookie_t cookie)
> +{
> +	struct virt_dma_desc *vd;
> +
> +	list_for_each_entry(vd, &dch->vc.desc_submitted, node)
> +		if (vd->tx.cookie == cookie)
> +			return vd;
> +
> +	return vchan_find_desc(&dch->vc, cookie);

Update vchan_find_desc() to search desc_submitted

Frank

> +}
> +
>  static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie,
>  				      struct dma_tx_state *state)
>  {
> @@ -407,7 +419,7 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
>  				dch->residue = d350_get_residue(dch);
>  			residue = dch->residue;
>  		} else {
> -			vd = vchan_find_desc(&dch->vc, cookie);
> +			vd = d350_find_queued_desc(dch, cookie);
>  			if (vd) {
>  				residue = d350_desc_bytes(to_d350_desc(vd));
>  			} else if (status == DMA_IN_PROGRESS) {
> --
> 2.54.0
>
