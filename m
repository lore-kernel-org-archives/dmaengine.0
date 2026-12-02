Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796251649;
	b=kG4JknWavzyx07pne1PNOydxpvOR2gkpdhxrRRs1V2nvT/Ml8Fsk7B3UWFP0F629wYeJ
	 dAM/cGuNNJXthOAKUrojwtno7oeiapHwHmYRWBQY+jzrJAEkpxY054xSzLz9MtfpUf5wg
	 UXtTyXhP3ho35MoJCvHEOoOE2cUBF/txF5iOLQdpf2PTOMlHHPxa9C1oGCVs0GCy/WtaH
	 NzbyYVfHjsh7Z1J8vznJpr7iTt5dWddF+4bBWSGFNC8VuSilSADCc2TS0ayJoTbQCJ3rp
	 grl6yc9PivP2lYQXnvnWbWyCgd65wBVr3t+1fH23fTezUGa7MOX+zlwn2hGvTF75GkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251649;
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
	bh=0W6KnAlrzh64r4V3rk3OUG5QpFYFqzEcrHczCruSiWI=;
	b=pBClVl3AT5JtbUOze/aM6yP2h85uVaJovAFIysrKf/XK65xCu8nhNDwvuASXsjE6S5E9
	 ZoLpsELgwEITMmJzOTKVI1GSj8IBeL4QF8rxHXTHF5vpjQ+Bz2QnOL+k7xg19m7JbJfH5
	 Rj9m7rvIBrfLxvg7RMeQsF0jEajs2+BE1J0ng9a0vC5ZX+oFqCa9Y1n47YFLkXSIVzu3Z
	 ABuyG0TwjHMfDUzTG+fT/+i1/Kdca/re3z+5xJe8EMqTdcvfM91hDPBWev2iKjtvWNJeJ
	 P6EO6GvBLBTe9s4wIvrOF1hj3uJL5lxS8H6E0I/XBigNXwVGwW+BgxO58UfGNblqQXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EvYnw1hU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.38
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010038.outbound.protection.outlook.com [52.101.84.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5020D606A322;
	Wed,  2 Dec 2026 22:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5020D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EvYnw1hU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rge80TkGK5dAoSIoUqrdhdDsCBv6IP0LMRQESXh1sF2CTZTJcsw7QgL6Q0LpXcJhohgMFk3pT6qK8uKpuTZE0SpYh2McnAbeTxsPbTlyacVoiVx34JjWUWeEf2vh6iGzZUtbfydOaTi4yPa5nfYGFIDgQNyaTzHnU+09DcZwSGNsKJYf+BGMspwkzqG7XvuHqfynf9zo0HLIFoO6mzr4auToUEsrP4EYw4xDBzMtDvy5qLkxLMir7hBdEyfuImypAem4PE3xgUBRLIRiehKOr50msncrdTVNlACUWxadMJHXr18AZcmW5ANYWvC3YyvXdm/u09o+VP4JugbpKD/9dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0W6KnAlrzh64r4V3rk3OUG5QpFYFqzEcrHczCruSiWI=;
 b=X3gYXyUI4Pc5/I+RJfk1NHpMKz+sjvC0vlU0GigNOZK5XH0cuGVfRe4J5dyi0vYp3PPLEMezh6tbtLRaMcIWcJJcnfxY/w2/btpQf/YTM2Psn37IdOh8/h01PUi4AjQiNxW7O1l4CdecLnJd74Y4S9i+rXwZXRcnJbEih1ybp5H+C1rpL/w2DtlEnsnPcMxXZ+Ngcpxal8vmjt2D12xzWhlxkfgZToCkjwVrGG+egyBQnrbnncxBgQEHELeLShAJi2R1iOuKQf5RB1ajsWTb7rhQfRKJJO7U6zxjUiyLWfQjbxL8IrPq3T1+Qk89RoKLe8sO2slMG2yHtur9mXde1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0W6KnAlrzh64r4V3rk3OUG5QpFYFqzEcrHczCruSiWI=;
 b=EvYnw1hUdIw1o0sWcwgQHci73jEBjrnU7QggYsP7MCi/daxN9z+q8p8BIvYytWaK/s3yBrWFcl4tqXf2w55+NKPvAT540yaRvdCiQv5ChdidomKQSq9sBdAbBDjPOEgj08S4MZMH9KSJVvekKuu8cLuRSNjKvfQViDlmbtEtDZEIaEA0wOv2/3bNW+W+nLl5lv2xyFdV64wa0YSaD8O/ngvGqzEYfWly8dsEmhhVa5RHE8HKjjkJ1CiK/kdzuAzRwHzE2OEivk1Iu9hWxbW0JMJOVXGmGTdT9MZoSgXajJQBW9GWktnEvkQvc9Kingtmjd4eKLJTyAz9KlAsdR2pDg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB11616.eurprd04.prod.outlook.com (2603:10a6:800:302::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:47:26 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:47:26 +0000
Date: Wed, 2 Dec 2026 16:47:16 -0600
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
Subject: Re: [PATCH v4 03/28] dmaengine: bcm2835: Add support for per-channel
 flags
Message-ID: <axCf9IogBzDNSFtv@SMW015318>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-4-andrea.porta@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-4-andrea.porta@suse.com>
X-ClientProxiedBy: CPBP307CA0001.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::11) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB11616:EE_
X-MS-Office365-Filtering-Correlation-Id: 4fa0d1fa-282c-4d9b-e09c-08df50c63c66
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|7416014|376014|23010399003|366016|4143699003|22082099003|18002099003|261009223027099003|261021121427099003|10067099003|11063799006|56012099006|261028144727099003|261026130827099003|261021133027099003|261026121527099003|261102123227099003|261022115727099003|261021123027099003|261022075727099003|261026140227099003|261021130227099003|261021135927099003|261022113327099003|261022105027099003|261026135527099003;
X-Microsoft-Antispam-Message-Info:
	1bPKF8q3QFZ7Fc2nmjmyBuR78hqTn6+Uo7qpYbeF3klyvecT+sK/JtwL+Il6dVn7jDwZVS2Wm9le63UV9+BNz5HiSXJUediHJU1bbQ4IIVAk2ZhhKFlBGF0kMvNceiK02iUcNCcSQdpJeSITkkAxK10qfywm09o9F5C2HX+pS2TEvc676eu1RoNlT2jZutYccFpzB7oGMDlToXLtdTpwOIMMq+PFSmrmF8iN/h3stPW9eDwHRKAkkEQgijtw8ihnmcLzTbGuo7wjwLzVkv9Iue/lneKIagKNWEoht23v76rHZkUH6ZCBv7yrcykI3KrtdcxJ+Iaw9/uzCdDcchoIjAlm+ddgYkZ3qI9jWgcF5xccVYRjgYcTzWrdjuugjCa94harU5lkgNIWDph5tpABsvSvzz4zjhKvb+LObEZMuh3X93y4k0EZFvbazGtBeBEcR3trkekudxMWz+RIYW78b2dyAFOcr+rRJCg7FCQQsq9HzEfmnEu2idQFTBD9GJ8bYdH5pu2e24YUvZtyt7wFiyaHYa3+eZ/wo7+ayL2ocoP7zDTYYKJyDMtjSytaDKKdSMjqloF+IkAqgpLXNOGIzrjSQlXzvfeoRyK8A1+RyeRl1Ac9R5rwy1oIgdULaG3zQ5L0Cy5qBhptwReYbU35TFolYbwQiGaSpeWC0Kt85L8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(7416014)(376014)(23010399003)(366016)(4143699003)(22082099003)(18002099003)(261009223027099003)(261021121427099003)(10067099003)(11063799006)(56012099006)(261028144727099003)(261026130827099003)(261021133027099003)(261026121527099003)(261102123227099003)(261022115727099003)(261021123027099003)(261022075727099003)(261026140227099003)(261021130227099003)(261021135927099003)(261022113327099003)(261022105027099003)(261026135527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xBK4rHv08W70SuwFyu7HUC8aZzLHdK7WGJlWUpQlezIMBSabsZviLzlOXJET?=
 =?us-ascii?Q?/CWfCPE+uWNPzDyFuziVZWK+YoTseeZDcslj3TTX+Z4GdkLbu52CBKkTB7G5?=
 =?us-ascii?Q?fs2AgADCD5LPuBkOpN7jg7BSJui8N0T2trfiHdRA3lfGEIl9KZw09FdinnEC?=
 =?us-ascii?Q?9n2HTUNKzVv77d4qRGupMyag+5wlrbBXaph6av8icxuBRQHKaqwsj2tOJCCV?=
 =?us-ascii?Q?PQMEVAHB0TZl1MRXNe7X9dNGHy2jLQnGPvaFnjJqtBTfQ+gWm+MXrREqNp1C?=
 =?us-ascii?Q?GQBD9NcVv43zbaE4yMaM9GEmOryEn8W5lyN6iBG+3iMT1PEAg2QaChrMRohg?=
 =?us-ascii?Q?Nlavpm3T1K4TBw92SBgLi9YMwnJWj2snTbeZAtNPI6uMWpFeZINtyyA6TuPC?=
 =?us-ascii?Q?pb4R19B4Q2n+XgN+XqMZZvPDav16M62uull2GVNegJ+Re/h2joeuzVyEYGp0?=
 =?us-ascii?Q?RlEnnneZrlUQQgnvBdShlezoS4TUYxFnZKHc2Hwxfp83b34fWMrUAnIMm3OX?=
 =?us-ascii?Q?AfAX6MI+3+ijGC3MpuZeAijwjDnq5foolmEKpoFyburzfZZtszJcKFy7zXzq?=
 =?us-ascii?Q?sLT9Pa+XwhfQwwuTvfLh5KHSTrhsrpzTZgm26kGA/HwcF5+MQ3Us4COGGV+l?=
 =?us-ascii?Q?2ASweE0mR+Ie5SS7AG/qrQNuiQgyq6/izxkQLsj6iVIHzt7Fxni4ga99Opqu?=
 =?us-ascii?Q?e5kIGgrXZfhny9/Sfmiey7WgqI0GyhnzLWbHS4jbf+oPxSoHwWtnv+44FmJ/?=
 =?us-ascii?Q?kVM9hflN1n/smtdRVMj0gbBRL6y73Ux4DWQ/uVNrpW8pDgVL2aqxeVAejSPO?=
 =?us-ascii?Q?pMsvT+G2vLSUGy00gdN7cdz+KZPz1T9tABqI41QGMfvomKvnOnrFQGCvX23I?=
 =?us-ascii?Q?bVJmqECV3CcKgjy4zeKKy9XvvJE61UcjlqxunLBU60tcfhxvWAZhvm/KIOID?=
 =?us-ascii?Q?lYKkmy0RmiOmCVF1B9arJ/zfSoUFXB6USZwR7+rdkJPIg4G8+R5l3kni1Rnq?=
 =?us-ascii?Q?dtPuzR9lXrFestXjXq0Fq4IW0ZBFksquDLbn1/WRbuF9x4oDhfcH60xO82/g?=
 =?us-ascii?Q?gQYEEqR1lLN4AWe6NI0jlmiCKFpvCUqy/k01TKpH3XTRTUkuEPYDXHaS2hR0?=
 =?us-ascii?Q?4EqUkwvaol0SRI7Zs9ylU5Vj5bCbuUz9pD90hqKcFzNyM6zMvL76bPsyZvm2?=
 =?us-ascii?Q?DlpdFOWPlV963YLPdQIg0AZvVEFB0yfQOP2SvQjTTLC0OiKgHZU5/HdJ6u7u?=
 =?us-ascii?Q?PIByTB+Ke7d3l91Wv2oyLUD5Wl5pvgXMYPWRGHF6MEtOdBsfM3j2iettVMTo?=
 =?us-ascii?Q?07Urh8xvV0ZXvcLN1S7lTFGXaydKzIiVcNTt8IahcO+UlAO980iYWQOhwLdu?=
 =?us-ascii?Q?xSCGGfr9wtN3ULEEHz+NYdJqELji/Edr/Q4sKat2FeB289zG4Z4l8+6/UoyH?=
 =?us-ascii?Q?QQo9wfzVYS+oEzWz/vhQD7o8MLvXZxW0owG31yJH2mKgUtn541ZFTouwnP7X?=
 =?us-ascii?Q?SMm5u5Yraw+i7SvOPiB3FwxCnHOQzeer5I9sp7ojIgMZR7UHF0kQXY+J8bQ3?=
 =?us-ascii?Q?FRXwZ6rL4Fx7dWLPMbcpTXvbOHVYOXsilT9Z4SH8beoHYbRX9SKi3jkvIIyj?=
 =?us-ascii?Q?zZwVL2s/g5t8ioUiFS4jayFjriPiae30g4TCkpzfMryoVyUKpbmUQBigWqiH?=
 =?us-ascii?Q?ru64qCq42G7ZlLnNP4vVydrVrtCH+DGr37TPEQYSZsMtpHvGgXZRG/8jS35N?=
 =?us-ascii?Q?eNCMTbRhQ43q2yC1fyhzIodgGBlElHS9RMhPD7dU7xWNG/y9geJB?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fa0d1fa-282c-4d9b-e09c-08df50c63c66
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:47:26.0276
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KOyphLa2zDiZNRSQlJ509Hqwdc/XWL4AySyiwF3XmELjJ/+NAHDHczsP11GHznrJSPIGH/OWRGYqdbWFlBuQUQy7MvugdJBdnAl/TM1PsNbTB173pSs4HmsvXswDa40B
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11616

On Fri, Nov 27, 2026 at 01:21:53PM +0100, Andrea della Porta wrote:
> From: Phil Elwell <phil@raspberrypi.org>
>
> Add the ability to interpret the high bits of the dreq specifier as
> flags to be included in the DMA_CS register: the AXI priority and panic
> priority (used e.g. by the HDMI audio channels to keep the MAI FIFO fed),
> the wait for outstanding writes before signalling completion and the
> DISDEBUG flag. The original motivation for this change was the ability
> to set the DISDEBUG flag for SD card transfers to avoid corruption when
> using the VPU debugger.
>
> The flags occupy the same bits as the corresponding fields of the CS
> register, so they only need to be masked.
>
> Since the flags now affect every transfer issued on the channel, clear
> the dreq when the channel is released, so that a later user requesting
> the channel by capability (e.g. for memcpy) does not inherit the flags
> of the previous DT client.
>
> Signed-off-by: Phil Elwell <phil@raspberrypi.org>
> Co-developed-by: Andrea della Porta <andrea.porta@suse.com>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/bcm2835-dma.c | 20 ++++++++++++++++++--
>  1 file changed, 18 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> index 036a7a1727a5..5a9854a3c08e 100644
> --- a/drivers/dma/bcm2835-dma.c
> +++ b/drivers/dma/bcm2835-dma.c
> @@ -33,6 +33,8 @@
>  #include <linux/of.h>
>  #include <linux/of_dma.h>
>
> +#include <dt-bindings/dma/brcm,bcm2835-dma.h>
> +
>  #include "virt-dma.h"
>
>  #define BCM2835_DMA_MAX_DMA_CHAN_SUPPORTED 14
> @@ -143,6 +145,15 @@ struct bcm2835_desc {
>  #define BCM2835_DMA_WAIT(x)	FIELD_PREP(GENMASK(25, 21), x) /* add DMA-wait cycles */
>  #define BCM2835_DMA_NO_WIDE_BURSTS BIT(26) /* no 2 beat write bursts */
>
> +/*
> + * Flags of the DMA specifier to be set in the CS register, they have the
> + * same layout as the corresponding CS register fields.
> + */
> +#define BCM2835_DMA_CS_FLAGS(x) ((x) & (BCM2835_DMA_FLAG_PRIORITY(15) | \
> +				      BCM2835_DMA_FLAG_PANIC_PRIORITY(15) | \
> +				      BCM2835_DMA_FLAG_WAIT_FOR_WRITES | \
> +				      BCM2835_DMA_FLAG_DIS_DEBUG))
> +
>  /* debug register bits */
>  #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
>  #define BCM2835_DMA_DEBUG_FIFO_ERR		BIT(1)
> @@ -435,7 +446,8 @@ static void bcm2835_dma_start_desc(struct bcm2835_chan *c)
>  	c->desc = to_bcm2835_dma_desc(&vd->tx);
>
>  	writel(c->desc->cb_list[0].paddr, c->chan_base + BCM2835_DMA_ADDR);
> -	writel(BCM2835_DMA_ACTIVE, c->chan_base + BCM2835_DMA_CS);
> +	writel(BCM2835_DMA_ACTIVE | BCM2835_DMA_CS_FLAGS(c->dreq),
> +	       c->chan_base + BCM2835_DMA_CS);
>  }
>
>  static irqreturn_t bcm2835_dma_callback(int irq, void *data)
> @@ -462,7 +474,8 @@ static irqreturn_t bcm2835_dma_callback(int irq, void *data)
>  	 * if this IRQ handler is threaded.) If the channel is finished, it
>  	 * will remain idle despite the ACTIVE flag being set.
>  	 */
> -	writel(BCM2835_DMA_INT | BCM2835_DMA_ACTIVE,
> +	writel(BCM2835_DMA_INT | BCM2835_DMA_ACTIVE |
> +	       BCM2835_DMA_CS_FLAGS(c->dreq),
>  	       c->chan_base + BCM2835_DMA_CS);
>
>  	d = c->desc;
> @@ -512,6 +525,9 @@ static void bcm2835_dma_free_chan_resources(struct dma_chan *chan)
>  	free_irq(c->irq_number, c);
>  	dma_pool_destroy(c->cb_pool);
>
> +	/* do not leak the flags of a DT client to the next user */
> +	c->dreq = 0;
> +
>  	dev_dbg(c->vc.chan.device->dev, "Freeing DMA channel %u\n", c->ch);
>  }
>
> --
> 2.51.0
>
