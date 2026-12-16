Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449112;
	b=zbPvvf+9cseWmFmXcCAF6+tPeH2SgEpjM18EvJVEKKDVu8oFKPMfhvCUXV7+sx6JjOXP
	 CNJxK/9R29YqFV1IDsAEHnxKgWDbpTeRX+qPdGTG7xgGD3vGtbPXJU/ZC352jS0rfEOPN
	 rWb0d9E5bQf4n0e8lwTla8A9HixF2gdI7bP8Gp1CN4rOmKu7WAG44zD6CmoyRSGPH5zxH
	 GZD3gzhowRquQYvEFrCWn6L9PTYCQIwGXe6V/nfbV0WKojtsXy+GfyInt6sL5x1OZ8Db7
	 KPcxl2SQtOHcGwAXxvOErwDAgFsYfFc3ro5WCYkN6YxYC1r71ZKa1VmVdYfLBkEPaIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449112;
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
	bh=0rvV/oAAJNAA5YqUoNFx5jEQ7JdEVAgaEuG5+U/X/14=;
	b=eGxAJndBeqH96PeRBByQq5zAT9/zXQslOEqPaf1RJz35KBePXKKfd/pu9L6QmHmglGI/
	 8D4VcNCxat7Xq8nxy+BMi9aThBco0QTdX9p0wqpv2pyyMSP7TKBuR4nke4BtM+3FQ9rhG
	 z/OSUMPsNUlvufp9oKD4fOnj2KgPlxpId4ZMq+vhZOMkpSq4snjcpFnYREfpk+Qv5DaSa
	 AMKe1IZ+NjsyDWq42B15qGeim8BZwUGzYEb5mSxK4MhHEhNzxeZOyFd22iLO5VXGBcbbT
	 HNctRuXysR3SlZOJH5t95BZ2BSgJTkWtdW8gAfDFD0pacUEywJ494QIRjN7Pll1O30Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hPrHqXDB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.47
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010047.outbound.protection.outlook.com [52.101.69.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3903606A320;
	Wed, 16 Dec 2026 19:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3903606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hPrHqXDB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pZJRKbSExahH2JIz0HSZNB1cg5WU4ilow/d1P+QvZHOmskuAhB/QWtCn0r5hPqZoOFHYtcs/h7Wg9M3N5RYmd9ES1SYFE9ikwtAKzJedglw5Agd4lve9JFo3ezcukw+llZTWJy+N4oWlajbIgaJYx7GMF8jsB+MB+/1omBvoejhAi1Kb8d2JD/jeF1zr/PP1B4mjgwdVuID7T0LEBy63+p3fIjPoz/LCkXN1kHJdp/d3zSR8E8uaox1AP31XjJQPt10EcOaRlrT9alB5xy+0l3M4xt3d2WLvH21DYGz9WOfuJisjMdeioxf3mHWpb8nnjiXzZeYM2+Kvzox43yvKjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0rvV/oAAJNAA5YqUoNFx5jEQ7JdEVAgaEuG5+U/X/14=;
 b=elA+0eiyIHHAO4Taqvq64BUoZsAzYSlVAexzwPBA02TijlHWuLaFkzPcnumSiBCf3XR8HO62hslA8ZYTGeIHuvSisICeS4OwXKqfnPpi0LdptiCOmGPIco2IL49Y2AqBvGy44/ULKwudJgAlA3HXYQfpwI68N0HAhKFHmjclsXa+Ec3QuPLMyv2Se956CF8nX+dYfxpz16+s6sTpbfSOtNMTRI13Uq50OYygmVo2GqsK24oCM2Goeo427ZCRCXlMQUUjLx+6XRuZkJAy18NjiLK4nJWKeaOrex2hx8xg+cFn7vJjJGfYwWAPoeDlzC/ab6WAxCcl7MM1MHUT5URsmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0rvV/oAAJNAA5YqUoNFx5jEQ7JdEVAgaEuG5+U/X/14=;
 b=hPrHqXDB2cFoapjXavz3ryccIAe1hCPot7wJUWVc9JF7Uec96He67XfKNPLZ6WAfmuhfF3p+k/lbUR/+tTFb0pKvffewVSwHk+8iAmyP8V2Y5kNYJZb7GyupICC/dd/W1U7Vh70O3MjvY0WT3YiwF7v4y5lTsFQro+NMxtGJd/zRtDs3Kb+KIaV9TCGhssIMjBlYhtlVaaGyKdKM9j6oiVOC1SXaWY/tmFzyZO/KIwEWm3AFGuWee6T4DY24Reem78aOOTKbGjyOme4kjrBUcdifW0d8WiicmoglV+Q96Kwv3TE+Tq/cDMlES5+xOONScjDPvXjtXp7DACYsNx6qTg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB11302.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 19:25:04 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 19:25:04 +0000
Date: Wed, 16 Dec 2026 13:24:57 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>,
	Maxime Ripard <mripard@kernel.org>,
	Jens Kuske <jenskuske@gmail.com>,
	Jean-Francois Moine <moinejf@free.fr>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	Hongling Zeng <zenghongling@kylinos.cn>,
	Chengfeng Ye <cyeaa@connect.ust.hk>,
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 08/16] dmaengine: sun6i: serialize allocator shutdown
 with channel startup
