Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796241814;
	b=r+h6V0ibc1hjhTA2aQveNQlpSjsEcTNBLxrblxlxgwmP8JKlZtTwzhQ1XY9vcBCViJDb
	 scDn0EXKgropiuL2bV1RHTp3m8roGEF//3cLj2MlZtseafbQ0cZhoAydZB3wSv69z7ve+
	 XNnwxuLWxYWNeVOb8SOg4WCmSjiMLssqJh1DY/S6diB2gyDAuFF+Z2S6eKkTQV0KlIRki
	 p+yeSKRQs9p5f6J/TyyEApy3NQqrnjlD4/mMRwUI50i0FPfDS9sxrNDGY2XyrbpB7+oA5
	 y1d3pIpD17cXfnQWiwDp+BWmuFqwSCjmSHq9BgrPcK/zAQKfMlnfjCC+ME/PvE6EPgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241814;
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
	bh=moGnQCtWR1b+QJb/KxdCGJgIZzKtleeWwMtExY+0H4A=;
	b=dlRD2r9ccdJUl/+Ktigmz8XutvNMAlqD9MD8D/n5aayh0XDi2k/LFQzx1hjWhvY8b0fg
	 rRJ5K7AxdAxm8jWEh12+d2gYzBzwVcL0HS+8G6Jp8tZRGhX4GZnHUNNLOp51n6+QW/5Em
	 M9WaYRe+oscw9SpCxCtjSfGSXpHpwpcTtsmuj3zKhG3AGFRj8dSRKhJIZTImd3BMxD9dB
	 5Hi7bp6o+Af5sC8nYrAxU0cGiHZ5/TeukhvGbsz2NiltI75DmkM4JN8XREKPp0VbV5t9U
	 ZrCf6JQdTr/zzBy9S4rADQw4XQ4jH4fICi0QbsGgoxZBwmTiEBXWfQ70AexrLUM2Mhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZxXy9R+a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.23
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010023.outbound.protection.outlook.com [52.101.84.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B666E606A32F;
	Wed,  2 Dec 2026 20:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B666E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZxXy9R+a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MFdAbTDcWUY99PbCQYeE5WaTfjJBjWgW8s8tbmJthZwVvjgeLT+fK2b3LhrOvGE/7gR8mfuAtzj9//ZtpuQRLyugqd6tMDPUXP3Qeg/XmMCdGYRMmIRIOkLHViry+BqY1LPm8t9xog3CJT2fMGBr/RB4rgysGNtmwiV3BagexSm8YIGOFCUotU7HeT7R3rxSHClZcXuBR19zwsdDQLV63B9rv5N2xbKYkghmONOpqEL2c7LLs6H7pRxra3Heb/6npZi2ka33F7jlwyn21nHJsJJw2hADVfXfWaiJHNKc5zinTgbNR8y/WMpewL8L4iOEXJcUw3US7X/ZSfgoO9bvaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=moGnQCtWR1b+QJb/KxdCGJgIZzKtleeWwMtExY+0H4A=;
 b=izMbMzJJFMFE88pNiG8ixjCP+ZYodAG8+XWDAGefv+VV2gTl5Qd8HqqWUeBuN8cR/25opU1VDs1VjCPu/AHqS5JTvQ7cuFoj88hMZQR+lhctIIY5Je2Gbs+1wgxkuHJVr+CgwjZ3PPS07tnikmFG8hLiE+G0QeXHQjVQaptjUol3B1VSTdZktKpVOwvFy9VZ2XL+TMLAMdNYEGVQvHa09j3g5ZDgCgI+N4UTneNEonevnBKfJDEwmGyBoJCnBbvq2OLsq+3eZDnJP+Yl4uZiv8TcpruTgCrx7SLgifn14K/frjyEXRcYnDoOXiChBthVgVxtrWexe/9+J/UNa0Ap8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=moGnQCtWR1b+QJb/KxdCGJgIZzKtleeWwMtExY+0H4A=;
 b=ZxXy9R+aRyn+/D9IOk5l74QZKSmcWPotzawxh9eRMFk7PNfllyBcO3ps5aYBUqwf4hRLe6PN4LQNCPA4PxaMWJQNiPuqAcN7ilKkSOgUMAkq3GvK2X/acw7rwa8OWv+hJjiSmOrRnObF3cvGYQa/BBZhpkec5WiXeKB3JASXfnSh2IjE2exwLxaOw20H7POOghI2kZHsvhHyof9qcWUzNSbhivXmhPeLMl2hfooHVZGELVV+o/KrFUWdshhLeLMAbu3CKVFesiO7sq4sBnY+XqZQMRM8Q2kODw3N8eeeSd8tVHUjHsUAKB5283AWAGeYdxKvV+/DJFf9H5Lxi4ielQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by WA4PR04MB835176.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 2 Dec
 2026 20:03:29 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:03:29 +0000
Date: Wed, 2 Dec 2026 14:03:17 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: "Pandey, Radhey Shyam" <radheys@amd.com>
Cc: Golla Nagendra <nagendra.golla@amd.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Michael Tretter <m.tretter@pengutronix.de>,
	Harini Katakam <harini.katakam@amd.com>,
	Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Krzysztof Kozlowski <krzk@kernel.org>, dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, git@amd.com
Subject: Re: [PATCH v6 3/4] dmaengine: zynqmp_dma: Add new compatible string
 for Versal Net
Message-ID: <axB5hX0zxCWE3jmy@SMW015318>
References: <20261202-v_6_reset_series-v6-0-935f9338ea1e@amd.com>
 <20261202-v_6_reset_series-v6-3-935f9338ea1e@amd.com>
 <d82f4926-f7b1-4f05-8db8-008678e908a3@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d82f4926-f7b1-4f05-8db8-008678e908a3@amd.com>
X-ClientProxiedBy: PH8P220CA0023.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:345::29) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|WA4PR04MB835176:EE_
X-MS-PublicTrafficType: Email
client-request-id: 376cefb8-6a7e-45fc-a3e5-562ceb506ff6
request-id: f5c3046b-659d-4990-daa8-08df50af552c
X-MS-Office365-Filtering-Correlation-Id: f5c3046b-659d-4990-daa8-08df50af552c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|19092799006|376014|7416014|366016|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261021121427099003|261009223027099003|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	5aF9xBMr19pHfT6xJ9y/owrj5C4YHK0TkeJl8nF+LAgjLCzj8YwjubAjgKZSGU+/fGHqbnWrN2MsMzn6Q3l3PLgTFQGuRJ5Fw7nn817CcdLUOo6GR8oRk841I4axMUkP6VzXca/LqNRZpDDt12El/y5n6HxyhiHDKraIOOgaiHey7gDaWK48Z0ladTLMEpvKw2Xor5KsgvlPS6Y/qL7uJR2cUYS6Qs0Gu7d2AeAE1l2HU2T2tiYzzcWF2oxMWmW9L+h8JmuyYSNsuuIcoDM+6bjAdNXsZBe7RqdSaSr+WlDgpuJV56Ht7hHyJBSZrjedmVkhi+vLmL0gobe08wJ0mYp4EkbCtL0HA25jfvmP3qp0hJPiqpDUrbBB1xZXOSLvhskPU+yX5wSQZ7+zRe2h6rX+fH2r3EZCqKU4++EFbF7gCzyEHlkkbICwROZhE9r/SsqGwlKtSFjBJGXWMdbtF1WToD9BtLu9yd3/vYvipZNCe/G+YK4er7TSjWYDAy1C+sdwcMd902OWU3v1eJbPnUhwHb7I2+1rY+n/J2tTN4lKSY++K8eHjnUPcpYVSpVsn61oH7yxelYAPayuoN1k5JCmXqyQb2gb4VyK8cekcuCMldK86hfY8DokdZ1s4KV9VqCTusNZ2gmfDHM0mGPH9/QznaSZ6mVIJV0eigQnrfQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(19092799006)(376014)(7416014)(366016)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021121427099003)(261009223027099003)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7x0kyiSZ4MY1eVbbNc6s7o87k7j66K2qSdbp7VueywxGIf/x5nKgIrSQRc1G?=
 =?us-ascii?Q?+yS8re9THw0Jp4zznQEkLNjJLT0Tn282P6zHU4o4I6wAzJ1+ecnygoUt008X?=
 =?us-ascii?Q?kMVsfBcazdPIqldsMTIVeo24jwo3cOeHC8AjFli1rtv2Nic3OkM0tNtSU6UL?=
 =?us-ascii?Q?rW0Lf6KbCIeLW+22glmYfxxJXFO0r4Dw3vlJtGTS2IJafnr1yrDtoHB1vk1z?=
 =?us-ascii?Q?JALDdeB3yWQI6Kl/a9Mua2oQ80zdQEXSofQNLl9BLFRDzO9Ss8BUeyTXfZw+?=
 =?us-ascii?Q?Jg9dn5AgbUu5eebGDVNcZj4/kt1v1942EUsDAhtc7BfJrsfFw1MjQel6/XjL?=
 =?us-ascii?Q?mvm1MZGV3f/l6DwQWHT8/yg45OH8xGsvC6KJZCp6qWfA3lMeJGsMTb0ifJBv?=
 =?us-ascii?Q?IxhayJ59pHl+Nll+UaZ2kRQORj/Cl4JMxDYkgJg3ix5B7bL94bPl9ImSgiUT?=
 =?us-ascii?Q?qw3Ebp/uBkmsxznfeyitjhCw+mex9TOTnjA/5TUBarkQYMd+cFTf4M7mb5OK?=
 =?us-ascii?Q?fTv9/s8khT8bnBVf10A8J0y6p5Cu6VxfrA6QXJs6orwV7mBRSZJEWjUuIF2G?=
 =?us-ascii?Q?3IXM/9V6g8rMBeLZyWQ04gmk0Tbe3BXHMg4YvvRf6obhDCloEcG8mSGauXRX?=
 =?us-ascii?Q?K8E8JCNlxrQwwHdcZJhpR2WKuZi8Y13wqjf6cQEiY0n4O339VKamomxnQkus?=
 =?us-ascii?Q?xMIrTMag8+kALCZCcDYsKX3AhwnA+/xyNljy0h6py25RFsqunkAeYNoLqax9?=
 =?us-ascii?Q?3i3gGZaFsfkQM3i7OfON1koj0+Lp1Gsg/mPhKUxjZJVWIfB0GpAmMrMs9POn?=
 =?us-ascii?Q?KlphsB5ZTfaNDK7kYX3KLMqZJFb4y5WTfWpTvrVn2ABR08CPmbmN2TEhyp+s?=
 =?us-ascii?Q?i7oftpmljsyEgd0N+VycIjDrJBttQiW/4TrKvtqg+/iUGgXjfN+WG7X3LJ/u?=
 =?us-ascii?Q?1J+ujh9R0tw5Jnuyeuea8Lysi25SMdwufEckSWoePlA99tmZVwutNlXznjEH?=
 =?us-ascii?Q?X+hwpjleRrHcv0JMND5EEdn6vQagJdO+qKLNvAckgs7VrUnny8wzbQ7WZ5Qp?=
 =?us-ascii?Q?+kAAL31Xu6oZh7D5Ej51JTJhduRyG8yr7JijtFzWJf8rEzV86KWgrL2BjQih?=
 =?us-ascii?Q?5xMmOO6v+yfNi+eTqF0YQlESHPwBCiZDFEX4nvwrBPAG3viWcdUBaT8esHLL?=
 =?us-ascii?Q?XfwbpdOF9XxVF0dNrAp6ylMqgVIqg/B7tDUvmnSrqNc9zhB+YHaveJVx4QLa?=
 =?us-ascii?Q?jKIpDRBcEOjv5pBLJ1NQZ2rxusML4IWNTmOxAv4H8vFjFB37OEfvGbiIUkTh?=
 =?us-ascii?Q?62CoVflYSMrfaduyhOBnmffccgTNMT8DCFWGqiHYl8Qac1yMw3BX6BqojN2y?=
 =?us-ascii?Q?0V1wln//ivOGQOjstMHnW3ZaPS5HmRlMGbHUpWdeQe1364EWdSDIElLDPcT1?=
 =?us-ascii?Q?zFjoHmmI6CE7N2jEzUoC0ZF0a9L5CAE3F7PV2dBwE9WGD0/LRwLn/kj8x1YB?=
 =?us-ascii?Q?XxQacnaNDiNldPJ1khlC5bttm0IOsj/qI1xYyffwbviQIudrsT/6clV1oI+h?=
 =?us-ascii?Q?HIl6VZyEgf9l4ViwQISw2iCa7fk2xxYaXecatqSHZZivuEIQ4Dc1bDnDXMOb?=
 =?us-ascii?Q?2ZCHya6CSxDhMFKMU5Gci+gEKomiyFBc3j/TbtsoDmkefaz59WuvA5FBze1b?=
 =?us-ascii?Q?qNIuRm1Zb5AJ7dIOl2HL4Ab9ASm7olB4HVjdc8RLc/20otv6xuHIjSEneyB9?=
 =?us-ascii?Q?Umk+gy+cWz2d0IxghESuJQyJxQG0Aa6Wb+pTYDKfvY397cvGX+DX?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f5c3046b-659d-4990-daa8-08df50af552c
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:03:29.0501
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VLPlBC03k0W9uHvEFruN0bd7v8Kwy3cZYdfxhLMjRNtJBevP2UV2zeWgnzKtVEsZbseulHcS5ak42buxqlqKmwwZTOSJfrktwdT3Nmgzo0kP8GGlzRF6O6bK66jRlHkv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR04MB835176

