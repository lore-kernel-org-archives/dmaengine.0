Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848082;
	b=PfkHSEKJInCFSPoi3mUpEir+ON6g1k9hy7qY9LCCLuR6xC1puXzeTs0ge1ak96+0sSqB
	 3vVdF1hWP26lmEG3bdRu1pCRVqUi8f9GnyW3XO1J7RDFrorhzHDkYGRKkcfMRgIvkKme6
	 bS8ZNg3UgWmqMTj1B0H0yuRSsse6kFXSn+//UE5p/QNwDWVHgX42aHERrqUE0ofd9C8jP
	 62++35sifMlidVhJ8azpzdvs8fN+vEJVJ1cIALkcoLkl3HrCyp6qso9kClWwY8liiF6vA
	 CEBW+McnGxM5Cyg4Z5Tj9p9omWsiCOF8FmMhz7x/NJkTjhQ8o8b9kEzooxlNB4I+FNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848082;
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
	bh=lYBPgLpJg4FnCHXQfTXqDEI+rA97DkfcAnNArm8fktI=;
	b=Nep1mne16zGcDiSpG7GdXIzdigCdCFt9Cep9xSzFb5v3FIq/b63N7ssaxlrs2vtHRTLb
	 627em/Uc43ZGcYppxKoMrLs2xLvD1HzVHmHp6zRCI8h09gNL/sWtjskAGlaWvp14niqm/
	 TIwZvifMPeiuC6U6oADlKMGqH2pxGfeYSI7EjuIVES/kyFCu4K8olOVdN7vaaJ/wVyg8+
	 hQdVhm718BBrGUJTnertv4sx6nbJJxel3/becj+WM6v/zqlya8mx8fWTXyvIa9S53eSOX
	 sLT9HGReYHQuDwrwsp8v43ZzTNe28dzruiVBYiIzAemXFNM9k6pn+kchA5rKXPRRUuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HwoUWAas;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.13
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013013.outbound.protection.outlook.com [52.101.72.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C662606A31A;
	Wed,  9 Dec 2026 20:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C662606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HwoUWAas
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bWpaHLOEnSbu4dwsF4qDMOWXszrpeZyvTLxm3lulWswY5PIEpaAKbSUSTJlB/PeQSAzIsEiG/mclb3c2SmvTM51NNV5TRboNf9bItIo5tIZOkgWr+KRCXtu1i+9KSuJWrPxZ7LnE8X9wrWBxqSc3xRJ4X7WOKl/+PsqLlA0y1EJe1If/JbN+dj1hgRs305cCRr/a1UhEN2ewIy6ESv41Rb64z+YuSOj22XboFyXfeVcme9un2ETaPohNCxnQ0aPMElJe7nOWYqmArxDXtREL/b7/AXkjA3A8k7ygUZzGSZFwD2xOHJtiWNnux+TDgrd8UrFo6e5YyLEthjOqtX0k1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lYBPgLpJg4FnCHXQfTXqDEI+rA97DkfcAnNArm8fktI=;
 b=AADq8gtHUJ+Wy/k9TpKMd6eBgJ1o1vaTIqUwRWjs2UrxU8SD3l8fjQahR9jrhkFHu2EvO+z6sgQUVD9V8e69nfSHxEz3LiclAUiifBSxYYwN1uZEnRiFzdYRU28CIkBbD4/wEvcc6m/N2hCw9AQxHiruzl9BmP3QqVzRW0JfiwowZOSGD81XzU4TSFvDd0LXefWSSGSdq1tupA6LLbe5sWvOvrn0EVa0dscVkXHjI9uIf1cnJCFENL6r821JVGogOFYtCXrcqs5nfbj90gieeliY9YfRQzlhkGuposyWD2WXK9xjLxkHG2JhxRtdLStyOz5kz6lsTM/F3iKMiGkvxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lYBPgLpJg4FnCHXQfTXqDEI+rA97DkfcAnNArm8fktI=;
 b=HwoUWAashscdOKhaXqHaFiMPQJYPxxTK3HJKErGpQEJI79uGgJN/RtXLGfJlI0K4u42YB8/D1894EBJjerd7p3J6q/tdcb77LxYZeDXDZ067Ay2ShJp9wdLgbWoI/x5oAkuktOMSfKxKiFGpjgpCE9jv1pcv5OGHTjpxwlQ4sKZBa46AD9lmBJTPkW03v+OINmhMofTMjUvLD0iwPEHSy0M3htgQWcSkqKKWw1iXrt022JBGDZ2RpsWbkYw05F/4MD7L6hyC3o3dgsdYJzIW/01PxcOYc+ea8QN18G8Y1EAnqa4VWTgnboZ+/RgixXq5pIkCoQ7JgDnYYj2tdSLg5Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by CPJPR04MB606764.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 20:27:59 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 20:27:59 +0000
Date: Wed, 9 Dec 2026 14:27:50 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Allen Pais <allen.lkml@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, Suraj Gupta <suraj.gupta2@amd.com>,
	Srinivas Neeli <srinivas.neeli@amd.com>,
	Frank Li <Frank.Li@kernel.org>, Michal Simek <michal.simek@amd.com>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v5 20/30] dmaengine: xilinx-dma: use dmaengine BH instead
 of tasklets
