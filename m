Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797368101;
	b=ErjcIa+dCOkGNJyWBT9tpNaomFcRb/jFkX5WfZT8/WEnZdMbST54BMz8cSpaX/DHuuN3
	 YINbkBkflpQr/S215a0EaJPL4wsMZC3QmTqizk39ROUsQ+6qTqHHyi697gYOh3OVqYDyO
	 lxi+xyyNCBCYNauLlnDCyjIVXZZtuIVVQKzDauxJHmrbQHwQqQnszaiZyC2Xuuim8DghK
	 lZYi4wUUN+GHse8v7Snr6cCVPVKY8VXIma83G09B8cHKG5ulUtCyWFVdI8VyTIjVNQw90
	 KbraiM+56C6nmFYbnizw32CEh13/kNit2mjI7IHuI6v0f6yOTX4MtL+UHQzmsd8xS3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368101;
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
	bh=BFKMqV7TFtj9pwnRAjdhTu83/Uk4wrhN/w6v8vofXs4=;
	b=ImUY/ab79WuIBTuAfjdlD+LDEGTn3r9bRQGXPfzR2ty8OvO+C+ts0akihpKQ+r8NaFIq
	 PDQ7tD4jYGUg6twOJaCjbBI+0shSUt/xCrNZmSxRVateIYMxhQMKpBbmsBqZjk/GWOoYz
	 gxUZ8ObBT4REUHD0gO1oy3LmfLbZwzCEa5KjD+h2FQB4yayhqCHkg0Yrhj8JtY/yXeOTc
	 Pdmv2yvkptWXIzCNlmqlKpp7/tle9WER7JwOvTPhLBZc61hyGePddJNMwEUEJUiZQoYJy
	 DaalOTU3ci16K7kkXZLdmtjLC6d+JZgaSgMOK4IL6A/Zn1EXkJXkCMYchsfzrp4TkPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DEZxUQwE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.32
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013032.outbound.protection.outlook.com [52.101.72.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004B5606A6AF;
	Tue, 15 Dec 2026 20:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 004B5606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DEZxUQwE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dueyIOoxussuKsg9J8qRAbZu1v0P6JBge35m0JN85MPGds6n31f7wkYAqjv1FakK+U8ld3UIO31OeLs5uOx+KJosiVR6j1b2KJKz2djI4ZijSRI+frBcbH8sXYtorGYvzsHvY+DePmqnfg9wt1hYIoeJGlCcmHaiXCvXT9T2aQLQyUbsOXOsuT/p99af9a4TOMEQkfsk7a8VDVew/NkVd9OFAreUlOl0tOILD1T+UMC1ZqiZJz601Bss8EcdabwEGMzeBQtXCE6lhSzT4MnZE308ErQG6KKmum+KJz8UISkt2BuKdWWLWvZoD5KKXIiVve2RD5CztpEdXkt/xFrZcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BFKMqV7TFtj9pwnRAjdhTu83/Uk4wrhN/w6v8vofXs4=;
 b=R2LnwEIFlbfCsyfiMnU3mzLnYmvAIXOdqH05BFUIx6FTILuOVcGTkNjIjvm3B1gJJkpTQ2SZWy3EdX10R/JaBzLqFBwrEJJBORO+rSARs56ScKgZUA9ioYONbYRoV7mJhtPC7TVA+lX2N3q0MrrGscCiXxvIA5twRtZR+ypnZJB0qHOEpzR57CiO7uKvRQ0YnrbFqZmtqiyJ3Mxmj7WhwINXbSlBym+rBHnnSQZO17+B/b2yi7gkaWeCJ7Hupu4ycevHLHd4GLBqlmuZesn4nB9+YmiSGZ4upWh2eOpb7SOOVOT+h1ok96+l7t6TouI0iw3H3hJ1C+1cAk3CzxIGlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BFKMqV7TFtj9pwnRAjdhTu83/Uk4wrhN/w6v8vofXs4=;
 b=DEZxUQwElN84Bgj9o1ipKSeTGue46GDq7i49Mr3cYI6NCpBiWHpgSkig2zpXb2oTA8lNHN5HBfWBZFCEHF+nZIircZ4dwgX5ExRjf7+nGkg4N1DKufNxCYDzHvhbXPHfVQ4IgM1UdlMfIM/meyF6Rk4ufoaFoAVxTVS5WVKWelHqB8nwnFX0GhVj/0tbKEwyab27/BIUPi2gWNzD4yj5SZD1lfutlSlyJ05R6QUjFINRHocJuOGGA73lv8MlKMbt8moE4CAVMLbe221U4IIofFgvDkccskxSGIN44+teffQzoIHmk6UaaCmOngMxqK57O0rQxRQUzHdzfwbCXNDsPg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI1PR04MB10001.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 20:54:46 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:54:46 +0000
Date: Tue, 15 Dec 2026 15:54:39 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org
Subject: Re: [PATCH] dmaengine: qcom: adm: Propagate reset errors from probe
Message-ID: <ayGpD7_f68kumPaE@lizhi-Precision-Tower-5810>
References: <179598034305.2.8178651388048278541.pattern-ext-136.24@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179598034305.2.8178651388048278541.pattern-ext-136.24@gmail.com>
X-ClientProxiedBy: PH7PR13CA0015.namprd13.prod.outlook.com
 (2603:10b6:510:174::21) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI1PR04MB10001:EE_
X-MS-PublicTrafficType: Email
client-request-id: c9c24992-8523-48ee-992d-dc4d02d0af52
request-id: d0dd8af3-5dab-4c0c-403e-08df5aeda6ba
X-MS-Office365-Filtering-Correlation-Id: d0dd8af3-5dab-4c0c-403e-08df5aeda6ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|19092799006|366016|23010399003|18002099003|22082099003|261021123027099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261026121527099003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261026140227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	4ST9eokP+Td9HU6eVPTi2WTUSfiDLv2C8riRnRTjd8zk3F68tkY3Ef0Nw67qunvdmVNZQbwK+rRt8TApdNzAcoKGEC2S5Jo3qIHIJXFFP0Iqbr/N5MVHfK/zwL0kfoDEdLAGBMeLA4CKdg2X7O7fT+HVagi19FgHvvuuNbsX5vEJ4tH37xC5HrXAwE1xBmfdXBFhwD/KjHHPddSEsiJ3popjU3bqJfMHZctcVSmRmP1nTZl2rwuO/NZSTSRpbDqsy0Fekd361sEnOOQ3a2h8lqgHJ6nRX5CKVQ/99UJgEGmu1iTwlywD7F7XMBBJkEEHL/1usZbjH9SYrsopM8ZO7y/GodJ3CD8QAwTVFeYbLRW2rAQA1O1cgjqdjvYJBLJ7q6Prhx10qLz5jseImLyHTkrgrkby4/FaTUY9Bdt+a1Uqgq7EYc3XDq4yUAKqmD9exaJVEqN7be6ULuRi4/hS2AtROt4RYnz8RpD60DXgPh5DHQSPO2+7jpSrTq2RvWJjxIVptmjHQONzS1HB/NR01b++5DUEoG/FGEjm9UZcMuPOfe+5q1MmEyJ/Q/gl7OmATyORw6bBJ2N1vi/gAsYQVZCWvYGf9wSJ6+7iNdUGZquR6fvs+EJYCZ7n2qc6Z+W8iyJdcvQs9sdgYTy1H/mmfLnZWsLKpwOD+ccrB+Tbb0E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(366016)(23010399003)(18002099003)(22082099003)(261021123027099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026121527099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fJCuDkCe+niXwxUWtj+9w1o7IFhB+IvMEUXGT56EAP4GXH31yrQmh8ovBSwK?=
 =?us-ascii?Q?V5CYsy4Ocnjrm5YBbDfq4ZatmIZjfPGgo65nt5nfNuWaqhfb5DY+DL6zPHlq?=
 =?us-ascii?Q?BZMRksPEncMGbqBjG+tlcKSxvitvLIUhBD2SNizz6mAGYYShIbi7GnpBDX5w?=
 =?us-ascii?Q?ud0yi5kQPPVtSZOIv0qtsiG3wA1h7o0HE3/hRgSS3jamOcfaPVW36vJUQUyI?=
 =?us-ascii?Q?2eaDjn/sRWYPXe1/VtnnHX0/VsdwHWhDx4VXfz3JO9/kDZUcBLli3IpaePyQ?=
 =?us-ascii?Q?3Zg+99egCdHn++nbsCvCf6E1I+iTfCUR+I83Uj35EQ9syT9yz6eGzgr/04Ye?=
 =?us-ascii?Q?X38St+cTuZ7AHy5vmK43R/UnmuAheUQy+QqyY3Z61ge8X8wcfIRfFA2pdmpw?=
 =?us-ascii?Q?Ho6d/52WVtq6+1cgFZOgXk1xtNrWU8kPZNjyFm9SgzUPHDjaH/qBXTck33A/?=
 =?us-ascii?Q?rxcONUY3e3GrbztITIX+YINiiP0eectgso4EL6EpNImUqG/CAVvdyCU5vLtF?=
 =?us-ascii?Q?VBmpz+LjEAEzPC40r2O1uTe6Zraf26zavf49qkTJYW5GtdI/whM/yq+GoDVS?=
 =?us-ascii?Q?gCwkLf44dZUqT4cqlOTSzD928jSK05dDy4oNNWByJiaqEFT3LlrcocLG3iP0?=
 =?us-ascii?Q?qLkTkRAaAzjSUMLKsCMxtGE44/OtTVVztmh/HdJrlsvOt3qF3wxXwSBFb/OW?=
 =?us-ascii?Q?8B66JX2eODpaYJKi1I6zGlFNQHa1GJWSQGM77haKEEEetqiWSxyrVwPFfAIq?=
 =?us-ascii?Q?mDYczYXG4RtmN6nEjTUa0Zy5zS9vGzoByIebDXCozwWECO8nwvfpzEJI/+ng?=
 =?us-ascii?Q?I0SmiB/OvU5kecqq8UPi47xooBUuCDc2uKq6UqNzfEzD8Oq1ai/WDag5hLGC?=
 =?us-ascii?Q?EKit/h3hDjVcoK8tESAMu4sE0LQ+gDqgDTAOFQzF+yWCtrbivmL3Dj875I8J?=
 =?us-ascii?Q?dnjBWLvYmb546fXbv5M5aaCCMBBJMLoQzw9gSEbl7BZyn3/WZGaJvmdw1eIX?=
 =?us-ascii?Q?H8JOlP6oHxwCio2mA8x9TlQ3cmfgFCgDxjc3RmLA9yCz5SeLMhoEbjxaHxY4?=
 =?us-ascii?Q?66gk1v6CYyy3zwCiLBZQtpdh/2tyTIOM255Kwtf5336N67tOxNeAKrSL63hi?=
 =?us-ascii?Q?6dROHcRvPgH4CWfhXRQSbqsdeKkacgiPmrXknY1sCRqlMbzdYlsZTJRhzH5J?=
 =?us-ascii?Q?9KkggBQRBM0kH0kOln8P6HAt/J7TCGL5ey1mkJhNKqj7PTXVtWCMpy2wQtb3?=
 =?us-ascii?Q?K+LF0+F8yEb5DSsVuHhJEIRaUh4TcLje4+fSxYqPX9C59rBL/WL6CuFi8/ZI?=
 =?us-ascii?Q?ACwbogQUwT5Iv3MrTup6h5FNHxRdsxfErP+UwiEjVnqriM5GZhukRg2gR49X?=
 =?us-ascii?Q?c9lnMYkPcTgxVb7RHHk+YyiyxGgHqp3sUVl+uFY1OTi/tZelP4iun5gZIZuF?=
 =?us-ascii?Q?jIVFYh58qmPZ04m9WZ1OgrqCtV2fYEyO1IM4FEfL5vPjI2Ea9O0tqWupaH+Q?=
 =?us-ascii?Q?2bSG0R73h0w1E0sd83WB4H+nCVOwxcURMaoayxr4pshTvMhGOV0TivkykhQs?=
 =?us-ascii?Q?+qJ8ot978iO+PAHGUHO8K7tyhRneUtySOHZcwTVCFsvPp1FUoW+2GMGvqwk+?=
 =?us-ascii?Q?HvX75GRgpsxtnRmFhaRVO+58zCcWvOxqhOrmCt/RRaR1S74NbNxzde+PTbEM?=
 =?us-ascii?Q?shIr2DYbBtYFcQ+cZoYjoJlbowWE4npdEznLqYUejMSP+wYcVLGlD7keo5pY?=
 =?us-ascii?Q?lsQqBoA1sK1M7kJAbDTL/k6k7GNbl+AixLcdeXA/rNZIz5ZwZmH+?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d0dd8af3-5dab-4c0c-403e-08df5aeda6ba
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:54:46.2206
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eD9b/h4rlTWNRtPTegZv0iq0qta94zs+hHlAPDOTKht0ouBn84WwNutOuT3m02w9gBN62S4qSJT8MunKF2fA6Eb24U9m7toLI66NkPo8mEk95Gn+DdX9HtHCWRZ92o/U
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB10001

On Sun, Nov 29, 2026 at 07:25:33PM +0000, Jiawen Liu wrote:
> With fw_devlink=off on IPQ8064, GCC can unbind while ADM is probing.
> If GCC unregisters its reset controller after ADM asserts reset, the
> reset core invalidates the held handles. Deassertion then returns
> -ENODEV. ADM ignores the error and can program its registers and
> register a DMA provider while the block is still in reset. A NAND
> client can then time out waiting for DMA completion.
>
> Check each reset assertion and deassertion and return the first error
> through the existing clock cleanup path, before programming ADM
> registers, requesting the IRQ or registering the DMA provider.
> Keep the reset order and the 2 us delay.
>
> Verification included a source trace of the reset and clock unwind
> paths, a 32-bit ARM qcom_adm.o build with QCOM_ADM, IPQ_GCC_806X and
> RESET_CONTROLLER enabled, git diff --check and checkpatch.
> Runtime and hardware reproduction were not performed.
>
> Fixes: 78ebbff6d1a0 ("reset: handle removing supplier before consumers")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/dma/qcom/qcom_adm.c | 32 ++++++++++++++++++++++++--------
>  1 file changed, 24 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/dma/qcom/qcom_adm.c b/drivers/dma/qcom/qcom_adm.c
> index b38ee75a96378..2c6896b71a780 100644
> --- a/drivers/dma/qcom/qcom_adm.c
> +++ b/drivers/dma/qcom/qcom_adm.c
> @@ -812,17 +812,33 @@ static int adm_dma_probe(struct platform_device *pdev)
>  		goto err_disable_core_clk;
>  	}
>
> -	reset_control_assert(adev->clk_reset);
> -	reset_control_assert(adev->c0_reset);
> -	reset_control_assert(adev->c1_reset);
> -	reset_control_assert(adev->c2_reset);
> +	ret = reset_control_assert(adev->clk_reset);
> +	if (ret)
> +		goto err_disable_clks;
> +	ret = reset_control_assert(adev->c0_reset);
> +	if (ret)
> +		goto err_disable_clks;

suppose need deasert clk_reset. should switch to use bulk API to do that

Frank

> +	ret = reset_control_assert(adev->c1_reset);
> +	if (ret)
> +		goto err_disable_clks;
> +	ret = reset_control_assert(adev->c2_reset);
> +	if (ret)
> +		goto err_disable_clks;
>
>  	udelay(2);
>
> -	reset_control_deassert(adev->clk_reset);
> -	reset_control_deassert(adev->c0_reset);
> -	reset_control_deassert(adev->c1_reset);
> -	reset_control_deassert(adev->c2_reset);
> +	ret = reset_control_deassert(adev->clk_reset);
> +	if (ret)
> +		goto err_disable_clks;
> +	ret = reset_control_deassert(adev->c0_reset);
> +	if (ret)
> +		goto err_disable_clks;
> +	ret = reset_control_deassert(adev->c1_reset);
> +	if (ret)
> +		goto err_disable_clks;
> +	ret = reset_control_deassert(adev->c2_reset);
> +	if (ret)
> +		goto err_disable_clks;
>
>  	adev->channels = devm_kzalloc_objs(adev->dev, *adev->channels,
>  					   ADM_MAX_CHANNELS);
> --
> 2.34.1
