Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796154216;
	b=GKVRDl8pjQOliy2VhLqgz+kW8CZz8eALjtI9wCXvZoqmGYedKgJIquG9OheugaeR3hvt
	 F1iE7BzmfHETUGCOXn+MdTRohL55eIu9XS7xOjeoP7yMDkll6MrjblJjv7dWarU7SJZSW
	 pHX3Mfk4sZnCeNEkxR2eTxN38cHNRGOKzStl5Wg8rjUmJ9ybPjQbPob+4YmuP9DKH2lzO
	 OJiz98xOK23/9bjS02XCMDfI9A37k1uCNxTCxQvvnIsWrYe8zvoDAvq9cfWf8ZwwV4QzY
	 muqDyHWbYkrbuFuTNpI+VJQKwkGY6ETz2pU99+qMVVOUP/Dtx1xZa3KqiNXGhnhY4sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154216;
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
	bh=z0IJHw0crU6EIl+2uHNG0QVpUKcjxxHPQzZTbOPauNs=;
	b=J6ISgFt/00Zp1Z3JYlkDFpNQjvjXrE+mBwaXBcHEZ5blyXh7/doyubtBfko/DrJv6TyI
	 mtun9l39Jau41p06N+zeJMUoSmF4rHkjDUyWB/2JQMTxSt7BKZX49fNShEltOXmLoJHF6
	 9GEY2NrPgjERXkc+oAxE50OVlw2oFMOI44sPPV6UDGuDpPZXIynlOewF66eyRqZFTYgr4
	 8za9AwBgvlqOG1eDpQzr5khjiiua2laTvND9BBNX1APK6UKijcI6o0YqFEkZrOpE3ThM3
	 bAfKq6RoEeeOlZ6NNyu182fzYax4lDyLQ07tbcOxO/cXrXEu+gTm/ZwJjTj9VN0jp5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XXhUu2Rz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.44
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013044.outbound.protection.outlook.com [52.101.83.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CDD606A32E
	for <dmaengine@vger.kernel.org>; Tue,  1 Dec 2026 19:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11CDD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XXhUu2Rz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j5iP8dHD2H48huDa8cplQpJ4OBZqEVXwdOTsorSvjUtjYj3wlBO5cMcEo7HqQGMKywl8yceq7IygiPN5PpEHvaJWyzhxf10CjBkwr/yMsPS7cISBVGoaldKZWUMx2LOoIOK02hW5ggFWfP4zuR5wDkYthFk56CGvU3VIrZMF/aTkbt4f87PlKQ42nLmIIXbS7N2cCnePcHe6Vd6AAQeio//IsZ8ES83TgDNX2FLzArN8X8Nyn29ZNE1WN+SSUMjw0Rh/cYWu2jc0/jO+wux7dewj+Yrfca526QwchS2fjx3AZ0lFN9Gw21Nf5joC85qCxr8I1QAS5+JZt0ab0auC8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z0IJHw0crU6EIl+2uHNG0QVpUKcjxxHPQzZTbOPauNs=;
 b=uuq9nz5EmoWfawJshSBc3+ayrDXAK1as//i/eYi3Gj1GnpbYpcx1ayHylWYf0r+RpfDFuwMlR7rJXcwTBF/cK8a48LZN0I8kWzv+4poNhoQwLCfEwGgmFgOjREtTI2zDJD50a6sq2K2puSIyncWqhN/U2likU+nkE5PqA6MlH3FeCWuubSOGmehv0qbKXnTYc+BhlyNZhiULb2gmyYINGD45jE3O7QAlJRqQPL3Zm/E7sO0pSJKaemdhYRsnpulyuZr/xK1889BXrWIvMIE9uZ7h2fm1MG+Op3G+uF5tlGYxdhdzCdGU5xnW5fInnoFsOT2PUY6ETYyugV9JGXkvkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z0IJHw0crU6EIl+2uHNG0QVpUKcjxxHPQzZTbOPauNs=;
 b=XXhUu2Rzr9CVfBsE9ieAgt0+CBX5zQuPNOBE1wKT25GUDfJNb5pPT9FOGgI5wEVeGf7MbrQR19D0HrugazHzEp7ixQmNxGzSff6oWgbHABNM+yyi6dRvDLlT4f1Uhl5b/Wi2741z4UfObgygJBgL7SqgKXmi8GgL8wBtwzefJbDD6uyKL2pdQDspOvrz7rY6rTNxQN0PqD+LOFP8BuYerTd3t+yUQlr87HC1ttDii20bMVRlh+bLAk2/Z0gz1OPQ1Saa94pcEtynsBC6qMlo6AGfhZyyjDOrro8CznYFjTFZQkCZ/VIgrmmfEcF9RnDP0TM97ItsX2z+acSDyCKUUg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB10525.eurprd04.prod.outlook.com (2603:10a6:102:444::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 19:43:32 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 19:43:32 +0000
Date: Tue, 1 Dec 2026 13:43:25 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: dmaengine@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Nikita Shubin <nikita.shubin@maquefel.me>,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>
Subject: Re: [PATCH] dmaengine: ep93xx: Prevent unbinding the driver
Message-ID: <aw8jXTwSbTyKtKgT@SMW015318>
References: <20261201193041.1000995-1-alexander.sverdlin@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201193041.1000995-1-alexander.sverdlin@gmail.com>
X-ClientProxiedBy: PH7P221CA0036.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:33c::6) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB10525:EE_
X-MS-Office365-Filtering-Correlation-Id: b1f20ad5-8855-4a70-6d43-08df4fe361b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|19092799006|56012099006|11063799006|261022105027099003|10067099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	+n4ZMzbCbJX08mH1zQEdPIdqO1NZoxmbOVhw5p6+dTqtIKISKlO5hAJiPVpMZgstahAyNHtyUVWs7tI4SVoVG/AH/yTrAdFSPRH85NAyuWEjRcWS4h/uRn6juQw+Vswg6UWINP6xn/Y4oujZo6hHavcNbrepbKT3yvN9hos1s5Bnu6/3vDHiXgFNPgpopJc4Si/YyY8TxFwi31Ehic5SCJRahtjqemGJlGwT00opCSCje0Qp796K0wVE/sgQoiVcfUyMSM3i9zACXHWS8sUHNODL5TV/V78OjSEKVT9lSnl2xZXuEzq1qIyC0V/oNlqrbUy1p8KXNaKccpRN3zKFGC8zvpQc7z/2Lt6n/SYPYA3LGJD+3dN7ewJgCrKqwvv0E5faoKrMbo5oqZnJ+BZ2uD3gXv53tKvadsKQJjGOc/lTSbr6WPY1W5Sk7VLteUt8WRQ4EkwPziQRxye8iYFBI7Gw7s29XXrTk+qjAz7hFZxRsEZAEbwZq2JENkNjh2wdMk1nwGAPxxgBO0y2mVMUOs2cmXmbzBRyjuMwDKANSDGM2WuvVVe7SrntJtnE83n7vcOCnaGA1E31NUxU+vfj90f9fwQoOEEOsOLnKvmJoOdxgNavJ/BqyWpmIZwQ7JiCK+cxQGDC7KG5P0cqAev4B3KEYCKkjKD9EwFh+hYfR2E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(19092799006)(56012099006)(11063799006)(261022105027099003)(10067099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?M3CrQkMBudcQ/gN4i3t5WDR7r15Dkpj/qL1+ZxT+mJxOwFTw53FgeHjSB3mx?=
 =?us-ascii?Q?M8fuJtXl15L9MWP2IG6EV+Bshba4a1dLpFod6muHoTMJdLf19BY1OVZzzxyC?=
 =?us-ascii?Q?gF6iQ1zl0xHggr/n27EpHgD1iQaRctRTp5bNNOEMouUOGU4u8oVXgbW+yc5M?=
 =?us-ascii?Q?diJ1LL2urC17M3O3MJiveRdVJoet3GuGkWerkEyz5ixIeauUIHqvX+MbrbCT?=
 =?us-ascii?Q?EZkY8FKTHX5tftScg6TqRS4HURNKWySVtpWfIKuy7rT9X8venZKhaGOzI6zX?=
 =?us-ascii?Q?mKZZL4f63M3v8vXewIqzltCC243joRXUnD8LFlZGpDuti/QtVjQgrRrXskjI?=
 =?us-ascii?Q?mRVVmG78bb93mb9VyolaZtxfbk5EgERyy4LqyL+IJbbPMwRVfCM8CwzaPBDW?=
 =?us-ascii?Q?5QEBbKsYvxm8VsC7JR6N6DyTDZVLZ9n+1V4NqGyEEbBTHq0RFK12vqyjAMjs?=
 =?us-ascii?Q?EMkPM6P3aZipunqPTsJq3Jpb0xIUQkJY/g/OOft/bb46drvoBEMZBAJyebcf?=
 =?us-ascii?Q?AsM1ZijdYj5DxXfI0bYFYoufbbEHApLX0Rq6ZOz2RHPtkwFLmzlqCULF5HXo?=
 =?us-ascii?Q?T+vlHIwZby3vLINRZV3tADy6pr3cMbgofTbjQCQGOFePqykHSAYxFn3C6zDK?=
 =?us-ascii?Q?DfOW7UfeVnR3yVxayBajVQDW6Hzx8sR/QcfEFs4Td2pX4jZOfKoLmFkDpFjF?=
 =?us-ascii?Q?mq1Bvm6ZCeTLTX8jTC3D/nqZv5J6HME+vWfShdnUaIcpouuEzrNyq76bEK6M?=
 =?us-ascii?Q?M4oVvf5fZTZGu1JeoNEb7WyqgvEg3q+7KZINp7dyXBwTjY+erKYD902DVCSH?=
 =?us-ascii?Q?sWky7mpzaA+glXUE8/E3d/MtiKeafcKPh8Fgy7ntsUGjkbkZfdAYiPZNTRGl?=
 =?us-ascii?Q?sGRKl0myh0UnYTfbXepGqQiL0KVpILcURodf1DNhEiqRSqf3jqsbxFvOkMN3?=
 =?us-ascii?Q?DnMO5B3LEN2btMkXoJnjiOpFbXD3Dgoc9Qmq9yC4O33q8kitWvkaT492rYZh?=
 =?us-ascii?Q?OGHHxe+Eiv582PZ5Cllp9wZOE7Bn5rCa4POZhHX8Czfol0MpGKiCOG9mT12A?=
 =?us-ascii?Q?4rBKsQkQVjOkxtbenAVWKgFlUOU4/2yFwzkJDxi/O/m2e/6WCydKGYSAJYfL?=
 =?us-ascii?Q?AvdQ4yvsOHUBALTdoYmO0LUF8bn/wjnWn/sFvEDPmZWZuASvh2v8E1USIT1e?=
 =?us-ascii?Q?HPERlWy2fp1nMBatiRVfXEpYYuIy6cdxIha7Js39xq2TiK3g60qAh0GYhGXe?=
 =?us-ascii?Q?GaNJgDuSzROtYFiqzACG865FkhVIsLQTdGVZA/gyxbssxQ47KEp6B/Sm/Q4J?=
 =?us-ascii?Q?XZjEZA8/g+kUzdfY9KFZwgsYUb4Mf2PlbHRfyizc5E75w7pMhoysclU1r/rN?=
 =?us-ascii?Q?6ZlK1YzLXKPqmn1joW+akEF8A4/aMhyl6O86fxO//wrWGfKuJpd41pVXC4W0?=
 =?us-ascii?Q?hVxXPd7ow8yQpDTONKXhLA0IGuzBcBJXQ9mklQxjNe1Y2bzblEmc8kxDF8/y?=
 =?us-ascii?Q?9IgR6Vdd68wHYaz4lE8DjR5Kr6wSK7i7V+wTQ+sS0GF69X2/HiHL38I8V0kp?=
 =?us-ascii?Q?1SJmbr9X3ANfVNrhpCs47VejEYd3FjN73aRhTJpw1MqwsKhJUohy/FOmb4AN?=
 =?us-ascii?Q?OFcJYbgWSYw4xqAZsVf9TZ7H6C9Mr1wZ8zMrEEt789sSy8t9vGpBVboNTTli?=
 =?us-ascii?Q?cYMgHkT4kbuwBk61/yrF1dLxMuJj1II+NSX4kbI9etmJhf6//0niVNFyuxaq?=
 =?us-ascii?Q?vlnUfqSMV940k985wxDK8P8+RYKjFTK5UKQcy+yUJd5tjfdEp//N?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b1f20ad5-8855-4a70-6d43-08df4fe361b9
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:43:32.7668
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nKa8Pgm6G/IEFm9VA+0ZBn7JD7L9HRETF8cLdGk3DhukS92aPyQe3ucmQZf6TnZCzWmW3P+Yp4UUoL5P3QLpD1PFZSJMOgtQ7WzHDumErFJP0XsahAT43KjkPXMmiaF9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10525

On Tue, Dec 01, 2026 at 08:30:34PM +0100, Alexander Sverdlin wrote:
>
> The driver has no remove callback and relies on devres, which frees the
> devm allocated ep93xx_dma_engine, including the dma_device and all
> channels, on unbind, while consumers keep their channels after the unbind.
>
> The channel interrupts requested in ep93xx_dma_alloc_chan_resources() stay
> installed and the hardware may still be running a cyclic transfer, so the
> engine is used after free.
>
> Before the DT conversion, the driver was probed with
> platform_driver_probe(), which suppresses the bind/unbind attributes.
>
> EP93XX_DMA is bool, so sysfs is the only way to unbind it. Suppress the
> attributes again.
>
> Fixes: 2e7f55ce4302 ("dmaengine: cirrus: Convert to DT for Cirrus EP93xx")
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/ep93xx_dma.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/dma/ep93xx_dma.c b/drivers/dma/ep93xx_dma.c
> index dc11cf740edf..c5100770b154 100644
> --- a/drivers/dma/ep93xx_dma.c
> +++ b/drivers/dma/ep93xx_dma.c
> @@ -1575,6 +1575,7 @@ static struct platform_driver ep93xx_dma_driver = {
>         .driver         = {
>                 .name   = "ep93xx-dma",
>                 .of_match_table = ep93xx_dma_of_ids,
> +               .suppress_bind_attrs = true,
>         },
>         .probe          = ep93xx_dma_probe,
>  };
> --
> 2.56.0
>
