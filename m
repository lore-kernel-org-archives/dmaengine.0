Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796266064;
	b=wBwJA36Opm5KIcERoZJcTucOl5rJSuJod1pulufl3Oe06gRuq7rwStmRbeTTqQ1Hqi+q
	 NXzFMmJYjt/ao95LjJfjzj8Rw1QNQyA0chcQwpQKPnqk83DE9Qh45jqD8KiARPKi3gMit
	 51+LLUE9LqzTJd0LxY/3OW7gYTnF1qOVgQcSFQawofGXg6T4oHM3GM8q6eZpqe3FjKFd8
	 rVvrnOnobLzGLYIWldWXTwlrmTQl9gJEAkk5FiRlwP3GEesGcj1EivQzDmx24HbBQdwQF
	 zmfv7ml26RPoHBKbsQzi660JCTtevuDmYkJd7sRJRsXMz87qbQVs2j6aurV15KSMSJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796266064;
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
	bh=/5tLN9O9plr5i10xs90p+AYkS+HJObuapoQnOGC6Kic=;
	b=BJVkrLPZ9UJyfoFIY6DIUSPbRS5BHvZ3zqtcy8DNP8Sr48WKzMZGc8zB8IdoO8/QSBjn
	 kuS4ZOKevFMdadcn45BxzcXP1OSMRH3p78oq1yC0pkR2EFJKHFR0YuIegI9seYn0muviP
	 MvH8rQIyFaKAM7Xw+fwIg2bXjEuTecNM30V8z3FnQmd/5kmO6qJi0WWV1K8dDSA4Uonz8
	 cmxc0LVyj82y7VVaL6ziXOwqaCk3HZwVtdDhYwyzJHg5Z0hg768Cpn6G2wXB7ZNovXqAR
	 o4wmt79PGAkQAbzgkX9B4g1PIPH8jJ+EiU8TtlExkarL9OVkzPDJdIpbqwHwF56cLUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=WRYYBHSa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.61
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013061.outbound.protection.outlook.com [40.107.159.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C91E606A322;
	Thu,  3 Dec 2026 02:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C91E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=WRYYBHSa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nhei9zD+1MBEp0dGY/wSGlmg2280phRO5Qmb0J9rJw5NeJ+zps710VyNfElRy0GMribFcSDAzAQe2hf13EkT1DKSgosw7ULTQu/LzqbxivOGSl5dW+GX51wHON34JefIORPUBTTGzHRyAAk2SUh7JwYPGZMXWHEhMzRqXCDSVK6UNm/R/u2rB4eQ/ZFYUH7gja1Nlvwkwoy9EVqOZS0EDOCycPT16Tp7WY9kzMaVotqv2m+XJMVqIvc0s+HnGKEAUXmGyJg8Q32ny1OAjmWh5NWkWBCyUJejd8fUBUFOwL8wihCOWpLVmPtfvI+FnCYr0m4P8IOHsVZBtOf3SCUYTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/5tLN9O9plr5i10xs90p+AYkS+HJObuapoQnOGC6Kic=;
 b=SPcb3zKTP0qqYhQwj29sRKYoCTV6lRpb2yatIrQrieU/eG0VImlB58uhN7/zyRB8GNnphgu0WLVxVi2Ui3657YP1kyzOg5BbgZ10cx6/c9Rfdk4nct3m7514g8LQoDOFpMp+SuEWaac0HtUqz91wLC8NA57jFGSz9uFvhl+DFplFxLi2pnCDog38SN2N8WwmwmGg92WZbCziEqq5m2bwHXeHNnobcL7iAgT713FzM5h0KcXkpJ+u1jp233wIsCAC8gTESs2CZIrUr02XDn2H/GMqQvfcO3iYoWl7QY00RC1mY37BC1e4rdVmxjirfsZTgG8qI4pr50Nyb4laH9rtWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/5tLN9O9plr5i10xs90p+AYkS+HJObuapoQnOGC6Kic=;
 b=WRYYBHSaP7fNMVh184lQZpS5jhGQ2aly0vwX9CQ7ju7Kv+ltyOlCh9Xc9JcBB1OGxVeM5OPqyaOvUnpTkL50y/347A+R6L5eKUFjIBVwMkfix6WqbHIDLEfU1R93lzp/tHjlVWH4DN9L6A9GI1Nz2snDBTZEdpJ/9a10ree2eLuWJCqFBBLC6xnd9rxutLBdTP7QXoTL881B+jrxHpg6qRjrE3D2+lahWU8q8vfqiBCn09ezJoSem3t3bojwn3JmHhFULjGtuz4fhUTIUcgprgpamgcf4Rm/YtLU+ZB1h07g4yVqpU1WlEffcSivFPQL9dzkDaWre3myQtP7/SwNig==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM8PR04MB7985.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 3 Dec 2026
 02:47:39 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:47:39 +0000
Date: Wed, 2 Dec 2026 20:47:27 -0600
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
Subject: Re: [PATCH v4 07/28] dmaengine: bcm2835: Support common
 dma-channel-mask
Message-ID: <axDXuCRtWkUQLPYI@SMW015318>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-8-andrea.porta@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-8-andrea.porta@suse.com>
X-ClientProxiedBy: CPAP307CA0009.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM8PR04MB7985:EE_
X-MS-PublicTrafficType: Email
client-request-id: c863ab16-7fbe-4a17-9675-97147a179950
request-id: 4a8fba15-640d-44fd-1125-08df50e7cb43
X-MS-Office365-Filtering-Correlation-Id: 4a8fba15-640d-44fd-1125-08df50e7cb43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|366016|23010399003|376014|7416014|22082099003|10067099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	64TQ42W6EIgwg0CzLmGrpWwHXiqHBKw70zDmJcb3j6PCuqSj1mpQlXFR4JzIMugviY6uGVhRJlBKijGxZcSX3OHNXk6JGQ9l7YNUHiWh0XOpv4yGVNPkYybBIhGb8bMFet17nn/qFFJkvJuFavscoatZhNea7nAy0T6VQo1k7YCYrJo9plYNKmxQ9T16uz/q4ySDzmDU9YSQCi1S1IhAlWhrGZ1DlC6Q0gz9O8NqG2RdkL0ngynDZeqVgfKCZIBS5UW4eSICv9Ed9VTpqtznqbR2m5rLewDM8hELA2oRPIHCRrbv0RKKcBYboSwbe5sI3li/G6SdJ4iMqRa64+/FWWwcOgBXejdA0t7R51dOcC/tge8lNWmIWwqndCt2fYGS0alxuKTiMphZz+Fwj4U1OW+hK/B3YLYYbSkUMSqR10wCHCD4uJHXnsAURxlEkYK49rQ3fmMJGQZnMUaXZTYpmxEUWzUa/hr5j44SX6ya1ooGHzhGANgBeKba9BPRiUoNSfLVuLGqV6SVmJp1oGkW96gc6C8AjmAho2yVFm8ZPO5eQJLTJ1UTEu77/G+85fHYPTDYtxuQ+2FH+1Oqp1YAqULiJDOBcX8hI8M0GObpdv5QMBG4X1602JwIJaHkexhcSTnSfv8c9KTpSENbHsQEAj70uNA2m81mqjaJKxgoT3c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(23010399003)(376014)(7416014)(22082099003)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zlpTmTefpdIX509UKbWnZzDno2s12muPGhLGCVPJXZUtWT7wdCYM9nW9tLTI?=
 =?us-ascii?Q?jVaMtwjm+az4QMO01r9QIl84wtpiwEdabkNA35SnA30gwJQTNPh0mP1b+ncx?=
 =?us-ascii?Q?llhoeredVszM99X2lG518S4wSkofV3d3LzsNgFLyhebAIcMUiMIGRXPlL/b8?=
 =?us-ascii?Q?261uxvwlXO7W28EIiY6rJMsB4hkhGCWDeckadSCRH03nMqOBogU0P3Kszwb4?=
 =?us-ascii?Q?iTp+nAHni4jQLybBEmNGOF54G8q5o6MQpGrGHv4kUE1RmxegramN8z0tBhHT?=
 =?us-ascii?Q?IUjSOSEw+7oj6nSq7B1IjL2Px8fshk4zstif22phnJy7iSz3C+HmzVL5PrUP?=
 =?us-ascii?Q?LOYACO9g8yA7D4V1dAjBJfY8OriFDlX94f1qSdRxsIHWBj1UUpFEryfIAng0?=
 =?us-ascii?Q?7onBTDR6gFBJQ4XI1OUcBRKvLnCqVL/E4/ceuo7vsXtbsGkNbAw1E+FOUzkK?=
 =?us-ascii?Q?2Vy/jL1KY65EkrXAyI2yFKGLY190ZDJ6M1p7m4UTS4y3RlMghvKKqSrjFrbm?=
 =?us-ascii?Q?frD7aweXZI2xNW5f7RJxSookq1Hi60HFgxwIYWItU8ylaOlTnTlHo2fJOwcg?=
 =?us-ascii?Q?12EioeZn6xbutEfcb8je5sW4cDHKUtO/ZPk7HrBubenoQD+a2D2k6eOmhEE5?=
 =?us-ascii?Q?fNddqWdkDbOIO/tjXgfBfLUXNLJhL1mBVSB4zAY7vhZ8t3FEJ6WkAnlYy9ex?=
 =?us-ascii?Q?nFARsM/DR2MqvhJamV6oVLNbxDPzj79CWet/nEgT7DDwL3aIcLbBksHkrwA5?=
 =?us-ascii?Q?hWaSCE2BaVSXqvOsfKKWd+Gj9fZvGKFeytXTvt0giwhyn6n5pBTlZbEnKn50?=
 =?us-ascii?Q?gy2SjHG8ORIuI4f9nFPAnHToBfpzw0pCQ9vy0ngakWO+1zcri4KZEX8FQmJ/?=
 =?us-ascii?Q?m6Xf8CCc/b1Zr7/IeMKc9GxDG+HD834yarI5mR+dXoZvUidopOTe2wAcz/aj?=
 =?us-ascii?Q?Kx+UUOWD15Z/Sr1XHIepmDnXjmXt/Xm81C7GWAg/9tYWIVU1dqXuemJKDTIi?=
 =?us-ascii?Q?pQoLw6ObtOCh7padj08z+q91CnkcxN0OOYcVZLj1viatn1Gb1KSVkeVonOeZ?=
 =?us-ascii?Q?EbISRAPs2zu81//crXfMQGmotCywB27Ml0gZtsvZrFisxjGTdWjaCe6OBnPR?=
 =?us-ascii?Q?uC0WvH5anIvhqGDW0+Xm+dGEvZtsJgyxWA4sy6ZkgtSIaPzZ5MeVtBpMGqs4?=
 =?us-ascii?Q?Rc5Tq7NLTNeNkMBW3un8b/lKNdn98cgC1tPiIAl7JeejDYcpVZd+zNs1WW92?=
 =?us-ascii?Q?AwQEk+v8Gq6L3cPPY/CBAbzCNG8rE3MPbxCdq9B0LP1vTKU5A16QxUrJ68F1?=
 =?us-ascii?Q?XFVk5DakgVTuxhLSnjGvFCVw5UXgr65tFPoPvcLhOaM5L/DaRoUAvQDogYaT?=
 =?us-ascii?Q?NHvU+MpjUoGARB56d0oWolmj6NdO3uMBoJ+7+zNYx2wSRFOnd+NGTfROFYH0?=
 =?us-ascii?Q?COxyhQQdoSi7iMzCBvEjIPsvTfZUXytGvdpzQv4ZlFenTCB9pXL4VPp1P8bz?=
 =?us-ascii?Q?drAoiyhp9yNpH753wDbdyhAkRhAf4zpJ2YLRkm6rYuFraYTHw5/hRpwxpgYn?=
 =?us-ascii?Q?ebMKVXpk/xI4n6wvrJ9YKpwJ3S924UiVk8A1xDcNx3xuSnnGm19wfRSsGVz3?=
 =?us-ascii?Q?oHc1C7dGKf4JdwyFeDPK7sIWsbuiRLfNOYTI/QNZ85AXDDcBlirhSbUFuqKl?=
 =?us-ascii?Q?8mo4tVeo664lf7g0Wz9DuTihTnO5dfW7Suh9Sro2GoiBr/fd3xLRjPNE5UfI?=
 =?us-ascii?Q?K5RSGMJXEwNcZ+eaGntrQRsidW1YZvqxPM4SaIHvd2XNPe1pCnmV?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a8fba15-640d-44fd-1125-08df50e7cb43
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:47:39.0088
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HYUywUE3ue5oE68FdZ/hjeCmu/tWRZy5kcU9eklN+g2gFWzd0iqDF2ZTnfVTdvJ24hlRrY+YpaLmVG9tePtcXZBV6gK/tJOYMSuJT1EPiiSF3wb1iz5DiDD7uAp1f8d5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7985

On Fri, Nov 27, 2026 at 01:21:57PM +0100, Andrea della Porta wrote:
> Nowadays there is a generic property for dma-channel-mask in the DMA
> controller binding. So prefer this one instead of the old vendor specific
> one. Print a warning in case the old one is used. Btw use the result of
> of_property_read_u32() as return code in error case.
>
> Signed-off-by: Stefan Wahren <stefan.wahren@i2se.com>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/bcm2835-dma.c | 20 ++++++++++++++------
>  1 file changed, 14 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> index d65a93be5fa1..d2e000e94347 100644
> --- a/drivers/dma/bcm2835-dma.c
> +++ b/drivers/dma/bcm2835-dma.c
> @@ -982,12 +982,20 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
>  	}
>
>  	/* Request DMA channel mask from device tree */
> -	if (of_property_read_u32(pdev->dev.of_node,
> -				 "brcm,dma-channel-mask",
> -				 &chans_available)) {
> -		dev_err(&pdev->dev, "Failed to get channel mask\n");
> -		rc = -EINVAL;
> -		goto err_no_dma;
> +	rc = of_property_read_u32(pdev->dev.of_node, "dma-channel-mask",
> +				  &chans_available);
> +
> +	if (rc) {
> +		/* Try deprecated property */
> +		if (of_property_read_u32(pdev->dev.of_node,
> +					 "brcm,dma-channel-mask",
> +					 &chans_available)) {
> +			dev_err(&pdev->dev, "Failed to get channel mask\n");
> +			goto err_no_dma;
> +		}
> +
> +		dev_warn(&pdev->dev,
> +			 "Please update the DT, replacing brcm,dma-channel-mask with dma-channel-mask\n");
>  	}
>
>  	/* get irqs for each channel that we support */
> --
> 2.51.0
>
