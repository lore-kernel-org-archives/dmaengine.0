Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329805;
	b=t4m4kKC7o/WQAj+FEAnc8a52PO86jj+6Fow5hO3cgoo5HaUdqTUfwfTPgFwst4xo8d6x
	 MzxeDQXYiK1XcY2/hvUvT4eCe8Cymzz3YEFj6R2eCthi9FF9U9ipvHAApjOGcZkgPH9DN
	 zZ2fmz78d48fbuTPC0AHbdiKy/H12uzwmqgrebbjZlvPIGHbIRKJTZB+DgF5IECrJ5vTJ
	 QNk9c3CWC93R/usQjFavO1A2lf6LYBhSqsPLwwR7MWUqyWcnZa/MQGM49JA98+46L+5Fa
	 vudOnotuBTtAa9HiEXOsdP7YHmsv6sJx9XiwhbZriTmsFI1A3zCNlbm4DXZ5eQ/kVlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329805;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=whfMybeR/P89SVHmhNMuhPuPWIxYbT6YXiVn4qjMuIM=;
	b=VcabT4ilgEulvG2/+ywQiaG8bfrJtL/AjFS9laCmk9lD444Lx8coy4kMD78TGnKn70jJ
	 RQV/hvWM4CavnRYkt2+ClkkP0c0FN9nH1O98ApBKVOFbudrKsxNGMjFfxrx4QdUFL36YT
	 GHeJILZ/EUr+Xx3s36LPUXJlBi0easBCZO56BhhO5cpAgfACdObWFRj+xkQYMHYfYOt58
	 +p8IIsB6Su+2o/N9OGFSIf4ToFZny75OeXQ0tiCf7njUeqMMZSUKeWLljiXu3abF6xvgg
	 C5j1b+1J8FUoHSOSMLJD/5A15khPcsAauQUgIzI0q26ZqSTIpmPJkaePkvS78/zmvVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cWACNE28;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.58
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013058.outbound.protection.outlook.com [40.107.159.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21E1606A334
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 10:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C21E1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cWACNE28
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j6QAItEOU4Yt6PZusbZ65WNUFG++zZg6hApjxPXT+l5ZFZmqCdfeJwCRZxW6nQqI9ZrxwAyEfrgloP8BS4dJIEN/hsxCKXN+6Nhfg1IeNFDozZ+Q4HeFe5c0M5iMu0NY8IWLp5lHXHgl1+jb6RWHUAsVba7Hw+tt3AbhihFYq5pFbeko2+vdPV2KHrWAaQiyURgbjg9C8bnr5FcpRbPZKjqmqrS7L5MrIuWtHdFaY80pTxOSQ0KxYSNa9MMQ41HuFYJ9kWpGK55IRr6oNiHlA7/5XVfKyVR3uauO1vh5YJbxTT/TReSZDc2CldPF8YJOEYCuaFBy8itRrPSxGHAuiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=whfMybeR/P89SVHmhNMuhPuPWIxYbT6YXiVn4qjMuIM=;
 b=Fqc9CP8r1Xg5qY9Sp+CWxErTnvBXu0AUIvp+KDsZ6zrLhfaX9ZkeAVbX9Y7I8MLdclH7gQFgIIA31IxNQ4BmfcF6IM7me7FQ6xKg6LQb2RQXsjjJUgpNbEXT9BFuHJbfL6ZX3vphe4/UxMQ84LGTvD3uEpBlKd4/LuhCjE2AImH7ao+rmKpKGX88DP62v7jogKKQgq+sMQW4U7r8tX1b2WlnvPjbjXfBjoLw2AbLtyVzJ0BJrmTkfwzHbUGD4g95S2Ev5lgngGWfe7uj8VMVdJDh9Ok+sK3xxtfsdEE8AuWGuAc9SdwI9EnJeTlslb1cDS7jdNilCn6tVzOAj/6XZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=whfMybeR/P89SVHmhNMuhPuPWIxYbT6YXiVn4qjMuIM=;
 b=cWACNE28TvG/DCZNd2jz4z/F3UaX5LOVuobp3tQurLbd2uA+7/NGMF6CuuKS4WE1XPRrRzFe1G8QoM1Xw9WWHlHKdvsn582w8p0AkfkGd1bp5Xdj32QHybGI68Z8SmrTteEuTntwEBfWEdWqPtlsxH0qVxK+UaoQLYhpJrLOm09OckBAY7nZ1g8i8NCfDxTeSvnYhJ8/1udwSETLUX54NxKJf9DlI9tWR69RUtpgPg5QHtqPVQSgQY9mHIVBbLgGKH4ehD0qytc/bqQtPf5hzrzQE6H2tZom6mMBAAU2J7Rr8F1cawa8Rnk9YgW5coIOf9E8BAodP7tMiPZbRRNW4Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by GVXPR04MB12291.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 10:16:41 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 10:16:40 +0000
From: shengjiu.wang@oss.nxp.com
To: vkoul@kernel.org,
	dmaengine@vger.kernel.org,
	Frank.Li@kernel.org,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	yibin.gong@nxp.com,
	l.stach@pengutronix.de,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 0/3] dmaengine: imx-sdma: Fix descriptor termination and startup status