Message-ID: <ayLliaVnjaQ1Ibi6@SMW015318>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
 <20261215-submit-sun6i-dma-lifetime-next-v1-v5-8-71b695390a7b@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-8-71b695390a7b@gmail.com>
X-ClientProxiedBy: CPBP307CA0003.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV2PR04MB11302:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1c07412f-2b1b-491c-b9a5-223588743b9f
request-id: c9b145c9-8f98-4b2d-18b2-08df5baa4968
X-MS-Office365-Filtering-Correlation-Id: c9b145c9-8f98-4b2d-18b2-08df5baa4968
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|7416014|376014|4143699003|261022105027099003|11063799006|261026140227099003|261026121527099003|261021121427099003|261022075727099003|261021123027099003|22082099003|18002099003|261009223027099003|261028144727099003|56012099006|261102123227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info:
	FFdQ06/tjV1V6XVg6YuuAuS5SUpy1XKoOTqQ/ON1R08Evd3Z63L+mQvS1YprSXXmaCvU6as8HRbDQiItkaWKUXvxpEKHGl8DAs6VT9sB1bn2HsSq5JPtgbEgzaxya3MVfX08P4U9XbWwe0SqBLQI2aoA8w7PQIPQcvDqVp8FeMEBkyInPilp0jUBJuNfyaHXYID4Ogkm4j9LrkOi72tx2STHqgYSE2vdX8o+Be2c2X9Z0DEtHz0mNibn+3hJwTQm9CquLSqf1t8fPleSeLk2wrb8n8pnjfXgkK5HuQXJnQ8lZKw4GSOGZvrPit9bPrdqpwvClJICu7JSrqghqAR6x334Ha+tf5VQ0NyuI+Wex7Hny+t4TcjMKKqZjzgMrZEdS6tMEqlGRDg/wYy3lZGtp1aZy1TITXrmgZ6Sxjiwg8BOGK5eAaQ1bRBKcPFp+bWoDWaUDcls5/CVUvCvXx0Ski1Sx0Y6GCGKhloAZhQli8pVY/oBVPXjEHvVHDLMN06DjFsmQjkfzooE6qhgj/nzo2jrlEsPoyLJSpKuatF4WjjD68Mbvf9xy5mGAJ4Wvj173iOq41jAnRL/EwXDQHh+F9FpqMWBFSj0Cc4ceC7pfDOQu8xUJI7rwBrcOs/bX/HGD8XqnyKQ0eT7QB3iDNqFq59xKufijZE7klHEdOcYc/VLNFw42rE6klcD82niDr/85BLalLThYPkZudx6mAv3LFQQSJSgO7PIYPFXVea20RE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(7416014)(376014)(4143699003)(261022105027099003)(11063799006)(261026140227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261021123027099003)(22082099003)(18002099003)(261009223027099003)(261028144727099003)(56012099006)(261102123227099003)(10067099003)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SobNY10peoEqq8BFLZHpOzuALgeozudiVCQb/73agEfbnvqwPvMRQ0NgtJbA?=
 =?us-ascii?Q?o5DPMGJFRrP3FTZZvV5aAfdpiwDSAjcCIlzAbcf6BS0qykfM5HlfoXPQuNFR?=
 =?us-ascii?Q?zDxS246yTi0AV76Q5X/MOQRlz+5DVJgut2J3ZyPqHp23wt/HDMCS5X5qfei9?=
 =?us-ascii?Q?dss6gtW+uxaIAghkFWsP+eMWvuZs9kEvBKz8JuHKJYed/yTZebz3hu2C3Tw+?=
 =?us-ascii?Q?vw2z2rET0+IWu6UOu8LThn4ZdA1FZQsLl5Whr4Hp2Rsa1wkTuKMZkq5QcuCI?=
 =?us-ascii?Q?/k9it4wh7ZOIsMcA8v4ARsbwNRh8Rr/Uo8Av1IrBp00VhEBUrSyRqgARw6tA?=
 =?us-ascii?Q?SCecFwPSGx+L8MBuOi/JLvv6P6Z+TEZ4REoonP17tuKAF2CRkMGCMswmXsKH?=
 =?us-ascii?Q?zxq0Ra3CgdFzj3cbEh1hPraCAAH4FmTdUZ90PR4pgIFRxbJM2MAGIczogpSb?=
 =?us-ascii?Q?q6qLntnKM0zF65oY2bL26XkZWbNZOk0NbakeG0zS+iecyXhUqfQVg8NUV03v?=
 =?us-ascii?Q?L/7nZPiDJVr0uYlFTxT83NWwx/Me/6/CEWzMx5fnIjmMT7kiiJckGCi4qhBg?=
 =?us-ascii?Q?nFTZCreCaunMdsg0khGCrnnb9hORq/H6ZxB8QOr0Mzrj3d3AiMW0GuBhOE1C?=
 =?us-ascii?Q?6oJBHpu9CoGFTyZY533ZMgKczriwbu0UhonOdEFonM0L5HrcJlIoDbepaK60?=
 =?us-ascii?Q?5yEz/QB9LdJS6FFjAKgNqIlDSX7nH2zblKMcaEO5hplTQG4ByoiHB8tC9JwK?=
 =?us-ascii?Q?mo6TxyPPyT6BVFBM1mtx3tyUYNKmSi1pLaR59JT0s0Yrjt0LKwvffFzOqAhV?=
 =?us-ascii?Q?VgIzIJt5oQDA5YbnTfi8L2LukXLVqwrzOI9DEyV+Ow99oGhA/dNk7e5EGq8s?=
 =?us-ascii?Q?AzJ5qDJnNl2OApQL+wX3MwdWAONwOYN+64H3YRhMSNqIh8jeK0pAZo+2IXLL?=
 =?us-ascii?Q?BredVgrpDtHWrFnTVqiQUBLfkiliZiyHZcLBl1H2xmJWSzT9GfZGsWA9ADzg?=
 =?us-ascii?Q?QwG0jlupuRqmHjcOXoHmRAQZFPHhBOieOWYxfqqhBsP1tNuccvIxsYoRL6H9?=
 =?us-ascii?Q?rlylxCaNxjcrFOF68u6llX2/MOtmAedym0GyCOmM72CbMfoqH3Kc339fwQlu?=
 =?us-ascii?Q?IUfAgk0v/kdiaEC8cZFb0ncddgDNtYTpnEYss8R+Ri2HQvvKRLmkZJhGilY1?=
 =?us-ascii?Q?i9PLe9NOry2CxjA+EQltthKYg+9hBtE+oJr+ZrG28zo1rHu5XqzyyBo8+g08?=
 =?us-ascii?Q?x8wFD33COAvrySc+C9AWdNuWUhDWTcnJIEXiQt8YrAd+lU9PWpVT8+dD/N5V?=
 =?us-ascii?Q?Ed3EaiO3RvkTvaSHLyFvzZcWVteSrOnpUoWhp72pvqohLVa6y4Ca+GpPoP8y?=
 =?us-ascii?Q?3ZEElA0byre3enorqSGxZDWAXP7mUBsF+9FJZ+QHem8d8b7v4fKScC4tBELf?=
 =?us-ascii?Q?x1bLVDl/XIYORYfviG9o8k6cOZT1me9hDJYNtoCeKwdxmqWw69GB6N8BUoaQ?=
 =?us-ascii?Q?CFNlm+AiC4Lvd2eQSoa+uxi35V0t2cqK60TQO8QUTEwGVTWD3KiqXkcATxFL?=
 =?us-ascii?Q?eihRiyseq24dB3/CTdVCnWYS7BUJwq7QULWZkZGW/CPd2XVGvtMZZvwS6tKh?=
 =?us-ascii?Q?RyoAdmqMfJ0ryFaW3vfHyGJ7Rp1nR5qSYXPS+ah+3HRpmTUfLo/IHAtiqvqY?=
 =?us-ascii?Q?+R96FDsfJRGF9x7bvct7M0qJA6UzLTpmb/z9lI57FFV/ZEEZnwdvSadxXv7P?=
 =?us-ascii?Q?Mu0mJaYxix3sjeJkM5JDykfxGftYnZk38t9TWvxrq2LE+5dMvR/3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9b145c9-8f98-4b2d-18b2-08df5baa4968
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:25:04.6122
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7udxX7QkjFsfmTHSUHGeaZ58c1QvIDCYvU+SOn2/OI7y81bw8XHIP4vxd+K1J0wusIzetBPMP8ZZ620xxHBpPfvTFRdOh++HCmwrorfIQ8/FzWwrhDhEKb9c5eFcVdms
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11302

