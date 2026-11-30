Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796071251;
	b=ndxm8JgcC4lIezswWVVos13rF2tLlXw+pfQaqIhCFF1N1nHd2oGecAPUGY0kczMI9TbQ
	 +M9OtOCfGbNaqXMJUfz62f3cMfYJuqTSV1xvEwGQrI58DxOTmt2GZxwqA9NT0r06IYt3/
	 hKcTpa8kHLWTorLa9ymsjSTRsIjoA+uCP1bIMkbtl6S5YYONu/rr8EYEMeC4/r6Wsz8PX
	 wkhhPj4ueHmsjWphzDGCZnjY8DW5EM6vQYjnlTbhEsvXTvCKT5e5x0rzMPcFiSpZHoRku
	 YIUkemVGUEzq2+5q3aViTjQLE684Hx17PbLmqOqBfUVsgacgS2x37Pf5QXjl4bnjOjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071251;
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
	bh=bzoF+M2hgtKrZTfkbMBugiRm3P/Cc7c7Dlbefk7btPI=;
	b=ujwFdCTMJoDAepSY1YBoOyfI1ldzyiek4Vai49B7xNklSMgq/oVMvkmR3+072X8IQL9K
	 CV1IbOkhocE9q/6OtAFgdEpIdhZCLvI3ldVeAR6jOdyUn/LKWoP1dWhn64BAa/ZXIZ6li
	 ARZGcMhM1SjB1tqVC9hoGS5Xt7lf+/7t6395Fsmd+sS+4LrV9GGZJKVV0D2vifnvcvov5
	 opLrBVlQmBehqiNHQHR6JeEJafg0yaBeh5vgYrEkveOCLL24BmBXxNBSUZbwG0Dtl6c80
	 2I13emlq5yeKGQiX4p3lkpBcKuqQg3JyOITbNqsnBhSLqHYkfvNk/gIij7CV7zcUYmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TcEdNXPZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.30
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012030.outbound.protection.outlook.com [52.101.66.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEA5606A331;
	Mon, 30 Nov 2026 20:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CEA5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TcEdNXPZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FLQAy9pTw3ijBKqlNFj2po6U/+QVwSeaWxV838e4j0xuiUuaVNgMmAWrKjURI+Jw06UPpGsnfUx15VIqHIsROyHVM8EdSaeZde1qcicjrLCFrx2Sij45v5PZ5jp1BiZGXyd6cznbC8mk1tCEiR6j59BSF887SbadZKMas/1mXY9xGdtudnMBx4vrvebLtKiVB9uml5P/G8NfH5WQygWhdMdv8Rb8wRfz0z07S/gOUZuVnzmGaJh4YET6g0ck+sa7ReBkMvirmVGRIhGIKpehNl8gGT4Jlp1tswmec8mxYJUKK1GDgbV0zoDvN6xuHxnTAeX0Ep5jA42rHxuTqZzbiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bzoF+M2hgtKrZTfkbMBugiRm3P/Cc7c7Dlbefk7btPI=;
 b=PTEpGspohWi51ONXsqPqEvMwxSWOOwuSrMXdH71Hl46zJuBPdGeQ5TZUFzSuJB59sYlMN0Suo+D4JYJ9t+K17CBm2T3BBCHF/s2yKRNrb2JU/tJbLmo8+d0KcyPjMee5YfsMEvjN3DQvOB4gPanOEFlgCOWxW8r0Na+Rf+hP2mn+WGAHrN2CuNfcbxQLXjzANWgaGeNbJb7IxzjhK6tP5L5CP837sMWep5/0p1kwQNK6sMzT8zN//WqEvnMrCHeF0pn8tVUogakf6mGg6skPwSTbbhXViOtaDsTIBqJ5lBj0S9FQl+nDq9a5H0wJulyX8GCfHgp5eG/8fyH4VLiNRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bzoF+M2hgtKrZTfkbMBugiRm3P/Cc7c7Dlbefk7btPI=;
 b=TcEdNXPZwsEQKdsC8M5k8HLaSXdjjy1h1hDCwvN3aA4SmKdzYFrXZTqzbqRezW4XvJbjnMGchepM9Xbv8XHzF6eTdTPUD3f5zhRZxQCOr8qAGCPdBOME0yuvV6x18Q3N0DUkVsuGIUommrXXCo40SyjHp9Lqtff0T1rCpO0pW5x0U3+iWFd7OjbmOpH7F40TT7k/dopLe6QX3mAgUHXuaTkvzKGSb1ffPjrhARrvCoTrgl0bMe8JZHjWpkZ//64QOQtB91ZZEjN217Pw/XA6HkJ1uph7kyOaf0poQrMnu9iy0UhVLdpO/PAKIqG/LMWiWAP4KaQBQGTm+b67MtWx7Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB8139.eurprd04.prod.outlook.com (2603:10a6:10:248::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 20:40:48 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 20:40:48 +0000
Date: Mon, 30 Nov 2026 14:40:40 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jiawen Liu <1298662399@qq.com>
Cc: Frank Li <Frank.Li@nxp.com>, Vinod Koul <vkoul@kernel.org>,
	imx@lists.linux.dev, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: fsl-edma: avoid double-disable of channel
 clocks
Message-ID: <aw3fSCXVG5awt-nm@SMW015318>
References: <tencent_24E5EB338AE8217D74299CA400017E9D2A09@qq.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_24E5EB338AE8217D74299CA400017E9D2A09@qq.com>
X-ClientProxiedBy: PH8P220CA0005.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:345::25) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB8139:EE_
X-MS-Office365-Filtering-Correlation-Id: 839890ae-76f5-4c1a-db24-08df4f223703
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|1800799024|366016|376014|6133799003|22082099003|18002099003|11063799006|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|261026140227099003|261021121427099003|261028144727099003|261021123027099003|261009223027099003|261022105027099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	k2JBpwFLmXROpcagObUzx2QaH6Qc1/IFRdVLzY01bY9wqPqVw/BnhNFsLKbb8WcS5hWvngUuRsJLsJVBZmDh2rv08El8x4c5A3nAqLx+qWXZjCbckffMrvmwc1TBTzWYA1QsYXnrk+R1mO766nH2LI4ySbmGK5jOYIDeyNk18lNg/nTmWL/JkVH+giFK7u5I2l2yLQc3Eh/Jwud1wH3ZyMBXADX1j4M51MwzeXlIcZT2gQiYoYs3MawqDr+6v0HiqQVN4nw6r7ybrzQJA0AA1f62LlvaOYIxJVDB6mb74rseXAQSV8yY96d4NoHpNWEFoOEZ7Ee9jsOnnsDEWzcRqpSKYol6FH8C1/56bdFgCwKwcv5irmJBWVdS9/vPL1f3ifxUE4NzgNOa1LTy75tGFvZ37xE1lD+b+HyHmtHLbiJplv7TJONWhmG860zN9bJ/pCoawm7faHPAARXvHnA5vlBTcqkui30y1g9CcRyvSsRFajWhBnn627CTrSB5HvMAok1hrq3LnDm8ch/SAGbXRD+br/gBesjeTiC3NgdLyIdMGhS1JDULa3kIjHF29TpBil70SG7om84YYuoFDDFynlqcsx8G0r+9MHfdXoB7TKxl9Rx6K1ylUYPPJ0phBNXz
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(1800799024)(366016)(376014)(6133799003)(22082099003)(18002099003)(11063799006)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261026140227099003)(261021121427099003)(261028144727099003)(261021123027099003)(261009223027099003)(261022105027099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IY1FUKEIyESoUunYzoBw3Za0hxc3w3hflPg+EF4Xq0inxrUba8jpq+b0D8/F?=
 =?us-ascii?Q?jJo7bsbqqT5rOtNoEj4C6Yb1Va1iFAwOmbO2p6BQFfprDkMzNYbQ8F4lHMY8?=
 =?us-ascii?Q?lmBsZvtmQI1qN9KRXcGvfGtYxOJrjlBWU6YwTYKm/51uGla2negLTy9amHKq?=
 =?us-ascii?Q?ag52/+Q6lPAi2pwCMKX+tJe5l3PEH9EBQgnKVUqdLL5nQVQMxu4BiteXxIdr?=
 =?us-ascii?Q?7nhOVREm2DqSYA6cfeP2EjzG3G7eGMuMEPcRk8Him4n5G1mZlaphZ5/c/U7X?=
 =?us-ascii?Q?R2FRgLcneqpiJPk7qV4yJlhjZJp3RC1fuT1gxHxZvu/Se3V4XqN6+/sYPXW+?=
 =?us-ascii?Q?vU8ohcgLh4mMKw/VkR2VcmvcM56c5Atu1n3UtkXDzfcRqjYA5SFGoF6nkuYP?=
 =?us-ascii?Q?OxClJxmhxn3HIaD3xKex+doTG3Fm1Jmv49pQzQBOWxzZ0VXM5nE578gI8sGG?=
 =?us-ascii?Q?whzTS3x7CjlawjPFOEY0Os0vLijNP/OvoOxvp7fhpNeAmqje4Co21vKFz1/f?=
 =?us-ascii?Q?r0lirKGcYAeBMHFhfrBF3lD5AQs04FGuBDIvEqEXY6lxTBsUj36kpMUI6WCL?=
 =?us-ascii?Q?WVrfy0W0Pgo4LAdJqMQz8UK944eb4JhhnTqOGbxYYHtTzW2j8zEsshAWWOwk?=
 =?us-ascii?Q?h7EXgGezEI4TtyU9INB9MUY4xOOrd0admbVKWTTOfb7bEWsXP1fgkm30oKMU?=
 =?us-ascii?Q?HWndeQAUAkn57Cw+Ov0VASk2RODbYLCtW9QCeTtUSmazwGWWj+i70pGH1WN4?=
 =?us-ascii?Q?u4uYX5z+u0v6lJIWUe6+bRVRMI7A9X6ibX8qgw62KnAcIFUIFkeHXFSefv0C?=
 =?us-ascii?Q?CnCZMglUGSMjJmz2sm/p+spOaVbPUh/7ko/NmIHHpZVC4vcLsaGZTzvAwnbA?=
 =?us-ascii?Q?qomn19hjbi1e6IAA8iwhl3FRkSKQt437Hf6adkuE+RGIoyX+P6X8bZL/zrcj?=
 =?us-ascii?Q?OWZzGCJtQ3izHIFfXgbzadeDmwvV+OthzyTPb385x2rVo97pqYh1Sqqg96PN?=
 =?us-ascii?Q?4cSfOBdRooUfQOkSJxCVbNZj81+29uXErrnM0gFUGviBxnysEsKZIfeVLsfw?=
 =?us-ascii?Q?0Ln3rmr8lArWtuRuCyHFUvjR4sdqSwVwVvUBpTiNccaArPSaWnRIO4xVUu53?=
 =?us-ascii?Q?8qAmxYuNb4F9QaUVBcdshqSby18UabITMbtMkZ07b4HQzPtL69kgXy8n8euM?=
 =?us-ascii?Q?v0PGFFYDfgGNTSYTf7pb7JJJ2q/K/fgJkJpAinRG1SAzUz93rh2ALEQpVT3x?=
 =?us-ascii?Q?gP5a20FvFxvkkp1DLwK1ovG6b6A/Z7VF6+BT9pemrjvZVz/3AqwUlVbsrVYJ?=
 =?us-ascii?Q?m8AmCIruhbAeoKQ6J+ua56bcZEjLDxXnMIYJOnXb3LUR+tl8bcnU8rlPnTru?=
 =?us-ascii?Q?EYoHbsl/PemIQxiVqTODX8dkXIKf90fjHzDNNlP0XOyxQkcU9ssOZAGY6rjd?=
 =?us-ascii?Q?UtVw/StENVPQW871PgXC/tFg2Jb4H5gV8TgmfbCW5GuCPHpnXzRde939YuX8?=
 =?us-ascii?Q?D0F1GnDRlov4Nzv9RAYzZRDuJL8grjF+Je633sl+4jI9zG/VN147b2MVt2Gu?=
 =?us-ascii?Q?anrtQFa2kAsTiPQv7Aix3+Ir7/zCJycuNRYnuZBV3bzpzQwaUhe8zbFoiYur?=
 =?us-ascii?Q?eMClgH8e+0AeTVks3D8HVkBH214xdWO/fkfVwXzLSPF3GRGHtDP0y/QPKrkV?=
 =?us-ascii?Q?wvVCJWxuJA6qLbWQzaQhxaeTp7towGBI9H0kVbx6+ntjtsj9dVn/lyyeElIY?=
 =?us-ascii?Q?Z7w7QF9WVdqsS/jJGhNo02fPYsTcyhItlTeFAy1SUZ4q2eqNAxo7?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 839890ae-76f5-4c1a-db24-08df4f223703
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:40:48.2486
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ciOvvKl3S2eqVBP3f22ok+vI1UM6DFGHU4QezUkoWEtc2NLjnhXlIns4QvwhMPNHcoq/SFYpdL6rrRjNfgq40xAUyi9QL8M2ZQTILh3OECBYyRZz8sdB6eUd0y0O+E7o
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8139

On Sun, Nov 29, 2026 at 04:27:15PM +0400, Jiawen Liu wrote:
> devm_clk_get_enabled() registers automatic clock cleanup for each
> i.MX8ULP eDMA channel. The probe also manually disables the clock after
> channel initialization, so devres teardown executes disable and
> unprepare for the same enable a second time.
>
> Obtain the clock with devm_clk_get(), enable it explicitly for channel
> initialization, and retain the existing manual disable. Propagate an
> enable failure before touching the channel registers.
>
> Fixes: d8d4355861d8 ("dmaengine: fsl-edma: add i.MX8ULP edma support")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>
> ---

I hope use Joy's patch
https://patchwork.kernel.org/project/linux-dmaengine/patch/20261125-b4-edma-runtime-opt-mo-v8-1-81345a3bfb52@oss.nxp.com/
to fix these propblem

Frank

>  drivers/dma/fsl-edma-main.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/dma/fsl-edma-main.c b/drivers/dma/fsl-edma-main.c
> index da51399114884..ecbd5b597d8d9 100644
> --- a/drivers/dma/fsl-edma-main.c
> +++ b/drivers/dma/fsl-edma-main.c
> @@ -815,11 +815,15 @@ static int fsl_edma_probe(struct platform_device *pdev)
>
>  		if (drvdata->flags & FSL_EDMA_DRV_HAS_CHCLK) {
>  			snprintf(clk_name, sizeof(clk_name), "ch%02d", i);
> -			fsl_chan->clk = devm_clk_get_enabled(&pdev->dev,
> -							     (const char *)clk_name);
> +			fsl_chan->clk = devm_clk_get(&pdev->dev, clk_name);
>
>  			if (IS_ERR(fsl_chan->clk))
>  				return PTR_ERR(fsl_chan->clk);
> +
> +			ret = clk_prepare_enable(fsl_chan->clk);
> +			if (ret)
> +				return dev_err_probe(&pdev->dev, ret,
> +						     "Failed to enable channel clock\n");
>  		}
>  		fsl_chan->pdev = pdev;
>  		vchan_init(&fsl_chan->vchan, &fsl_edma->dma_dev);
> --
> 2.34.1
>
>