On Wed, Dec 02, 2026 at 10:22:27PM +0530, Pandey, Radhey Shyam wrote:
> On 12/2/2026 5:35 PM, Golla Nagendra wrote:
> > Versal Net previously used the legacy xlnx,zynqmp-dma-1.0 compatible
> > string. Add amd,versal-net-dma-1.0 to the of_device_id match table
> > without match data; the driver uses the base IRQ register offset by
> > default.
> >
> > Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
> > ---
>
> The binding declares amd,versal-net-dma-1.0 with xlnx,zynqmp-dma-1.0 as
> its fallback, so OF matching already binds this through the existing
> xlnx,zynqmp-dma-1.0 entry. Neither entry carries match data, so adding
> it changes nothing. I think we can skip this patch but let's wait
> for other reviewers.

Yes, needn't this patch.

Frank

>
> >   drivers/dma/xilinx/zynqmp_dma.c | 1 +
> >   1 file changed, 1 insertion(+)
> >
> > diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
> > index 3b7dfa53f972..dd6679266d3e 100644
> > --- a/drivers/dma/xilinx/zynqmp_dma.c
> > +++ b/drivers/dma/xilinx/zynqmp_dma.c
> > @@ -1193,6 +1193,7 @@ static void zynqmp_dma_remove(struct platform_device *pdev)
> >   static const struct of_device_id zynqmp_dma_of_match[] = {
> >   	{ .compatible = "amd,versal2-dma-1.0", .data = &versal2_dma_config },
> > +	{ .compatible = "amd,versal-net-dma-1.0", },
> >   	{ .compatible = "xlnx,zynqmp-dma-1.0", },
> >   	{}
> >   };
> >
>
