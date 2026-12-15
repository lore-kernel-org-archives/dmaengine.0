Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797367612;
	b=J5hOQT356tdmhbQvVqSdrYeCAWjEMpzbOjGa0ZYHocm4dGW7Vok7EM/rAJJ7U8OtADD1
	 Q0By9vTwF9MgPcBr2BA+qj6Mf8eLz3Xs3IKZtny6iNCY2XA2QvO04sarKl3WJ+Yy9ogQ/
	 cQdtyg/qzXJPPcCdnT9jVpNKRMKnh3h8xTbzHdGD82diA9FrNsN10ULdNWG6AuLvinLel
	 xTnF+Kd8Md2m43mc3Zh0XQ1KPu4ZDcE1hZNJrtsrOAq+SeOgU9LVIbkdP4Pz6J+VRVYib
	 SIO/pcZISyNDyHvpByZEslTrpZzt8Hhrb6uvhTb/SvXMsNt3SWzgm3uc+yRgFRwW5Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367612;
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
	bh=XOETbfk5U1g1p0yKFKrP/xeUxfkLPhZkiaXCgn2h130=;
	b=2SszF3pZ3cFnXL3sVLgmAaWNTJqMIH5fapw8+jE+I1FYoS+ptOlq9WS0aqK4YiBajmEp
	 QL49FJzzAC8Rf38X8Hsj3u31CcgVFHJ9mRVCqwmSF9dE/BCvuetZJ36qephnY87mGonyD
	 3b040Me8bY/fGzG4Ue/yWID2mC+ltXGYrEG437jTcdYTP6rghXMN/uErcjk28L0fMRiT9
	 w8dI0Gghj21ksCsEOgFrjpvu2EHNLX+eFeZtmEyOlGaoFDmBniZN0rM1h99YTYLXiu/BO
	 cEf4mo7dqdEqmP1tkVku6PUV4FAXpYERJqupAsefwL/bdCPUKv9TWVceubwjYLEZgUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nK5PXPV6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.53
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011053.outbound.protection.outlook.com [40.107.130.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B605E606A31D;
	Tue, 15 Dec 2026 20:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B605E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nK5PXPV6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hAKPnHro7wCrG7AWpO2mySVxFZqQ4N2gb6M/sV1cPFmN0k2VLq/GUOfEM/weYLhP12SzKnwELRDWYfZr/04GKtouN8RHzCVpMiuioPrYjonmV47AlgDrrqhjjEDG7NyVIIHLA2cHrq52FqRfogyxMbNmTAxe1ZLeny1RxgvyN074NZqCIX88WeDY6NL4ZAtvVdvdQ1xBanGrUg7bEOVn3arBofjePhIxHqXJxQGfCandBYIbh12h7JZ7SP+JvRzdXs341fa0zVD1FL63L0ZReVbK/RvHrAc9Uxm9bkzAMIlbDW7N0/IaLw6jkjhRRfOTppkvaIyh1pGmwJQdSfkPMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XOETbfk5U1g1p0yKFKrP/xeUxfkLPhZkiaXCgn2h130=;
 b=AoKnuNBxYWsVpWRY9FTZs/2BmbhfOGOLH+EpiI1pnoRgO+rRYTnUnxvomf+Yxplr57WaaIh4cZTFQDYZbG3v01T5uVzpAL1dldlonkGWEuF6e7/0T4+AYSpZdIOxxkSwofw0oGmfqMCcN+Xun298W01PtKpQBA3rujS1TQA1jkCw8j+t76a/Szn3v6RpmX/pqCYNIR7r6hfP66LE584O26xtVGS+l2ffwzisPj6qL0Iyy49qXgGs5RF+XheEoIB6Oo/pHxE0mHntrUYRk/r47htbEYAeLw/Y7o14kllWYNKmfJG+D1zFs1VEAA9FWGMuyAazghVl8s8Tm9Wx1nbxrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XOETbfk5U1g1p0yKFKrP/xeUxfkLPhZkiaXCgn2h130=;
 b=nK5PXPV6UkNLsds2omorU83vUr10PfhbWdEzVokVo3e6YzjUlLCSp/wY1PrmwPmSsGuLyFwl1qbrlvWV4QXncfYB5LV4fJ1ZlXxfEIVfNyGhhayIYdFldcz3zmHJNWsAReVFj8SAvLlsBA0Y7hvWoOf4IMGvjWDGbRGYI4FRPzwSvhug4Gh5AxLfhOjBXOZ9zULcrYHg3gdKqKvBMftPXPmIVfcCiZBzI/JqZZ5j/6PZcokb7blk/HU/E+Qz3BukX2g2akkyqgqizNxfYzH9wO/Vlk68HGwREO57vcTUGjd5U4lyzoHIa1zYNMyc/aG46H6mvaWnqPYkOiMmqZpA7g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA4PR04MB9344.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 20:46:48 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:46:48 +0000
Date: Tue, 15 Dec 2026 15:46:42 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>
Cc: Dave Jiang <dave.jiang@intel.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 8/8] dmaengine: idxd: Don't flush the descriptors on
 terminate_all()
