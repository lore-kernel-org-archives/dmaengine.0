Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847756;
	b=NT0VdquMVh2tVWnJ00/SnSuJaGuPOY41oOSoIaF57V79ql8C9FbMrMkN6mS/pt1PmElX
	 cl1bMxRX3Ibg1VcQk4oqWuoXQiMhqT/5NI6D4tWNLNja7L5h/pTBV+TjOaQ9PQ+4X1VLr
	 o5vE+SxwB8ESVBO6KDx0cTwwJNNpN3XPjLON1aM2pLrbqEdpey/+x2QrvsozWzycKX0+h
	 mq+OFaQgq6NAs2IbSDeAEyFf5JHV8tBwuUBJ6ZeDudjSaemPv1k/gw59ok7UoODsB9Nkl
	 iWoPMR/3sZnmgufIkL/GFdBcDdOQZfQsxr9wtraaGmlqSIkqwg/cE9+8B/CyGuitvjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847756;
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
	bh=zLY9CaR7aQBT9kugpirUyAiTbzyo8aO+myf3vIVr/BA=;
	b=wy0qfPLpWIiwz1hnwR1TMUopJsTdZ2CeypA0TBlhkVDbKAoPv/iLCdZdAlIwVC5dTxVB
	 EXww4CD2/HFT2qkrPs0hkuMsofk3MbGjzd3UFjHOUHgW9iuLMJfsrnNOlNuExFJsf16wQ
	 fDRel0AQ4YDob1ILFmSbNEiH916JOkd4uoJNsi+/jWiMZf1mmHmOY5mZj9acNWomMAOST
	 NdBJh2nwroxSbzA1aegeyD2utHvxQANldVvCU7wYG4u7w8b5E3NJyngc94CprH3SxAfkp
	 dGLjRxmfthJIqaU0dmI+Ip+JXfyBpPWC+1kBpD/eYZCC50m6I1hCcEV91oXKMzwjjzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VpxS3CDL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.71
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011071.outbound.protection.outlook.com [52.101.70.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94B7606A327;
	Wed,  9 Dec 2026 20:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E94B7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VpxS3CDL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jfPXycywU+FcfxPSt06tC8tCXqNg3tifJIc0qVmwh5ajuRzApLCLByDadrn9ql9z8CaUl+12hrNthYoLb9BibVfRCBSv/psBuYrai+gydHFleJoSUOQkBvZaw8ts6ZCASvW2IcVIke823n8oIH81kQEyVntvn3rYPHEE6I+csuSDjAbXXctr4ELNO/wCLqmbkFHuTiQG9bbP6PQ1m78Fdyfn31K1Vefd+T5MccwfNFmy0ItT47cwJPajMuVofw93Q7fJRAnuqZGD+7ZfB48pX9ZhDo49IMKZqNRhvl3CJj/rlYhdBFACFlqrN4GeqibQClXjWtz+vpOtEFbtiYg2Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zLY9CaR7aQBT9kugpirUyAiTbzyo8aO+myf3vIVr/BA=;
 b=hQHDDVwiQIGEurPc0H1Kv4TbHWjNyT7EtspJ344PMgwm4iSRpSi9MjMvqjnVt9WVBqnIXwpdEgQLQpy98pl1+hTG7TML4uIvUpRVIJUWuKwdPLQJz3021JvH0y+rJdr4kroPeXdHI3AziZRF2OtD/k4coCnVSR/cYDNMZ9sQGieO3SgSHDTsXcjt3wYm+OX12nB4l8g/OB++nH6S8GKY+PXbalVdBOO+bA4BxiX0jiscwOYpnqmWsWyL/f9s6VHyHZaZkhtMPlU204amN945wTHiDyRbuu1IJS4YlaBRsftS5VnoZMfc0FyZlhIJWplrDT8alW3maL+g3WPdcHt59A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zLY9CaR7aQBT9kugpirUyAiTbzyo8aO+myf3vIVr/BA=;
 b=VpxS3CDLgQXcVXFWnc5dWO+m3t2K6LR7X270nf6xqYXZh4JhC3lZMFQg1Lcl++/WNE+NsWqYfsjFzLSkOfJDZmR9CNSgt1udo3AKKA6hq6rX6G3GZAHYDJu8Kfst6rssK4Jsrnb1ZWbZhAlZNdqniJ5uXInYMHp5uVqxYSBOH9dMPcoiithFbzN9V3jC6SJvsOlguqn/r8oKvIRf7hv5Jxg+h6mQyX8yWo00fm42gR9JbPra8LetW1TtnzVQ0vpsNvZt+CzCxfrPHAX5ey/cLYJCEP3hLjZVG6WmElHXyW0Zxk9PNPCzaj45L1qz+03SwLOWf3yJ/XelttQ2kX12mw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AMVPR04MB12673.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 20:22:33 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 20:22:33 +0000
Date: Wed, 9 Dec 2026 14:22:22 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Allen Pais <allen.lkml@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, Frank Li <Frank.Li@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Miaoqian Lin <linmq006@gmail.com>,
	Aniket Randive <aniket.randive@oss.qualcomm.com>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	Vsevolod Nevorotov <sevanevorotov29@gmail.com>,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 29/30] dmaengine: qcom-gpi: defer callbacks via vchan
