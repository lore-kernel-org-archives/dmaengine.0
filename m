Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436832;
	b=N9ZFclDISL9mLzjXmM7dgNrNkycI4IiqMIQrPbAPS5wWF7MZRiqyN+NAcb/cl3pa8RNz
	 1X9IWvJTJUUKWPW8sG7T9GUi9tWrWMT8f+5/cMRccnk8B5Cf/ebjLIbaVobEIAmEtmXZj
	 Jw3F+ELJm3EnRZ0V9BlACo5uFxpIjBPUkaydo71CoerOdgYGzDq9oo4UALIQmbsTOYwjL
	 825kcxvNZNkRQ55j0NXVMp6W5KH6j1hRg4k8HFqY9OwQ5lKIpvM0znCLwqCrLPlgx6tle
	 B5W6YMH/ATCVu7SJXUSX+XNpeYDKeox0tkjAvn0NbWw7uieLNwD3IzaoBX3kUImgbvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436832;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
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
	bh=XxX8IahBfMZTO7tofC1R37g7vNn/9l0ZErXcsUeQIRw=;
	b=VHrLiTI7zZuqtfVM3zp81WAop88XbYCY3YcHmNSpZ1a7+/qOxujFn3T1KAFn5K9WoeBs
	 SKyYQ1fO3mEBYVbV+WeQKBYWlpUVRq+YJtqeZ2N+mWr6EDdcXJ/Ck5OpwiNdWb+Cy1HRW
	 wzP/BWT1NCqpd1Dbb5DikxkVGeVcVEDNw61bSz6fMLF3VTATCBupb1zEj9wPxYZ+3Bxef
	 SWk8B5MJELaUWIj+wDAqgq7poK2+AjHQyd3cJd0P6wfu/nVP70EYO/9VqaDQyOWXL+3Kk
	 6z3fJL2lF+1XqzLKPLyN6KWQQgoMkzxhvcqhZQi4g08YniHxLgrt/h3SzXnn6/PtRSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LVHBqBFk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.71
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013071.outbound.protection.outlook.com [40.107.159.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED77606A324;
	Wed, 16 Dec 2026 16:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED77606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LVHBqBFk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ycSjaefMk3K8XGcbZzh6FWYufgGi1PcH1m+YXdSa+57Wq74qLgARbsmzEOzujWkygSV8AvlvkH6w55MGq7kZvltYchupKJ1kQy+vclq9bWrNwp23ggdj2nyDF5Ax/JGrlzZSrPeCchkp95vQnCEx4VKmFN1V88nSo9H2a/JU3RuENd4Gti0ZJ/2Ah6Yhrc/R4SL6fQEbZAPSuZf5dN67mwGF18NyeOqbmxAhkCoq2c0MgE4eFbMSvcA1IB7OxlO9qr19w6vHW7Mc/HJs/uBgDKwojl4f/Dmle6X4FIrI0oIldRcAedDtO4xkfyHPCVJccq+MR+iUf3bOx+mw1oK1ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XxX8IahBfMZTO7tofC1R37g7vNn/9l0ZErXcsUeQIRw=;
 b=MgsNz5fyZUbt4p5atfwOvj/SqrqsND9UpKUOiNJvDc0eYiWu+qUUzHU3ZDkCIn/4g2xzFYqpkpTB8oq5L8Qh/q/+ljLICvXXWjd7Y1VbRXxW24FV/GjhrevikEHhXJ+Cx2QlxDvA469q8MQ6DJlK6cd9I+WoQ2m+bE82u2zgTf217ONw5Aq/Y3DRzg9Ayygs7ioRUkczczpI5XRcICBq0Zfe/FkVk633GF9Dk75WcL8tLFwTcaPboDRnko2Qb7zxsud/WocvpnNe7O8kAmTVQ+wkfVd00cFwvYqw/aNTYOzIYOSXszBII/7xYqLR0Elc/gsUXyxVKt+Mvl11kws/NA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XxX8IahBfMZTO7tofC1R37g7vNn/9l0ZErXcsUeQIRw=;
 b=LVHBqBFkz8vvau0tgcrc6lw2wgibqUZFqJlmpoum63la51cuTr1GC2LDpMV3vYITP5MH9P6HNHhQEQtQmKI/HksOsu2mlDr+W2VMO9wLDnAXXSgm4JoEW+XvfsL2gl//Jg8V300ol1wEbsYRLtblZ1Mw5k+3JCwMcAt2Pc0AyrbWtz7Ss+wtlxtMGy3pjzzVSzdTBHHi44yq1KxIAvj9yUxQZJ4jIB+m5DOx0TqUy2ohUsMiASx2ZFDcbFQUAhOhi5l7dJuKbHSnxsDhGPFmE3x2X3b5Uii946A2cdvuH32QV6zXs0QolYxinUSHLUplrtp4ucAkjQTor7XLsBmSiQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB830997.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 16:00:28 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 16:00:28 +0000
From: Frank.Li@oss.nxp.com
To: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Peng Fan <peng.fan@nxp.com>,
	dmaengine@vger.kernel.org (open list:DMA GENERIC OFFLOAD ENGINE SUBSYSTEM),
	linux-kernel@vger.kernel.org (open list)
Cc: imx@lists.linux.dev,
	Frank Li <Frank.Li@nxp.com>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH 1/1] dmaengine: ppc4xx: fix build error by moving ../dmaengine.h include into adma.h
