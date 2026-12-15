Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347268;
	b=16prnSxz7x+CMalU6+xujjQF6Risl1N2JT+7KlvAI/jq3ZMqauB1XPx9cVTZpZNbU2wB
	 cKIQXsIioYPXBPaGV4dLLHsLMlLy3pLm04R8npj7+iper3LjrWBXTufEc+RHOyP1+e9f9
	 3weF3K8X9+TULT7uUjJcUChElpgVeooAJ3Qhaml2kbRLQ6Ce4wHR/N68oSYfjyATE1NVl
	 BbiCePM1jted98n3bEQ3Z2PYj+d2qSOOOFRC5/ugyE0F0bC7pBxIc4WZuk2js+wNSv/Ml
	 28yufDjnxzHogsEOJ/emK3YKRw6qeoH5Ca9Jp/7STeL2ZySQRGtLcjs4psw6MC9mOiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347268;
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
	bh=RcXH3hqcKE/CCr6W3PO1nR90MSLzua2Q+XF1ewauygo=;
	b=uJAg7JpARh2cvUkTseJLxLluMzq1ScbdpBr8SGiqmW7wFLrps8Z1Hp/S6ftvXYjZ2Dug
	 Fq7/u3LgZeOUspU/YgP+V3cDqHFi4SGXgzJngKJUqzl/m2njJcehu59FVeTXeFDRkrcId
	 AHLLFqQ6B/ec46AHzu/ab/gyDALS4S/3GQ003IxSvH5RHciHryqz3vwqYKbWr+u3zT2HO
	 e6xEkog5LnnxmNxeBqjeD0H4VP1CvHvRuRpQdxz8jcGBcuidZQMVe+dZQ5IR6o7Ozobuk
	 jkbssBuFhtAj8g8sJT6FkdvxVajDbhnctKu+CzTaQlzSUaQor7vqUrwCNLB+8Jnx2Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XooRvi3G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.12
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010012.outbound.protection.outlook.com [52.101.84.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444FF606A33C
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 15:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 444FF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XooRvi3G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pycw6WaxHg3FqlzVEWcEffXXNCoiYCdU+q5AiG3VWkhFMAuC2Vv9H8hD8IezkebGAvMq5NqF9uttKphwJxhTHc9SIPUFQUMvh/7pt0IoShcZtKuKhGgpRQZrI4xJZlQIXHLlSl+PcDBetV/xDWrhcSkvAXqTuwepyevJ/wxDEBWtqlE9Ak1GZnUNviS1fB6BLGq2L18DkFf2mJB0mMe3HBF9ZmNrgdk2pTUDQwgWb3JQ1UQSVZUou+IjtdDMBOm3PJ3Kjpb4R/4Lq0EV77MhQCasbHtZw5DON4JeGtEbNG3Zfm9XHPSMjoyqdHLPAuFGi9ygW1ZFfKG+OY1jVgO8Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RcXH3hqcKE/CCr6W3PO1nR90MSLzua2Q+XF1ewauygo=;
 b=Upd90T/pMSYAZrjQicBCCSkiZZX7l6ZZu0pWmE4DnNP+/lStsYsEQiVUUYJh4WoOHsw54amHfzsLniHoQ1sdnsoOg3OQWGEh7usVtL2nf4V7QbwG7pVZij6O5NctXa0JnFFU9cAJ9voyqVUtwdoNi+sz/EJMyxIiJwVwuYbFqCcHNBRSF33MAKjugMZg3aKC+6uY99ZWfmV14nErcS6P+cowRl4ViamvA9L/IkSKyTn4d8M93FgRLummnnCl1ANXDXhQuNIDLcSonGkwgZUdN+cv3kbygEMLlM5xB9km+R+qMbLi5gBH3PINtqf6UDzpp6R1xPGDPKuTl+2vbSz8Fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RcXH3hqcKE/CCr6W3PO1nR90MSLzua2Q+XF1ewauygo=;
 b=XooRvi3GiaIaR2aJq745zIIY9dcIt6hsH9L6Ok2+Yu23aO5BiTtr2oliFL4mCP2YyVzWdteWG3KRfBJEjuYMubd3wgOW0CwDOQKWUPPl+SgxVXqde0lTT28Iuf1G/BFRRAoetMgGgcnNS/s1VRy1ZBwXVJNeUAz/IsLN6OW0scU+KVvB7V07OrAKTG1t3XarqbG81WjkWsEV720HOseFDHGXhsPZc3jVHGuDYzFcpkekTAao9GGP+Xn7/qGcaQYLlcpsqh/GhAQnMX6uekoSVqhxB+ru9TV4nTOK0ZplOq3GV7fShiT3w8oF802oa3WX6WDYuCK8blGjiNdwaQGOVA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by WA4PR04MB351229.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 15:07:42 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 15:07:42 +0000
Date: Tue, 15 Dec 2026 09:07:33 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: shengjiu.wang@oss.nxp.com
Cc: vkoul@kernel.org, dmaengine@vger.kernel.org, Frank.Li@kernel.org,
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
	yibin.gong@nxp.com, l.stach@pengutronix.de, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 1/3] dmaengine: virt-dma: Add a helper to collect
 engine-owned descriptors