Message-ID: <axm4fniRiiZhXuTn@SMW015318>
References: <cover.1796741955.git.allen.lkml@gmail.com>
 <f3b6a62918a0ceebf29ac0fb33ed2356134407c4.1796741956.git.allen.lkml@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f3b6a62918a0ceebf29ac0fb33ed2356134407c4.1796741956.git.allen.lkml@gmail.com>
X-ClientProxiedBy: PH8PR22CA0020.namprd22.prod.outlook.com
 (2603:10b6:510:2d1::27) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AMVPR04MB12673:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9505be0e-30e9-425f-b9f7-961ea6843643
request-id: f4608330-cdae-426a-cbef-08df563227e0
X-MS-Office365-Filtering-Correlation-Id: f4608330-cdae-426a-cbef-08df563227e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|7416014|376014|5023799004|11063799006|56012099006|4143699003|6133799003|22082099003|18002099003|10067099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	IlNtc6zJYQEp1st3GvKjH5yUBUAyxpUxSiO08MvHV16IkSycr/TZYc4yfULOVlqlVK5GUydYuNjW6NoBnSOf5YoCuvPnqL9tge8XMhX3KyPi7vETSwKq7NpC3Umc+IyfzDz45xkFvEyicfUsC8Cp1jKIRVQxNgZbiNW6rAkD3hfY8zUGJKItaNo10UER/CeLHtWSK1iCTpwF0L5B0Juf/PhEIH8t1Zsurv8gRSQckkg9ZaClDbYUAHrzMTcvJL7+q8EdYp5z0cAr/UYexdj0Rbkyb3ZnYuHDcMi/hczw/6YikwsnGwGf1RAHU3ngHPguK20k09967vG6d2VxtQLaOANCbM8dM7lUgvP5bdT9mrZF5C7QCFNpSEPp4lXURtNA/NMki8yXfvRDWkDZR2PYumJCP7IYkBzS9dmwzoU6ndLx7C7iito78gFDWH8kIrPTBvp7+cxu9d9yJ2337eAH9jTEED3eEHRH7Ns56+GQPMLqBYVad1r5g5Kl2eaTP9qS5cx7egWTqDiSs540Q96LUaaPbLWZcz/KApS70a6h2UJNCbg5orDzJnxX6R02r8E0pyNVJGv01l8FyAgMvUaUMTBv3s3i6UG7GjNMqAmQX+bcRLUHWNeW0Xam5vTWV6dGf71ylBTl5gBFgfsmK+jVmAA51VYJKZSvKjJiz0xYSNQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(7416014)(376014)(5023799004)(11063799006)(56012099006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EATTvmNmnlkfBdG02NK23rX774oAZ0aH17iOp1FyzCrYfqTHmrAdqfgKogZB?=
 =?us-ascii?Q?x75pVtEFrvE58UQkYICgGpfgWG/rs5hGiGnuUomT0YTiTcOLnuCZ5SxdG/aW?=
 =?us-ascii?Q?TJegiLm8CZHbvHd8DB/MfuTXbSIBcE2Ns7lEYo0gdh3waw6WN9aDlrRdTQqn?=
 =?us-ascii?Q?KKN67QHJdtpDNI6EnS8VrwGUc/UyYAWO187+ezFAP6K78gfknghrcAA/sCUh?=
 =?us-ascii?Q?VUsKD32LO+PA6qaheruakdoVu2O+/44znPtis9XHlk/kAULD9Z3Y0Y4y5M2i?=
 =?us-ascii?Q?ACHKZhria7nQYmYkE+0iQtP4geUBsfUtoP1Yj/o5UwBL47sLY7G9KnJDIToq?=
 =?us-ascii?Q?IKl24cX9M3G/hnPu7lp9beuKylwyLL/yUzcFJW0PmsvVKrdcjLWd10oWGARp?=
 =?us-ascii?Q?CAvkcliymeGFCzCINZ2ylEpugDBYTSidiQm8/2UKrO2V3madiS3VWWFLR5/w?=
 =?us-ascii?Q?KDDxmnr6o8bazTvReZlUnnE/u5sCse1hOlT2opFosxy4XcXtuw39eUFp/YO0?=
 =?us-ascii?Q?uxPhhYPVjOOtyocGjPR2kTbz40CPZNeLgdbGihNnZUWsbgiyAC5X0/A01aWJ?=
 =?us-ascii?Q?4mBgo4NgyHCtgrDAef90a86DLianaVoVD3z5Kp2JccfCKwUJi7VLmaQb9bdo?=
 =?us-ascii?Q?MbMnQa5Eox+KDt/MP+tqZQVplSncrKtfy2PFxkZbQiqGYE7onnZhNuTdq/LJ?=
 =?us-ascii?Q?XRyleQ7CKEwJMA1hVQjGc5ibcBXw5Q5HzwNcew0/JtH14oCajZk6sN4CUwzH?=
 =?us-ascii?Q?kWMSRc/mIbealI56uNFsHqwKBN0yxDQgzQWzL8IW8V/m0E6WiFH4W9G5559/?=
 =?us-ascii?Q?aYW9xfiVzwXXSoEirCNhWvmFuzev6+lR6ILtw4wrJWGUqaLtSydRlqmr2ot4?=
 =?us-ascii?Q?+JO91lMTr2+NbQGBF3M62F5jKsa42k8HAfawmwXyDjtbYEobhC+zb3yAhTS1?=
 =?us-ascii?Q?J9zMxCJo6NaPC6Jdm2+a3RrWX/L39L8v8SZAvDKoeXXxs44riXUgZsDBelYX?=
 =?us-ascii?Q?ElvEvSFUSyMYWukw6pd783f1Ni7+11vfTHaXU/lLf6H8nb7qheGh10thEIUi?=
 =?us-ascii?Q?yR19OEQfgnriSG76tynQikyP3oVXeaewU8JZETFzGQaumOmK2eJa3nkrZvmh?=
 =?us-ascii?Q?chQ7GyJz6dXmqLwEwfV/98wXTwHkQmZvXYhWR9AKfvMz9QAi5sjkl3jW3iHn?=
 =?us-ascii?Q?JUQQAIRLiL5rG5Jaq3UA2rK7h3c0pGhgHI+oC5+uM2F+0rTPF292Dan4ieac?=
 =?us-ascii?Q?PT2RaVcgrE/1CzVWTPH/w29UwIE+XbfajPqohR+2OB38gIsLa6VPcooyJUZK?=
 =?us-ascii?Q?HO8YHufapSJaDaXSg7A1cBd0ajMu3PnC4uEEDhysC82yMYSOCa3qbUK4N3PM?=
 =?us-ascii?Q?x9BjAD2nXzqTRCHnuCuyJ+PoccUJo5ce0feLNflF4JoUGBUpmQrr6ZYXMt22?=
 =?us-ascii?Q?WbGy5b2BzpsoDQBQZy2xtxEORIAa0FwbDToRs7FK7JQ1VIMYm+MBIW0oKVnA?=
 =?us-ascii?Q?qSF2dN2oXRytJSs9SSobqIDliZga3IN8Ypx8cHKMx/Q0R7YHNEYOdp+zhu0N?=
 =?us-ascii?Q?+QQDxhfIgijZXv/3FXs1epV5QzLVf8BEDGSnCAn4lxoHpKJ1xJnz3FLoV3RB?=
 =?us-ascii?Q?hK1ibmsVJxUIHwWZNcB/8PstEV8VsWi2s1nuMtIYFPoVnw7akiTtKkJjRSdU?=
 =?us-ascii?Q?nPenKNIF0qPjGd+briA80iZGQhnu2ZCkkc3mhF16Fy7c7uyktkhn16h96c2+?=
 =?us-ascii?Q?4D4em9i9YKwESmiIJ2ZYNI7tShg2ph+v0PWLT+La33kmFbN/1Yr8?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f4608330-cdae-426a-cbef-08df563227e0
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:22:32.9803
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h+khS4Vf+9yeNm5bC9RgQdD+/OHw9OVUfiVbdtdEo7uQWjGp5A+vEZ3iNVmerg+XeVlaEOvvIdwap507R462BDRfMt5v9HAqhk++tbcZiFnVOlhMAKAMbTidr5J5N87I
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMVPR04MB12673

On Tue, Dec 08, 2026 at 07:19:46AM -0800, Allen Pais wrote:
> Complete descriptors through virt-dma instead of invoking callbacks
> directly from event processing. This preserves the transfer result for
> the shared vchan BH, which invokes the callback and frees the
> descriptor.
>
> Because callbacks are now deferred, synchronize the vchan before the
> channel ring is freed in gpi_free_chan_resources(), so a late callback
> cannot observe a torn-down ring, and provide a device_synchronize()
> callback so dmaengine_terminate_sync() waits for pending callbacks.
>
> Signed-off-by: Allen Pais <allen.lkml@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/qcom/gpi.c | 27 +++++++++++++++++++++++----
>  1 file changed, 23 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
> index 665d8a0bbaf89..196c1971e5634 100644
> --- a/drivers/dma/qcom/gpi.c
> +++ b/drivers/dma/qcom/gpi.c
> @@ -981,8 +981,12 @@ static void gpi_process_imed_data_event(struct gchan *gchan,
>  		result.result = DMA_TRANS_NOERROR;
>  	result.residue = gpi_desc->len - imed_event->length;
>
> -	dma_cookie_complete(&vd->tx);
> -	dmaengine_desc_get_callback_invoke(&vd->tx, &result);
> +	spin_lock_irqsave(&gchan->vc.lock, flags);
> +	list_del(&vd->node);
> +	vd->tx_result = result;
> +	vchan_cookie_complete(vd);
> +	spin_unlock_irqrestore(&gchan->vc.lock, flags);
> +	return;
>
>  gpi_free_desc:
>  	spin_lock_irqsave(&gchan->vc.lock, flags);
> @@ -1067,8 +1071,12 @@ static void gpi_process_xfer_compl_event(struct gchan *gchan,
>  	result.residue = gpi_desc->len - compl_event->length;
>  	dev_dbg(gpii->gpi_dev->dev, "Residue %d\n", result.residue);
>
> -	dma_cookie_complete(&vd->tx);
> -	dmaengine_desc_get_callback_invoke(&vd->tx, &result);
> +	spin_lock_irqsave(&gchan->vc.lock, flags);
> +	list_del(&vd->node);
> +	vd->tx_result = result;
> +	vchan_cookie_complete(vd);
> +	spin_unlock_irqrestore(&gchan->vc.lock, flags);
> +	return;
>
>  gpi_free_desc:
>  	spin_lock_irqsave(&gchan->vc.lock, flags);
> @@ -1992,6 +2000,13 @@ static int gpi_ch_init(struct gchan *gchan)
>  }
>
>  /* release all channel resources */
> +static void gpi_synchronize(struct dma_chan *chan)
> +{
> +	struct gchan *gchan = to_gchan(chan);
> +
> +	vchan_synchronize(&gchan->vc);
> +}
> +
>  static void gpi_free_chan_resources(struct dma_chan *chan)
>  {
>  	struct gchan *gchan = to_gchan(chan);
> @@ -2019,6 +2034,9 @@ static void gpi_free_chan_resources(struct dma_chan *chan)
>  		gpi_reset_chan(gchan, GPI_CH_CMD_DE_ALLOC);
>  	}
>
> +	/* drain deferred completions before the ring goes away */
> +	vchan_synchronize(&gchan->vc);
> +
>  	/* free all allocated memory */
>  	gpi_free_ring(&gchan->ch_ring, gpii);
>  	vchan_free_chan_resources(&gchan->vc);
> @@ -2288,6 +2306,7 @@ static int gpi_probe(struct platform_device *pdev)
>  	gpi_dev->dma_device.device_prep_slave_sg = gpi_prep_slave_sg;
>  	gpi_dev->dma_device.device_config = gpi_peripheral_config;
>  	gpi_dev->dma_device.device_terminate_all = gpi_terminate_all;
> +	gpi_dev->dma_device.device_synchronize = gpi_synchronize;
>  	gpi_dev->dma_device.dev = gpi_dev->dev;
>  	gpi_dev->dma_device.device_pause = gpi_pause;
>  	gpi_dev->dma_device.device_resume = gpi_resume;
> --
> 2.43.0
>