Message-ID: <ayGnMiGtlLctXyeZ@lizhi-Precision-Tower-5810>
References: <20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com>
 <20261125-wt-idxd-fixes-v2-8-25a4691dfb9e@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-wt-idxd-fixes-v2-8-25a4691dfb9e@intel.com>
X-ClientProxiedBy: CPBP307CA0015.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::9)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA4PR04MB9344:EE_
X-MS-PublicTrafficType: Email
client-request-id: e55e57de-f71a-4966-8da9-b6f5572d6d34
request-id: 7a8308d3-b4c3-4fdb-8e0a-08df5aec8a3b
X-MS-Office365-Filtering-Correlation-Id: 7a8308d3-b4c3-4fdb-8e0a-08df5aec8a3b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|19092799006|23010399003|376014|22082099003|18002099003|261021135927099003|261022105027099003|10067099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|6133799003|11063799006|5023799004|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	E/R58Gpsq1saIED6V1rMjw9Ryg3aOrRQr8J9JF0/5Myeu3gE9hgci64+2R1synRetgsOPx9b9IjC2YeGTZQAU7o0wQ8ZyMjTXc1zGtpYNNgKqqFoXLP4m7GpXardHh8IhY1EdGCzy/16PiqoN97fFh5NO1GFjhmNqQTNw9/FQvuRzFg16IjDVNHtnb2G8TnuRPz2QDeW6xB3oCYQ8x7kVCnwYuc/kpfomSuPjxoznchebty1e576fZthX9Ql+IptY0A3yBgZ2S8Udbq9x74iUBcx87aj2b2HZy8+HSizyewPPMGcSdXv0lkFK1yANcFiVOgVzca5l5UBfOoqStExFFdmOr74Qd9Hf6wGluRSYVaczNO+qDavD8vVdX90bB2H45/kRXIiGOPX7k2YJSxTDDRa5RK24k6l5BuE9dAXhihNjgFk7IUEytdh0uh1Lz+3Zx6HK25BjFnqMNxLnEluc1EmOxCwyiXBHUhobdwcwgDwhDE69aNMGgrc7LpWY06KntT6jiDLX/scSTFyXf+9Vnw86TmZOoFs2nao/2kzDWypJNmv581RyhwEmDXbmKzo+l3M4DTchLpC7L/3a+y2cVB2zluliXW6ZyXIhAkqxm3b5qSLmXayVqpZ0j4voYoPVUE5u27g38edIaek1a9lH+ZJMj0nykdPteeD89E7yxo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(19092799006)(23010399003)(376014)(22082099003)(18002099003)(261021135927099003)(261022105027099003)(10067099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(6133799003)(11063799006)(5023799004)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1Wl8b8vGTQK+UqUIwBGQXF+zj9787tDkIgg9CzYT3xqchWlLAZ3iGheX/uTh?=
 =?us-ascii?Q?CIQSn5YCX3LOfE4cV2jrfO5Jct35tT4K1U/3vl+tVDmf4BflXvxjeELhTV/p?=
 =?us-ascii?Q?w0+7k6T5S5KDMuefYEFZq7Wb7Vw3oy8gp22+BKSvoL4bwqqglNNbD4/TafCn?=
 =?us-ascii?Q?Jd8Qi1dx9EUs9S3c0Hl6jbVmfxfLM2HiF3bqTLiB2VknXhpYCEWELdDdtlDN?=
 =?us-ascii?Q?Q05x+1UQA+jYZXKUUCbtODoX///tbXhwzxsMXZk9UHIGtrPybgkpDgMBnBef?=
 =?us-ascii?Q?OHWSL4+nPubQ/BXztMDSrO3chjW8BPA1jg99aCWVS0KrbWrrmfVxIOntmGSR?=
 =?us-ascii?Q?urkUMxjdnEOoYucLxkpTE0m7Gik01NlOFkZeMf/uiLAuWQvgjXj1m49VKGJa?=
 =?us-ascii?Q?6yDzjE+Z7V92mqTuMfwqFGQ1a9u/95k/oyhkRTMZqBSWpQvK25zU2A10+9AI?=
 =?us-ascii?Q?qGAaukumMjPVs9XnwblnR+nk8ozQRty/sG4fo7EGiPp1revH6S8gHyuVvKlo?=
 =?us-ascii?Q?THPwtyhZv3hv0gvVZpHTRzE14m552xlB78keMPnL4FjV5QZKhqhLwu7FCk19?=
 =?us-ascii?Q?RFOC5al3y2JMVqL2WFwi36TO0zWOZFtNNT0y+QaIRmtgIdhOSOlTNr+7ZKhi?=
 =?us-ascii?Q?RRuEgXgOYuDZtLDiQAEYXP57jvTOoR3s/6VFRnvIBF3Mi5jq7GlHYVOM/jJg?=
 =?us-ascii?Q?yJxud89mIiki8M+sOAovnnNlYIpkFUGjh3iiaeQFeCdp55fyFPxCNPeVHRu5?=
 =?us-ascii?Q?qcJcODn/FZalQFz3agpS3RmFwwmAIvRXgLsyjrDW8+RZDIbjmId9KpuCrQgm?=
 =?us-ascii?Q?e810zyr4o6IQlZf4Rll2eecHudJGmbT7dldR9izHLZHlVizHlRDFuV2rg2QI?=
 =?us-ascii?Q?oRS+9VRM//E2DGpHG3YVR4CM+g6qXy3v+Lc9642OWuG5F9F/PdYaUXfLoLiT?=
 =?us-ascii?Q?yAIiHObZf/PS5dYGyoB5AchNgbzjlCr/u0ADGy4Kr8mh68A9xIfVzOtSN09o?=
 =?us-ascii?Q?kc5W8aF8acswXk2oNZWJWnqeWkJ28ZvVto6LO4pjLrjFbqnJGA/s5RRRDhwm?=
 =?us-ascii?Q?qNfARXmCVFqhxq6Z7Zw+F4GTtGm1jXriewzQ+INvMrYgiUtU8gWLVgvwA/2c?=
 =?us-ascii?Q?xasqXFl+wNFMeFyi7AoJ6jvW49k19mcwzzln2OtAcDm4/0NSZSgkb5vcnlPn?=
 =?us-ascii?Q?T4m5Awql/1+HeawbRJLuItoLx2RGWwMk06j14Ba2UyUeXDfdsUaq3cCNhw4D?=
 =?us-ascii?Q?J4moRko33p11F2kO1xsDPUzdAFsRD0EubMRlffFYyblJXOoL0ruM7o/q+KEz?=
 =?us-ascii?Q?jHovbMyq+55gvj1vQEpeVX3hqXIVELgsofjqfLjspUVE+LhyZgPaKNfL3LMc?=
 =?us-ascii?Q?J/vUX42fHJckxLpkCspt1794+noExB1eXqJrtXeDvyKbIUGccslPgF8kzebn?=
 =?us-ascii?Q?k5FFZTYBO0NGugOoQQa7WMxuGFNnOOfl0aBhBX5N/AhknTfd2h8Y4YCMmsIC?=
 =?us-ascii?Q?zywTrqBkMRzTztISu2hj0EsrTp2+dA1AKOYGkbxCa5zSnpxSF3WL+aYszrJy?=
 =?us-ascii?Q?os97d6K3TtBnM/XHlup5PRpNe+8ljbnm05piOIHuNDspEVum3ss4rzNNodWy?=
 =?us-ascii?Q?ecK4eazIl+EZqr0GAhOrggltyRj80LMUYnNxkxEcQY5Ixm5KDbg45dXDgrUf?=
 =?us-ascii?Q?MzDerDo4CQz2iCLLiaK0TtBE0ee49pHlB525HqDIXeodU45GpB1ZfTgBgU98?=
 =?us-ascii?Q?O02jIeoRCJMlAYE2CNN9+bgRjJmLfvOzp0XVF3hF0hqe/tH9v7Xo?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a8308d3-b4c3-4fdb-8e0a-08df5aec8a3b
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:46:48.8545
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RRVy2GqxAYqaYXFbKnjF5JJDgSlJ4GrYK6P0WLHVcsKSIPzRSK5Zy1XrOnaQawJYu9WYgZ05chgjShFEm5VQYoBAjXfOhsMu1mKwsspmtxqJ/k8J4SLNatIM79S86Kj4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB9344

On Wed, Nov 25, 2026 at 03:49:06PM -0800, Vinicius Costa Gomes wrote:
> idxd_dma_terminate_all() has two problems:
>
> - It unmaps and frees the pending descriptors while the device may
>   still process them. The device can then write to unmapped buffers,
>   or to the completion record of a reused descriptor.
>
> - It takes wq->wq_lock, a mutex, but terminate_all() can be called from
>   atomic context and must not sleep.
>
> terminate_all() only has to keep the callbacks of the terminated
> transfers from running. Mark the channel terminated, and skip the
> callbacks while it is marked. synchronize() does the rest:
>
>  idxd_dma_synchronize()
>  |-idxd_wq_drain()
>  |   The device has completed every descriptor.
>  |-synchronize_irq()
>  |   The IRQ thread has put back what it found still running.
>  |-idxd_flush_pending_descs()
>  |-synchronize_irq()
>  |   The IRQ thread is done with what it took before the flush.
>  \-Clear the mark.
>
> The flush holds a wq_active reference, not wq->wq_lock:
> dma_release_channel() calls synchronize() with dma_list_mutex held, and
> idxd_dmaengine_drv_remove() takes dma_list_mutex under wq->wq_lock. The
> remove path waits for the wq_active references before it frees the
> descriptors.
>
> Calling dma_async_issue_pending() between terminate_all() and
> synchronize() is undefined in the dmaengine API.

We should define it. Anyways

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> idxd starts descriptors
> at tx_submit(), so this also relies on clients not submitting in that
> window: then the descriptors completed while the channel is marked were
> all submitted before the terminate.
>
> Some users, like ntb_transport, terminate and release the channel
> without calling synchronize(). The mark is still cleared, as
> dma_release_channel() calls synchronize() itself.
>
> Fixes: 2a93f5747d0e ("dmaengine: idxd: Flush all pending descriptors")
> Signed-off-by: Vinicius Costa Gomes <vinicius.gomes@intel.com>
> ---
>  drivers/dma/idxd/device.c |  9 ++++-----
>  drivers/dma/idxd/dma.c    | 47 ++++++++++++++++++++++++++++++++++++++---------
>  drivers/dma/idxd/idxd.h   |  3 +++
>  3 files changed, 45 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
> index 21a0c32325ea..91cad6b0f955 100644
> --- a/drivers/dma/idxd/device.c
> +++ b/drivers/dma/idxd/device.c
> @@ -1269,7 +1269,7 @@ int idxd_device_load_config(struct idxd_device *idxd)
>  	return 0;
>  }
>
> -static void idxd_flush_pending_descs(struct idxd_irq_entry *ie)
> +void idxd_flush_pending_descs(struct idxd_irq_entry *ie)
>  {
>  	struct idxd_desc *desc, *itr;
>  	struct llist_node *head;
> @@ -1293,10 +1293,9 @@ static void idxd_flush_pending_descs(struct idxd_irq_entry *ie)
>  		list_del(&desc->list);
>  		ctype = desc->completion->status ? IDXD_COMPLETE_NORMAL : IDXD_COMPLETE_ABORT;
>  		/*
> -		 * wq is being disabled. Any remaining descriptors are
> -		 * likely to be stuck and can be dropped. callback could
> -		 * point to code that is no longer accessible, for example
> -		 * if dmatest module has been unloaded.
> +		 * No callbacks: the transfers were terminated, or the WQ
> +		 * is being disabled or reset and they may point to
> +		 * unloaded code.
>  		 */
>  		tx = &desc->txd;
>  		tx->callback = NULL;
> diff --git a/drivers/dma/idxd/dma.c b/drivers/dma/idxd/dma.c
> index 9937b671f637..f8ce06274ef4 100644
> --- a/drivers/dma/idxd/dma.c
> +++ b/drivers/dma/idxd/dma.c
> @@ -7,17 +7,20 @@
>  #include <linux/device.h>
>  #include <linux/io-64-nonatomic-lo-hi.h>
>  #include <linux/dmaengine.h>
> +#include <linux/interrupt.h>
>  #include <uapi/linux/idxd.h>
>  #include "../dmaengine.h"
>  #include "registers.h"
>  #include "idxd.h"
>
> -static inline struct idxd_wq *to_idxd_wq(struct dma_chan *c)
> +static inline struct idxd_dma_chan *to_idxd_dma_chan(struct dma_chan *c)
>  {
> -	struct idxd_dma_chan *idxd_chan;
> +	return container_of(c, struct idxd_dma_chan, chan);
> +}
>
> -	idxd_chan = container_of(c, struct idxd_dma_chan, chan);
> -	return idxd_chan->wq;
> +static inline struct idxd_wq *to_idxd_wq(struct dma_chan *c)
> +{
> +	return to_idxd_dma_chan(c)->wq;
>  }
>
>  void idxd_dma_complete_txd(struct idxd_desc *desc,
> @@ -47,7 +50,8 @@ void idxd_dma_complete_txd(struct idxd_desc *desc,
>  	if (complete && tx->cookie) {
>  		dma_cookie_complete(tx);
>  		dma_descriptor_unmap(tx);
> -		dmaengine_desc_get_callback_invoke(tx, &res);
> +		if (!READ_ONCE(to_idxd_dma_chan(tx->chan)->terminated))
> +			dmaengine_desc_get_callback_invoke(tx, &res);
>  		tx->callback = NULL;
>  		tx->callback_result = NULL;
>  	}
> @@ -196,18 +200,43 @@ static void idxd_dma_release(struct dma_device *device)
>
>  static int idxd_dma_terminate_all(struct dma_chan *c)
>  {
> -	struct idxd_wq *wq = to_idxd_wq(c);
> -
> -	idxd_wq_flush_descs(wq);
> +	/* The device still runs them, synchronize() waits for it */
> +	WRITE_ONCE(to_idxd_dma_chan(c)->terminated, true);
>
>  	return 0;
>  }
>
>  static void idxd_dma_synchronize(struct dma_chan *c)
>  {
> -	struct idxd_wq *wq = to_idxd_wq(c);
> +	struct idxd_dma_chan *idxd_chan = to_idxd_dma_chan(c);
> +	struct idxd_wq *wq = idxd_chan->wq;
>
>  	idxd_wq_drain(wq);
> +	if (!READ_ONCE(idxd_chan->terminated))
> +		return;
> +
> +	/*
> +	 * Not wq_lock: dma_release_channel() calls this under dma_list_mutex,
> +	 * which the WQ removal takes under wq_lock. The removal waits for
> +	 * wq_active instead.
> +	 */
> +	if (!percpu_ref_tryget_live(&wq->wq_active)) {
> +		wait_for_completion(&wq->wq_resurrect);
> +		/* The WQ is quiesced, disabling it flushes them */
> +		if (!percpu_ref_tryget_live(&wq->wq_active))
> +			return;
> +	}
> +
> +	/*
> +	 * The IRQ thread can still put back the descriptors it saw running
> +	 * before the drain, or complete the ones it took: wait for it on both
> +	 * sides of the flush.
> +	 */
> +	synchronize_irq(wq->ie.vector);
> +	idxd_flush_pending_descs(&wq->ie);
> +	synchronize_irq(wq->ie.vector);
> +	WRITE_ONCE(idxd_chan->terminated, false);
> +	percpu_ref_put(&wq->wq_active);
>  }
>
>  int idxd_register_dma_device(struct idxd_device *idxd)
> diff --git a/drivers/dma/idxd/idxd.h b/drivers/dma/idxd/idxd.h
> index f4aed90560e0..3d0747be193a 100644
> --- a/drivers/dma/idxd/idxd.h
> +++ b/drivers/dma/idxd/idxd.h
> @@ -185,6 +185,8 @@ enum idxd_op_type {
>  struct idxd_dma_chan {
>  	struct dma_chan chan;
>  	struct idxd_wq *wq;
> +	/* Set by terminate_all(), until synchronize() */
> +	bool terminated;
>  };
>
>  struct idxd_wq {
> @@ -803,6 +805,7 @@ void idxd_wq_quiesce(struct idxd_wq *wq);
>  int idxd_wq_init_percpu_ref(struct idxd_wq *wq);
>  void idxd_wq_free_irq(struct idxd_wq *wq);
>  int idxd_wq_request_irq(struct idxd_wq *wq);
> +void idxd_flush_pending_descs(struct idxd_irq_entry *ie);
>  void idxd_wq_flush_descs(struct idxd_wq *wq);
>  void idxd_wq_release_int_handle(struct idxd_wq *wq);
>
>
> --
> 2.56.1
>