Date: Wed, 16 Dec 2026 11:00:17 -0500
Message-ID: <20261216160022.1947312-1-Frank.Li@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CPCP307CA0005.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB830997:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0f2601ca-9343-4582-9294-f76ae7abf756
request-id: 4b86d297-d606-42fc-49d6-08df5b8db40e
X-MS-Office365-Filtering-Correlation-Id: 4b86d297-d606-42fc-49d6-08df5b8db40e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|376014|23010399003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	P0FkKWl381aOIO54YWmDSFn/O+vLCroUKNXCo16UtZ1VxatymGdSA4YIxy75J0j2fHXQyKz2ijv85yBUy+3h+KTqgW4mVmUm8rsv9Zn7+rAb80KpyYdPmuT0UEX81268TP4I6Lcq2MjtOHlFcJGP1pEZvFJdXwECUXm2e1RZWY+Ga6/PMZKj33uWpWeQeRu1LbfNp0x3q6qnldtuRFcEJklg9pDZh8ZJs6pwynJ1ULbcftej+vBb0kbhyD1IQHG8MRRjx8uycnvpC+T7oaRaQm3KNBrFVe6Ae+1GX+NZRw+13pSg54Zu1fyZckYlJvqFjFIerIDms6iSbD/r9Evwu8fb+Qchp6vdbkhMe/dNOzrNc5wdlb07OGGDyEU8fcoqLw1qTp6tNUlHpmsHhWEFUAejukOGSKUX/2RN22V7Y13jeQ80lFC/OR+FyShHxgoQ2JHNH+PRryGC8TtMwdXyyMl6yEhx0Cvoq539WN+X18nMastx6mQ5/qpTiWPCxqH2nR/aEYIwWXhJdp2Gpjh2oqwA0LMNrY/bhUJKH1MEv4o56Dte9AuoYmIa1nvsQOrFwGruIu/MIykx5WrlqoGU0222BpyVeIXryWsfFufexVgXRQFWJrdR/WxpOn1HgohS
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(376014)(23010399003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2qqVsHQ5XsamHyYx+OZKaMRXklZqfvpzc7H1WgjOzIfAc+iW9+VCddLEoRVJ?=
 =?us-ascii?Q?8AZpp49EXBzTbobVZtNHRpOOuVB6RiWPm6BQLitvS9z0ry3dwYXQe5y95X/O?=
 =?us-ascii?Q?IOosI5ObCEGiyvKR7ABrt7U0ODuho1pjwEqAilyHVJlkfpbSC48hGir1APDk?=
 =?us-ascii?Q?t3N2uOYdpFQ4MqU2wi3zhHRgcsFyMgrAPujf1TVtvjoEJaaWaKTK7H/P7lvm?=
 =?us-ascii?Q?SfMLSG4+XZJrwwUs6NtcCv0cw3RSZeSXgD/s50pizckKP/ZeNUEDQqtG69Ua?=
 =?us-ascii?Q?KDppY70FtYHiAd2WSAfVzriElAvTcT76nccG0CQKyEKHJZCh2bilgjGlSYAb?=
 =?us-ascii?Q?Kb4F+nhZO5bNKqpcNgSdBs6BzMnix7fFd8ATxOvHTdj+NHDk1Y59u4qT7mUe?=
 =?us-ascii?Q?Ywm4zYw4zUVtqc+U6L9TXvxsIHc9ZUPjeUKbOa8ZIkRBexwGFXBcCRoixRl4?=
 =?us-ascii?Q?/4/2xsWDSWTh/AGCKRyzfATpGpUUDWqUEn/EHurUoozxmYKYF1M0XLWwdBUs?=
 =?us-ascii?Q?h3nNX2YyYdnjopcbUso+U/22xw98xPkxyYSv/ZHSU2mR8DVZLFFpwtjaJdNz?=
 =?us-ascii?Q?2dVoPpwum1NTLB6CyGZrJn9eqpaUzHQoIxeXTFYK+xEOhw5liIOACun/pvA1?=
 =?us-ascii?Q?7Er6gz1KosWEQfBEk4cZ0e5OHIexILClC7p5hNhV2yiXhAKYzB2AJkPT3aa7?=
 =?us-ascii?Q?CA1N2YzoM+Yuvb8Tv41GUKP0NGADr9LWPE2ptpjwUcDzjD7s7ewFLoUTTxvt?=
 =?us-ascii?Q?snAwVxr+j5QM+hUp3gPcNj+INj4EIgewtiyTVZmfzgDcP8GZaoPx17X1gt3d?=
 =?us-ascii?Q?iU99rviAfGp8i9ULKmyUvB7LS1gsoLhGfGgJuSTBAoSqhWD2kmPNN09bPxXy?=
 =?us-ascii?Q?1qOAaa0Ztw60cdsEt8gJOiUyoXysvPTJEb9oXysOsfUV90FdaxxlkMgRltwz?=
 =?us-ascii?Q?9hzffEI+VmspfBBn6sYwkZdoz2ny6JMVc2V8N19HqB/sb9AWs3FAWY8yB5Mb?=
 =?us-ascii?Q?RAIoqedjXsExKQcYIcDxe5yGtSH+mx6qPLQbBaH8DnpMXBzvc6OtuC7mmRwh?=
 =?us-ascii?Q?LgcG3WdJdqB1vSkjzSaUVByhwMxqGge0FG9ihV/AsNunFmDWT3auGwy/8iJt?=
 =?us-ascii?Q?6cWwhpRtq1eq/nQxJmgY5Q6Ob5bBlMKXsK9PWHx7E7I119eN9EThyX2DJGED?=
 =?us-ascii?Q?30ksJFYT8FLJg1MM7xJIOn/pfWvKGRp9hP7bEO09cV3nsBi9+QSxQlrsYsyN?=
 =?us-ascii?Q?KDvx/XxK/X+tOR4YkAR8cgrqR0VMmHgNFI0RZS5KpFGXnmrTeM+KpFpr7zqO?=
 =?us-ascii?Q?5Tr7KtalM/Ju9qMFqVfKWY0elTy4+onaP0RoxwywDK0jmba6B4B1f2rJMTfN?=
 =?us-ascii?Q?5zx5L3MH/Qlfq15w8hk7b72QaMoMkjFXODuWLeVno3ln/fSMCBVRTgAuw4EM?=
 =?us-ascii?Q?n91V8s9g9FdoQw+EIV2QEYvMEOI1Np2LwlVKlCo4OlJ3bd0xW4aBv3+eySvX?=
 =?us-ascii?Q?9yF4PqGreRtMvXlg0znIm3Af63YNA7wREIQnzc1SKX/gYj15t9Ru1BayijI6?=
 =?us-ascii?Q?Jr3sVVa82jOPNYi59WBHE9UW2eRJnKqsexlQhz+nsXKTlAmB2MOYfSygo0pb?=
 =?us-ascii?Q?s8gXUSEecjJn1jy25ZzX2EVF/bKy/T7s5NTuasS2VzD02/0G8UN3i7nb0jqF?=
 =?us-ascii?Q?ElqRPni0ag1v221XUqaDCTb35LKvFN5o1jdPJaiDinLPlc9O8Hs7OFOj3JDS?=
 =?us-ascii?Q?Y3/CFw2jZUtNYzmQUpk2pMzmnqQB412C77HdSfS7D1Tk84QYE5AZ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b86d297-d606-42fc-49d6-08df5b8db40e
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:00:28.0530
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9iP1On7m81RW2ssnbLLyws1bJJSnxMf1K1nyNB0d1gKTPncgq4Lq+l42t+l5ybFvQw5g94xpQQd5ASIYINK5ie+0pfyjDvc2fuDRdOKDFANOz0kGHefFGL6HxqT4qyeu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB830997

From: Frank Li <Frank.Li@nxp.com>

The local header adma.h uses internal dmaengine data structures, so it
needs to include ../dmaengine.h itself.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261216060804.13VrDEkO-lkp@intel.com/
Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
Sorry, I missed this problem. It was probably caused by a missing local
patch on my side.

Vinod:
	please move this patch before or squash into the below patches

commit e41543a4c5c7f3bd7877c46890f3677a3ae6ded8
Author: Frank Li <Frank.Li@nxp.com>
Date:   Thu Oct 15 11:56:14 2026 -0400

    dmaengine: ppc4xx: adma: remove unused async_tx.h include
---
 drivers/dma/ppc4xx/adma.c | 2 +-
 drivers/dma/ppc4xx/adma.h | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/ppc4xx/adma.c b/drivers/dma/ppc4xx/adma.c
index 3a7350bed1f1d..87252c887c087 100644
--- a/drivers/dma/ppc4xx/adma.c
+++ b/drivers/dma/ppc4xx/adma.c
@@ -30,8 +30,8 @@
 #include <linux/platform_device.h>
 #include <asm/dcr.h>
 #include <asm/dcr-regs.h>
+
 #include "adma.h"
-#include "../dmaengine.h"
 
 enum ppc_adma_init_code {
 	PPC_ADMA_INIT_OK = 0,
diff --git a/drivers/dma/ppc4xx/adma.h b/drivers/dma/ppc4xx/adma.h
index f8a5d7c1fb400..c21b3d138ea0d 100644
--- a/drivers/dma/ppc4xx/adma.h
+++ b/drivers/dma/ppc4xx/adma.h
@@ -11,6 +11,7 @@
 #include <linux/types.h>
 #include "dma.h"
 #include "xor.h"
+#include "../dmaengine.h"
 
 #define to_ppc440spe_adma_chan(chan) \
 		container_of(chan, struct ppc440spe_adma_chan, common)
-- 
2.43.0

