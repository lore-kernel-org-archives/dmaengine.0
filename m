Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265251;
	b=iVIksnGIggX3mqWjvF4tkLZ3mbM01PWpVf0zhQUSZnOejv7kdvVq6gLEEI0a1XWxZ9jj
	 hirvn3WGxTiqB8o0kLyscVWw+yd6P6qp0y0Qp9HE7SnRwI3HvqSYWKQldoAzxKjJFs0ae
	 8IZNWSZq1xLYKCMOh8/DSAS7SnX/H9+lJfCsJyIOf0r4mDSvlbeIxiY0RY3MzaDjMthXw
	 yNj8by68z9wV8V2cuX9Q6Ye1z98DIxwE9OUEA96rOXsKI1ahSM0INL7O+KoPqLPjdpGZE
	 8uITZ4CwYCjeyRd48xTXoTK8Hx2QuHr7C0787TIveQDSvffAFW9b3klX2d+EYA39uFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265251;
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
	bh=lm6F2zD7Yz/DbcXEQV+J1exLUiUJhnE6aVhycZTsVAU=;
	b=jvrQShJp71FwDX2WPk8Jet1BchqEzd30PPg4pzLQ0SlkAcyrahbk+24Zrj6rQgDndV41
	 gk9qhFks4DqQvUhA3sDskeMswOl/8ZVRHDj8rJHF0L0/4qEG7oYayAj3F/qIUhCS8RIYh
	 US74lj164p1G6j0qPbHOiNitrZD1IXWUOJEKaepaJynkdEbWwe2n4aea66vzMysU5RdcH
	 7yY0jVlsFh9+n1nQUG3Gqiymubg58ZzX2TXW0crjRmmBNnhMwXQaAJJApe33ReZI+k3uM
	 XLQO/XBoh2LZSX3Dj1qok6GTgIPsK8sJtk2ijEVl4L4vuWaNjpqMH3z+z962N4oocPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oa4izTiG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.20
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013020.outbound.protection.outlook.com [40.107.162.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA3C606A31D;
	Mon, 14 Dec 2026 16:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oa4izTiG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fwMpnR5Ayi3iEt3ZHf9N82280qBbM2X2T7xArqPGDzXZonG4lIoR//GsgEc2oEoebuaVNERwH0TrhN7D6ArA+ev31AsASJ+pr/9hu/O0pIGnK6VI7pKFyZaTnmXPuM+tIxhAkT0jGPJsq9D0fJ+F7rC+FVq6b7sjiM3GrWO85gw4LNetW/3z5AaZOs3FLAcmgbNKIoNnHq99zovdTSDynl3zxcA02tYiGW3o60UrIXxpztXu/7IBt+2Yi598Tv3/jp2/9NnVtHIfTKh3ozeSaZMeZvjRGAS4Szfw4zfJkSihJ33HmSy0zVfWWpzJDN5+5x/PRJnXWfxq68bcB4JEUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lm6F2zD7Yz/DbcXEQV+J1exLUiUJhnE6aVhycZTsVAU=;
 b=n3wdLcSqYFmAu5VnAibWDiQI1yTwVzkxB46TWVaViUErysxZKH3CwUbkqCQqsjXplPdPJM74e2GXmlgVQ+lWV083joGx9oPO+9g42mYodVB8BdahVd6zD+Zh8LXTE1EdbnkHVAJ0HDLnDjVy9NCt2f8KPb0VmuXM1cYWshiT06sqUUbJtZ6Myqgml/pxT0xGDtqaaEHLKEX8lIYje55c8bwAoWjzPpI4YKbObUUwFTvbeXWuo5nh7bDw/pflNL/FdCQXYE3FKy1U4IRTeV7GEc1zKgWMefiOOl6rlLmfjNMux1RxYIP233R0HVklRpKE1OvZ/sIq5bQ0p+OUdRPVbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lm6F2zD7Yz/DbcXEQV+J1exLUiUJhnE6aVhycZTsVAU=;
 b=oa4izTiG8yHaGoYykUvl4e32NEyChN8HBa6GzxNDPQeHQ/5EK7K7eA8sjGQpEF3cgZv8q8gDDgIeKQr9b7SykXlSVjitqMS3y0KtiGeZ+z6aMNUCulGrkJMV2uQeI/hbWf1aIVsRVfV5FNX6M29iD6nmgpKSW31BqxJoYjQTRZz9sdPw+yumXui11HH26Ot3eLA9lMZiFEB8VQQ1YKFsXGxhY4zisHH1wCrqrgAyBmCr496lyNNptaIdecno/aW5zpSWXgpVg96TS2zpKrZlC9TgKtgiaSnTUrnsVyqZemGW77+4QLhnbM0quj/nCwP2FjdMH48UE5E1bKo4tzhp3Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB11406.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 16:20:48 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:20:48 +0000
Date: Mon, 14 Dec 2026 10:20:38 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jelly Jia <jelly.jia@cixtech.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
	devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 08/15] dmaengine: arm-dma350: Order includes