Message-ID: <axm5xvzmHvy6gEvG@SMW015318>
References: <cover.1796741955.git.allen.lkml@gmail.com>
 <f3063f537308e316cdeace9b85f2835cc9735c53.1796741956.git.allen.lkml@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f3063f537308e316cdeace9b85f2835cc9735c53.1796741956.git.allen.lkml@gmail.com>
X-ClientProxiedBy: CPCP307CA0011.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::6)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|CPJPR04MB606764:EE_
X-MS-PublicTrafficType: Email
client-request-id: 37afe654-9989-4683-91b6-d9b9fcda102d
request-id: f6863424-5da2-459a-4c87-08df5632ea87
X-MS-Office365-Filtering-Correlation-Id: f6863424-5da2-459a-4c87-08df5632ea87
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|7416014|11063799006|4143699003|261009223027099003|6133799003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261102124527099003|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	7D7l3uUFKRMil1PT3eXtzo05ZqxtcJGsKRGzCCaltJk8PH8IvEouZcWJ+r4s5MN9o6+OR5k4w0vwD37p/xzbavq2sZwm+HoXfBGNCmzugAJxfFLFkwAjnfaUTSh/7NAc4V0UZT5mo8SwDWrIAcoq6RDYPJvvLMG8TdEp48BbrlYcf/oirapvCiyUYNHK9+AlVZ8oMmFlL5irwysCuR7ehkLBItMWCdAWtY4w/LU6xGC7IJRHjV6ARWQpfVyQ+9d44JLwZ9vWXVNQPQDS1cnDzKFMuDFoqyG7+R0GJIQQG36cHZ1G6fhZ+2BgoqqolEyLYDX7/ZjxP7YlYDOfEwcR8fmy7pJ36KGXfCeVOfe1HDCeD3a/z05UzZGgtfPV5vA09VLv2x46Vn63hJWtE6BtlTXWTcjnFP2pEiLcUYdu4m5X/YV2b0BqfSUUovvv8IOv+U63bqAvRfaATSxTEeDZgMii/tA5W7SkJo9QTPi7J5c4CsAYJj1sMD7Y3m+z1kuRjATMRd0A2uoON97XWw2pUEEbgut0yTjeaSh8TWplFJPPKNQsrixRolWgIHnUUgqgZG1MC4LMCkdHoRcQfiLfHGFf9oHS3Jx3bQhdawTMgSzFIbon1XlSnBi5NYYbpYIcZKGYJOD0WNjZYmFfL+v/LD9bjS4o0Gix1SVMMTSMw+g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(4143699003)(261009223027099003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261102124527099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?R1eRMdNj92GlgBMKWEhTX5QDt54rJxS4hKnCaBmMbmJPceyXyIUpxIaqs6Ns?=
 =?us-ascii?Q?R8e4UHNY0ti6j6O3pfZyRGlbnghdFy2o65PGz+NHS8vrLTGn8iut3fvXdBDk?=
 =?us-ascii?Q?CuWwcnTl5OgiwMfij4+KPFW1RTO2gowH1cWYz7LVwEespS+8/+zsFH9UxyV+?=
 =?us-ascii?Q?jjbkLtY2Y6F6ofKAqzAdFtKlTdmScGYLt2TOK4tL1T0a139JmOyZhkif120a?=
 =?us-ascii?Q?BaMvFN/I/HMpTgC9dFj0P28vRVUHJsSE0/+9/T0+rlZ7gzIau2rABCww41qk?=
 =?us-ascii?Q?UTDKFDBtarVGGOMTo1YNep9+29E2ErpjmTRAEGgmzIH8a9BYLB/IcPOGm25m?=
 =?us-ascii?Q?7bExFynN1X+cNoWW1gWhYYlVdxNqtB5Ypy/Wz4NT7djH9xtvNsqX5iLkH5O6?=
 =?us-ascii?Q?tYIazzcvXwjoPoGmDw+YZSKY0UCORvXT3tpRJDL+euBK+dDGuzBUw1ZdVbkj?=
 =?us-ascii?Q?J7ucWERp5ZxSDCdBWXXQ0GjhYMgk4gXyNBRFH3TsLz0s5cfSoZ8lIzJHv4Vf?=
 =?us-ascii?Q?tw66GRpXfKa8AseYRMF/O/xKd5Qsc5Ai8DR9Caiiz3lhb7ii0XqtT1uzG+UK?=
 =?us-ascii?Q?51jhb9UbzuZArpIsCIZ64lNzeLzdIS7zDUl6VcibZvzKOVEx9ScSg+H46ZDg?=
 =?us-ascii?Q?8tmA5V614bWT4+oaAfSzDCHuvnaBIxvUBmw/tAxUAQzGap1YANhzwzCDEmGr?=
 =?us-ascii?Q?RODtN0EOHBunMTS81YpBynfXRSnKuBs6Us207/ki4IYnF4TjEiU5sLE/DxRN?=
 =?us-ascii?Q?gEGfD5zLgvVCJmATuWrQnu02Tgc7o8rphi8JoWbyNKNYD1FjJ9OJcP3h7R0u?=
 =?us-ascii?Q?c6iZkcT/sBbs5XfpQNER0SPR2ovlwA9hZXeVaENTg4Udxh61HkAZTlFz6xNi?=
 =?us-ascii?Q?eGXFLmkUeaKqx+/QLTC0yB8E2H/fO5siIrAyz2VOIdvjMEo/xmCQM8zkLpdT?=
 =?us-ascii?Q?2krpPi6aCl382awskyrFpkVq9KSXFCgX9vgQZJESy/OjHTJwkbirSV3kJt6L?=
 =?us-ascii?Q?URCqHs5VQHDsP5V57zfV5Z0xQXXaV6FSQ08keJzvQVdeKCK+oWeHpNpoLCze?=
 =?us-ascii?Q?AHzWxUrAM4cqE5YX/iSw+mr5v4Nur6aZ2D3q/Jsf7gC8SIjJXmgAacxiPbv/?=
 =?us-ascii?Q?PCqdlp0z4JOkBWD+Onz0MYaAmDyVywmc6LdsvLpcQrI3ECqbTTxiZuccVMDy?=
 =?us-ascii?Q?Hu6Hi8sGiPbY16sSaQlqKsu4XRE8qz+zdagtgdQIxEZqTxAnVsoq804nUh6/?=
 =?us-ascii?Q?3XKLckhc7yVTkQhDtP/CR2x6saO2uBUodT/3S1xhhwOBxaJgGalI8KAUX2Mx?=
 =?us-ascii?Q?UJMvAg+gC1+P4XLLD9Ty/Yqj2kqTKwGtK6RME4p/J8zBZH4TsrV2FXg3+Dtb?=
 =?us-ascii?Q?2bki/WMOD2vNNuwEIYpWXxe6EjcWOhiowQQkqAGJ9IhaLEmeqoUUEuU29oo0?=
 =?us-ascii?Q?2pG6p495QwQyeQyDUdcuKQK1gStBpBXS4XH3xoEl0axuNp+cOgbU5UpPZwWA?=
 =?us-ascii?Q?zucNygzBBAI4JkNU/xrNmCmAzxP2z6zheFl40SmywfAveuQBUoD0jBFF8eSF?=
 =?us-ascii?Q?guZyBoEmGQ+eeKlyvq/bv4t5RFWWa0Brf8TaPnUd3Fx9N2tfxKnMWG4GHHDy?=
 =?us-ascii?Q?tHCrP3ccco1bdGhi0Q+jLk8Fb1cR6ziRZOon2G5mmyylHrdM10vVI2VID/PH?=
 =?us-ascii?Q?2U1DI0Jx8es7jBPwL5egkMlcziJShCbk/dWVXtJcXELKQd/wSMyGEBIic8oe?=
 =?us-ascii?Q?55FVnxGY8EyZUmS3DxzKeVMIte9j1vlMck7GimbW0F6ZBI5f/MP9?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f6863424-5da2-459a-4c87-08df5632ea87
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:27:59.6013
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nllUkU2WwVZAtT5l2Mwq8FuIWsAlJBtyBbdBzLDTXAHoAJZaBSdEfXctVXUIK2IhHdBXVOVUUbLpAQyzmPThQZtuCrx8X1ka0u1B24GExNC9kNpA0SioB+UE5RiOooFp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPJPR04MB606764

On Tue, Dec 08, 2026 at 07:19:37AM -0800, Allen Pais wrote:
> Replace the per-channel tasklet with the shared dmaengine BH helper.
> The handler continues to run in softirq context while dmaengine owns
> the common scheduling and teardown mechanism.
>
> The MCDMA interrupt handler scheduled the tasklet with
> tasklet_hi_schedule() since commit c77d4c5081aa ("dmaengine: xilinx_dma:
> Use tasklet_hi_schedule for timing critical usecase"). Use
> dmaengine_schedule_bh_hi() there to keep that priority.
>
> Signed-off-by: Allen Pais <allen.lkml@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/xilinx/xilinx_dma.c | 20 +++++++++-----------
>  1 file changed, 9 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/dma/xilinx/xilinx_dma.c b/drivers/dma/xilinx/xilinx_dma.c
> index 0336941d40958..0834a167124bf 100644
> --- a/drivers/dma/xilinx/xilinx_dma.c
> +++ b/drivers/dma/xilinx/xilinx_dma.c
> @@ -414,7 +414,6 @@ struct xilinx_dma_tx_descriptor {
>   * @err: Channel has errors
>   * @idle: Check for channel idle
>   * @terminating: Check for channel being synchronized by user
> - * @tasklet: Cleanup work after irq
>   * @config: Device configuration info
>   * @flush_on_fsync: Flush on Frame sync
>   * @desc_pendingcount: Descriptor pending count
> @@ -453,7 +452,6 @@ struct xilinx_dma_chan {
>  	bool err;
>  	bool idle;
>  	bool terminating;
> -	struct tasklet_struct tasklet;
>  	struct xilinx_vdma_config config;
>  	bool flush_on_fsync;
>  	u32 desc_pendingcount;
> @@ -1173,11 +1171,12 @@ static void xilinx_dma_chan_desc_cleanup(struct xilinx_dma_chan *chan)
>
>  /**
>   * xilinx_dma_do_tasklet - Schedule completion tasklet
> - * @t: Pointer to the Xilinx DMA channel structure
> + * @c: Pointer to the Xilinx DMA channel structure
>   */
> -static void xilinx_dma_do_tasklet(struct tasklet_struct *t)
> +static void xilinx_dma_do_tasklet(struct dma_chan *c)
>  {
> -	struct xilinx_dma_chan *chan = from_tasklet(chan, t, tasklet);
> +	struct xilinx_dma_chan *chan = container_of(c,
> +			struct xilinx_dma_chan, common);
>
>  	xilinx_dma_chan_desc_cleanup(chan);
>  }
> @@ -1979,7 +1978,7 @@ static irqreturn_t xilinx_mcdma_irq_handler(int irq, void *data)
>  		spin_unlock(&chan->lock);
>  	}
>
> -	tasklet_hi_schedule(&chan->tasklet);
> +	dmaengine_schedule_bh_hi(&chan->common);
>  	return IRQ_HANDLED;
>  }
>
> @@ -2038,7 +2037,7 @@ static irqreturn_t xilinx_dma_irq_handler(int irq, void *data)
>  		spin_unlock(&chan->lock);
>  	}
>
> -	tasklet_schedule(&chan->tasklet);
> +	dmaengine_schedule_bh(&chan->common);
>  	return IRQ_HANDLED;
>  }
>
> @@ -2740,7 +2739,7 @@ static void xilinx_dma_synchronize(struct dma_chan *dchan)
>  {
>  	struct xilinx_dma_chan *chan = to_xilinx_chan(dchan);
>
> -	tasklet_kill(&chan->tasklet);
> +	dmaengine_kill_bh(&chan->common);
>  }
>
>  /**
> @@ -2831,7 +2830,7 @@ static void xilinx_dma_chan_remove(struct xilinx_dma_chan *chan)
>  	if (chan->irq > 0)
>  		free_irq(chan->irq, chan);
>
> -	tasklet_kill(&chan->tasklet);
> +	dmaengine_kill_bh(&chan->common);
>
>  	list_del(&chan->common.device_node);
>  }
> @@ -3161,8 +3160,7 @@ static int xilinx_dma_chan_probe(struct xilinx_dma_device *xdev,
>  			str_enabled_disabled(chan->has_sg));
>  	}
>
> -	/* Initialize the tasklet */
> -	tasklet_setup(&chan->tasklet, xilinx_dma_do_tasklet);
> +	dmaengine_init_bh(&chan->common, xilinx_dma_do_tasklet);
>
>  	/*
>  	 * Initialize the DMA channel and add it to the DMA engine channels
> --
> 2.43.0
>
