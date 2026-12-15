Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797368426;
	b=Aq7EPHXcHherj5TGHF19gl31o+aVCENAJeg1aL+ezR7/ExOBq8OSXZkisoR7aaYwVemm
	 /NcEFKqMRMaO23u7qrl0S88Fbu7bWVXQDzNU1rRFo1srAU4DmVr6ffHcpkeql36J4fLBU
	 qgorpMiCaWf1KzNydEJ8bHL43SRMoYqo0NdpIvrDWYOET8aWLUO69NRgck6MK02SNVGb/
	 tLlxUnmx4cmbewhhaDU+POVf59pEflVXGaf9PoHtprdaB4evh+j7u0t1+0s2mvUj5HSAm
	 ICknTRdmlzHMl4LX5fsU2L+XSqx8qtb5DhHM9PhfUITsfJUKXDGrFUOCaW0/yP5E1AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368426;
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
	bh=WW0p+WwkqENn4JHl1NvpfWywDLGIXeNWUP2uVB617fM=;
	b=nvY9jf7C3B/imXgyN7ili1zZFcZ2OhV2vOKKbsCkqMKwDIPBI6gXIXM4hTcJdAHW72s9
	 6NH8xbvB4rqgqomER4Q7m2pyUlV4uZ2ZCqqoV2mr8Vhz5VMzcvHlDKwKFGc8OfpJZ9n3i
	 izOf2PwB/cLHu0AolUcPsLXAQDlmuSfwowPpk3AoP9mdTcT0e8D602cRwezM0od6VFZD9
	 Dme7QfWO/iIgo+JM6MVAB3taw1skzPUF4YEpdZw4iqPmds3MzvxsTq/nHOXTaUu1NGz6K
	 ArhIyoS1RaxNMvsgn+ZACe1dq+YNRQn6hF975XfZoJvMG+PTrIjX0a+dVsq6Px4Co4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="q61v9T/F";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.31
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010031.outbound.protection.outlook.com [52.101.69.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2384E606A331;
	Tue, 15 Dec 2026 21:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2384E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=q61v9T/F
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p5q7fvevZms49yPWpolYmQMempianQCb6rj+XhoE+RLPhjOrwKIBr/ilxh0H8ui4/90FHKhSVcDDzaq1O7kCOuKomxOR2rcF4SHjDzOfqcdAKDeqiNfBwUFAi6/xlNbgtIV1ndZfdDr50GyJbhT0L2EwieIFb4bGcUYEuhorxqe/UiSLtvxGxAWhtSlpYCPCqoW5rNVbnn71LQPEVAbilBqQdob9ARei49L3z6wVqOHJpkLnqP3wH6P3giqjBNVJH/QkiGzAS1RMyg7m7ye5g29Ehr28RiPvVbgBinsE1YGIfMpVzeXrW9+EutKBqC/5lehkzeVZbZonaXCd7a0ibw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WW0p+WwkqENn4JHl1NvpfWywDLGIXeNWUP2uVB617fM=;
 b=v31u/07H6Kw1CeVJj2Yr4gJfdbWXL+M9WfD42NjGZSVwps+zhd70gYFOx2sI9cnzkXBGk7wXtvqq08NtB8DyXSVqaDk9ffE/fE5cMhS7yxte0zrLsiJf288Jl8qAmEGG0T7lSJpgRf4LzpY75JrVgruwfJF6E8SJJXQQOayxQxfhpSNOYGTtYuJZZHlxUh/D+VNPEZUHQ8u65dDy4WLanqSYluKRF7K16HLwj3eXy8VbuuK5BWNyawA4fH151/M0pz+xJ1w99JFR/qpML86kM7BZ1mBKr/5o9tob0KB/IoT/93bIZsWpRxx20zSe0U+YCMleb6P1fiKDHM4Hm1BByg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WW0p+WwkqENn4JHl1NvpfWywDLGIXeNWUP2uVB617fM=;
 b=q61v9T/FnQ9qLN2w7+66lffKqaR4RlISU7Rxpmge6CEpomvTcr4DuuoI8UhDFNx+8zG/ZRt4fNvwaOia5oXY65gtcK3vV4omf9FsE+R9Igru9sK9bHJEyd0gDevekzWcb1i/Gyp1NcQY4tvzEEHW9v2act86blxoB/4bRA7/jr6TVfuljBDT/1ltZSeYUwj2J5Um0KhliAMqBz6ij+gA/GR9gP8Tg7ooCeP5VFaSF+F54MLzMGsI1TBWhQ05UjeY0sibdwq91+x9wMrBZmjOZUjP2VUYTBpZe+bOXdKmvlkSZJSpy747JRdN/PTGXj8wcxiKKYWuUuMeZ0WZKLr8qQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MMZPR04MB684476.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 21:00:23 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 21:00:23 +0000
Date: Tue, 15 Dec 2026 16:00:15 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Ziyu Zhang <ziyuzhang201@gmail.com>
Cc: vinicius.gomes@intel.com, vkoul@kernel.org, dave.jiang@intel.com,
	Frank.Li@kernel.org, kevin.tian@intel.com,
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] dmaengine: idxd: Fix deadlock on interrupt handle
 revocation
