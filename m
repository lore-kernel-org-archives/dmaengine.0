Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797600768;
	b=xREOwns8QpG1HWaPBNKShlWhzX3srF3Ahw86voYJGHJlFKZrrNpO4gF6FkX/rGMyjtn9
	 wvUycLnbOSe75TClyvCNx4FmhYqLotD4W4HHRkgibayjItbD3VsWzPgIXbWqC50yMHhsS
	 OvIfnnit4dObiKm9cNMtuNgHg+tk7EmE3m1qrwEcoLfLHRYKPo6KCTa/mNWjhWu/T05+b
	 CgOwk4OYbWI4y4bVN63/anlReye7MXZyR0kiaotce8mJGSil3i9bZTYa9zH/juRSeNNfy
	 QUfImaAOjfML7RGA92uVzhfxN8p91UiQDuTUbdvnpETKKWA64GQBFphF3BNvxTzZS8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600768;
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
	bh=BrLiTYq3bLj/croAKiwIbQYj8fWI9F2OevMgUp2JpIw=;
	b=m/AVd3BQiv5yDkNWmkdcRrRTz35JNDk/3jqJh5d3Cjk2DfyzEAaUGXM7KapZ70XIZZxP
	 kbEppGp/f2K+HSe+K9aQycXYXs2dS4NkqXgZiAL5vsWL/QkE3ayXO9apoC/BIBrC864Cd
	 /YspPrt7gzTIanqKKqbkI8zQppGis/bp3DUDsY8jF8RhV8gSXnHzbYTgsq3HHrx05WwZz
	 z/g5IiwRh0/xsOsWgme7BxgBDoHSLZgnYE0cI8VW3lQ2fImxppNCQMEeiHKEDhr4H6h+2
	 wpg7aj4SzIdIbCPP41789Hl68xrwx3p773ZBTlNqQQdsHTMctaAf4fX+T5mIuRVTKTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xIaKGnKi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.32
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013032.outbound.protection.outlook.com [40.107.159.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9633A606A32D
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 13:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9633A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xIaKGnKi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NJlyLs3/VsxsXb5b6OSZWTJlRL4fQqnXW+qaegf7gu74PbIaSha1s3h/KYBZ11Uz+4a6P85pW1fO2gtwdofR3gKlasy1bZNpQxSE6YA3ol6rjLT+60wkxfy8jx/4onfu7e7uv44+vhWu30+LqviwYoTEsROTJHOO0rVidG1iNTGSkiuI47uF++xrvijqjqI15WtKFmmZWyvpI8ESVrT3MbWwD79obIO7NVyUTpsPd8oT7e6teZ3+yNLoTieMi7OTO7GHdQWr+VNQqt464MHLOvYEmoNAjLMKku39bS8pLsuQQZSOUqvE7RlZn2jgxASoZH2sPd0vC3fl98bGFd0jMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BrLiTYq3bLj/croAKiwIbQYj8fWI9F2OevMgUp2JpIw=;
 b=It9uakDmhLg7kyyeuz/YqepqS6zlnscMgSVfAHrguCbJVvmBVzPKd4zmpy/5AbBPFeEnC8I3Y3Z+9yNSr1UDtFUvTbK5nuxzkTlDShoVBv3xg1yNTmV0aOt9NsT4Qg0uzZEHc4ZqsUAOlWE7yRZzoa2vnY6NtilxnnLbI4rz3qWlSPN40AnE+uj08o6/udMvie4+nQzKQXuwqkxLBnYxUO3FaPdPYnB37lkWBwZbQfkpIaBRyXg/a3iFYbQ4Ciyi6RUPD6x9hpRer+LDx7SnTafCBPTiHccc7/PhBcNLSZoAufZx5PHiJSvctSVorL6xs2ErRlkkZPXD+NkRmDkp8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BrLiTYq3bLj/croAKiwIbQYj8fWI9F2OevMgUp2JpIw=;
 b=xIaKGnKiW5Cj5UI3BtLkxkFuF0gV1W+9D2DRNVSovp2S/HO/HaaYR7NL7UbRj+VvIPwYvqgqSbFvjivOB4z5SUsF8uaQGK2zKZjP7m7Api9XydpUIN2tvhQXC2qjZfmsyiUWkPE+E6UIMZyl1B73QhrlcUgfWf6Bo9KZsZyoxNKEtHuaF2HGT94Xfj9E36Ubj7JT3aT7qwPU8TDS4Gyi7xf/Rp4zSLb3YkZoRN5lezbR+x0lu3shHS1psMsnzYz4q9dgxCgFuGW/GjanTSZkPJZVcivkPmxspwi1IKUVmihDAZP8DNOFv++lW9cZpHuKUTHEDGNIVHcxMJ3hq72udA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB8410.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 13:32:44 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 13:32:44 +0000
Date: Fri, 18 Dec 2026 07:32:35 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Chuanhong Guo <gch981213@gmail.com>
Cc: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Sia Jee Heng <jee.heng.sia@intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	dmaengine@vger.kernel.org
Subject: Re: [PATCH v2] dmaengine: dw-axi-dmac: drop messages about missing
 APB registers
Message-ID: <ayU184__Zm4Fpc6c@SMW015318>
References: <20261218-dw-axi-dmac-apb-regs-dbg-v2-1-a1fdfacc934f@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-dw-axi-dmac-apb-regs-dbg-v2-1-a1fdfacc934f@gmail.com>
X-ClientProxiedBy: PH7PR17CA0038.namprd17.prod.outlook.com
 (2603:10b6:510:323::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB8410:EE_
X-MS-PublicTrafficType: Email
client-request-id: 015c25bd-ec7e-4186-a15f-6ddb40f94f49
request-id: 77fe8e3b-49a0-45f3-c5c1-08df5d0b65c8
X-MS-Office365-Filtering-Correlation-Id: 77fe8e3b-49a0-45f3-c5c1-08df5d0b65c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|19092799006|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	E+bpm1WlKRSuWXmi6EQswPTbjrjWzTThW1XdZpKGjkyBKVMQEDUToQh1zPFX56PpX8a/HZzym6dzKzsj1U5rNpjtsfjs6rr3ysNi+rQPeN3njg5AmDMW7rvICm4veo5quqZesTrTkL0iH/tCM5ajU2pfYbFCefMUKhoNaf+MN1VOQsx3YhvtRAOE0Mcxjt3qCTXNzE9lvXO0vFbV8mPEKe+nr50ikNMiMjAjIYSKt6kSk+SQPxTheIYvrwQhTQM6Of2f16olOK8EXX38MvC+Pxvh6wgr0WYuqzT95Vfnsw8Ah8MYimmxXQH0dUyc+/SVdTFdvVmk/nIAyhryQeTnoJs6jZodKesB2hOtBugQDxjkIkxKNi1QBY9bziGGvRhXKCtnVXpARyBiC1it9O8bKfGg0PP9PjdDREvjuohn/xXRqs35PVdv7fmEwpF0ssr2z1GXI35NvYGTCIru0WLZ1eZvvo71gk8iSz/zLFepApZsm6KM/el+SChXUM5a7gZc26jFbX+2/BxjB1r9w9iLQWGvSppqp4FwhznJIQUyt2jE+7tn/1nSwzgb+paufCnPNF83S3sJ/dwiWzBvoKW3D9gQxoogvNDt5Ag2wz/BMUtt/zRmSRaMfHHF1C+U5/gJ
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(19092799006)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KmY25BVhLs799ORGciJ5KNbQxWLQM9IPghVygdlfa93H8NHZCvOFrmptcT4k?=
 =?us-ascii?Q?HY4BGRs0M/eP071y6vDYKuUI4EtOgC/FJjWUjyUnAplX9V+yK1zWgPLhodos?=
 =?us-ascii?Q?fT0e2wVzrTBw3rH0zcD5xc1vK++Y8kqHl0bLJnhj7my5d2P+nYCaGrFzevKf?=
 =?us-ascii?Q?fmdC6bY5en03vpISv5WqJWTvnSIaQQXDU96lID9DieoXBlYtf8AHGTYZVa9c?=
 =?us-ascii?Q?jbFWgl64FKuR7i0y5ec5u50HL/Xda/o4mosX6nkwWdql396SJqEJVs3N8AVQ?=
 =?us-ascii?Q?vKKWTSwAEf0+8MifBQ+9ojOHy8+7PpcqdoFqRX7Gbud9ZZvUy+GYpDgPjDUy?=
 =?us-ascii?Q?XdSzH3ZYJ7yv9EWg+XSdwlEXvgDFLftT7wIl/AF3iAfQ1p20il4cEczc1c1J?=
 =?us-ascii?Q?ZPGUzP+VTzJcruilSDOfPQ6mhBBEzi2r7dAiN+0d0gHWKkhBwEXH3+6XM+9C?=
 =?us-ascii?Q?TkfFV8MzPJcdTPFsS33NVzqf0gLE5bawKZiCH/VJ6hjIcs+uBgYgD051lyVY?=
 =?us-ascii?Q?U/Ep0ljrz9mHjEHUtk4Y6zX8Seu2vBFddwuzyPOIPVz0xJT/h+nYAczsWbdP?=
 =?us-ascii?Q?wIo+1KYLKGAVBczG9IvNy7yItH8cOKKnaelHPQZizDhm3bWuRLVpkTAnzRAw?=
 =?us-ascii?Q?8ILlGFGOaqW6xhM96xWa2JMtXGkce+Yu3W+9eCyocWur6O2CGL22EDOJNCih?=
 =?us-ascii?Q?xskUV91Ys08dlbZKyTpivkHnzSk2OwPJoEqQt0cLrG1AScZqwXBtxSr9fNPx?=
 =?us-ascii?Q?+oXZyNvnT/VY8epTd0pXXEe7JcS/uvvZX5V/6bBYCU6kaP/abg8SKSFaltAF?=
 =?us-ascii?Q?2Y9Aym+jIbEKeKq36RYsr/eZ4UUirQaq5qqrtspv6ts8FPnue7E5PyVmPgLo?=
 =?us-ascii?Q?Qzz8pUcSR/U+NUAHOL3Y1vv5R9kJryBNkklT6HP/I7PRSZPjAK3QVbEOO+Zs?=
 =?us-ascii?Q?gOeIsQULYzjt3COoebOYAQMHiiFD0fd2uyqixLoDMATpSrgbSjOWnX62pTXj?=
 =?us-ascii?Q?/F/pFwOEDxABs1UklzFJgXPk7dEkltJtYCXt/xla+DDoLwhOJn+0YPNJei18?=
 =?us-ascii?Q?1SZh8S63RjByv7S6xBydmzHpCiQSonrVmMIPAYxsCqh8hF8WTg1kkKEiVd7u?=
 =?us-ascii?Q?qRInbyGl1FjTUZpZEpjl6trxoNzWHMdzPD7BACI9srjoZhgRiyBD4N0nKADk?=
 =?us-ascii?Q?MaQrwk2uLeyX+KijJW5+AeW8icnk+z4couMpz6Kd/a/xHI0uTpw79SjJxlg/?=
 =?us-ascii?Q?4dmmIt5Bqu/o0d5rfeWJHqpvNjhNrq091llMPN5a43iV4Ffg5A2HqkntphXp?=
 =?us-ascii?Q?9mk1LYjJwHfLWOT667k/rOBnDnmmYaRaoKVpdqG54nEVaT5WFBER9wVsY+Is?=
 =?us-ascii?Q?foBV2/QaDvMnl3P91kWyDf0Z//EwGeqgxk+23gL5dG2cEoRcPD6lv22ojPJU?=
 =?us-ascii?Q?Hpbo+DNJIzJ4xyLukv7VGts6BJGN7WayC9W0XMnWqO3bFyVNTZyLxfJRIott?=
 =?us-ascii?Q?/Er0JntM5R6bUWhWJD2Ss4hSUqHDFM7qRyNmh7u2hF7gGnrIRtpmnRnR9zLg?=
 =?us-ascii?Q?/2wYrjaHKfumj60NqcS9u6xlK43ok2+vArEMTfMIK3+0ikdYxxaoqJU9x30P?=
 =?us-ascii?Q?vMU7AjdorRuDIJ3nR+PZZyOeJkoHQ3aFgjlL/9a3f5tF/vnFYzemdxUTrqWN?=
 =?us-ascii?Q?4FhfbH7QNl616JdoRgQOVPx2yAt13b4N4G5BDkCaCyA5fUQtDIK144Bb3UPd?=
 =?us-ascii?Q?OPala4buQOfGoryV9P4J3SZkLcAgP2ZK/yw5cynJ4QjK925fz+JH?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77fe8e3b-49a0-45f3-c5c1-08df5d0b65c8
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:32:44.4908
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HE7NtemoXFRsLmUnbvH/b8v8F4PCysRzmt6+5hoqvLsPLzIiJoYBzCtGpzch4II9PcyIm3FWW9Cy7xKL/N818BgrMrOJ+toQGIRCJChHSCYZNlAFqkSks2SWQMtz0C/R
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8410

On Fri, Dec 18, 2026 at 09:01:15PM +0800, Chuanhong Guo wrote:
> [You don't often get email from gch981213@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> Only platforms with AXI_DMA_FLAG_HAS_APB_REGS have APB handshake
> registers. On platforms without them, such as Sophgo CV1800B and
> SG2002, dw_axi_dma_set_hw_channel() logs "apb_regs not initialized"
> on every peripheral DMA transfer. With debug logging enabled,
> dw_axi_dma_set_byte_halfword() also prints the same message.
>
> Return silently in both helpers. The absence of these registers is
> expected, and probe already fails if the driver cannot map them on
> platforms that require them.
>
> Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Changes in v2:
> - Drop the message entirely, including the identical debug message in
>   dw_axi_dma_set_byte_halfword() (Andy Shevchenko).
> - Link to v1: https://lore.kernel.org/r/20261216-dw-axi-dmac-apb-regs-dbg-v1-1-9810e9825856@gmail.com
> ---
>  drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 8 ++------
>  1 file changed, 2 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> index 940b196b69d1..02d23abd3766 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> @@ -405,10 +405,8 @@ static void dw_axi_dma_set_byte_halfword(struct axi_dma_chan *chan, bool set)
>         u32 offset = DMAC_APB_BYTE_WR_CH_EN;
>         u32 reg_width, val;
>
> -       if (!chan->chip->apb_regs) {
> -               dev_dbg(chan->chip->dev, "apb_regs not initialized\n");
> +       if (!chan->chip->apb_regs)
>                 return;
> -       }
>
>         reg_width = __ffs(chan->config.dst_addr_width);
>         if (reg_width == DWAXIDMAC_TRANS_WIDTH_16)
> @@ -575,10 +573,8 @@ static void dw_axi_dma_set_hw_channel(struct axi_dma_chan *chan, bool set)
>         struct axi_dma_chip *chip = chan->chip;
>         unsigned long reg_value, val;
>
> -       if (!chip->apb_regs) {
> -               dev_err(chip->dev, "apb_regs not initialized\n");
> +       if (!chip->apb_regs)
>                 return;
> -       }
>
>         /*
>          * An unused DMA channel has a default value of 0x3F.
>
> ---
> base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
> change-id: 20261216-dw-axi-dmac-apb-regs-dbg-4f0d4ae6dcd3
>
> Best regards,
> --
> Chuanhong Guo <gch981213@gmail.com>
>
