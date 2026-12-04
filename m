Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796405138;
	b=j+6AS62K2d1bEb2OP7zcz+0rEyAkxCZMdZNM/g37pQjXXMjuTyy9iVI1iGmRc37AZLyn
	 tRrXVs6vr7i/4YqsSdikOJkZh+hx7FvNndfzNfGn9fIHA1+mALMAlgcxa5vtvsgTCcr8w
	 x+qQUHl9jiHiBWYb9krEKlc4PAS0pHfR4fjgzsfkzmY3w3Gk0B0JYgYVdl+w5RGPBGII/
	 0yhYy1/Ylph22WVTEcHYs/Or3dWvPOtrdE7zet5mwRsgs4UJvrEMzt5e18P9vjjqeHwsi
	 wKdi8rzDbx46/BcE+vDrIvWXDd/F0U3kFw2TC4WEvjyyM9WDsfQldMqhu/WKonAogrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405138;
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
	bh=321zN6uJaFoX6lX5gXFNWoGhDSIYgFyBdjkTHnVkixk=;
	b=E7WyX4wHrUTPZXbLKfSYyWe2ScXd7UylOVJ9E48JoNR37V4vu90nC6rmhfqebk1NMHxI
	 41qtG6g81ItU8hLQnoVemYCkq1l2RcBFJdwh0cKMrw6r5Ve0c0n/kzNgt+o4dyD/xAoIl
	 lCbqvm7/3E8IhQ+v+qPgEZk5BkO9vIvT1AuAqa3EL8yFnToJEYpMqyQ8Dc7MgICMUSLpM
	 fHOq7K5ochmkTxTz+bqmawS9O+ibUvf37yUlbK2EfILEFtmLPEdT+ElqA9YJu1BHb6/+K
	 9QYW+D97v58uCJoMaWfDByvOvVgTCcFyqbWNJjx+6zrNCZJT8C83XMs8uJvLTiyA5Lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nH5992LX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.1
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010001.outbound.protection.outlook.com [52.101.84.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05672606A33C;
	Fri,  4 Dec 2026 17:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05672606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nH5992LX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NNWoqpfw2hGUY8sTvPpo/8tyCM/JeATl8UkJWEUC5SeLyfhzuacAUKkGwWww73U1mHQpoWTUhjm0vf1d/RX1XocJ5nX29OauvLcsLtmdxlm+bGqyhzh30bSqTP5fsomKKFHJtcI9OFBKp0hsvnzZQndE6qDoCmukZgMwwVAtu2KTkXfSsLQpTBqt/zuASkjwW534og63FemYol4otBg1jiwK7sbUv9Yat7Mjcv1j6v+AiEaXPznuqRdeSLvCz8imujF00YC6P6wI/EjhTtm+NR0UXIuaGEbsubMi3J2WZLByo895KtPe7kWjdzOaqHVdP6Q6qv3BkwxYPM0cAShlWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=321zN6uJaFoX6lX5gXFNWoGhDSIYgFyBdjkTHnVkixk=;
 b=mhLBOnoc5GkcaJME4T6lCCtbZsfts8a27s1UR8xoiWtRvUE+k/kidI52Ucp+6X5WhChjyPl5VqeyY2oayBpbnPspJyxZyTO+P4UMk4dH7nbbgMMEF14rliCc9IXBilAa/TiWZDD9Tx1Pa6wvb4nQo/PE9a7GQQy+m/AebaA5kNpobCo4AnK0f8FWxZc7e1kiYWC+eOSQrYXyvdWU76r9EwhyKqyO+QVlD5dePE8bqk+Snpjlq8L7jxef676rXXi7bHPY9VuWKdfO4KPPdGIK/ONnrZX1F0QVKpQHymTs2DLBnBm+4xwjYXtjzlZNWeHU6KiSuVHsYL+8SJ6kwsjkiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=321zN6uJaFoX6lX5gXFNWoGhDSIYgFyBdjkTHnVkixk=;
 b=nH5992LXt1JG+vfN3IfblgbQX7s31lc0IGsEAINL8y6Vc3n3zKGmWASYcqdRwIrRehGz3DY5lViCUiMyUGT3P3gbrrzB/WnZR23prJtpH9+qtTjQvKL76fz8ZYiARtEFne7DzQ3Ex0LhGC5ygS8HDveuLvMN4k6puXTRrQQk7zJYWOzsx9deMcvHFSX2yVWni0bAp38v8yKj3aIvuvGJdaUeuEB/59BuzoPRfUe7ULlm0VI0Lju9maDo5mV1AONOUUJufNwugdxjZJ7v/rBS2AZLt73CrWzbQ61idV4b5oHDzORk/TgXKVaBLITnqASTBxt5FTOr6MlLpuxzCZ3ZZA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM0PR04MB703637.eurprd04.prod.outlook.com (2603:10a6:20b:7f4::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 17:25:33 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 17:25:33 +0000
Date: Fri, 4 Dec 2026 11:25:20 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Golla Nagendra <nagendra.golla@amd.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Michael Tretter <m.tretter@pengutronix.de>,
	Harini Katakam <harini.katakam@amd.com>,
	Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Krzysztof Kozlowski <krzk@kernel.org>, dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, git@amd.com
Subject: Re: [PATCH v8 3/3] dmaengine: zynqmp_dma: Add per-channel reset
 support
Message-ID: <axL3gATGwRqWBBHJ@SMW015318>
References: <20261204-v7_reser_series_adma-v8-0-f160586a3b9c@amd.com>
 <20261204-v7_reser_series_adma-v8-3-f160586a3b9c@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-v7_reser_series_adma-v8-3-f160586a3b9c@amd.com>
X-ClientProxiedBy: PH0PR07CA0061.namprd07.prod.outlook.com
 (2603:10b6:510:f::6) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM0PR04MB703637:EE_
X-MS-Office365-Filtering-Correlation-Id: 18e044ee-683d-40c1-fa2c-08df522b99fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|19092799006|10067099003|56012099006|261102123227099003|261021123027099003|261028144727099003|261022105027099003|261026140227099003|261022075727099003|261021121427099003|261009223027099003|22082099003|4143699003|11063799006|6133799003|18002099003;
X-Microsoft-Antispam-Message-Info:
	sB5/ObZ053OPtWBvPXS9Sx8z3LlaqT7VNftPOlzdEuzlQQx3DVMzyyZspe5qhCdv3Gxj4GdFWHY/HE3wzOa9nCrUkz4LoHrbGRAjwzg3axuSmTXgDEoq/kC/G4LVBz+VEulxSX37Sy9P3rI9lHQKNT2JfRV3E38VH7b/M34geHHU9ayVM/bmRWj4vuYYUkCgIHh6pXgDYYtZiD6bLKXzv/Ap1Jw3DWVjOcwTfPpD+Ch4rASqzU6PPTgXLPexAPO9VaDKX0KM/5Z7i1Dv2n7v+bwI0Z5cc+PDmKjhH93FBHq25HPijCp2fcnzTuWbJ+MnOzULiGcYBeqEkBbqB5EoXTVrP4Xpm2gqwmtBKHvN1MhtTwuML41kAnHVhMQ/9gtqJBPBtppEctIbw+I19JPhvePt4TllX/T1hAXwg3fDmbPWqiEOx74P54T9c5Q/uVmcabt7HPVkts+tkCyB4nqBbS500Qs5Hby/co5sSbyYkt8qi97CxqofZiFpTfSgOHTHi0EzXmjmzGrDzPTrxOdfcFYzHYIFHGvcYPdwl2Mc/Rfa+ilP35TU+DvcjMgUB5qNhb1z1vnZQ/XPNvDiojWF+bmr0LyAkcMCT/Xl/wUoi46m3wWFLCJh8B40QyzuCgjUyw6ED49k4toMWhLQlPMeRD0yg6kNMOK/yobJd/VVxDk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(19092799006)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021121427099003)(261009223027099003)(22082099003)(4143699003)(11063799006)(6133799003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/TpZExBysBCF399DaOBZf5aBz2rqp/CpXPrLOK+YHVRlz0I6r/tZ6JAyiCyo?=
 =?us-ascii?Q?7R7W0JG3FO0L2W47/aULbj53kivxR1KDVvR3gdb8fSimRVA7rHPB8YbMn69H?=
 =?us-ascii?Q?iTdsi25B/L0aLPKPE/VLetcgnQ9QKNQQEq1DncgtnHtGUtV8cINjucb28MBm?=
 =?us-ascii?Q?T6vht9YlEgx+bfXEXvux8NPlWqtWqvZyirQy7blFdimxiKFc4OU8VAssnsop?=
 =?us-ascii?Q?WSQy4IB+kmZWTswdWIorGj8a741jmUYYmhD5mFMG1w62AcIsQWaDcBY6say0?=
 =?us-ascii?Q?glGO9HQgWW6OknTmUyBSql8vuWFwK7qcZydsvh7RiD3zG3rjwe03DPJ39iwF?=
 =?us-ascii?Q?XtGaqIDNH36rYI2/XdA6/rDMuSpCVrDprXtkvUJcX2IUsZlkoDH8VjqYRdlE?=
 =?us-ascii?Q?Cybt4My3S8m6k4uHlRxiyGVxn6RCVmPiKpZ68hegsbIblzIQOhG17TMxJzuf?=
 =?us-ascii?Q?Rq6go7japNzP/ghgkjql7e/OX6NTNWzQOJTiNFTfBSKHVNxZ+ilQHVahMYnT?=
 =?us-ascii?Q?isQ7AP0FwAdN7mKZPoPzLJBjYmiv1Oz8t8PB43BsNp0FbMxd0ENn7YYAHzRm?=
 =?us-ascii?Q?d33WcGIHtKc2ay9DVwGlq+IaYHHMaNcHE6yxTvZRuYzTGZmuv5FpmwNFdQjw?=
 =?us-ascii?Q?Xw4fW8bBv0onAAmWKBKiWZe9Mhfd/SGoBPxL1SjCb2OheQSf36NswsKKrvIL?=
 =?us-ascii?Q?QAvvJMc4pUPsu2cOeNB8Uec0ggnxPbdQ1Ld3LssN29upaBKV547QOff8sJZJ?=
 =?us-ascii?Q?ZxULikyd6MCfzhrCz2HiU0puozvqUamDF6LShW9UxbkgsXznPDgLX6XyO2jV?=
 =?us-ascii?Q?Zo68shQm9BqelG03niqT6YNl+OKki0JPK38834fQr3QJ8hPOaqFXj8Er67GC?=
 =?us-ascii?Q?CgXfXvCsciKJla3yf3rJfKH/IGWrWG3xzHU1+kskYpVyRRQUnheL+GZImNiF?=
 =?us-ascii?Q?NiQI/VsTchNy4U1Ow5C0x4cxrWep5isZmZlOwK1KX0BjAAhqs3OowltR9Rzv?=
 =?us-ascii?Q?+oXVQ0qHVmTP0V5WklwyJ8La89i5et10iyBfgLITdH2+MBBuE5v0f7Boo5zb?=
 =?us-ascii?Q?rE0YvkvvFZBQYoG5ZCeL1cSSA+LU3WJvJizfShK6svP41Prc8l8xh2l5ggwp?=
 =?us-ascii?Q?SvJDMyJtz7mpdX4zxEdp+fft58THJ+TbFWxRHN/+rGivfTIvT2HvWAVfY97w?=
 =?us-ascii?Q?3KRFRMfFB0TnHne6ykuUB8aJ9y+2SIbgzmORJG48XNlGdtvE1gmDZ7yIbqhP?=
 =?us-ascii?Q?B8VhO6uIiXQb3o0k31tSChlkUF9gn1JFSQp5pb+90+Ljj5FvEtMYWfzAT+yn?=
 =?us-ascii?Q?kfjBouLyrfgQjx6bUEKmqkiQDtihggvoFv0cSzu/76BMDZP0MuRSt4AVPBRH?=
 =?us-ascii?Q?j2ElSLwc+voIqjJBy6hNP26gEFjflijz9MFPzVT753epS173by1iCM/XuspD?=
 =?us-ascii?Q?Xakxyf5PLld1T91yNJSLxaAdCuPn4sh7MJrpN6+z0/3P2fdbvwgecpJkBxI2?=
 =?us-ascii?Q?hQckqXK/0po9UzwcpvFSBMPM5AuKibygNSY68yRs88GItYREHnnvtFGJEwGX?=
 =?us-ascii?Q?vbsVSba/YBhcNu6K2lyl+9w+P7RaDK2I/KYpwvK/nACyf0r5/aqNTdZ4c1sK?=
 =?us-ascii?Q?pid50li43vDOQ//J3cytsmGf5fHesg3UOuFZLp+/N9u9eluP9zre/Tj0LXXv?=
 =?us-ascii?Q?plceyqRYKAFmvWUcCPPYhmaI5kW748MljzCsZVFQCFj6yUZ8qdOnmxee6spj?=
 =?us-ascii?Q?08IaDKtCISfwXb+13VMrJdBeegeHTvwnD+LZjxcBXV8x0pLmjnSZ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 18e044ee-683d-40c1-fa2c-08df522b99fa
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:25:33.2610
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x2/ptAXbBkYIahqTzVYE8FpisW+BTAoQN8f+dnma6ur3o/9AxaYsQrPzaaABboQSu2kKcqCh16B6w5KyNQBIJCowO477aH9V3DOb4Qmyo9y4XHMl2tO/ga+ADEHr3+Rb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB703637

On Fri, Dec 04, 2026 at 02:28:20PM +0530, Golla Nagendra wrote:
> Versal Gen2 and Versal Net expose a dedicated reset line per ZDMA
> channel. Trigger a reset pulse during probe using
> device_reset_optional().
>
> The binding requires resets for Versal Gen2 and Versal Net and forbids
> them for the legacy xlnx,zynqmp-dma-1.0 compatible. Since the same probe
> path serves all three, use device_reset_optional() to reset the channel
> when a reset is described while allowing legacy devices to continue
> probing.
>
> Remove the generic dev_err_probe() from the zynqmp_dma_probe()
> channel-probe failure path to avoid duplicate error reporting and to
> preserve the original deferred-probe reason set at the actual failure
> site in zynqmp_dma_chan_probe().

Use new patch to fix this problem, which is not related with reset.

>
> Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
> ---
>  drivers/dma/xilinx/zynqmp_dma.c | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
> index 3b7dfa53f972..044e853f7724 100644
> --- a/drivers/dma/xilinx/zynqmp_dma.c
> +++ b/drivers/dma/xilinx/zynqmp_dma.c
> @@ -19,6 +19,7 @@
>  #include <linux/clk.h>
>  #include <linux/io-64-nonatomic-lo-hi.h>
>  #include <linux/pm_runtime.h>
> +#include <linux/reset.h>
>
>  #include "../dmaengine.h"
>
> @@ -930,6 +931,11 @@ static int zynqmp_dma_chan_probe(struct zynqmp_dma_device *zdev,
>  	if (IS_ERR(chan->regs))
>  		return PTR_ERR(chan->regs);
>
> +	err = device_reset_optional(&pdev->dev);
> +	if (err)
> +		return dev_err_probe(&pdev->dev, err,
> +					     "failed to reset channel\n");


				     align to previous line &

Frank


> +
>  	chan->bus_width = ZYNQMP_DMA_BUS_WIDTH_64;
>  	chan->dst_burst_len = ZYNQMP_DMA_MAX_DST_BURST_LEN;
>  	chan->src_burst_len = ZYNQMP_DMA_MAX_SRC_BURST_LEN;
> @@ -1140,10 +1146,8 @@ static int zynqmp_dma_probe(struct platform_device *pdev)
>  	}
>
>  	ret = zynqmp_dma_chan_probe(zdev, pdev);
> -	if (ret) {
> -		dev_err_probe(&pdev->dev, ret, "Probing channel failed\n");
> +	if (ret)
>  		goto free_chan_resources;
> -	}
>
>  	p->dst_addr_widths = BIT(zdev->chan->bus_width / 8);
>  	p->src_addr_widths = BIT(zdev->chan->bus_width / 8);
>
> --
> 2.43.7
>
