Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796267148;
	b=s6KfpYA2sjngIR20xBBY0zWRUJaIohFDaHRKT/KPrNVPpvrkUIIotkg7o6D4tP/Zh0ff
	 tncjEYZ9xsi3O5lL4dIldfl6u5l7MPy8JDfCpDbi9ksVtGDEODfnAMvmoYee6RLu98igd
	 z83SUuMO+QnoXvYg3guzKuE9BJ18ADh+WAexCRQ6azISbuk+S/rkqONNIVx0kyC7GKEhI
	 FhOma0+BOouULqeLTq3OmtW8I3B6SBoGg2dvfBUjWYVwsmnwGh952UxrGCHdHqmhAu6yf
	 UfpmXtaIkxeQPyzgE6KNBL0XnZNCTW8TODWNO57QfUayd+7FNJLiYE/dtgSjbs4FyGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267148;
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
	bh=osQLbv4Foz+Qefik/cDrceoo+VRkrcDOz9fo60+KX7I=;
	b=pUValgm8CvT3O01X4hHU7i5qrk7mougZa/XFzibx31FaswHe+kI09SrGsUfNEu8squAs
	 GWwGRd5Msf47un3lzfG9VoPfDbR4uAyxBZBAb1gq3bPMs3mcDuIn4DSqg+FOqzEJUOWdz
	 8DOqmkar9ItGJJUbST6VJeoS6/ZA6zuXgCKcTuzu53VKVBeCvl+pERdc2UE8c46WSDeH+
	 CK8HX5yM1MsmsWWFz4/sX6V37MhvaSLaKoqTf7AYP8rvwGvhV4r8KPthrKcsDgudgNZOt
	 K5lRcHmTQDrqt9IkuB9AwBhmEeM6Hk19NZsuXAh3gs+NXu1dNlUDwam9APqK1C1vdyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ug9Z62O7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.47
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011047.outbound.protection.outlook.com [52.101.70.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1ECC606A32C;
	Thu,  3 Dec 2026 03:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1ECC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ug9Z62O7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n+6dhocDQr4/wF/rHSNkb+yJFH1dBJBRqqD2uRC0BIfQKpnYFHI0VEVmkLRAkZzJy1cKBdzYkeC3J5pgC5RDzZVw5woK16kLAnpP00y75oDdkkMm1Mnav4BpeKtsAjOZhrx1x9B4r2k0OcS9ziUyS4EmDKgZNJJZim0b5bnhKsrEq/m7Bn5lscITU9eRp3D/ulZLfPkV2Bm8Kn9LDjWfEGXvitYZCeK3XnOxEn33U3gd7iF1vHQiHs/SGw0rluyy+RT4JcL5OKdCt4+tQTvqe4gI8xGtpWruZORa+uO1+Rjgl95PGw/+UhukTbqtgj12JYS97lcuIAeZWuIBt7zWNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=osQLbv4Foz+Qefik/cDrceoo+VRkrcDOz9fo60+KX7I=;
 b=AVE0BDkSLeDbUxzRRzchcTZ+cSm45Ewiv9BejG8aZE0WW38GVtd6RUTOokSRcRqpxrM3v3t2o2GDQha+wIueYSJiCE3r+4VckRasYJH6BUmMxm1JfAJLfdL/sj/3PUQZkVkxLR7kVjN8Py21NUgePPZrnayKjvVPXfukM2JZ9/aH8Ua8Vr63ETf4UfEcB/1y+tvMbpdoB0uH8HrC/uNq3gnyApOLEI4QIbKgF3glKd+NUoLxnkcRyjxhT9pTUhMluhMC2vgL2CUhOHEdQ8xwUvFTE/HeyajUjc3j+n5RQ83GKwlHgqXx1hU08yhJiDrDbIpVKKO10U4tp/bcnSy72Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=osQLbv4Foz+Qefik/cDrceoo+VRkrcDOz9fo60+KX7I=;
 b=ug9Z62O7GO5cueZuaucwAj52ZftB7oCqF9fJCSwhhFjWN1c2LfIvIOJMksvdRu0va3CP5SqsWHbIgEke6/ZCzCKd63NNl79CSeOPLAAyoWnGrD50R6oV3htLA5ihLQ3mBEv7miaHNljwHFK4uD8Rhe6YhnD1hWxbbO9KhM7GZJJrzJmMcUiDPpczPTGhdMyQqPeQo/3JcOK0rborOu97Ie8DCVrAEXsGryAIulGrXH/MBoJRRql9psD+UyT46C8jjdlie4ntePta7ma+tL4Xux5dHJKzG5zE4QXO1DmYp1dmpfCapqMh2r8PhzSWH/sKbot/dPJKJxp+bpbyyHeyaA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV1PR04MB10824.eurprd04.prod.outlook.com (2603:10a6:150:20c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 03:05:43 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:05:42 +0000
Date: Wed, 2 Dec 2026 21:02:05 -0600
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
Subject: Re: [PATCH v4 10/28] dmaengine: bcm2835: make address increment
 platform independent
Message-ID: <axDbrS2wa8bGlYsI@SMW015318>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-11-andrea.porta@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-11-andrea.porta@suse.com>
X-ClientProxiedBy: PH7PR17CA0034.namprd17.prod.outlook.com
 (2603:10b6:510:323::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV1PR04MB10824:EE_
X-MS-Office365-Filtering-Correlation-Id: 2687a258-d8d6-4e39-3dfc-08df50ea5142
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|19092799006|366016|376014|7416014|18002099003|22082099003|10067099003|56012099006|261026140227099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	GfUJpIufQ2NWPc49wONIAvMfQsAJG6V9cPpluzwcZhsnBccbGF2wY/9OS33w8dZQDZR4lttObwplVWiSX9t+LPPLqeKnk+7fZFeCyEfIVg8IOHjWLXFIxeRwo/FW1ABFUr4ZkWwx2ZLTdTdwGLJx2IhuYxeVJQIw5Lb+ELdNOhrqM9nMx617aUMf1o1Mt+xErCgkg9MAprt/atU3TGTsPQ6ZeqS5Cz7yIOYMvauJSonjhOulP/YKzsnMOZTSerSCHHwCvxBmrUADnLqt+1EejJcF2dlYs3ZzI4c26hKCWs23QzkiiNnoU52sfe8o7tqN6tBJ1Meg6clvC2QfJJOKTt4zD1v2l2h/5hXK0Ki7bYKvii5Cka5LFTn1cLunq2NquLutq/Ay0Q495ARRu4TxcGJgcqeUoTX+jRgUirgDbgzeywEpKGCrjYIdWOmXDQSjwNA1Bm7lMl0jtESc4pTBvI49Vms6nvcb8ZY/xNR5I2pj/ZhsDZ7pKu9DinKF8oz6WyYL6egZdHEYTdqb4ofWTzYcNaL1lYMoHVkwiODwPS7FuiDLbx4iHguwqM1zm6SUy6NOPMrnzOYam737V0QOpQ32ad0JlnshrEj+NSklNztSyv9DmsigeneguXu2w+pZnw7ntvYI5ZFgb8yarMdZ8p/lCHO8inrc1hO9kcCxuv8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(19092799006)(366016)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3203LIaMq1ALGad+3BujwnpQtUmw5oqOUjxKaA3cyMJ8ItO5VKj/wNpUaUxU?=
 =?us-ascii?Q?PM1WZ+FvBzb1uULmeXix1htieiTjFPfVJhzceCew7UBZW+NpCl+WYKuxyC4s?=
 =?us-ascii?Q?7hyVoaytSK7lECFIPD2wE8p9eF3TyDw+/XHBH/ITPbJ7SQVsxuzdVAZ/4ZdG?=
 =?us-ascii?Q?cnXdGqeH2RQidA8Mg+WSG/BqnFRr00UDHeLeK+RlP5RFjPPENoGUTelhMFC4?=
 =?us-ascii?Q?nS7517z3TyRi7Kz6d/pMbItXtyIYbNkY9F7xOpIsyC3K7+IhAKjwRGGcLH0J?=
 =?us-ascii?Q?uS94q9Gea8VKxC/+K1GvBushqelWJBMEVk9VNPdVpMCXRSnmSqAli7jvMwT8?=
 =?us-ascii?Q?jQnFBItz9dHgH3n+evn1e3bUs8v5UgjFx6KjMfxG2lerDR6sTwmnDjIxHBvF?=
 =?us-ascii?Q?wA+szOf8X9t2g6PtWtIFm0/xS1Z0+WsOlpTOxLRSKyFjuk2EZAX4zmNfc+AW?=
 =?us-ascii?Q?dEgsGVl/cYXRZm8Tkpjj4T+iMgFY36f+aAv0/ADTki3MbQNYxPJ3qvUCVHxg?=
 =?us-ascii?Q?tYWQ15vFnjQ0hzeMwOFtI8tsmdJVcV2qvH5sRimynALvYkYUTAVNZvocGQjH?=
 =?us-ascii?Q?4qVKx0N/2rW+95QJM6TGlXEw3kcBBQDIWOkKVWU1Sv+gWHYg0S8LMnEd2jux?=
 =?us-ascii?Q?e9Aw7wIGge81It/pQxjtcuieRwycgVywoZEWLXy8/QesBCzm+kNZJsLvn8Iq?=
 =?us-ascii?Q?8pEvB4jw6Gdw0+VIqze1rgfDM1HgvcSmh87aYTE+/iT8dZIpkLlIBA3DCc8U?=
 =?us-ascii?Q?fbONSDKYbnxI8DIMBi0Mb9MYdu21jKXfrlbzJe51hWbRBpmmSprv9sEMXtbS?=
 =?us-ascii?Q?VOxPuczyt0HcWK+8vEYsTVzId9kuheXXHjOqvkvHzUsyon2t65s7S3hoIVkM?=
 =?us-ascii?Q?QtSRXCCCkDi/bz3J5VSBKVAjJ+rXrf0alMzPuFCELbE+ZWgqAsdb3cz9o+nO?=
 =?us-ascii?Q?9uGHxFN8Sh7QPbFcZNgvuVrYj3Ram7NNmwZGH/p4szxYbUzZPrmGGrxfhBc4?=
 =?us-ascii?Q?2iKRr0oQIflU9nsszea6HWQouW9KWyX4VWr9BGwtQfIv1oEdC946A2Gv9u5D?=
 =?us-ascii?Q?zb8YdWl3w9uzpS1SMO91E1ujYgm2KI7W0j1F4VNJjrLz0QoxpFKFl9jKf0OG?=
 =?us-ascii?Q?ugs/Lw+vZPg7RhciDV5puBDxJzHWf288+chRuWt8oduxek6V4vsCSptBpVii?=
 =?us-ascii?Q?TIUSq0n3xvCrMAviJVtOuAtWaA3+M6xtS4nG/dekXAe4s2irQ8y9xE/iOeYR?=
 =?us-ascii?Q?pE0fkZ2n3eYDzll3MrsLmHr6M7BdhjP8iTOjrIKZVaK8P83dn7avp+g3M3vR?=
 =?us-ascii?Q?FBHN8x2etaSARM0CuV7csTGewIQezs1QYF7ApM/kgbBs+COjh++Hbb3tky2d?=
 =?us-ascii?Q?E4r/3C4rN2uYYKE3NacwK+76esHZ2h81u3KIun9BWYNOd3WBo1680m5HFMaY?=
 =?us-ascii?Q?HVP8Fhtp1JWmdSQ25fA0LUdY4+g/5fX/zIu4fXL5F8ro8PmsEEe6hj6xcj4N?=
 =?us-ascii?Q?+Br0TgrCwV8WTEKhUCw7ReDQH5W7X9LZPQUcsXyZc4s/Tl6Do3twd1O5ggCO?=
 =?us-ascii?Q?LnI3ACeqiaUNMEUK32pL0A8eyUoCLvMggFizYP3jUkMTp9P7BUcMo0v9AR81?=
 =?us-ascii?Q?rPMlQQxqkBBoTsw11mag6gZvTyL17cL8Zaer/O8XDQR3c7tRQ55Wyv/EFHAa?=
 =?us-ascii?Q?qyAT8Th9nwTnrM/RHYkeHd2uvfiLzVaGG4I46wLLnhKfPHrKCLlghoZSMTRp?=
 =?us-ascii?Q?uyOLvYG0buTFGiy7dnihbW2qLOg0H00zJqqwUvHmgEdgV/BfT0k2?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2687a258-d8d6-4e39-3dfc-08df50ea5142
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:05:42.7848
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ywp1+2X3J61aX92HBffysBNK/lKlCzZhPO9gB0DXR/pigBBHHKDFp37YVmSjrNe8038KfHaeH+OqQoVbmAlJ4MHKS9xOt+7GbvjZi91GKHdCEiLDWNsWlMoT8ERIcnaf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10824

On Fri, Nov 27, 2026 at 01:22:00PM +0100, Andrea della Porta wrote:
> Actually the criteria to increment source & destination address isn't
> based on platform specific bits. It's just the DMA transfer direction which
> is translated into the info bits. So introduce two new helper functions
> and get the rid of these platform specifics.
>
> Only the memory side of a transfer is incremented, as the peripherals are
> accessed through a single FIFO register. DMA_DEV_TO_DEV is not supported
> by the driver, so the helpers only consider the advertised directions.
>
> Signed-off-by: Stefan Wahren <stefan.wahren@i2se.com>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/bcm2835-dma.c | 24 ++++++++++++++++++------
>  1 file changed, 18 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> index 0ba23ec6b6fd..1fa7cbfe3c2d 100644
> --- a/drivers/dma/bcm2835-dma.c
> +++ b/drivers/dma/bcm2835-dma.c
> @@ -275,6 +275,20 @@ static u32 bcm2835_dma_prepare_cb_extra(struct bcm2835_chan *c,
>  	return result;
>  }
>
> +/*
> + * Only the memory side of a transfer gets incremented: the peripherals are
> + * accessed through a single FIFO register. DMA_DEV_TO_DEV is not supported.
> + */
> +static inline bool need_src_incr(enum dma_transfer_direction direction)
> +{
> +	return direction == DMA_MEM_TO_MEM || direction == DMA_MEM_TO_DEV;
> +}
> +
> +static inline bool need_dst_incr(enum dma_transfer_direction direction)
> +{
> +	return direction == DMA_MEM_TO_MEM || direction == DMA_DEV_TO_MEM;
> +}
> +
>  static void bcm2835_dma_free_cb_chain(struct bcm2835_desc *desc)
>  {
>  	size_t i;
> @@ -340,10 +354,8 @@ static void bcm2835_dma_create_cb_set_length(struct bcm2835_chan *chan,
>   * @cyclic:         it is a cyclic transfer
>   * @info:           the default info bits to apply per controlblock
>   * @frames:         number of controlblocks to allocate
> - * @src:            the src address to assign (if the S_INC bit is set
> - *                  in @info, then it gets incremented)
> - * @dst:            the dst address to assign (if the D_INC bit is set
> - *                  in @info, then it gets incremented)
> + * @src:            the src address to assign
> + * @dst:            the dst address to assign
>   * @buf_len:        the full buffer length (may also be 0)
>   * @period_len:     the period length when to apply @finalextrainfo
>   *                  in addition to the last transfer
> @@ -415,9 +427,9 @@ static struct bcm2835_desc *bcm2835_dma_create_cb_chain(
>  			d->cb_list[frame - 1].cb->next = cb_entry->paddr;
>
>  		/* update src and dst and length */
> -		if (src && (info & BCM2835_DMA_S_INC))
> +		if (src && need_src_incr(direction))
>  			src += control_block->length;
> -		if (dst && (info & BCM2835_DMA_D_INC))
> +		if (dst && need_dst_incr(direction))
>  			dst += control_block->length;
>
>  		/* Length of total transfer */
> --
> 2.51.0
>