Message-ID: <ayFXtdajMvLgbm6t@SMW015318>
References: <20261215101838.3028132-1-shengjiu.wang@oss.nxp.com>
 <20261215101838.3028132-2-shengjiu.wang@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215101838.3028132-2-shengjiu.wang@oss.nxp.com>
X-ClientProxiedBy: PH8PR07CA0028.namprd07.prod.outlook.com
 (2603:10b6:510:2cf::23) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|WA4PR04MB351229:EE_
X-MS-PublicTrafficType: Email
client-request-id: 36d10f35-21d2-4a80-a1aa-0341116d95a3
request-id: 4e1894ea-1205-4cdf-18b8-08df5abd2ac7
X-MS-Office365-Filtering-Correlation-Id: 4e1894ea-1205-4cdf-18b8-08df5abd2ac7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|19092799006|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261026140227099003|261009223027099003|261022105027099003|261028144727099003|261102123227099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	Q66QPmG/UQp4ojA/KtYDNInDAU2hEjlNUZFMinADh9nOav7jmRcd3gYDjA34iHH2tv52W7wjtH6cCY1l8rQX38rLCg4lREE3ZzPi6iSCHcUjAdk7y9VBpA60XYvICmdxu5jHseea98sMNqyIMCmtEEkNvijfb9CLllBN5jOF84DFx1O+Xu+p2UqszTKpKJEmhL7uVQNJ7k89nd9khjicpiWCpAtYkd8PQwvjKgVwlxElsg8oWfklZDmNez0cD/GN0XK09n8gxw5aXhdpuBRdlkpQEptgO3/RDHPfo+leexWmIDpw1BVrgbgbB4tKhdPoRSOd6QLvYJvMJzhJZKnWqQDBnur4tt60DIA4b7nxneTSUYlfv6WFQNFMJVDt7jxTcA3HpvYMEni/b005p5dOydHUy6qjsZ8XrTVN+zD7ZtU7XQ4RU/qtzS+OpQgIyzqzGN4dTTyVNpp1vha4s2uCKiNFV5sE7H2Cf9uVQB5zbMUeswO4/1/9nPKBxRpVyeaTgFiYYKrSvebQzgaI0+oH/cdaMG9foS0mQhnOLyp68UAxwrcBcpOX3IzLyjh7bKto0P8qQf5JsQGzxnZwpsPH9lXDi4HVan0kw6uEFMGfy34=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(19092799006)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009223027099003)(261022105027099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xNf7aBEQeTI0j9Y+i7s017e14ssD9MQzaoAGGRVsN/uQCpPQIWysLIBk/mEF?=
 =?us-ascii?Q?mER5wAsg4/GMS1uMm6y+pxzKv7GtB7oiREFw/Kcv1WMerJzhreVZQAVTyTlP?=
 =?us-ascii?Q?kcSUOybQHEuNb2mu8n4TdqJZHnHMKIyuat0sY8WemCm32TdUEHwYuNQsSnlW?=
 =?us-ascii?Q?udMkkmOJhEtPxcET80qXknrHLsFEDbIbIiT/KyOjxgrPNMFx205y5fSFBRSV?=
 =?us-ascii?Q?tLfKNBbYJF0RlAU9FcebXPo1POUSisSCfnvwxCs0dgeMdBZoeui7e3aP/a4J?=
 =?us-ascii?Q?Ssng+zjx9oGIzJbZHnHBuJOhITkTDaMmK72VpWGKfsmhBVmSIOyJfs9+L4ry?=
 =?us-ascii?Q?7P7VAlH3OJ9bAIFOYtGzh3D5Sd0B0nchujObIcNH899c7Wj3nybEnGTw52Dv?=
 =?us-ascii?Q?zO1mcKdH2WcMEJ/LFwK5+vvi5o/7EFIlNflOL7OHaltsAQ26kDb/z5mrf9Ln?=
 =?us-ascii?Q?g5siWaO5UxYEk67ToPo3YQUHBGhBKRY7TrDUDbboE9wHIpbnygrN3lPwX8uc?=
 =?us-ascii?Q?Ssin0fEEfuHCz35jOXF5WC828K8fXjepp8ike6eYlBoQomXkHoT5WDoZRul9?=
 =?us-ascii?Q?zHYffwy6FrXAm2nQ6Hvj5pf48shG0c6XdacGREabprG96Nm4ARNXMSm6SF8p?=
 =?us-ascii?Q?Qh4ZDbd4woNHMYJLIrmEcxm88FZW21xrmh82TpioeIaZ8YRo+EQFXZaThkUS?=
 =?us-ascii?Q?XSdWaIsPQy0aPIj3GZP69ofY9B0lR+YJMdMGRCmaMq4Xwa7VIVMR/tmh08dM?=
 =?us-ascii?Q?JiiVDWyGcfszEne1RpU01BfLGjG1zPSlvRHLqUFU0wxhbjp3FrGunEPw0Saq?=
 =?us-ascii?Q?0//ODeJ2EQMH72UE26ny6iJBpYdTsPqfrwN+Ol9AfBt2Sxlp6rLjTp5WhriC?=
 =?us-ascii?Q?TdsZyY4e6vp8Riodlm6Vb2fr/D0BFkKWLY+B7qL1q5KTEo/qHOdMCokAQs39?=
 =?us-ascii?Q?4a9YUjlrMahU0QVTJGjm63CsvPgTPB80HhLk6bd+Qqkqe3SsscjBXGLMmqm6?=
 =?us-ascii?Q?adZiq3RQ2nztrWjznJQb7RVNYVCiNGmHrTy2xU4gJd+rr+Q2wT4Ih7IzRplX?=
 =?us-ascii?Q?qKsClIOz1woilNwn0si6jKsl2mZ98YRwOi1OtOMcK2MZ0FHEnaOI2R7v4PeM?=
 =?us-ascii?Q?bEWyIYh27zTsYmgKwNF55NoC6pIxEsno99xygpYmTCy9vo9iFN40LnwMTyRP?=
 =?us-ascii?Q?DrFpCxYNxYsm1Xw1tmLG8wSHtMSadyfxzX3fbnWlXrl7g0aJDeCmzlrvfCAE?=
 =?us-ascii?Q?8A90+TZ8SamzhmKdol7yOaU7ozB5+oHoXanZnH1w6MwSmEehN5wyyzLgCbOY?=
 =?us-ascii?Q?V3kBW2jDslKs0zHBWC/2OpRgzZ22CedGi9lHxWDHYPP/ZwBBnRrC+z5BBhWD?=
 =?us-ascii?Q?7buQ0yaDPx4kMr8J7Lo8XVupw3UcUNHXWjEjvguRorKtfOvbdNLm60qgKjSZ?=
 =?us-ascii?Q?UNDUU5sEobJU+oA7F5c2pqVu8/O020ogAAqKjSGCksluKvuPxGuPPuepEgNq?=
 =?us-ascii?Q?Bb1T8YJZw+ZjaPQQqG9pNjxUG9ek53pybR60nZ+XkPfCUW0+ZjGiF3PTFe6U?=
 =?us-ascii?Q?IIhJOFw+yaMbXbupbkXHPX0D23NGB4pKCYlEZVyyv7t8KoKSNb1DtoTbLmdZ?=
 =?us-ascii?Q?+cx9/WoGUnu5QIVUmU8mVHyODvfwHQybUGzO8icZXr68H9eZmjbZIqQTGjHS?=
 =?us-ascii?Q?s5uSUWKFMChBhXSdYxDyrfLZRZXg92UP+vIY7R34atWRkMMST+em71gIThnM?=
 =?us-ascii?Q?ZIsSVMe/a3/XFMBvbF5DeTtObpPaS6rW+3w1M0ZFZFRYUWzZVU+9?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e1894ea-1205-4cdf-18b8-08df5abd2ac7
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:07:42.4979
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p6bFWl6uHsECgKjGi8H2WS20HKvQrfxv35EwlAA/UhuZwJH6TAbWHYStTFeEXFxxifp69q3VmDuor8U3v7zc4RvEeggslXrCxH0cexoqxS21agQVmOWRsNGly4r5pYql
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR04MB351229

On Tue, Dec 15, 2026 at 06:18:36PM +0800, shengjiu.wang@oss.nxp.com wrote:
> From: Shengjiu Wang <shengjiu.wang@nxp.com>
>
> Provide a helper to collect submitted, issued, completed and terminated
> virtual descriptors while leaving desc_allocated untouched. This lets
> termination preserve descriptors that the client can still submit.
>
> Use the helper in vchan_get_all_descriptors() after collecting
> desc_allocated to preserve the existing collection order.
>
> Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
> ---

Ref: https://lore.kernel.org/dmaengine/20261104-dma40-fixes-v1-1-48c5180f5210@kernel.org/

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/virt-dma.h | 31 ++++++++++++++++++++++---------
>  1 file changed, 22 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
> index abf2ae737c30..85121f6bf01c 100644
> --- a/drivers/dma/virt-dma.h
> +++ b/drivers/dma/virt-dma.h
> @@ -178,27 +178,40 @@ static inline struct virt_dma_desc *vchan_next_desc(struct virt_dma_chan *vc)
>  }
>
>  /**
> - * vchan_get_all_descriptors - obtain all submitted and issued descriptors
> + * vchan_get_engine_owned_descriptors - collect engine-owned descriptors from queues
>   * @vc: virtual channel to get descriptors from
> - * @head: list of descriptors found
> + * @head: list to append the descriptors to
>   *
> - * vc.lock must be held by caller
> - *
> - * Removes all submitted and issued descriptors from internal lists, and
> - * provides a list of all descriptors found
> + * Leave allocated descriptors that have not been submitted (or are ready
> + * for reuse) on desc_allocated. The caller must hold vc.lock.
>   */
> -static inline void vchan_get_all_descriptors(struct virt_dma_chan *vc,
> -	struct list_head *head)
> +static inline void vchan_get_engine_owned_descriptors(struct virt_dma_chan *vc,
> +						      struct list_head *head)
>  {
>  	lockdep_assert_held(&vc->lock);
>
> -	list_splice_tail_init(&vc->desc_allocated, head);
>  	list_splice_tail_init(&vc->desc_submitted, head);
>  	list_splice_tail_init(&vc->desc_issued, head);
>  	list_splice_tail_init(&vc->desc_completed, head);
>  	list_splice_tail_init(&vc->desc_terminated, head);
>  }
>
> +/**
> + * vchan_get_all_descriptors - collect all descriptors from the queues
> + * @vc: virtual channel to get descriptors from
> + * @head: list to append the descriptors to
> + *
> + * Include allocated descriptors. The caller must hold vc.lock.
> + */
> +static inline void vchan_get_all_descriptors(struct virt_dma_chan *vc,
> +					     struct list_head *head)
> +{
> +	lockdep_assert_held(&vc->lock);
> +
> +	list_splice_tail_init(&vc->desc_allocated, head);
> +	vchan_get_engine_owned_descriptors(vc, head);
> +}
> +
>  static inline void vchan_free_chan_resources(struct virt_dma_chan *vc)
>  {
>  	struct virt_dma_desc *vd;
> --
> 2.34.1
>