On Tue, Dec 15, 2026 at 05:03:07PM -0700, James Hilliard wrote:
> If removal races with pending DMA work, the allocator can start a
> transfer and re-enable interrupts after shutdown has masked them.
> A client can also queue the allocator again after tasklet_kill().
>
> Only the interrupt handler checks tasklet_shutdown. Making that check
> atomic does not serialize an enqueue with shutdown, and a tasklet
> already queued can still program the controller.
>
> Set the shutdown flag and mask interrupts under the device lock used
> for channel startup. Check the flag under that lock both when queueing
> the allocator and before it starts more work. Drop the lock before
> waiting for the IRQ handler and tasklet to finish.
>
> Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/sun6i-dma.c | 29 +++++++++++++++++++++--------
>  1 file changed, 21 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
> index c30e244e50ea..18a256972a67 100644
> --- a/drivers/dma/sun6i-dma.c
> +++ b/drivers/dma/sun6i-dma.c
> @@ -223,7 +223,7 @@ struct sun6i_dma_dev {
>  	spinlock_t		lock;
>  	struct reset_control	*rstc;
>  	struct tasklet_struct	task;
> -	atomic_t		tasklet_shutdown;
> +	bool			tasklet_shutdown;
>  	struct list_head	pending;
>  	struct dma_pool		*pool;
>  	struct sun6i_pchan	*pchans;
> @@ -520,6 +520,14 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
>  	return 0;
>  }
>
> +static void sun6i_dma_schedule(struct sun6i_dma_dev *sdev)
> +{
> +	lockdep_assert_held(&sdev->lock);
> +
> +	if (!sdev->tasklet_shutdown)
> +		tasklet_schedule(&sdev->task);
> +}
> +
>  static void sun6i_dma_tasklet(struct tasklet_struct *t)
>  {
>  	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
> @@ -528,6 +536,11 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
>  	unsigned int pchan_idx;
>
>  	spin_lock_irq(&sdev->lock);
> +	if (sdev->tasklet_shutdown) {
> +		spin_unlock_irq(&sdev->lock);
> +		return;
> +	}
> +
>  	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
>  		spin_lock(&vchan->vc.lock);
>
> @@ -615,8 +628,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
>  			status = status >> DMA_IRQ_CHAN_WIDTH;
>  		}
>
> -		if (!atomic_read(&sdev->tasklet_shutdown))
> -			tasklet_schedule(&sdev->task);
> +		sun6i_dma_schedule(sdev);
>  		ret = IRQ_HANDLED;
>  	}
>  	spin_unlock_irqrestore(&sdev->lock, flags);
> @@ -1061,7 +1073,7 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
>  	if (vchan_issue_pending(&vchan->vc)) {
>  		if (!vchan->phy && list_empty(&vchan->node)) {
>  			list_add_tail(&vchan->node, &sdev->pending);
> -			tasklet_schedule(&sdev->task);
> +			sun6i_dma_schedule(sdev);
>  			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",
>  				&vchan->vc);
>  		}
> @@ -1110,14 +1122,15 @@ static struct dma_chan *sun6i_dma_of_xlate(struct of_phandle_args *dma_spec,
>
>  static inline void sun6i_kill_tasklet(struct sun6i_dma_dev *sdev)
>  {
> +	unsigned long flags;
>  	int i;
>
> -	/* Disable all interrupts from DMA */
> +	/* Exclude new starts and allocator scheduling before draining either. */
> +	spin_lock_irqsave(&sdev->lock, flags);
> +	sdev->tasklet_shutdown = true;
>  	for (i = 0; i < DMA_MAX_CHANNELS / sdev->cfg->num_channels_per_reg; i++)
>  		sun6i_write_irq_en(sdev, i, 0);
> -
> -	/* Prevent spurious interrupts from scheduling the tasklet */
> -	atomic_inc(&sdev->tasklet_shutdown);
> +	spin_unlock_irqrestore(&sdev->lock, flags);
>
>  	/* Make sure we won't have any further interrupts */
>  	devm_free_irq(sdev->slave.dev, sdev->irq, sdev);
>
> --
> 2.53.0
>