Message-ID: <ayGqX6hZZ-i_4vZB@lizhi-Precision-Tower-5810>
References: <20261125133123.98687-1-ziyuzhang201@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125133123.98687-1-ziyuzhang201@gmail.com>
X-ClientProxiedBy: PH1PEPF000132F0.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:518:1::33) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MMZPR04MB684476:EE_
X-MS-PublicTrafficType: Email
client-request-id: 98e7487e-a8f2-4574-a849-e8c89dd065a5
request-id: ebce1da7-3b13-4d7e-e21a-08df5aee6fc9
X-MS-Office365-Filtering-Correlation-Id: ebce1da7-3b13-4d7e-e21a-08df5aee6fc9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|19092799006|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261102123227099003|261028144727099003|261026140227099003|56012099006|11063799006|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	pfDkfFMNFp6ltcThus1kQ9UaH9kc2BbCdaXPlY0x8pDEBf2rGY5So4FTpQXqfj64QPk6fBBFdPEXAQOGx16qHIVdRINruKqhXBCeU9bBVswBZjQsPJmVbnqa6pe/9x9L/UdagRc/fpDGrTGJEBGie4wj5v6PmwFUQDL2blfrh9/TlTvJsNbBF44kceY7X5GjfgyxeoMnbFdytmY5XVGH2jQPH06iGYqXLDSaST19DDVfaAobba6d6ghOs5dIux2gqBAPYOqf69N+wj78N3IwuoaID5ii/lUTSTBRN3HayAhWsI/M1+WLyA6bgMBATs776Q50eQqNo3WS9h3ss2weRh1KKQsmv0PEYMgzI16TWS4XmXulVHiPZBrzkJdSAaksYwlIsk2l7INRirFwXHdoYGFk0hs7wnUgJ7zgqgSUn1E9M/MVNgXz5dYvEQxgtWrMlocAKIHDh9cbBSDlyQ9eTSn9Vd4igqJS+CQKrojcIlpRdpNlmQ3qGFwkFKeqc0ZuG/Ll0hzZSXuvvSnSzmUtTXwXhi+75DOP1FCO1FIM8gAadWcdmMQb60KOs3vplqoNhgcTQU7A/75lIhZjS3/bKrKHxWqg2MeaY/Pzq1DW7RMdpQFll/2tYoGFp++lzHyX
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(19092799006)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(56012099006)(11063799006)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qzhKLSH6HH6hkYifv8V9JTxmgMtGKoEvJP7lbg+ts8pDuRvgFAy6q9uslE7Y?=
 =?us-ascii?Q?H+EF30quoedMv7JAPp7FRASyzuueI9rUGy9K1XGftFVIkGCvl6leJ9ltxZSD?=
 =?us-ascii?Q?xnMLY+JeNK221/aDcOEwVlCx0XxkHOqE+p8mCeEe9HddsY7P+cWUcUpW2PD9?=
 =?us-ascii?Q?J+1RSmZixwJ8Oq5LRNtCpGdLXG60jIiBW00+NAYNHeIsIjW3W/dHgfvFtVcy?=
 =?us-ascii?Q?0wGTjr5G22hNWRGT7qFxJdMEImcksxTzm5WPp5/RKn8lXPC1V7zF2nyrKycU?=
 =?us-ascii?Q?KrCE55YReAe5rlH0iVYYFszgsUB1GcvooHIjofm7fcKyCDV4Vdw34KDQisEz?=
 =?us-ascii?Q?V5PInLv+kZFPq94FcTEUhDyWvuYe/DAtrA4SZ6935X+ibDejZi5gdzLl+eq6?=
 =?us-ascii?Q?w6uwUvjcK+5OLCGHqf9TYfK0LAuvhY80fEuvA9iEK40GQT+mMp3WRw0MpbDO?=
 =?us-ascii?Q?iTluZ03S+LHImkwx3PsW+k4yer1oQpIdwCL+yI1uLJcR8jmcJCFSw+uU3eQC?=
 =?us-ascii?Q?94Oh0vZBr+vk8a46/q5oHaer80RfKB7qENSJFbxp0yabDyfPgK9ZTQBEBNNa?=
 =?us-ascii?Q?1nv0emg8BgR6e2yDaNJjAiy2KqE2Vyd2bDJsLuXplyTT9q4vjxT03VtctDpx?=
 =?us-ascii?Q?lrwlg3O3mhLAT/Vd6Z9MD8CljvoSkc1sFX94nfjj3n6UcQsxNhhaD4y1Fjga?=
 =?us-ascii?Q?M7nNk4qJTwBHE3bZ8fYk+17g9XyvlY+Qy97ZYPGQhhY6IPlkje69dtzzedhc?=
 =?us-ascii?Q?jdOmHayp+jG2b7ZsaEr6vVFAKmjuz9zH2copwhDwY/kVH9Y94tiikFqveqD+?=
 =?us-ascii?Q?icZO5CgXsiFPqJtxEPwaqWOiPp70JHPXLPBqvDeZJK+DgTH98Lr02/zINbP4?=
 =?us-ascii?Q?JbatQ7UHDFoR4BY6v+jok12+GK6WsGrpSdS1ZahGgbawUTYENOooWvAs9gb2?=
 =?us-ascii?Q?7ttH3Ny+5vTYttHKtRo3XisSk5qCo/6Gf0szmhsrZHR48hj2ImA/dfH2c2yp?=
 =?us-ascii?Q?TbOjiF90py5JIfAv/VqAXh2Z0Yt4ooV1Ea68ZpKxByJBX4asaI/HEKod9fiY?=
 =?us-ascii?Q?0TuFasfy2rCNcIK9KQscSEgFs1/Zk5Gr5hAefTxfoyeNCKt3+J1/BTKclBgY?=
 =?us-ascii?Q?QbuFlaXGcVqs45Hs8YP0v4St6hOdQv3XxotgJ2lymcbkwsTUlDLYF+m5zTuh?=
 =?us-ascii?Q?ottw2uFJdRNzXvw+yE0uyGoirPZtJ01MEt/jQZFb6bNYPmuipcITa+cagNKP?=
 =?us-ascii?Q?rqK5fy2GKAkZYyR3JvlLB6x1ipAi+C3Dxv2HU/x5mTLS7ZC4JXvm2Q4BljUa?=
 =?us-ascii?Q?oxf+q9vsRQ+b1vqDPivH9dDZyPGcpdccqcY1R4jvVUb+123iZBmHhYO0yvSd?=
 =?us-ascii?Q?GKSDSR6GvAWHFW6ze2Ztu5gdYc/RQctxcZF7DhukKQyoWDRI4s4Czj6i9KJj?=
 =?us-ascii?Q?ExfM4WCu+Xp2bevOMITvqMSjZpeP9usPQ/wmkxldOx20sKJLBSK44dDojUVC?=
 =?us-ascii?Q?1EWbZgvkoNwKMn3PUoHVyW0gMyOk6QR3H5gZ0nuT0duY2G4JinCxUOcM+Rse?=
 =?us-ascii?Q?empZsFB5aXWpKxsI+Hl19BaPLuZSUc+3vzaSKLX7RI1rxtD6JEvF210IxPu+?=
 =?us-ascii?Q?LPieR6C/sa2oQSruCpr7ukVU+feBGdI8Yjh0cY8AKmJdSrO9wAti4GzKyy83?=
 =?us-ascii?Q?fVg3QuiVE3L6WNivkiHkSwUuvpw+PoC/q0pgYcZybh7XBgylM9gIDV/wFklT?=
 =?us-ascii?Q?mVrghpceTpuH6xDLMgglBMD5APFPaXRdjOTe5earH/bSjm6ZZlw2?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ebce1da7-3b13-4d7e-e21a-08df5aee6fc9
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:00:23.4899
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wKe0wZ5L0q5wYmnlofcmsZ0YMFsAZp6/7hxVeVLfbyqEdMRSoc1h6CpmJ6ZGOTEkQfCpPGlsL57QzQNZQXlq/HBWrgsrjsxUxXh8/BRFGkXilyhuqdKN29wwXTwm4v8J
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR04MB684476

