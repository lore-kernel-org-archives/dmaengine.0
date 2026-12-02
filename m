Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796241881;
	b=V+uKCmboUz4LvVfTGYC0kljOX1baCUtnf4kLrN3tGcc0IkQ52/99H7IsShLHItZeypA0
	 SJ/zAr33kbetOE9dXIjDDHgEeLBiRRRx9bb0UXBgbXqNjjTBPnalz7Qv/JWbBHvcm1cBo
	 KxU7aUFsoNFRw+jV4fYwsDJ7+Gru3B8kzpApnqgJBfvcosot2ABfUl5ytW0NRIFfZoVOb
	 FGa9DxxocLoQxyHtc/QolIgi0jgE4A/wpmdlonX5WJ2ehd1/O6zmF0o7xcFNEYwVELwPN
	 S4AOiU66MyCGNoDQhcaOOAMT5kks5f855LtOL5Akh3V2fwQSA4z5fx6r063NyHt4VwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241881;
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
	bh=pADv/2MtjlAkxs3BE4dxepfLtIHdBDjlpdVHK8co7HU=;
	b=DJeBR+vHBtHFmNT1lslJgtO1FKodMrbXqzOOWxWzlZK8Jg5TutuTbFKQbPm1BGFsm0n+
	 T8n4YHn6DsyH1nE0qQmnYP84gPmRQTdWuTNBCfdrqMVCNBTtj6YAlnizTtcBkf8+n2b7M
	 4AjyyA/B4tm7qnb8QLrHe11WVOnedPf4x8UMFLDAIYxLCW0EqH2uJe323GFeNpSB6n0sU
	 9uNV24BObvonDdUvchD1UusWEtsIlm7O3SsnYpk9ByejueRw1xyFBr4ll+XU8LCcPrFtl
	 4PCowJ2GU49iP3R9WjFHwk3v9rAtlqAcKLr9GrQRdkTVZinViAGSYyNW2XHMl/VlH1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=iN83T6yv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.7
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012007.outbound.protection.outlook.com [52.101.66.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF42A606A682;
	Wed,  2 Dec 2026 20:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF42A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=iN83T6yv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eVoOvg/Fue+BCWNOMelVqCIYmrwm+2T0PtOYMOVHT37mAnTf4iBQP01k25LC3QNXAjBdte3K7dTJHdSDnlk16AOtoVNa8e9pY8UMyURy2npllnj7NJJ0n/nu2/wX2gBHL4h+AXG7CuJCQy5QOeXN8r0OefL/SASkyX0ucjvoLv6/mTPzJzxQG2cV6Qja4Qck53qwcVPRUL2irWYJKQFlzm1DjF/VfFlwF03LiyboPebBBv9C8TEz72k+OAvTv1ihD/AkT+14WNga28tqMoIA6I1i/cX+uY94C3HoeQsu2mFKOLKh9Clur3nj83R098SEutS89FpWjnrvTMFXTQpm8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pADv/2MtjlAkxs3BE4dxepfLtIHdBDjlpdVHK8co7HU=;
 b=MWn/mCI+gzz71k9Yjb49auIcdX6F1UK9eNADou66wnLDvYLtaJ/ij836ssr8K84GOhJxFXzMA84xRo3GyoVO1RqNkO9nSzMtDiMzPwHrerYmr3/nbN62EqJOvBoYshIGozg38DUqvbv22Pl90tqwKY7YHMACBhiR29UNOgFsc+pBlt4h6bRTJH8KQX1VsgvaFZ5wefu35KOlWPEDhs7kg+G/zRtieIVoq1SSg9D73veuo36BGUyuRAqC82NR3sco5b3/eDQKl7fU+rRHThfTmQQQgxYqz5TaPPyN9KfuuNUyFbxPmZrHY6sQV2zDxZBbqj/ntnZJu69Qz4rOrzrCFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pADv/2MtjlAkxs3BE4dxepfLtIHdBDjlpdVHK8co7HU=;
 b=iN83T6yvOF2PWF+JP+cGaFnjO5Oy73RfXasg7cjbXgy3Ku+xGIPtFqHmPf2yGqTneVQRXgiRWJuPmECz1yTMYJNd0ZCQEf6RPc4tyq4Rx8KixaFv4SLTy5N8xatmnOubVsKwqGQzNIfBsU3r3h/kmXbMUzdUOSgdH0nbyZxS4Xe2UGVjZZyNd8uXRk7vM35f3aZ/JiFqoJigdrAGT6aCRZJc7s2DrJEdgG9phYJooPen3ttdCoz5/k7a207p4eW++QX15BJogPducQYLs4gz3Yzz+e5K/kU52glDXZ42H2YyGMgnVuQT9p1grRlaqmhxcRJwWrp9UIL5nigzoESodw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB12349.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 2 Dec
 2026 20:04:34 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:04:34 +0000
Date: Wed, 2 Dec 2026 14:04:22 -0600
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
Subject: Re: [PATCH v6 4/4] dmaengine: zynqmp_dma: Add per-channel reset
 support
Message-ID: <axB5xoA5ISFMgyJP@SMW015318>
References: <20261202-v_6_reset_series-v6-0-935f9338ea1e@amd.com>
 <20261202-v_6_reset_series-v6-4-935f9338ea1e@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-v_6_reset_series-v6-4-935f9338ea1e@amd.com>
X-ClientProxiedBy: PH7PR17CA0003.namprd17.prod.outlook.com
 (2603:10b6:510:324::23) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB12349:EE_
X-MS-PublicTrafficType: Email
client-request-id: bb2b64b6-8ef0-47c2-b358-a9da43e42b11
request-id: 3ef40913-ee07-4686-f102-08df50af7c4b
X-MS-Office365-Filtering-Correlation-Id: 3ef40913-ee07-4686-f102-08df50af7c4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|261021121427099003|10067099003|56012099006|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	nnw4pjhcAqtwABOMz3IT7jZQdeCDZLbW0LrsjocLDzBPaT/j3LvEN0gNmdrLXGDGa3RY6DkT6k/0HWkgDp50jHo08LMN7FSC7iyNCChqJDCf/qLawX7kaFxyn8mLdcqpjTPmjBKYCF06OG0G7NjjK7V6zvQxTp+TPvBqk7isuORJyMmur5xMmoV1Lds1aleplfgy9qrd9zXO1r3ENsJxvlphL+AMFBTfYKT67J6fsd0CbSv6yE8bu6P+cfgNTCMe3E80EAf4cVkHZsyWZfoa4ZqBVfWj99cCDMb0w0InkuS5s55ElVKbHD2g8Gd2ITFjNh6Dma+d7uZ0iKrTMsg1WstoZKmdkPBr2LHJJFT5c/jOygRf6LRQDSh8MQKLbpq8O+lXVHkAEtGy3H2usRKdnZtHXPEcA5LfZW6h/Zma7vFc/B0Tj6jTfEXdqw7/AzrptbqnLYZrsCKGMKLBFa1+EHpYSH9fK8MuRwUJ0UtBl8iFBNHw+cNrC7tuz/bSQIaNlnnvYjLd4yIVj4itMYn8mS/lLFjtD+OHa6exOrh1xGOEhKsJhGmzwcWGJ3WU2EjyqZyJiSIu7OCCLeAx4kZY1OGpEI3L7V/epUKqH6CUmJ71NZ6PHtlAUre5KNdvoUYZ7qSWpK0NtOLfD5cjPjE2OjS683rdMdvz+UgAe21qTk4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(261021121427099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CDWsWzyiGkdg+jogsY51vAKUci2AZsxbr908UhF3DttS9198rCQ2evzm+USz?=
 =?us-ascii?Q?i/SKsQtaVX8s4dUQ8/10J6qOUSxznnQHGxUY0M2ZUMefct053TneUuo7mq3I?=
 =?us-ascii?Q?t2GxuojGUCICZ4dR5uERcNbrP4nMWFcnkjmM8KXW8YA0ke1/gxMuSs7BG8rB?=
 =?us-ascii?Q?+g6jcsQlEbDgipUC5Gu0J0seUN/n/cJllriH5wj+1lnD7IJNMYJ2eAKPfnrc?=
 =?us-ascii?Q?F82wqwkTuLg8SJX7i5THCqvxPdALXvRH7OVJNr1ZQveGHAwfEyNPqvl3tdde?=
 =?us-ascii?Q?/CH6N//nXc0PV1szrV9BVmB1aDw1UCvKRNu2k4kitztA2WmiXhenTI8WhjhV?=
 =?us-ascii?Q?Myz/OkorlA2tBFTf4mMPHbWGQjjBRn/O+hu3Jm2nqhnwEpLl03tDF+n6IlKZ?=
 =?us-ascii?Q?EGd9uL0ib9hEyr1GOV7s4yU2VDnNgt5k3DQvIb9e3/e29Feo7zAFhy8rSHo3?=
 =?us-ascii?Q?X6DGb2/09E0ojGj+ePQqAT8G99qbduo+51GtQ+teYKa9wlcdIwR2MywYc+xI?=
 =?us-ascii?Q?IiGgdrQ/LURbyRsAWNQ3egglr8BxpnkvETyDr6JGoj3q8tf9Zh+B/5PA6hC4?=
 =?us-ascii?Q?Jpnk5EYcnbxceRA1i08oDAy8jNg604IDdrzYRJuhXI4pjBNYrDJCQEWmjvJN?=
 =?us-ascii?Q?f+AHBIMB2kVOBGPFpk/sSnkh3ujz+luNFeYP/XwmR5LZcFgnsV3kHGz2RMtz?=
 =?us-ascii?Q?c39lj9wyCatbwtGIey/1fzJL9un3def1wAKXXZmFkzxNNdYuhAIKVwzz1L16?=
 =?us-ascii?Q?i8k0Dv/cphGjRkl+T2Z5N+j6/X5vMouEyLk2qDbRzXVfOnmNj4D99ZHm+Swz?=
 =?us-ascii?Q?SumZPQtNv1Tlfh73jgsnyizXaOtUtf/0kpehtGSd7pGt+3s1iV41n1lndBUG?=
 =?us-ascii?Q?S1FCqV98F0TEQZle07u4h+5NDG67YAuZEPMWqv1Y39Tkzgvq6QnXr2pkmCle?=
 =?us-ascii?Q?pxxWU3S9lEQoXvZ+/4sYuGz8cBZGCOkBDcXegLZJs/1v6Ztaapuue7BwUzVr?=
 =?us-ascii?Q?fAzSMfk+AEiGkdjSQ07ojtpowO/XahSCPRedDxnys4HOxui2nET86dzjDz98?=
 =?us-ascii?Q?ewwSWgnvbV6u8sO2f77nf3/jYX/ihz7x1X/87HmCcIQMKqOpMa+DX04sXcJT?=
 =?us-ascii?Q?DAw8x4vGWAETNI2qRQiJN/uAVnyUH0sv3KvLofMiZjIZQy1vuD2luBJtQzSr?=
 =?us-ascii?Q?RR4lyW9fNnI0MSWoQqpALsPDWx1m8fwiaGgaYx2BI38paQG/e1mynO2xdjF4?=
 =?us-ascii?Q?SjuNupIErSLmI8oVAy7zP/GwyocSXDPpE6VaDXgsyvFhhpjrrhz4ySUjfTAB?=
 =?us-ascii?Q?2MuhOMqbNocwDHCTrPqMhcwPvlb2X5dSCE+F2zHejaQrQyd857Ifwa9kvv7X?=
 =?us-ascii?Q?+Y9YgRBYuRFuUPE9F2B4cHeXN+rOdBAYciIdjQ/s14xCW8oRdgQtLzFekgA2?=
 =?us-ascii?Q?fOLABPHGFh+7gUP9FMdGsUPY0h+iK4lCJMTPwPNx9mVCmKQsfyp5epnpqFM7?=
 =?us-ascii?Q?jceX8f/p5MwD8xV7T+b+nv5bOcFl1cVugeTxwfmuppEEYCAPBn+yIP5GZm0N?=
 =?us-ascii?Q?ZTgzzOJmanpO54IBaIbt+JQu1uJJSzSWQf7ldajaZGsjuakQckZrJeJJgO7L?=
 =?us-ascii?Q?/RduKiyBOBiSumCjkTzwLYvMZLgkiO+p5QmS87vZza8Y9rBNJnptm+wG5ru8?=
 =?us-ascii?Q?/2YZ6N19vYDGoswrJZ77hHfPfGOD/aEl336HCRHUMYqEjTbyVlxHzk5iOGjL?=
 =?us-ascii?Q?qfNtUt2EpOKxADGhuTrvAdi/Ps8JWSSntdA5dBjyCq9KIu+EJEp3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ef40913-ee07-4686-f102-08df50af7c4b
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:04:34.6723
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KvR9M8KzG6szcRFYCZimK5fZbZd4vP4qLWGuMUcUBlBEexNpWRrLsW5PY7NHR/v7n8gRCWL/ReST/GhzqhjdedU6KjPHZ+JXbpZrfcruMLJK7MvaxVMda08k44HIcrXW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB12349

On Wed, Dec 02, 2026 at 05:35:56PM +0530, Golla Nagendra wrote:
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
> The binding's per-compatible reset requirements are validated by
> dtbs_check, so duplicating the compatible-specific check in the driver
> is unnecessary.
>
> Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/xilinx/zynqmp_dma.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
> index dd6679266d3e..1fd6e668604c 100644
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
> +
>  	chan->bus_width = ZYNQMP_DMA_BUS_WIDTH_64;
>  	chan->dst_burst_len = ZYNQMP_DMA_MAX_DST_BURST_LEN;
>  	chan->src_burst_len = ZYNQMP_DMA_MAX_SRC_BURST_LEN;
>
> --
> 2.43.7
>
