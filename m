Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797366860;
	b=m4KegheF/afNHMvhUx6oUa5tP8lQKTIjG6OCrliv3kC65/t5K9domJLcxPviH0KT0StJ
	 Yd7GFkdN4/o1VML0wEoN1VkVcHT63vIPM0rjMgYppeSe2+iUtj8U7pAPTu+ncK63caNlw
	 Zc40UZvipYzHm09P7FSH+Q9aYl/dWQ67kciSXBFAAheMN9yKC+yLrJAPrg+IIasd04KAR
	 kIosj4ciuvPeK2j6+O8+f4VMm9MCYPby9qm8wj9Vn0qDxXMZBPJga4QlN+nSGpjND4GSn
	 eW+yjEtvKqV/5h5kz34ydwKoR5rjGG1E7QlIYD6dIreHJKgXL6mTjv/Aa2DnSqo717g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366860;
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
	bh=LF2ZzKEqu0DQI7+Bi6IJR00Wv8kPY8Ig9agKuhsK228=;
	b=3n4+PsnXs3ZhKu+l9MgF/3JrEYxBqoJiktwT1xerl81c60Tmf1Ptw72JSes5e9Z4hBkp
	 KM9lnYqMgehbhRnQUvyYQKAUq/bbwW6cRTr2RM835VjbUVyoMlmrzwJhawbOfd7Ws1DjB
	 O1I/Z2Z7pOeb0gDGNJJ/z7PHYBn95LsJg5xB5HbL90hZ1Q2ivBI6oaa/ovanLuVsgFvjk
	 AAqkqu6WSs16XEyyv1E40OMotAKbewgd7kTQbRhlp0pxd2BI0WHQLCkC0uzUkitCc03Fo
	 EZnme7mfuh/mmpA1WGJGBvxxTa0EPlW7/EnxKFWKgD1okAwaIdHXJX1wBD3tsQ8k1JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MgwwLmmO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.27
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010027.outbound.protection.outlook.com [52.101.84.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8F2606A31D;
	Tue, 15 Dec 2026 20:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A8F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MgwwLmmO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OFn2++Hiibk1ekxvaGmE75IdLTPAsNPFZ8T9TXpWxcN/21pel6CXLOHbpUvA989jCn4mcGSo3QT+fhEfTcDeCmflmPsQRiboCklvE6JQD/FWxCpTNMZImqIfdiC+gu8X/ITG5/5rs3v9W509PbB6+l0QL2keUjDhyngOUL3fJb7A0/UrsXD8lVbwPxDhqWvfSrpHbQle+JRr+B7BpHxPRMz5+uPiL6xPisaRQlI/t5ZxsKx4PLr/ZxPb6g7MbT4vgi9stUOdr/jsDIn65RK2zYp+i9rKBuqFuhjNrptssE9oI5jHXeRg4wHoX0RT7U2kCQ5SpFhIA5hxbrEOIFkaHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LF2ZzKEqu0DQI7+Bi6IJR00Wv8kPY8Ig9agKuhsK228=;
 b=yT1sIODhGB2qC8jI+NPcRt0uOubTUUbQwKpbCq44irx5G33LJ1Qphh7YXBYeLzeEni/qhZ+eRoBUEmA+ai/76iFebn4Ew/55If2v8zh7AJ803YiB4NO5uJNIIUXL+JuQ9UdmlbUmYdsPR69umasRAYFVcsoW9eKlpmMPev2RxOYo9JxW1otuVyqUZneYNDawD40vJ19FftdOj6YAe2Gb5AxfcE/rJVeazi2nigfah1qmJbi9rOuZRB3vyBggwMOcM3v8COcIxkKhMfvSge1LblFs4n8Y7jnDoe6pwWYRRdvexczn271Cmiog64500+FYC2p9eV9g4sclmi2oQDxSqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LF2ZzKEqu0DQI7+Bi6IJR00Wv8kPY8Ig9agKuhsK228=;
 b=MgwwLmmOJdzXUpLVxMryHH7Necg85vQBjhiAsdbwtvkduSKA/snN2sxuLcnK083TEB6eVtZwLJcOQD+aNOYOcc/oC2usAwcVfp4TzGGY2+ZrxvBm9Lr4HpXI+Cgi8rA2OisqFoNfp4dh6zY0k2a+TnwFhZUyCmHcyNKBdr2LJg6AlLfdmSyJKQGugUd10VCik1vIrExP3fJVrNJqbolIU9ph/Xcis3b4ybAt0o3IfE623ChrkIhUi9+JsDpXwQOSonQkRSHoXH+c0FUgNBzlvTayNx3mxJ9I9Nghy9JAlno8bES/l9NDTgx4nZ5xECmEYoUKzDin3/S6HXn83Ftciw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA4PR04MB7934.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 20:34:16 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:34:16 +0000
Date: Tue, 15 Dec 2026 15:34:09 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Sergey Matsievskiy <matsievskiysv@gmail.com>
Cc: dmaengine@vger.kernel.org, lars@metafoo.de, vkoul@kernel.org,
	Frank.Li@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: axi-dmac: change IRQ to threaded mode
Message-ID: <ayGkQR1243EnKuq-@lizhi-Precision-Tower-5810>
References: <20261117060124.27914-1-matsievskiysv@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117060124.27914-1-matsievskiysv@gmail.com>
X-ClientProxiedBy: PH8P220CA0065.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:2d9::28) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA4PR04MB7934:EE_
X-MS-PublicTrafficType: Email
client-request-id: 68cf9234-4dc9-42a2-9592-8aee7d36c2fd
request-id: f13d0771-95df-48fc-2e0d-08df5aeac9d3
X-MS-Office365-Filtering-Correlation-Id: f13d0771-95df-48fc-2e0d-08df5aeac9d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261028144727099003|261021121427099003|261102123227099003|261022105027099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	L1c/SVR5xY8UEhZNwSOybe/z+8zcVLOy7B3gVb9IKjjXS9uJhy6wYQ8u94rGnacerJ08zgfHd/BgpeuisxBRWiAUJnOzghJUy91MGpoD3Cv2EKA85vW7xGJ0kJ7OKNNtifKdOK3T6luP7+ShJC7lDM1rRQVHG4hfBwJ1YAiUO6AZwcLU4AUB2UFW/mPqkgfyceuT+6/BB4wbvJzIcVaW07LJEMN6nGLmXvW4djWlWtT6Yr0x5sNOvqM1lnIiMcaEim8h6TGDNmEy9cyKudtIfpfKF4vOdpts6fLDWZo9d3tbptZA69v63sHKDz9N0z8E1D/2zRHedfPYfgF4mC/M7hy724QJAU/2ASsV9fktBHxQQSefdJCRM2g6fSC1I/AsIHhopmkQC+WXXy6sqymqy8u7VU3XTA4qYEHcJKTKYzgR4Xi541ijC/2WUZiQ/or500nFVVJbaM03kGyy3b8iGQoNnK6f+2L3tYgbpYacM2Nt8jFfMg0fHlgi+CPtu4CILpRRMt5PZAW2OW0kszWM6vm8rhCjX+tlnXs4/71kvjACiFCE5w51Z/F2wYKJmfQVxyZUlJArMRpgpLNNREgmDSN6lhOQ5V7X36iTQ1XpH8M5ARLMp/iHhG3UItmwz+m4x4+qZFiHlOSl2cgDUJ3b3wPALmv94tI3mTNSrxwfGZs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nABWWtj4cR7wA0HKe7FsffWVqlTM/5Cp4IoRnmdH+/lYAh+0x/60LwAqhZcn?=
 =?us-ascii?Q?qLb9k+0UFTFR0qE+L6fUtHAotWNngrWcTH+4/6oS4SXpYKSqK99EQu2olkOb?=
 =?us-ascii?Q?a87B4dZYTrpoJA1IOwZZd7FrXOebMACqVy1A6pzpcegvk8NvnXLzUInK6vzL?=
 =?us-ascii?Q?PG7o1zcgBMw9esM+l5/A4G9eHJIyGA/++mYR5lyri751BY59j5WCXOHed8kK?=
 =?us-ascii?Q?lsSx28sDnam4YIsVbcTPjn6f/VjEYIc9he7lJR9dBBI8TXBsqkkzgtDkC9V1?=
 =?us-ascii?Q?Nusq/eY32uDRUzfCCwCyLMFQLGq1HRcRz3+hnJnW/x+oTyWeRItew/GftlXH?=
 =?us-ascii?Q?Y4ovbm5eLM5Jkyz91iQa0XiGQ037ybtZsIZRqFcaMloahs/fCrnj9yuo3l6Q?=
 =?us-ascii?Q?6MSwgYpDIYps+OgqFwupLKbEkQnh9ZPBIFcfCU3svcAMYSNwdDduYCa5kqTV?=
 =?us-ascii?Q?O1nLGwkkYSAb5vYquFSm1UTdi4/KozZk7sx0RNA7HKA5ET/z0NVsiuB+ZptG?=
 =?us-ascii?Q?16buqQaqkwMiNSKzkfS3aHGi3mBJa04AwPBuAFz927C6lsscFvPQxWQXp+Zu?=
 =?us-ascii?Q?1ldF4wg6P0CzcfjqtClKih9dfxntz2cVwkURMwvgohAIQOlU9vATJ3MIS64x?=
 =?us-ascii?Q?6+fRI1rI6ROJg30e4P/V8OQhOrJ95gln5yldxBkCru0ReUMlTn/ksJNdNA6k?=
 =?us-ascii?Q?rUf5eg+5jBXcEcJZdJ8xJPpjMy14u5LPJpDlEjL/33lHlSHm9luv3bcql1H1?=
 =?us-ascii?Q?yai1cIM8YIkmz2hjttruFcjrxCr1r+OwL4kZPERSoiHa2ZHFHjTnLci0DObg?=
 =?us-ascii?Q?gg9DvbMAV6E3UtEEjNH+TzClVMxR7xTd9Yw68flvDgSyfLfITqwsej40KwHW?=
 =?us-ascii?Q?EpaRDi1/W+/60MNVL5zziDEB9ktQSpNgB0Jx7QY+XcbihfCcrxo2vCiTv9C2?=
 =?us-ascii?Q?NMZpDOBv6GnSdQxhbr6yzetAFqXqyaCSYTtmf1vJ5y+5A+zGUpeKlQxDy/2c?=
 =?us-ascii?Q?uZ5IkwkRXG6eGgO/EwH0FIjD5rD4pRO1KJBsK9tA5EpAw7qcSrgh3Q1DpBNt?=
 =?us-ascii?Q?0T3Ude5HZrZlR/KwIUtNQncnaS9IwiEu9Yv/gCuwTV55QIVZTL0Kn7OWiKEO?=
 =?us-ascii?Q?qDly4+h/AyvIXz6qthE2dL3TtAJrhJ7sxT2H5+NUt8pNOV9gWhwZXHk47o8O?=
 =?us-ascii?Q?TzLQUeNf7Z4NLS1TbEYT/BZYQQ7hjyTNo0qCnIXssNRHglss/xPj5vblZunX?=
 =?us-ascii?Q?y2t7DZdTKnG759CzOHIQUmOhLnEBy6rzFxQM7Qaik617Ct+YC9Uvb2ZKz4zP?=
 =?us-ascii?Q?awMC9FI76KoiyBYV4rnS9sis4tZ2bdaa5GcQ4buH3T4P+B6GA8St3QHkT4gP?=
 =?us-ascii?Q?6T+ZIDvMyDs5L2S4/49wS+UhZ0is7vWbqpUlA/qp3++xkhdR9eDQejmNOxqq?=
 =?us-ascii?Q?d2yOHUXxk3nnkvUR36+MvFfBKJ1dmqGDAbTSFPLtN7z9DhinzM5NAt9cz9GZ?=
 =?us-ascii?Q?T7Ols6pjogheY3X5JMy86qhH42dRuu8eRCvKUD4cHwBAAF0uZXnDXoTmmMBP?=
 =?us-ascii?Q?KC2PPnGlvmvYSf1+gpC9PJWT55oSon0b3DTSrK7r+lgPIfZnAQ+tZ5zD0rBq?=
 =?us-ascii?Q?N6Ya0YbrKag6Y93mrlHwvIEu4VaQcFmkxgKy092zq2n6Fr2p+187OAO0JItz?=
 =?us-ascii?Q?cq6xzMXjJEXj1ifr9OMsZQJfxJko7NmBbsxID63wbw7zxU8MI6IBS78t5JQF?=
 =?us-ascii?Q?L5ruRjFICzKGQNhpE0BJBnn08L583Jr4f/WQ2+bidB6DS/l7fZOm?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f13d0771-95df-48fc-2e0d-08df5aeac9d3
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:34:16.5618
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OtmU4gzRpRsELRyRVknCLn4JRsaxqIRR7mDJyFIG0wlypYhgvsqMTnN9JRDangBangKgH+HlVTlXU3sqRRCzpgMOrEn+TRq97GzVr5d1KTMKiT5L036zTZ8vnmC8vzzy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7934

