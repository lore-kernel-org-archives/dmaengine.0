Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746803;
	b=Ci7hr1SpfCdYNIGAfBZQwVxNDodN0NAjothAecvefiFU4OsMT/NLbRBGWnG0nIoIarrK
	 crWTgJRCuRER/tWzyOw7bmMhxNDfpl+BTswDmrDCZZdC4kVtmvUMzpycqvVJtXqlHqq5L
	 tttP+fPLhsdm0eb6Wk4JAfz5GELVL4hlpExB69ztEFPHqvBvlbaez8wjjWwYYeXuWjYuK
	 Is6BE4p1e8YF+4HcLcL5qFLZNvkRtnhK0OE1QvSA5ezy3MTq4tIjmZAfPaT8vsOE5Qk6w
	 h0aoTY6h90SX0+Goi7XyNJu7lezoHTd8IkUPJCFMHGCF+myKuWXnvSxRzHncDsPFz2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746803;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1sCaiQvzQ2jK+1T020pOLjlZ8w1Bdw75MVaXKqmENfM=;
	b=0zZPDryawTcjjnhkbvtoLTKU/O2e8SbI7lFncNXK+mI1cLxBju5Ji2TaOkIYVh/Quj5u
	 h+xaFpvYwX1/8rKrg9STpWqxybM6yq8Q2vnUFL2hPYliLj9swH1wCG4/VAhV/YqP8cOeq
	 wGYONVh5EtQPXAL28fYk0CSRaX+qw1J+u/ZqtREWleJqvJ+4/5xzvcWCB7Z0iSnrV7tdK
	 brvD0wak/YKPJYLoi0FFi1anpkRk97UeoDHxNm7IjEYIShgLG6N7WPIpXT02eECxyh+Zm
	 uw2stV9drKgKAdEcH5asCmCP0GoOdZb/pmyPmfsZT4XxIIhQCaNeGMoinjzrQxhuUIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jN2Vk9Q+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.36
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011036.outbound.protection.outlook.com [52.101.70.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB965606A685;
	Tue,  8 Dec 2026 16:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB965606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jN2Vk9Q+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bH4PvvkBbhfXlYJA3LIL6D/bDqORvyWGmxDdqJEQwD3RcZZSwfMMwpe3wj+/nR2mM00bF2+Oa28pm1Jke6KGsOOHkEUyf0fJCaaeRzHcIhw8/XMxDKeBr2ry4rQBhaKl/raMQIjDMm0Jbfk/V8zL2w3yavD+NarAuFbxbjZXBohtwklqqCZBSBiuf3TaFvW2yXM3iv5j/812FpbiH0uILERctbBY/Dy0i2AHjhCGGKKpvZOI7IdaSgXoeHEAROaHG02X+iBLbFWThlMzI86wM71UzvAN4DROg6t0QFD9fsXn28ORUHq9d+DJty3cBN8qGGkf8o21R7ys5LKTOmlfhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1sCaiQvzQ2jK+1T020pOLjlZ8w1Bdw75MVaXKqmENfM=;
 b=WM9Yu0PNvx7DZJyef7WhqcFChv4UWWAPY2b5+HakSU6yU5buR0Xl9Y0uhXJynKyfvI+DWrvBEFYLEI/R0+MTromcRmB8LZMRZ9X+KQZc6zp4H6Gc9hzx8ACx07ldYg3HaOxnE7vlWCLvNappAMGPiWdNksTNQcsW8CG9+MkPu19t2kv7po8aYk/X6tgXh2MMf7gS/CXvrluwEBrXMWj865O0YVoPDXGsRaIlJZYKs14DCIgbxWQLGKgazPcIbhtV/x8FKF/Sgn049fsTO2s0CIjmWRXt7cgNCE50asXcLGiQGweXHD8spX7jzEHEU6Lipvd/uYFjmS2mOIJwlHtp5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1sCaiQvzQ2jK+1T020pOLjlZ8w1Bdw75MVaXKqmENfM=;
 b=jN2Vk9Q+nhiiPnKd9rKs5T0LsoiBZ2GboyXyo+CYHTqsCNgEE49iQYqC+lQM8bTfwkWv9PIbL3xsIHbEN4Bac0xLMJuWguWLBtT8OWc6pwDVOgKJn7zsUnQSCu3q9tzR6l11Iw5bfFRgWXIkfFmmHtGYQb3RFfuVPy+3g7HuycqL/W3ZayPls59n4oiUHnG87c1tmRw+TWcmsSNZ1WRHCeae8DtqFXu2ugYEmG5emksgH5IgD6QO4a3acarriVHKErkUsU6fuVIWxRbtjaPOesqC+ehi4Gg/tx+XxtozfSKpLhY/GYaKRAufdrfUEJk6fd6L53yyLbpysVOVRqUvDg==
Received: from AS9PR04CA0168.eurprd04.prod.outlook.com (2603:10a6:20b:530::13)
 by PAVPR10MB7540.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:2f7::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 16:19:58 +0000
Received: from AM2PEPF00070CF8.eurprd02.prod.outlook.com
 (2603:10a6:20b:530:cafe::97) by AS9PR04CA0168.outlook.office365.com
 (2603:10a6:20b:530::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:19:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM2PEPF00070CF8.mail.protection.outlook.com (10.167.242.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:19:57 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:21:07 +0100
Received: from localhost (10.48.87.222) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:19:57 +0100
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
Date: Tue, 8 Dec 2026 17:19:42 +0100
Subject: [PATCH v3 4/4] dmaengine: stm32-dma3: replace hardcoded LLI size
 with aligned descriptor size
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261208-dma3-fixes-v3-4-72c3911f23a4@foss.st.com>
References: <20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com>
In-Reply-To: <20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, =?utf-8?q?Am=C3=A9lie_Delaunay?=
	<amelie.delaunay@foss.st.com>
CC: <dmaengine@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	"Frank Li" <Frank.Li@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF8:EE_|PAVPR10MB7540:EE_
X-MS-Office365-Filtering-Correlation-Id: e91065bc-9544-47ed-f58f-08df55471a31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|22082099003|18002099003|261102123227099003|56012099006|10067099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	Ze4dSIg6cLVpSI5hUbUg3ok8Vl+fMyYUjWnHFkUOuhvZl6TKML1zPXGWCICnEmZuf5MFBwCQvouLRZJS7bgGYXn/OwJk7YcUDOYtXCCIDFVf1z13irsnJaQOJo9R2NrLpoVHT139Pp9r4vfiOp/TERTY4JJql/l7okPJfHpUj6WCseNqqymJ9nM6lfn3okg1deRYEIaTQBZsPwAMbiNniO3pjPw1qB/HW9RaPyVhEJJimVjHApdquNf05jc7geL5Nu4CHFq/Q3FIuwxyZYXDu41TiVV6Zb1HjUwzLKuZwKwchSBd9siIj6x7rht4lC7kw0wYmCTex/iSVIC+4kZamXBpXjWKFzAMtyIg0IREm0SRFQn6wv3FSGQG4rpn/jH3K5fG+RNKjF3MLfHZdzmkQ5RErozyptqjLEFTnjTEpIdazjJ1RS8mx1UAKhYyuR6BcEwACA5TsrnyzR+++m+rwv4p5UCxyTAv/34atEP4bq5K0hFbk7CEKSCDYsRoCYDvHYdQxHQoexFBdoT1XsBvJ5ICGsxbj7DpUVUd2A3OF9EG3bW8eIYqwd/LeIfiWRf6Q5XkmifxwuJgOflsOYWw4RsCTC/qtXw5G/r/yAeSt2o31UPQMt1S8+MKIpO9DmncdHLhxIt1DIf+1ecMjpJqBWGs5+M8HfE3eRCQ8EpVzEeU42Ex05ryXMu0bqyhRum9DiOr8hfXvX6w2/t+pNfIrA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(22082099003)(18002099003)(261102123227099003)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	awa1L6OCYlkOyO8916dSdtsY1SQTprc05FcsQu/0BGM++4KtidFT/4yOhYWdbVvoKw2mnSEGupDbYyfXnW2Il24PPuaSZXHNxfBAqJ0CwG1ADibx0jZa9LMjedOpI82Yvw1iHM717/d27kUwKlGKiIxniViGZIb21nOJM8LwL0ykguotluW5JjPXIRHHszgf6lCX7c7nxEU6wjYF2LaFCi1t7GaUwDUJrzqitK5FH61zX2DfhriWfocD8UWBbL4uM/F4Z5di2xZ+1z39fkFOGjC3slvDLCObo/F0IV3Gcce1yh38MCJgDJv8nkEL2kiAmDJYmffiAvAaZw2nf3bP2qiNY3moaoQsLkhCjce13UH4pXWp/GWDQOdzLhszEg8txNjqaCmCXseN29nj/TuoC6yKHTZhni+tBqSw3wI5+EeLWHBx3mFwNFV7a/kcWUIT
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:19:57.9665
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e91065bc-9544-47ed-f58f-08df55471a31
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM2PEPF00070CF8.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7540

The DMA3 driver currently hardcodes a 32-byte descriptor size when
computing the maximum linked-list size and validating the number of
descriptors to allocate.

Compute the descriptor size from the aligned size of
struct stm32_dma3_hwdesc, introduce a dedicated STM32_DMA3_MAX_DESC_COUNT
macro, and use it both for the segment size limit (STM32_DMA3_MAX_SEG_SIZE)
and for the descriptor count check (in stm32_dma3_chan_desc_alloc()).

This also corrects the maximum descriptor count: CLLR_LA holds the offset
to the next descriptor, so for a descriptor size of N bytes the last
valid descriptor is at offset (count - 1) * N, and the maximum number of
descriptors is (CLLR_LA / N) + 1.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
---
 drivers/dma/stm32/stm32-dma3.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/stm32/stm32-dma3.c b/drivers/dma/stm32/stm32-dma3.c
index afd6b61cbecd..0ee467d8cedd 100644
--- a/drivers/dma/stm32/stm32-dma3.c
+++ b/drivers/dma/stm32/stm32-dma3.c
@@ -251,12 +251,14 @@ struct stm32_dma3_hwdesc {
 } __packed __aligned(32);
 
 /*
- * CLLR_LA / sizeof(struct stm32_dma3_hwdesc) represents the number of hdwdesc that can be addressed
- * by the pointer to the next linked-list data structure. The __aligned forces the 32-byte
- * alignment. So use hardcoded 32. Multiplied by the max block size of each item, it represents
- * the sg size limitation.
+ * (CLLR_LA / STM32_DMA3_DESC_SIZE) + 1 represents the number of hwdesc that can be addressed
+ * by the pointer to the next linked-list data structure.
+ * Multiplied by the max block size of each item, it represents the sg size limitation.
  */
-#define STM32_DMA3_MAX_SEG_SIZE		((CLLR_LA / 32) * STM32_DMA3_MAX_BLOCK_SIZE)
+#define STM32_DMA3_DESC_SIZE		ALIGN(sizeof(struct stm32_dma3_hwdesc), \
+					      __alignof__(struct stm32_dma3_hwdesc))
+#define STM32_DMA3_MAX_DESC_COUNT	((CLLR_LA / STM32_DMA3_DESC_SIZE) + 1)
+#define STM32_DMA3_MAX_SEG_SIZE		(STM32_DMA3_MAX_DESC_COUNT * STM32_DMA3_MAX_BLOCK_SIZE)
 
 /*
  * Linked-list items
@@ -401,11 +403,10 @@ static struct stm32_dma3_swdesc *stm32_dma3_chan_desc_alloc(struct stm32_dma3_ch
 	dma_addr_t base_addr = 0;
 
 	/*
-	 * If the memory to be allocated for the number of hwdesc (6 u32 members but 32-bytes
-	 * aligned) is greater than the maximum address of CLLR_LA, then the last items can't be
-	 * addressed, so abort the allocation.
+	 * If the memory to be allocated for the number of hwdesc is greater than the maximum
+	 * addressable by CLLR_LA, then the last items can't be addressed, so abort the allocation.
 	 */
-	if ((count * 32) > CLLR_LA) {
+	if (count > STM32_DMA3_MAX_DESC_COUNT) {
 		dev_err(vchan_chan_dev(&chan->vchan), "Transfer is too big (> %luB)\n", STM32_DMA3_MAX_SEG_SIZE);
 		return NULL;
 	}

-- 
2.43.0