Date: Tue, 15 Dec 2026 18:18:35 +0800
Message-Id: <20261215101838.3028132-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0242.apcprd06.prod.outlook.com
 (2603:1096:4:c8::11) To PAXPR04MB9351.eurprd04.prod.outlook.com
 (2603:10a6:102:2b6::17)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|GVXPR04MB12291:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2b39e897-2c4d-419c-9771-34bd27334d09
request-id: a8d4eeee-a26b-4624-e650-08df5a9482b9
X-MS-Office365-Filtering-Correlation-Id: a8d4eeee-a26b-4624-e650-08df5a9482b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|376014|1800799024|56012099006|11063799006|261009220027099003|261009221727099003|261009223327099003|261009221227099003|261009223027099003|921020|18002099003|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	x+YbHPCcRJlBl+2IQ5gqccM7k1paH3fT9UqZrE/O2KuDzDh185M+ZHlzWm34qZoYByN3XwwEQnl6UZMk8SqGo2U6tBzKkNumTtjcx6Loq/q9S8T5zGFgqI0a3gT51IUb538wgT+n4LWZQL/4o5Zh1m9rHobc06qH17Rf+tnykYlni9zIY6YxUsP4rVqkA3i3vZNAduouJ00APBiufv1V3oBD3F7GQOivkLiWQiHgyBv7iE/ti6wlcmplpHRfZrowY3zU/F33HYchKpl67U73hDZ4mMKwDZd7DxbfVR1rAR3gaZrluF1uwRO10oeRdiYQAmMlfr93nqyaeHCdrnGIj/tjBhzAar6Ih2VQr/+UaJDPiYEzmCAuyvsL9hufaeBO+6gVEKlzapyhUy44UHZSMsIKQBxSEag9gIITCZ5ARqVf4lNORT0KS60CnKsWbDIdwi3sQfYrco6M09jcM5jjZmpZUTTWqdorCWLtIf7awREWaZ/MsnUDpmtbfHw8AEwoAT2O8ENUe3oxPFFOu0TtB29AiN5PXP9RO3X/N/h9pxUDJ15C+1o3dtnFTsaNUgWlOEXoqHRrqq8vxhHL1wLsN1ytF44Vizol+/qPeuZ+GVonsuhZEwC9RTxYMmhmR7L9YXtXPRdoao1dV7hecJVOSWdvs3zOxY8gFQ5LGq0CInE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(376014)(1800799024)(56012099006)(11063799006)(261009220027099003)(261009221727099003)(261009223327099003)(261009221227099003)(261009223027099003)(921020)(18002099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FjUUfV14C3FXgKiVMspHTtRX+2jGnkUy++yLwnfL3yZQZOjnxFFzmotPTezk?=
 =?us-ascii?Q?tAR+mhWaxcD5KnnWHtY789YKj7UufNDo9EmrSfWcE1gtLXXPtTHHJgRpGk+9?=
 =?us-ascii?Q?2/WoDh1jjn0q4MMWj19eLHf11EDPfDJdKm4bJyxllm1inVgtW+Q9MncMX5tw?=
 =?us-ascii?Q?yF9eOtJ+mK/4tDGcVIY89EXS16XrcWNnRr4/2/0cWKRCcilMC8fVDGSfOzRy?=
 =?us-ascii?Q?bcYaRmzNtioySz36g8QR568xJOvMrRQwiE5sshHBIYsxQA8cLf4iWnDrmkoq?=
 =?us-ascii?Q?pmBMcZhkRJqzZYinaXr21/KAdKco4oHBwrBM7iKKW01x4ytf/IJDjD5nlB2V?=
 =?us-ascii?Q?nnzjJVF2Mn2TmFrH41F74ovsCBxrV1jR+tPZJ+ovSGFOZWu7D1SBiTEUBPk5?=
 =?us-ascii?Q?Rjg18lt2q/Njc1CdPmupfR9dIMA7Zb81mP9Pzb9UEJWSCuuh+E2/o/lX7vsK?=
 =?us-ascii?Q?Jn7CzrodJjdmUOfgVLLKQ8/9WUMz6NvFmq7oQIqhh/WVY2w2HIZR7mNWXsNE?=
 =?us-ascii?Q?1XQkzYHzxGtyCBPpcgTOIKIksfLIseVz2WtIBSejvS2UT656c1GFl0BuCB6O?=
 =?us-ascii?Q?xRhVB0lKjufsF9Udom7zTqE4TJmlXnGe7EMnnLxmFE5xBQB1nn2VzndnMjHv?=
 =?us-ascii?Q?ZYT7Pdigl24I69B59sZY9UKZHOFuOTXhd3uiC+VhTcxyHsP6bHD32NnJbrlG?=
 =?us-ascii?Q?atrXlK0pFpX2mPw9PU543vOCeWaDskL4GQLqoD3U+wDHxmNvxPM4IZ6Sg4D1?=
 =?us-ascii?Q?dzdkLo2ivQ1YsuKJh3c0rlEoUJ3bxn0b0Zha9aD2FiUFNmT46+kCJo6wAaRZ?=
 =?us-ascii?Q?kTiJUfzJzDq4MoAixB7kHqu4ZvJwPolorsfG1zZhGXwUijs4xO8iIs01dLed?=
 =?us-ascii?Q?z8zujsr2PFXL+zhUXlDNenxE1Cjcw00LGtBB+MnamarXCUBttkTuu1bYMBGP?=
 =?us-ascii?Q?nuwNwSAnU4zQQguxVwODQ1hszzlVIQG1hG1nCbe2KjiAY7hjwnFSovUdpnzG?=
 =?us-ascii?Q?EdqsM4HTqe/R7k6wJff8ek24uUx5PmFf+FCZsrKbYmrGL+jysp/JQFzOx4Uq?=
 =?us-ascii?Q?anMX+bHIth/l51uxMrWABgWm805cOUamgK1A5Niwj2Te5whb6YT4BPKJ5WHw?=
 =?us-ascii?Q?CEBxxUlA/cL1+o++wCWcy6TPHPWK8G9kr9v2rh6AXD5AWaJ0DWis0HifnvTN?=
 =?us-ascii?Q?Np8IeJmzg28TwVaaCdiiskea8CaUeEwrv711KQzJN3xw0jG7ct40G8RwxC+a?=
 =?us-ascii?Q?YM5KEAYKp7fNEfB8nZqb54iTu6hqj28EVQBqaAtjg4S0nXQw/AYOZFh045hE?=
 =?us-ascii?Q?xlrz8uWmSFnmJFSy7mat9toQc/OYVshwrg6wJ0WU3rN6ovN3pIIr3mTmVVb7?=
 =?us-ascii?Q?UJUuX0dG9R8GV9f748FBaARRLGJm+RbJ6194UzVsi9wpt0FHMuV/6sJThAPJ?=
 =?us-ascii?Q?sJWwFkTQFzFclh84hvU3RBAfsHbfUoPOuA+0S2dhS8HActXDE8bOoJPn2B8v?=
 =?us-ascii?Q?aNMULnafBYA1QQBuNaYZzhw4FMvXr9aUgwnS4EIF/yYgFS2al8LwOKzu4ilV?=
 =?us-ascii?Q?Fkpru/f8y1j2ZfLSfS63Xklyeg9MfPhNQOqy3bQ+kIuSsmffsURk01tVEG+z?=
 =?us-ascii?Q?isTQ+pEMzWMnKi3Q1hT1xGjALeboCegRfa+l8k3ZZhzI9+xtBaXrsQuQLatU?=
 =?us-ascii?Q?OfruUTTHfoizYRd6kbngKZihnj5kwNINOnxCbuB0j/nAf8P5CO9g7p2GZuE+?=
 =?us-ascii?Q?iAYFL+E4UmswcP40RG98k4UBYqfe8RatFLPeP9fW4Y9YUAIKpcoa?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a8d4eeee-a26b-4624-e650-08df5a9482b9
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:16:40.6939
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2uqxPzqfYAeowdG4a95WdiplmsBttPnJTktL4chIVcJjrnFeJSbk/5O52XheYDxdMG+buhAh1ldGDeNqXzlX/du4W2wNHADeY4idfLYpnw56PywoZCaCwFkFEnDlzF+y
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB12291

From: Shengjiu Wang <shengjiu.wang@nxp.com>

Cancel submitted descriptors when an idle SDMA channel is terminated,
while preserving prepared descriptors that the client still owns. The
series adds a virt-dma helper for that distinction and leaves full
cleanup to channel release. It also fixes a separate status issue:
starting a descriptor now reports DMA_IN_PROGRESS instead of carrying
forward DMA_ERROR from a prior termination.

Changes in v3:
  - Add vchan_get_engine_owned_descriptors() in a separate virt-dma patch
    and use it in SDMA, as requested by Frank Li. The existing full cleanup
    helper retains its descriptor collection order.
  - Add a separate fix for the transfer status reported at descriptor start.
    Reported by sashiko.dev.

Changes in v2:
  - Preserve prepared but unsubmitted descriptors across termination, as
    pointed out by Frank Li. They remain client-owned until submission.
  - Reclaim any remaining prepared descriptors at channel release, after
    synchronizing the termination worker and callbacks.
  - Clarify that idle-channel termination cancels submitted-but-not-issued
    descriptors. The worker batching and hardware stop delay are unchanged
    from v1.
  - Add a Fixes tag for the original virt-dma conversion.

v1: https://lore.kernel.org/dmaengine/20261211080043.2727148-1-shengjiu.wang@oss.nxp.com/

OpenCode assisted with the virt-dma helper, the SDMA changes, the board
validation, and drafting this cover letter.

Shengjiu Wang (3):
  dmaengine: virt-dma: Add a helper to collect engine-owned descriptors
  dmaengine: imx-sdma: Reclaim descriptors on idle channel termination
  dmaengine: imx-sdma: Set transfer status when starting a descriptor

 drivers/dma/imx-sdma.c | 39 +++++++++++++++++++++++++++++----------
 drivers/dma/virt-dma.h | 31 ++++++++++++++++++++++---------
 2 files changed, 51 insertions(+), 19 deletions(-)

-- 
2.34.1