On Wed, Nov 25, 2026 at 09:31:23PM +0800, Ziyu Zhang wrote:
> idxd_misc_thread() handles the misc MSI-X vector and completes device
> commands when IDXD_INTC_CMD is set. On an IDXD_INTC_INT_HANDLE_REVOKED
> interrupt, it allocates a work item with GFP_ATOMIC. If that allocation
> fails, it calls idxd_wqs_quiesce() inline. This takes wq_lock for each
> enabled kernel work queue and can block behind a command submitter
> holding that lock while waiting for cmd_done. The misc thread cannot
> complete the command while blocked on the lock, resulting in a deadlock.
>
> This potential deadlock was found by our experimental static analysis
> tool, which analyzes lock usage and completion-based synchronization.
>
> Embed the work item in struct idxd_device and queue it asynchronously,
> removing the allocation and its synchronous quiesce fallback.
>
> Revokes received while the work is pending are coalesced; the queued
> work refreshes all valid interrupt handles. A revoke received while the
> work is running can queue another execution to refresh handles that
> have already been processed. Reusing the same work item on the same
> workqueue also serialises revoke handling.
>
> Initialize the work once in idxd_setup_internals(), since interrupt
> setup runs again during FLR recovery. During interrupt cleanup, block
> new revoke enqueues and synchronize the misc IRQ before cancelling the
> work. This accounts for IRQ handlers that have already passed the stop
> check. Cancel the work before releasing the misc IRQ so that the IRQ
> handler remains available for command completions while waiting for a
> running work item to finish.
>
> Fixes: 56fc39f5a367 ("dmaengine: idxd: handle interrupt handle revoked event")
> Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
> ---

