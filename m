Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320454;
	b=uiyjf551v1HfAthpzlZs0NxULFlD0mhgOxu3Y9AigmwPdOYI5+a9hRGVJnqufW9oaYVe
	 oCdzuTwL0uukdpeJEDZaM3Rc17Y9K5hhQuhD10movBAd0OazQ8pafmFzUgd4ucCxWUL7O
	 qLUSpWdfcMBE4fP8OOdlLRDdGRntv5w3BTC0XZv3goAFd5+zDOMQBVWyeb+imFt4Um1M/
	 vit8qXn6qoLqQY2/zkcf91lgVx9dSlwM/sXu259mvg2hD97KySaElZ1fNoOWFZoHDoxdl
	 2aC1AGMnLL5LwN7KzOB7U/XltKz6c3ZvHDy1sxmRR9G+bSzIPuiYwxXlsIEc626Aavw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320454;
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
	bh=ToEV1AvmfzQK7UoFBFtfwsOWYpwqhQfWus0SDxkO/4I=;
	b=h8lawLiJfhyp0Kom0YdnbkrTFRmt1GozF8a9ol1PtbPLlqrWa0Gs9I9WK4XiymkXutIt
	 mufZElrcJNQCVxS791LDhmwgER4RgpkKy3oEIp7EUSin01lgLMNl4VX1EzZrObvE4Fjso
	 vOPEyuzNntLyF5d7JYI7tZNKu2wfD6X2ctECAMQcNybHOLYetewJejotRwwblGVOSdjWN
	 T9u1i0xi20/WoVDJQpUoDFgsjY3PrK3uxUaZNGrFW6RQSZczU1apgTqWWjK6m7AX/L5Fl
	 hVHgy2Be6HSreawQkuW6sSlawXJc3qfh0sQrLBsVGneneueMKG4RS8qWIKPeGGrzHng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Vs6EGpOs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.31
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011031.outbound.protection.outlook.com [40.107.130.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33B9606A32C
	for <dmaengine@vger.kernel.org>; Thu,  3 Dec 2026 17:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33B9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Vs6EGpOs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vyws7dGmRV584LVm0lRTLTY1TSeGit0UUkRwuARMtvNG7lvsX/V+DbY4ytCgyjlFTdAQeIgM7hlmuUNpvUUEAI2CK7qsWT+BoSEN1RrYj/8zqfCvcsaSrOfxJ4on+DQB6lrKGnT9vgUJn4ShZaiwlHHGOkej/t1HCXRQmYoh2xsM4+m5bzdWILJGBh0xEvVaFZUI2m38SI6XM6BM6F5aUhwWgwwRm422VKdSc6QMbsyuuObmbrQZ3ng0yS4WfW4GzTLGeE7oVrmPjCxZguvXQnSk/7WTWwoBntIMpiEtp5e0d4nASeRecxGHE5f5Xxtwk+xj4CiZAzftdo0v6xjmzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ToEV1AvmfzQK7UoFBFtfwsOWYpwqhQfWus0SDxkO/4I=;
 b=mNXVfpKw/6aS/ZpBvIoNN2JftgdutB07a1Oawlw5irYFWAzix/XMH2Hmi18Plx9AgjBgikpSf2NUycIpFDyMT8DIqV3/buTRVnU3M2eElSYLl7M+W/ubpCC5/c0QxICZ8CD9Ztko7CRMaVZcHycQaermTPIStm+ZLVfu1aMgRj0l5wihM+3gO6DwH4MzdJrJrtLmjlVV+DD6qW3zB5LoauWaW2R7ITkqXdGCDptSPIaZu1Sl7GKuA2N4blC/1CDllK4bP43S2FY9QKDAo8bPSGDlNXzwOV/6IBZPFsF4xEsLEEPKIZVyanpIb57jSxEuxkIUFQNi+vdBS4KH/o3dQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ToEV1AvmfzQK7UoFBFtfwsOWYpwqhQfWus0SDxkO/4I=;
 b=Vs6EGpOsCWYouL5idA2uRLmky2j1TF0re8no11yNN/f8Dhqw/LzfxccisjQshJkRUH/K0si8CU6l9gnGHQkzuLBljIfnFfI0guRuUN8tU/MxgvSLck6idaoANEUHn4UFJxDx8oSkyUjsUDq6Zonod8L3pB/eagAY7bto/M5Q9uH9tj5IyZrAcGJOK6cNsyzV/LAecW6CDI2Rh8+ImP/dFl0ACE18Wqm4hTxnxDUuLIQ9BFkprhq0CFAM0zaVry+arEKpbgFLQ+DA02aegr+YAJaHzIGkvsDrqgFe5DUKRGFQl9tITz05ZkumtziFr6yFArK6Xx7LhQD7Ah7cSo8pxg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AMBPR04MB632064.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 3 Dec
 2026 17:54:11 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:54:10 +0000
Date: Thu, 3 Dec 2026 11:54:01 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Julian Braha <julianbraha@gmail.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, dave.jiang@intel.com,
	peng.fan@nxp.com, rosenp@gmail.com, dmaengine@vger.kernel.org
Subject: Re: [PATCH v4] dmaengine: ppc4xx: remove dead 440SP code
Message-ID: <axGsuWpgtMyWF7Ur@SMW015318>
References: <20261203173623.2525466-1-julianbraha@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203173623.2525466-1-julianbraha@gmail.com>
X-ClientProxiedBy: PH0PR07CA0053.namprd07.prod.outlook.com
 (2603:10b6:510:e::28) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AMBPR04MB632064:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2461a224-e17b-4615-afe9-88123751da10
request-id: 7dd87816-02f3-4e31-346d-08df51666f5f
X-MS-Office365-Filtering-Correlation-Id: 7dd87816-02f3-4e31-346d-08df51666f5f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|366016|1800799024|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261026140227099003|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	/IoAuJKwXCOQgQ5PRuYa8WA9n1LwSXn9kRTDTeTto7DDYh0VaH6zE6jtv+yEKoKp/0dqpzmB91CIRUnBRc95TLkLEeBUOS1rmd1EbGanoboYu5jHhAki457fEyDc91rAb2RrZozVXTwuvTnySJn7bP/2MWAeEiLEkOyL9PiP9rPgQW0OzwR3eegg+icNNF4z0OLMJZlRNCEBsE77S5FLYjl4tkXeG8XlxW3mBtpRwRKEm3SfuG+G830iFWOxNPNsfMF6E3r/WKK5mx72v59o5kOB+1Bl1zUFRH1wwHtWntn7ESJSpZ8C356wrmqfaYpC9UqaQYsu0JylMp0uFHGV/eo2FM/Ck5KvYQvCfjkeMZrYMQ2rcmFO7OiPIvew6kqrKOVuWm5iJM5WlolCDN1VZrLLflZxZPYadmiaGPtmLMTQQcj9KzTRRz2PLlvJ8RmhfZqRiRKlMB0BEvD8mbPn8lBjYt+bNXLvtnvUonQVhNtzNhS2futfAkMrZ28vir3qvMcZjQ56EoPvog1PDGYCfne7IDq5I6cZLejLfp4KOHm4U61pH+PvuFwONrcxrTLsG49MGIeJ/TiMs6BBprwcmU8zlR0MG9r/gpx2DlNcU+syMyGsM8x4IHVT9BD8OG58
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(366016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xx6WC8UuQ8e6sEks8OpbanWM76HFRXMevrjbebrrBpYIj5Aj1Z7fQyb/GnY7?=
 =?us-ascii?Q?gTCWZuhfOxu7sldNC/Bdph7eGtWTeiAXvMKqWfQhdLX4QTv+rwgDPgvC0Lrp?=
 =?us-ascii?Q?IORvmt9R7LGsmZOy5lFcktlPnVABj/HSNUc9XK9zhRhJ9cVUa6AG+QEICr6a?=
 =?us-ascii?Q?MswBy5CrexirxrkZ0Vbnn5hcZkN0HCDPAH/hso6ApPMfFdK2ukEEwcN7PwGh?=
 =?us-ascii?Q?vaP/Nusr6zj8RA1wOtkry0SaqxOyMGzp9n+NL5gRm5l03ni66UeTWI+wTBqe?=
 =?us-ascii?Q?bLnr0F9ZlrECyeSL5x/FO19RmLobmS2BWLR0As9IMSkqZN79N7OyI3QtwNYH?=
 =?us-ascii?Q?nyk8hf4iAldAUHToo6OpK+8eyRIQv3fX9E6jPlU94GOUWsAMTXUSzkYlS/Di?=
 =?us-ascii?Q?xHA5iwi/5Ad73taVLNj/oD66x6MGS4p7vulqvAcQ/geDZ+1+z+hzQ43Ecl7d?=
 =?us-ascii?Q?hmsunCWhIzBdVYQE4gmYUZTK80A6qXCmaziZ98MM0INMLUh3HAnHR0KAXYLl?=
 =?us-ascii?Q?LeIWMAyhkdMrG0m+dK/OHky71l4ybKTrb2UiK5dRvsp554gQ2Zct3AaNwfxU?=
 =?us-ascii?Q?sHZFyo6Scsl1wdKFsu2ZyzbTLaIAZtXszUR3Kp821dfaeeTfC046fvtzQ7Zs?=
 =?us-ascii?Q?XdpSQThl59SiWj9Vhlw6MtJ9D2OSY4WVPWbO7fsVr4kdxnPXGlGSzE8RWxQ+?=
 =?us-ascii?Q?xR6U2PjJO+ua+qPXj/2nKtnaf2Fcaykv/0NxMrwHYcbXyiTtWJLm45FU8JrP?=
 =?us-ascii?Q?7uLFa/bX90T7fwiBbuP8A9ymt+DY161stpq4Eqzxi03LMrQFoJJ80z9MqlSQ?=
 =?us-ascii?Q?H3lCLvxcvoFjQkyGKn0EqYo60NbCBVw710EFvaDfrVQSx5E2xfxqYrjLFD8M?=
 =?us-ascii?Q?ihTPEjEeqW4yAwSnwQyx2kpyVBW5l2kqxBeLFxFpVxJL47fVDDwE0Q7w79Qc?=
 =?us-ascii?Q?L1m13z83kQxnab8v8N/w4zybnW1UfsL6Y1Kbf+3r3WmPKimaUWwohksXALUr?=
 =?us-ascii?Q?Npo9HQ6GrTtpMYWjlIzhdPmTFh77NfbNYRqZpjTA2h5U3ye7wjsbj9zfxGVr?=
 =?us-ascii?Q?RneLmgnltMsyxIe4TU5HHvEx30k5GS6MIOD3C7ZO9mmeHY792J9huiYZhOgt?=
 =?us-ascii?Q?ZUXuT9RPX/o5YgT+qAAabAX2UbpVslB/kGb4xaxOGJNPUDYoPOb/S8mJK2BN?=
 =?us-ascii?Q?mfLv1bqr3yXaEV+8iuPaBBK0NuU9ypbgkrhWb/2Ew+TQikkVKoASA7JLSQX9?=
 =?us-ascii?Q?zNIVdqyZcVmATUsvJTa00MwhaFgLGKyPnDgxixyUh3uMNhMoMxnIDp4rDZMB?=
 =?us-ascii?Q?UgIYdnYpkoILRMdvsNMKGl1w/hKOWa1h1B0AThf1QNBPq0IqQyo8ThMJRlwt?=
 =?us-ascii?Q?gCnAxnHV2VViJ9xKy2yqVNVjndiVNkX8ErieTKZHCfkNXJwROnNfNTJCutDp?=
 =?us-ascii?Q?9zD3Yewx7CYUMPrlCZG40H3vAZhA8NunrbGx50CyIuFbdantKMzyEsEmu/Iq?=
 =?us-ascii?Q?KJMBPuCN/GqR5XANWYjSQ4hUCUA3LZw0JjhDYhMnDbvfunxPf0lsHEs7QXph?=
 =?us-ascii?Q?zGV31CAixlxepKvHmlRtpX1x3h9IgkUr8BzNPDrhjjmw1LexOYgkl0rWRONm?=
 =?us-ascii?Q?SJRn9a8YI8HqoWPLjh9dN6V/dei5r6NbOJ/Lp24p9QQiY+akV0UUmr9Iw8sM?=
 =?us-ascii?Q?TLALvb3dpjy8ay59zQBPYFMpmgwUhCj1S5ABTaHdR1sXEwpJht+KLQIps9nX?=
 =?us-ascii?Q?Bjj2En9VHr1BdB633wHP0rfEJGaLGP5ojZVMnPAC6ge4XzI3TjtZ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7dd87816-02f3-4e31-346d-08df51666f5f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:54:10.8956
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JCDBzmeGOWSb/DGi7YnAuFt6CzV9pZev+8AbMAnWjWhAaJUZ2KqLAqzpKSmzVRh07jSLJPn3dyUym8AylT37jhTsRjlwyHE1bTQVCxIzWlpkfWVb7JCNQDfOunEzI5qX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB632064

On Thu, Dec 03, 2026 at 05:36:23PM +0000, Julian Braha wrote:
> The 440SP config option can never be enabled, making all references to it
> dead code.
>
> The only board using CONFIG_440SP was IBM LUAN, which was commented out by
> commit f65573314e4e ("[POWERPC] Re-organize Kconfig code for 4xx in
> arch/powerpc") then removed by commit ff5f483f3091 ("powerpc: 4xx: remove
> commented out Kconfig entries").
>
> Let's remove support for 440SP from the PPC4xx ADMA driver. Remove the
> 440SP cases for the RAID-6 polynomial and the DMA descriptor fields.
>
> This dead code was found by kconfirm, a static analysis tool for Kconfig.
>
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Changes since v3:
> - limit changes to dmaengine-only (Vinod)
>
> Link to v3:
> https://lore.kernel.org/all/20260901152341.1219343-1-julianbraha@gmail.com/
>
> Changes since v2:
> - cleaned up preprocessor condition
>
> Link to v2:
> https://lore.kernel.org/all/20260901150645.1199097-1-julianbraha@gmail.com/
>
> Changes since v1:
> - added historic details to description
>
> Link to v1:
> https://lore.kernel.org/all/20260816125615.985387-1-julianbraha@gmail.com/
> ---
>  drivers/dma/Kconfig       | 2 +-
>  drivers/dma/ppc4xx/adma.c | 9 ---------
>  drivers/dma/ppc4xx/adma.h | 2 +-
>  drivers/dma/ppc4xx/dma.h  | 9 ---------
>  4 files changed, 2 insertions(+), 20 deletions(-)
>
> diff --git a/drivers/dma/Kconfig b/drivers/dma/Kconfig
> index 01f96a8257e5..01171b8106fc 100644
> --- a/drivers/dma/Kconfig
> +++ b/drivers/dma/Kconfig
> @@ -77,7 +77,7 @@ config AMBA_PL08X
>
>  config AMCC_PPC440SPE_ADMA
>  	tristate "AMCC PPC440SPe ADMA support"
> -	depends on 440SPe || 440SP
> +	depends on 440SPe
>  	select DMA_ENGINE
>  	select DMA_ENGINE_RAID
>  	select ARCH_HAS_ASYNC_TX_FIND_CHANNEL
> diff --git a/drivers/dma/ppc4xx/adma.c b/drivers/dma/ppc4xx/adma.c
> index 9e8b3e2956b4..3e43d6b0f7d1 100644
> --- a/drivers/dma/ppc4xx/adma.c
> +++ b/drivers/dma/ppc4xx/adma.c
> @@ -4338,14 +4338,9 @@ static ssize_t poly_show(struct device_driver *dev, char *buf)
>  	ssize_t size = 0;
>  	u32 reg;
>
> -#ifdef CONFIG_440SP
> -	/* 440SP has fixed polynomial */
> -	reg = 0x4d;
> -#else
>  	reg = dcr_read(ppc440spe_mq_dcr_host, DCRN_MQ0_CFBHL);
>  	reg >>= MQ0_CFBHL_POLY;
>  	reg &= 0xFF;
> -#endif
>
>  	size = sysfs_emit(buf, "PPC440SP(e) RAID-6 driver "
>  			"uses 0x1%02x polynomial.\n", reg);
> @@ -4357,10 +4352,6 @@ static ssize_t poly_store(struct device_driver *dev, const char *buf,
>  {
>  	unsigned long reg, val;
>  	int err;
> -#ifdef CONFIG_440SP
> -	/* 440SP uses default 0x14D polynomial only */
> -	return -EINVAL;
> -#endif
>
>  	if (!count || count > 6)
>  		return -EINVAL;
> diff --git a/drivers/dma/ppc4xx/adma.h b/drivers/dma/ppc4xx/adma.h
> index f8a5d7c1fb40..0ec35382d274 100644
> --- a/drivers/dma/ppc4xx/adma.h
> +++ b/drivers/dma/ppc4xx/adma.h
> @@ -19,7 +19,7 @@
>  #define tx_to_ppc440spe_adma_slot(tx) \
>  		container_of(tx, struct ppc440spe_adma_desc_slot, async_tx)
>
> -/* Default polynomial (for 440SP is only available) */
> +/* Default polynomial */
>  #define PPC440SPE_DEFAULT_POLY	0x4d
>
>  #define PPC440SPE_ADMA_ENGINES_NUM	(XOR_ENGINES_NUM + DMA_ENGINES_NUM)
> diff --git a/drivers/dma/ppc4xx/dma.h b/drivers/dma/ppc4xx/dma.h
> index b5725481bfa6..17cbb2d1ee1c 100644
> --- a/drivers/dma/ppc4xx/dma.h
> +++ b/drivers/dma/ppc4xx/dma.h
> @@ -70,20 +70,11 @@
>
>  #define DMA_CUED_XOR_BASE	(0x10000000)
>  #define DMA_CUED_XOR_HB		(0x00000008)
> -
> -#ifdef CONFIG_440SP
> -#define DMA_CUED_MULT1_OFF	0
> -#define DMA_CUED_MULT2_OFF	8
> -#define DMA_CUED_MULT3_OFF	16
> -#define DMA_CUED_REGION_OFF	24
> -#define DMA_CUED_XOR_WIN_MSK	(0xFC000000)
> -#else
>  #define DMA_CUED_MULT1_OFF	2
>  #define DMA_CUED_MULT2_OFF	10
>  #define DMA_CUED_MULT3_OFF	18
>  #define DMA_CUED_REGION_OFF	26
>  #define DMA_CUED_XOR_WIN_MSK	(0xF0000000)
> -#endif
>
>  #define DMA_CUED_REGION_MSK	0x3
>  #define DMA_RXOR123		0x0
> --
> 2.56.1
>