Message-ID: <ayAXVhFbUiLmLtNS@SMW015318>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
 <20261214105632.1938335-9-jelly.jia@cixtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214105632.1938335-9-jelly.jia@cixtech.com>
X-ClientProxiedBy: PH8P220CA0002.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:345::6) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB11406:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8563f377-8036-44a3-9380-5d11b0cef932
request-id: bd86ca86-5127-44c1-2cb4-08df59fe366b
X-MS-Office365-Filtering-Correlation-Id: bd86ca86-5127-44c1-2cb4-08df59fe366b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|19092799006|366016|23010399003|10067099003|56012099006|261102123227099003|261009223027099003|261021121427099003|261022075727099003|261021123027099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	7iwxeyFI7jALuP3QMGI9Or6gWiZnDvwi8IKQqae1LmZzYvGeCZGT2V3TTmGnsnaZj9abrkJuYSMZCwie84okiitZKz83P8ZUED516TwU93y9t7ibiNuSnq2Zl3lydg7H1JK/e6kvcaDF7yTeCTSTe93xDUfTo+Y8Yxyew/NLjW1lkSRCd3lSbMMa+7VUBl/6rLMsJATgMYBnhofGEbh+CkPMGqmuKSBacS3T+m46B/FLcVvuQsIdjCdpL+nT/iZkr5NkyO3cLT132NtSCufZb8VPK5u/fAWorSeh72e7LOeMUzSpoFBsXLjTOJCdrM85xudyFoO7C/0MKRT39de+5sHDkwkplc3xYsc/ECaNHKmmzhNv8yOhD0URTQNq2Txx8j6vx6k68Zw7pKOjgo+V6VF3hqaPxK1MYFVuTtJT53s63ZsdqGFejxKlNxT5/2/e8FLNUp8EinsmwLs8w0RrSU2gBL51Jyt3kmp5vhvcHkoUDg3s/4aecz0FMYcpQk6xQRggvqatsgTvZfyt/ABYd/ybmXstSnFFFW+w9eyokc4rIHCHsM1ppvPVJvODsd4JKdJdOcKVaoH0slMHceWnzQQBUg5DWTUda1FIXsjKisttZlAJWwxhCS8brLXimE04
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(19092799006)(366016)(23010399003)(10067099003)(56012099006)(261102123227099003)(261009223027099003)(261021121427099003)(261022075727099003)(261021123027099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ne5Lmn9gHhCTTJmdum3xL1K4V1in1Kk102oeft4xKHd+La0j5Y0N1alB/Ait?=
 =?us-ascii?Q?HmPSKge4CPOLf8yC4AV71R9oH3fyTCNFtY/zY9OvnZRoD1GKtev8FgPaG/Fk?=
 =?us-ascii?Q?3UfxWedIHI9thM7TjlXLfzLFb1MtVceOwnjUbCzV6BNg0Sqmqo2gOwIf9HEt?=
 =?us-ascii?Q?cOcc7maif+R8qZn10cKpI9cB9+E3HjaKjPWTXYQNui+vJMIYa6WDA/78AdnL?=
 =?us-ascii?Q?Zwx8A05o0OS+4iO5WeC2glgb5aRAkhxI2eN6WJ8k0Q7ZZzTeZ6pNw8xfm3oh?=
 =?us-ascii?Q?9nMgLekC8TLvkSf010RC8iT4/XC3obZERemxzgzjp6PoAg1N44t+PEUBhRif?=
 =?us-ascii?Q?u/zUnOpOMbfIAF+wy2nPq+ve7YGuycbxVsv0W0K/g6B07Vgb+DaPVouH0UrL?=
 =?us-ascii?Q?CcmhqioNPLci/GvFnTtd9nX3jpC3ADv49sxn7aWrTChTEKvNF9JENEpD6Mm0?=
 =?us-ascii?Q?ewja9iH3LBs9FMSa9R2GaCN56bqcuAYMMDa2Uv/87QdKPz0tRoqa35t+zlH/?=
 =?us-ascii?Q?j0UzpMY6ShSwgnh/sSyQwSvyc126H+8xzZhF7pL/Z0spIfq04Pj8FRQI4BIl?=
 =?us-ascii?Q?gpvzjFxtL5gNZVmhSYWd3ZOkyfL/WeAtRs6HSkuw5XVL3aSS5JO3tmmcVBbw?=
 =?us-ascii?Q?HIaqnAMgWvUzRNpqZ0QJcZJemgImnk4pWJiQGFXwazpN2XkiioW8qfA9DZlT?=
 =?us-ascii?Q?uyxiS75roB5aIPxYhvTH9YCRdS9vSXxdvN4+VHa54+PoQ1bVUaIvcSQv44KL?=
 =?us-ascii?Q?cpQHZ53Umxh0iQIgKchqimnRyj+dfFi+xJF9TOrK9xogLvdEODvYWttVIgOR?=
 =?us-ascii?Q?iPOVbys7BkzApTwDqhr7Y6Eekhdf8c3XclxilWRiGGUGoY8dmEF2OO40e3sd?=
 =?us-ascii?Q?nLzPLUx+a8bhCThEzJPPZMMylASfHypKqriL+AkMncI/XK8Jtq9nCrwHEMeC?=
 =?us-ascii?Q?hhuTOI+deGfyl/eCdleC3aIeb1Jgx2GYpPIRTxvamfwTncFEs51UtemmFzlF?=
 =?us-ascii?Q?OmuN+97YI29bcdEOKv5L5VzNuM2QPw55ypnQxvkNohg5/7dlohKI+/6VBd0M?=
 =?us-ascii?Q?EubxOVPIT3Hr8uO/JHkskmbBAroGqAZefvLgN5PoI/BcN9TbghZZBEOOlyXx?=
 =?us-ascii?Q?5kfzWM/U28YY2V2aIQRmiXQ10rLquMJV7ORJnNiSN19CIXyn806wCL47U/MB?=
 =?us-ascii?Q?uU0S0wwfG9F4n4etBQGlQX6cLYgOQx/9Vm5fpft5eDX6l7/rbIwNs4EgKy6x?=
 =?us-ascii?Q?o+PNd/94Di+GWiPqWc6294CovzPM4msx/kv6qbUSJ3r8ejBVtCLWAYslvm8k?=
 =?us-ascii?Q?/2TUiE/SJc34mRveltDQ8DbEygaQ2WmIQfI9Si5SMZ/Xx/e5wh9OSpmhmROo?=
 =?us-ascii?Q?Ax4sKoijNs7Wfx/tvuol/U0x7YpjoV6Di0usIZ7BLGJTSCs8UNqEyqhh8g6+?=
 =?us-ascii?Q?pmHVe1JplBMi7JKbn5dpz3WaI/WEUGvQfa4kxCMv3rmo+B7IwPRB+kpcD9Bi?=
 =?us-ascii?Q?D2Au48iCaESkB6GjYOhzk+75aQ02mwPy+maSrFcNbqcto9h1K0dRAXLg+EtD?=
 =?us-ascii?Q?ho1w4LZrUNimjaclKUwPyaP/WkXoMFNQV8/T46/nyNX+pYOJCOXwONtRM2P/?=
 =?us-ascii?Q?n86Q+TnR+LtKdBEzfyOnnWs/GqzA/l4OyZZhSjqQp+W2WErnY9F1nPgsKluP?=
 =?us-ascii?Q?Ip9fOYFFUVOmotiffoNHRr0km2R0Lhq4TdwBOkqXZ+jWhgsDP0X5m1ROB3dW?=
 =?us-ascii?Q?QpPYy3B4C3pxNPjg7hLXGYosUTwswTopXk9loouW37dh71N7xZ1O?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bd86ca86-5127-44c1-2cb4-08df59fe366b
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:20:48.2121
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LoRvQoLtOgzRvfeFMsOAPrH48VrpVFrvlmMZ3iY4k5HF78FMaJx/yLDnT46jJN7xpswvNDPufb78NfugYrctY8Nc6iazhVCIxBi7eIrCpf6iIEnpKDJDFUqxswScKHON
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB11406

On Mon, Dec 14, 2026 at 06:56:25PM +0800, Jelly Jia wrote:
> From: Jelly Jia <Jelly.Jia@cixtech.com>
>
> Sort the existing includes alphabetically.
>
> Link: https://lore.kernel.org/axMZG43wX_tu2Qu7@SMW015318/
> Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/arm-dma350.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index 1dae0f104a76..a273c41053ff 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -3,12 +3,12 @@
>  // Arm DMA-350 driver
>
>  #include <linux/bitfield.h>
> -#include <linux/dmaengine.h>
>  #include <linux/dma-mapping.h>
> +#include <linux/dmaengine.h>
>  #include <linux/io.h>
>  #include <linux/iopoll.h>
> -#include <linux/of.h>
>  #include <linux/module.h>
> +#include <linux/of.h>
>  #include <linux/platform_device.h>
>
>  #include "dmaengine.h"
> --
> 2.54.0
>