On Tue, Nov 17, 2026 at 09:01:24AM +0300, Sergey Matsievskiy wrote:
> Threaded IRQ handlers run in a less critical context compared to normal
> IRQs, so they can perform more complex and time-consuming operations
> without causing significant delays in other parts of the kernel.

Some case need queue new request as soon as possible, not sure other user
can tolerant, especial work with some peripheral.

> Additionally, regmap-irqchip requires child devices to handle IRQs in
> threaded mode.

What's means? this driver have not use use regmap

Frank

>
> In this patch change IRQ to threaded mode for compatibility with
> regmap-irqchip.
> Switch spin_lock() to spin_lock_irqsave() in IRQ handler as it may be
> interrupted in threaded mode. spin_lock_irqsave() prevents recursive
> spinlock deadlock.
>
> Signed-off-by: Sergey Matsievskiy <matsievskiysv@gmail.com>
> ---
>  drivers/dma/dma-axi-dmac.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/dma/dma-axi-dmac.c b/drivers/dma/dma-axi-dmac.c
> index 98aaccd26a26..4a340e382e44 100644
> --- a/drivers/dma/dma-axi-dmac.c
> +++ b/drivers/dma/dma-axi-dmac.c
> @@ -583,6 +583,7 @@ static irqreturn_t axi_dmac_interrupt_handler(int irq, void *devid)
>  {
>  	struct axi_dmac *dmac = devid;
>  	unsigned int pending;
> +	unsigned long flags;
>  	bool start_next = false;
>
>  	pending = axi_dmac_read(dmac, AXI_DMAC_REG_IRQ_PENDING);
> @@ -591,7 +592,7 @@ static irqreturn_t axi_dmac_interrupt_handler(int irq, void *devid)
>
>  	axi_dmac_write(dmac, AXI_DMAC_REG_IRQ_PENDING, pending);
>
> -	spin_lock(&dmac->chan.vchan.lock);
> +	spin_lock_irqsave(&dmac->chan.vchan.lock, flags);
>  	/* One or more transfers have finished */
>  	if (pending & AXI_DMAC_IRQ_EOT) {
>  		unsigned int completed;
> @@ -602,7 +603,7 @@ static irqreturn_t axi_dmac_interrupt_handler(int irq, void *devid)
>  	/* Space has become available in the descriptor queue */
>  	if ((pending & AXI_DMAC_IRQ_SOT) || start_next)
>  		axi_dmac_start_transfer(&dmac->chan);
> -	spin_unlock(&dmac->chan.vchan.lock);
> +	spin_unlock_irqrestore(&dmac->chan.vchan.lock, flags);
>
>  	return IRQ_HANDLED;
>  }
> @@ -1324,8 +1325,10 @@ static int axi_dmac_probe(struct platform_device *pdev)
>  	if (ret)
>  		return ret;
>
> -	ret = devm_request_irq(&pdev->dev, dmac->irq, axi_dmac_interrupt_handler,
> -			       IRQF_SHARED, dev_name(&pdev->dev), dmac);
> +	ret = devm_request_threaded_irq(&pdev->dev, dmac->irq, NULL,
> +					axi_dmac_interrupt_handler,
> +					IRQF_SHARED | IRQF_ONESHOT,
> +					dev_name(&pdev->dev), dmac);
>  	if (ret)
>  		return ret;
>
> --
> 2.47.3
>
