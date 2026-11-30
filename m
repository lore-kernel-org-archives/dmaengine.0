Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796007467;
	b=i8g2Mly0kgGjaU+wSMDEsa1uUDyRFfWJvr7uISsgbTM6YvCfwD3Qj+JMsJu4hhPNdXAK
	 U4Z4+5huKOTowUIJ2IA3PGXrx9N3zqdwOs8TyZbIyVoxE3jj7g9EBEMMLjQApurg+wyyl
	 vVQI2yHQS9G+DQclW5qESDKzipOdKrvXnU6ixGJ49SHi+q1XB6SkR4IgGaTjkISjV343/
	 Afj0nxLxs/U/fMy2QjMLFb0ORKpT0YL/3vrcQxEDiqqMnxTCyzP6hyj6ZLoE2u/RcXzIB
	 H/U1iBzLcaHp9d/ItL+gZRZNn0emOqdYW5/tzMvxu3jf9qH9J00Tp+ln4QcQqbfDs3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007467;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=JBK9EwkrhUqORu/W3DaSZO6BP6nJq+FmPBJNxeCqWl0=;
	b=WUJnaoBWKfOn5C/pTVvtITaiFz81KXJdMf/SlKTEjOgM8C86UI+L9GiFApiYGT94FLel
	 x8N6uwUvtahhcZHENnxQZcMMoDgGTzLqaeenAqby3ZlRhNXbt0tqvNexvRCy9iYg7FQlo
	 WAssSU87Lsqf4Z4huY+JJos0DhzD1MFkkuaStrF7g82LjmNeHewZZdu/nSfm7zPubc5+P
	 bRPDfxksvkt/DTyxAUUl4IVxuE4Rfqyp5dpG9g2s3vuOGOJFwxHjdcj4jNHMXblRnX7Ey
	 EiOxaIvqFJNlMwc4/Ra4gm3CtCcoRvElSnXZaf53GNfmT888hOmMiR+h9Aw0I5/Eaqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=A0N4SZc+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.11
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010011.outbound.protection.outlook.com [52.101.69.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EA1606A31D;
	Mon, 30 Nov 2026 02:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3EA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=A0N4SZc+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GSI5i1yOhm4JWTS0gfcCBPa5OOqvwxtHmfzz/U2ui6xcrJgQk1SqKgC+ru2K8dwd/63xMIqYKZHOcQ+qcwK24zBu5AwxJ5d+DjY4ZUPlaAaqlyeXVeL0OiN26jmhOMyoZuFd7VZa58NLorPe1MjZ6p+6TXarEf2o++K2oSweSTKSTgvtNr3AwgTLTTI71vP9lHLHJ1iKYQkXPsgES4JBnSsuBy348frOGLX8GJQPOeIHbLcuhivRef5xSZD+5WRqsf3lp43R+Yrp4d8XovoJF2+kyMNpFIzVrNTbeA55dyb+7l1lPNFxmNGsNXw/DKEexSlrzix/dGXI6GKiUsBtqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JBK9EwkrhUqORu/W3DaSZO6BP6nJq+FmPBJNxeCqWl0=;
 b=VbtEtH3kf7vyU3aLOuWliH0T/TbnKzmDRtBdoSUQqowJAmuAduPZ69Uq/vW6WlrMIlj9xJ/bJs+1UfWoXw3IGngXCde3RZp6UmBDmtluCeR7gsmJkLFoYRJd3VfAmRofCNHty+oXnj+RZzIw1Y/Qn6DpbuIjqU38pMXuqs+tDI3ETV9jLEcbGhDqmBEGCLXV5Xguu5kr4aHkDoV46unIUgK6UvRWoVG8QzYoRTN+7B+j/SvJkVi0sBcCRhfZ5PiZd3ktOakE6AYjPAV4T5T9qsQ0xw20A9yn1E200XbOpO0w86W+sM8KKjAfTWd9PZWp3MMhepZ9C4qAbGJEl8czYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JBK9EwkrhUqORu/W3DaSZO6BP6nJq+FmPBJNxeCqWl0=;
 b=A0N4SZc+1TaCerV3mQpRf3JTXeGZX9DBzE1WqvR1N7QATbz/RJZFDx4sMaeu8BE50lNqw2SW0zllyj9+QriJsN0Bqa7OhKJTby9pdXde402weIDBvAo8KPc1RJxHfZw1VCrOttUTfGS901BbLip4cAJAD8aRmXZCK4uLj5kpoagmKKhXu6rC6oh3quMMLoi95j/c1d5I84hzJtGHCeTBQ4S0UBM/CCoKSLbaBCyr+1G9/S8oKd5b5wEmRBWvHzLoP085OuYrWv9Ob1PKdBo3dE34vVsO7JOxaNR3bRCPxiLhVgKtqV/FmZlwduxWkK6gtO32X/ekc6T7rcNR41dG6g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by VI0PR04MB12080.eurprd04.prod.outlook.com (2603:10a6:800:315::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 02:57:44 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:57:43 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Jiawen Liu <1298662399@qq.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	imx@lists.linux.dev,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] dmaengine: fsl-edma: avoid double-disable of channel clocks
Date: Mon, 30 Nov 2026 10:54:33 +0800
Message-ID: <20261130025434.109278-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <tencent_24E5EB338AE8217D74299CA400017E9D2A09@qq.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0003.apcprd02.prod.outlook.com
 (2603:1096:4:194::13) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|VI0PR04MB12080:EE_
X-MS-Office365-Filtering-Correlation-Id: 07f3882f-c476-4969-12ca-08df4e8db458
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|19092799006|10067099003|56012099006|260925021311599003|260925022911599003|260925021911599003|11063799006|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	L08TFFT21DrDvgedzf8ZMm2IUOi3SlPPlLaUIYzu4KC5iE5jSmfi2FA0h8Ux1uoYgdIeB97GYAlMDsvg/lb744/gsNDVXwLmqJjefm2CLOBXjL8JE/kQNsou0PcVg0aPQJYDCWuRYkllle2LDCAE8ykWAVFC7T4oLNHthEXmnfD5VuZ/PxVvJaw0EWyvXeYothMw6uel/e+znQDgdF/MUD/g2iKcjJyVI0jiIyT3ju/3N9Kc1B6JYbioB+GTklYC2us0DF34jiJrakepkrqMkkxymD39hoHlUpDtqo1eZA9X7OanRxVhCtm6rsbO98YoeTRKQvkAPd1QdpJthOBBqfbczHpchFSYK4TDETBXMDaI9gokyYNGD6Qu0ZGa3LqGfKxNiIZrsqDJk1ujIoWtcEBDkpmpSCCwZiJZFJ0gTv3NLdQEkHOmnhdv4i82FD/qWuhbb5MfmnTgZHPFN4DtxeSLn/ba8oc3U6b+EvKuN09wqHIfZtxb5mwsSCz7skpRZ26D0mQhuBicRt8Rv0Q1vLVmyvWD10tGca6gUi/mNffJYkdK7BK6/CYbRHBkr4JQ6RTuMyod/bU4pJQUTLNoPotW9h89YzijDtGpgnmoiWLjumRA75ZQmq6zOMIAdmZ8T6qiHDvBpOqMqOd8tc+bIbte5/yKiGX35gsM8yYwYRI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(19092799006)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(11063799006)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6IxFs9Receoa159gxTdHrCK0oEuknDSu9Oa6YvczE6I5ymhOLWE1+JAc5v2y?=
 =?us-ascii?Q?E+6BofkZh1yublxucEZiStuPBUdmkIa6NKyX8tqiGBK4IfwAmw6xCdZlKPRg?=
 =?us-ascii?Q?yx0FmKkIVpLIHw9CU4zeNuj5jTw0yl6U42guWh3UZhON6HUTVmR+gpICO2NP?=
 =?us-ascii?Q?DpgtlptIAUKXy4nlzpI/NJgtQpxbJusCforfROS+7U6FaaLghrr1SmvV2ByG?=
 =?us-ascii?Q?iRxZQtrIPca+5/XvPZzSuoJ23tTBVdvOkBBn5tSrrsZCgtiurtDAcMl7ByL2?=
 =?us-ascii?Q?L5fKisH9qYUZL0F5w29ymvs3BBpBFhoYrOfr+fzP/MtQQSZhKl6DDSEyOJoy?=
 =?us-ascii?Q?fVXNU+p13y7HEq6fO1z4V+1QrdhiIKEy9TEV/Sr1bxUM/ylgQmF9y0CbR2oi?=
 =?us-ascii?Q?8HGGapPdOnwxlYdyywWLrnVZDZdDGvlBajz3CuNd1O77/yVB67i/ZRqGEKFc?=
 =?us-ascii?Q?4Ihk2gxv6/HauuThmjNXbDD3CVXbp1ktubkVLGFgQrEBYHLu8BKi1sf1bgSR?=
 =?us-ascii?Q?GDlB8CLfTnyspIEZzlKorYWIb+da78rIX6/KlizmJlvAIk84v+qyBFnjldk4?=
 =?us-ascii?Q?FLsM8j4I0JNowiQGnIOiWKA1M1RNCGFFTF6z+rwu2hZjiXgGXgUmxgLlgHId?=
 =?us-ascii?Q?tc0817HfA2xfoRcak41U3CosCzmQQxz3fUVq/cgvf4o8xpAtAvYEHf6VDg5F?=
 =?us-ascii?Q?5DQ+mZfgE5A60gCwpMxHT4MehF/l3yQM1ZeM0al70Ztt5Q8MtQHrpO8QyAf8?=
 =?us-ascii?Q?EoqbtYV4h5yvvwbcuzMUjodNe+6NZzuj9+Ezmlxji33RrQLgFaKSAAMKHd6K?=
 =?us-ascii?Q?4nHnrjTwaOEQRAjzyz0GzaJ/FhIPyosYzCO44FgkFMqwWWd+mNF1yyM0kvPo?=
 =?us-ascii?Q?pgqosKsTMpdAsyRXwFfben9us7TdsKJJwiwkWbxxsg8oRRMHHZ+vza+BoZj8?=
 =?us-ascii?Q?0IjhBwQxo0EU+VDsf1AjJ/IOPHiFjFOdkqU7X0nSOccjjrwarz9QJK7mL8n5?=
 =?us-ascii?Q?7Xv2ykVs9LPAYKZzf6g94aCU1NdlXOVt8wd8rFiVB3wi6CCVrHSrAsRqXXiz?=
 =?us-ascii?Q?YSE+SzOkbSIe4MINlTTto/TnApBuAAGP+Z/Iwq4f8Tg8oz4ZFr/lC09TMWip?=
 =?us-ascii?Q?mNglYHrPWvCAMJlfzXbgc1NkW/8/sk7FBtcxGv6gIBom4N+8+zNkOZBQ6reW?=
 =?us-ascii?Q?jbGYl3L3ppLUwo/V/zM0fM5yi+N5kYYBVb3BLvBF405PbMp978gwmhlMLbID?=
 =?us-ascii?Q?fSgs/D6FWTzhfDMnmadZHZeezhtANoOp+43375BWvX2PE2ncrTqJN88d6FLf?=
 =?us-ascii?Q?6L+0acCXTKE+ED2UvkFYsXeX3bA6EXojPJ0bbUQHwtULmtBnyMso/6imFuK9?=
 =?us-ascii?Q?p55i+J89tGZtymFJ5zZ5uUO5wZfE1WM/B1zDPnljn9iSTqtC26cvxuUZz4/p?=
 =?us-ascii?Q?ztxuyhG5LqZSAfWF+CJR7s+KzdvB44B4b94Gbtk6eRnv1/DCEff3/ZeO6vy+?=
 =?us-ascii?Q?jTYfFkw31Iim33OfIoXPnzzn8/wxWnKXU6/JJ8eWx+w0qPSSZ2fvnkoUpGP6?=
 =?us-ascii?Q?xNjQppk7bIMbkPnejc/12iog+OfrK66Lgxa8v3PmbcsM1K4qydWBiwz8YgIL?=
 =?us-ascii?Q?p/0x3sNDDaB1lQW2aifavrNQb4pwunlSbNLcwlF94+JxTQRwt1kuwYCiKTOw?=
 =?us-ascii?Q?iRbq5e7JEzLO2vq1BcvO1sR/+MESd6C5XLVPKTCbDy9xQQaXKdY74bEKo44q?=
 =?us-ascii?Q?ye0kciZkYut7RzVYvRc4kvOAitmf94VTBBAgQSebH4dZjapjtWL3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07f3882f-c476-4969-12ca-08df4e8db458
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:57:43.8645
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lx1hlZyZ3eX24Bp4A3HX3/VfFnnTco/kFdGwQDAJWyFLbixyCBUOzweHIPoSwIyIf6uAUACfR75kQrE2TpBlBvEOr+Q+McEn66hF/17GUlWXYusaucKOxvskiCypgNhF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB12080

On Sun, 29 Nov 2026 16:27:15 +0400 Jiawen Liu <1298662399@qq.com> wrote:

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


Reviewed-by: Peng Fan <peng.fan@nxp.com>