It'd better to get david's review

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Changes in v2:
> - Initialize the embedded work once, rather than on each interrupt setup.
> - Stop new enqueues and synchronize the misc IRQ before cancelling work.
> - Cancel revoke work before freeing the misc IRQ.
>
> v1: https://lore.kernel.org/r/20261125113553.94215-1-ziyuzhang201@gmail.com
>
>  drivers/dma/idxd/idxd.h |  3 +++
>  drivers/dma/idxd/init.c | 10 ++++++++++
>  drivers/dma/idxd/irq.c  | 28 +++++-----------------------
>  3 files changed, 18 insertions(+), 23 deletions(-)
>
> diff --git a/drivers/dma/idxd/idxd.h b/drivers/dma/idxd/idxd.h
> index ce78b9a7c641..88921f07b439 100644
> --- a/drivers/dma/idxd/idxd.h
> +++ b/drivers/dma/idxd/idxd.h
> @@ -366,6 +366,8 @@ struct idxd_device {
>  	struct idxd_dma_dev *idxd_dma;
>  	struct workqueue_struct *wq;
>  	struct work_struct work;
> +	struct work_struct int_handle_revoke_work;
> +	bool int_handle_revoke_stop;
>
>  	struct idxd_pmu *idxd_pmu;
>
> @@ -762,6 +764,7 @@ int idxd_load_iaa_device_defaults(struct idxd_device *idxd);
>
>  /* device interrupt control */
>  irqreturn_t idxd_misc_thread(int vec, void *data);
> +void idxd_int_handle_revoke(struct work_struct *work);
>  irqreturn_t idxd_wq_thread(int irq, void *data);
>  void idxd_mask_error_interrupts(struct idxd_device *idxd);
>  void idxd_unmask_error_interrupts(struct idxd_device *idxd);
> diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
> index 4b827a329756..620de170ff18 100644
> --- a/drivers/dma/idxd/init.c
> +++ b/drivers/dma/idxd/init.c
> @@ -153,8 +153,16 @@ static void idxd_cleanup_interrupts(struct idxd_device *idxd)
>
>  	ie = idxd_get_ie(idxd, 0);
>  	idxd_mask_error_interrupts(idxd);
> +
> +	/* Drain IRQ enqueues before cancelling work, keeping command IRQs live. */
> +	WRITE_ONCE(idxd->int_handle_revoke_stop, true);
> +	synchronize_irq(ie->vector);
> +	cancel_work_sync(&idxd->int_handle_revoke_work);
> +
>  	free_irq(ie->vector, ie);
>  	pci_free_irq_vectors(pdev);
> +
> +	WRITE_ONCE(idxd->int_handle_revoke_stop, false);
>  }
>
>  static void idxd_clean_wqs(struct idxd_device *idxd)
> @@ -433,6 +441,8 @@ static int idxd_setup_internals(struct idxd_device *idxd)
>  	int rc;
>
>  	init_waitqueue_head(&idxd->cmd_waitq);
> +	/* Once per device: idxd_setup_interrupts() runs again after FLR */
> +	INIT_WORK(&idxd->int_handle_revoke_work, idxd_int_handle_revoke);
>
>  	rc = idxd_setup_wqs(idxd);
>  	if (rc < 0)
> diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
> index 6a25e1fd0e62..26b06a47680a 100644
> --- a/drivers/dma/idxd/irq.c
> +++ b/drivers/dma/idxd/irq.c
> @@ -24,11 +24,6 @@ struct idxd_resubmit {
>  	struct idxd_desc *desc;
>  };
>
> -struct idxd_int_handle_revoke {
> -	struct work_struct work;
> -	struct idxd_device *idxd;
> -};
> -
>  static void idxd_device_reinit(struct work_struct *work)
>  {
>  	struct idxd_device *idxd = container_of(work, struct idxd_device, work);
> @@ -127,17 +122,15 @@ static void idxd_abort_invalid_int_handle_descs(struct idxd_irq_entry *ie)
>  	}
>  }
>
> -static void idxd_int_handle_revoke(struct work_struct *work)
> +void idxd_int_handle_revoke(struct work_struct *work)
>  {
> -	struct idxd_int_handle_revoke *revoke =
> -		container_of(work, struct idxd_int_handle_revoke, work);
> -	struct idxd_device *idxd = revoke->idxd;
> +	struct idxd_device *idxd =
> +		container_of(work, struct idxd_device, int_handle_revoke_work);
>  	struct pci_dev *pdev = idxd->pdev;
>  	struct device *dev = &pdev->dev;
>  	int i, new_handle, rc;
>
>  	if (!idxd->request_int_handles) {
> -		kfree(revoke);
>  		dev_warn(dev, "Unexpected int handle refresh interrupt.\n");
>  		return;
>  	}
> @@ -216,7 +209,6 @@ static void idxd_int_handle_revoke(struct work_struct *work)
>  			udelay(100);
>  		idxd_int_handle_revoke_drain(ie);
>  	}
> -	kfree(revoke);
>  }
>
>  static void idxd_evl_fault_work(struct work_struct *work)
> @@ -504,20 +496,10 @@ irqreturn_t idxd_misc_thread(int vec, void *data)
>  	}
>
>  	if (cause & IDXD_INTC_INT_HANDLE_REVOKED) {
> -		struct idxd_int_handle_revoke *revoke;
> -
>  		val |= IDXD_INTC_INT_HANDLE_REVOKED;
>
> -		revoke = kzalloc_obj(*revoke, GFP_ATOMIC);
> -		if (revoke) {
> -			revoke->idxd = idxd;
> -			INIT_WORK(&revoke->work, idxd_int_handle_revoke);
> -			queue_work(idxd->wq, &revoke->work);
> -
> -		} else {
> -			dev_err(dev, "Failed to allocate work for int handle revoke\n");
> -			idxd_wqs_quiesce(idxd);
> -		}
> +		if (!READ_ONCE(idxd->int_handle_revoke_stop))
> +			queue_work(idxd->wq, &idxd->int_handle_revoke_work);
>  	}
>
>  	if (cause & IDXD_INTC_CMD) {
> --
> 2.34.1
>
