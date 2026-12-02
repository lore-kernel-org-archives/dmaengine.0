Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796213240;
	b=gPptOarKeUAnHTv0CUB6W3brSFyfOIyWUawnbcCtzqsxfF5HIdvRFOVeMrVbJ3tADYl6
	 UHzk/07sR6G215YNYlJ0mVB6o/I+LbAseYGX9p6LmIkY5nr9++Jv43/CDV3B2pZILMS9s
	 Xq6F2kFo9aP53ihJFDHLcHobvaNp/fdjTubDoQEdifYYOaz1i+lIIPLWV8xY+vlUWHm+q
	 5sTaitmYfiBEGXA61rF1D+X9+ZxqHMFxQzckLMg5NIaD2R3Ae77cZhtd/j7Unom5XCF4I
	 zKyMATpkQGURU4TdvrwpevKqTpgWR78e576Omuqa/lN4u5Z4mlGAvE3NWtlE+wG2cFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213240;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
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
	bh=O1/hsFHfrChi3o1n56pbjh3ujD6k7/IOstqXEjoVqiQ=;
	b=K50u164kpbCtxYR3XKft+Y5AzXnbzLgA0rsdmwSiVOB9KjxF48Rtm/zgNf+b2pgTz5Vk
	 GfGA7jA9WlUdpEHJ/1p/kZ8Itv3oNwNJG8glJ09PdyP4X1riY4chCDMWPibZmutlg8zap
	 yfw748GJ4fR7NTVQCuZdfVMfTnmRhb0KLliDEpucNSDXgtCbsNbfhZaa5CFIy9Onv2h4H
	 YCXcfZ70AUaOenc6HdxOsPnJOZJfTKEnyDWlyhexq9cc7nCXVNA37YAMLDt2NkTzKzppX
	 co4H1npP3cVFcJeAl8Gm8r8ilBXFuxb/zQOWm1r6Zi3FgVEkun5ZNvI6lwpTSjb9BEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="BpC/zw2L";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.66
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010066.outbound.protection.outlook.com [52.101.61.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C69606A699;
	Wed,  2 Dec 2026 12:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C69606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BpC/zw2L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hBSheEjhRDnkCckROfYOnO0JzPcZ+oytnf9bUqiQKqtkJ5UL6RcmpPtUHSyGgriuPlB5U1M1GPraIU8CY5toeNijd3bNj1ngWIfvIuzo7Roo7GS8HxzECgT4aja/+IR0GbhcrAevPvEt0UMggJe29f9UvG5N2yj9wYEQWWs/KUpMQMMUo6vb0gy+r7PaKn0G0mk8uyHTvDxSAfdpHYTlbX7C56iQoqjc/4SWFOZtL9gveKf3pWkWyX3n5INpVyynBlDdHrHh676da3yDoIc+QBLZFWtuIjRozbM7WtBb1fXZ2bEzPiYm5QKeHCj/cAiUxHBGOJEirXUtZ55yYCFWCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O1/hsFHfrChi3o1n56pbjh3ujD6k7/IOstqXEjoVqiQ=;
 b=rOhIQtSIr8yC0CsM920TV0wnhUnhZVToza1puwucBEV4SpMMswWhvCFd/SLC1tP50FB6qZGCYj1PhVo/rE9s5tmQlvmUe9gQuxoc/iiK72mxBswDkRLOdYH2VpxUSUPbPyZWYz3B34uVh5VF8DqzxvPfAt8gTUWwfnrsAmC+QZBHwdASpa5T7OGnPtMTznPm4vhzODiaJr4lv2iF04+qqqwIZLtxP/6kBSjdNBSyQelykrzJTBJOqWtCwIVi8qnEVWH2eXRan+rn4EoHC38G2lM1aAnqs0SPQybrMWmMrQPqOMSSB1SjxokzH2xCsc+VKezwH8IfHySo4roMDTgROQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O1/hsFHfrChi3o1n56pbjh3ujD6k7/IOstqXEjoVqiQ=;
 b=BpC/zw2LFl2EYeyFldSIY2C6c1DJLgLCzi2+g3fLcgJbgu7gbDw+NMfU7RS4Bw/mMyP0DEh0l7QPWMPI24LkJZ5g5tXq8FbsSiIBUNiL35q7O1noGczJm+236TRvW+xqMjZ5MXywpwX23fSsEFSojjCLf+N/gFo1JcqrycUe/ec=
Received: from MW4PR04CA0358.namprd04.prod.outlook.com (2603:10b6:303:8a::33)
 by SA3PR12MB7784.namprd12.prod.outlook.com (2603:10b6:806:317::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:07:13 +0000
Received: from SJ5PEPF000001CF.namprd05.prod.outlook.com
 (2603:10b6:303:8a:cafe::68) by MW4PR04CA0358.outlook.office365.com
 (2603:10b6:303:8a::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed, 2
 Dec 2026 12:07:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001CF.mail.protection.outlook.com (10.167.242.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 12:07:12 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:07:05 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:07:04 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 06:07:00 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Date: Wed, 2 Dec 2026 17:35:56 +0530
Subject: [PATCH v6 4/4] dmaengine: zynqmp_dma: Add per-channel reset
 support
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
Message-ID: <20261202-v_6_reset_series-v6-4-935f9338ea1e@amd.com>
References: <20261202-v_6_reset_series-v6-0-935f9338ea1e@amd.com>
In-Reply-To: <20261202-v_6_reset_series-v6-0-935f9338ea1e@amd.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Michal Simek <michal.simek@amd.com>, Michael Tretter
	<m.tretter@pengutronix.de>, Harini Katakam <harini.katakam@amd.com>, "Shyam
 Pandey" <radhey.shyam.pandey@amd.com>
CC: Krzysztof Kozlowski <krzk@kernel.org>, <dmaengine@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, Golla Nagendra
	<nagendra.golla@amd.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796213202; l=1587;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=fgEnCRltIDzPoLT96NoGkOpCMP8tRg9R7fQi6OWmHx8=;
 b=Cv3/6efiFS05WqKjkXbSYOmATMLcXWnxkbaqNcuAaQKNcXLiVtNNpSthxusAFNFsl1SZ5ExLw
 4XQbKi0dZmlA7wI3a5pkWehySlGuh/u0aAL8YkZHqBA4lSAyFnKuWBa
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CF:EE_|SA3PR12MB7784:EE_
X-MS-Office365-Filtering-Correlation-Id: c5c4bb5a-5cad-463f-de28-08df506ccc97
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|376014|7416014|23010399003|6133799003|22082099003|18002099003|56012099006|261022105027099003|11063799006|10067099003|261022075727099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	m0vSesjProiZa/puW9qPaj47vhITMj6NXq0ivMVE/gWdq8+YksbOF/6rGKza+3sNltL0Bw3F9+G3zBBBw4v+LoZXr7Ii1WRjdka5nfedp8leI+S43sgXEIZg1ocIQDTFCvuALsN3aIfR17/DbO363ZWqFjnTJluaZ/46uD+0V88Envo4BPpKFjdOS9RPrIeySQ5KM3WbLtoJFGuiRlQqnw6N7GqdSqTAK+iouElc+JdkBT5GtwVWL9agD+y3hx9XvhUULOKY961kvPQsyfek4GaACJZduc2jJc5MT4wo1nxR3ibnNn700n2mSyLq0UTQqjk4e6qItWvc2ZpX4nsmKFVCDc/iyNzsQYArn6aVM4Tf88HX6XmI4qaCXIscHDeVAPK3g2CPE9DEMfjVg503oDTngI2fACu9VQri7FYUML4GR/4NOsT13sXELzvcalEdIlx1v0aWzF4rewSzKdowrPNbYdV7k7J27A3BQa1aMaQWpXhPppTA9AtETkXAX3gbMdy5RuazUytFF+IA4Fiak9Lv9t44elQFWDzbcM020AXFQ56dipsWuAnq1S52YcJ7fQDVfngefpzkYP7odfif61iMfF2bz0iOvbNlm8UhEH5YQZ5cczDwXBgnJlQ7KXzRES/fWVD849E+FHfMnOHNCp4FHna7a2+Q/iOR0EMCzs5QBpd3yY0giZKqHvfj+nBPmwtJuh88pktpft1YcK9PCw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(7416014)(23010399003)(6133799003)(22082099003)(18002099003)(56012099006)(261022105027099003)(11063799006)(10067099003)(261022075727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	o7pnhhZTyu73Uzzl/flbl7tcON3x7A3sGx5vIiC2vJv/bW+tapJyvWma5TCQNHonRpFGGugkMKlPsDfvIhYxyFbgHg9tAQGhho+ZXMLpHAnQXwSGlrirxBoOl2e3GwkHZiix4uMSBzzL+3pGZJOmHfMKM15Q15/DBcHlYGsizd3vNgzwppyQNencKoeQgN0wHUef/FSp5tPIf/81/QyuDFB5bFC28H4oTTb4pgFH1KPgoF93P2sdC9SHWiMPNBYXeAeUqkIWu8GkTkRo4LHSK9DfWMwCzh1drWzlgxf2eba9DiZLplEOdFCwYZxTxwc8GrFPJMgKFEY795mIgAvhKll6YdSvop2e3mw5Sxtb+dLIRiOAMeT1LhxHWb0dLXz7X6IcX3k52WUZp8PDl56cyqd3fumNDTyvaccF7VFRf731nhcNGYF0phRNhJbKIo++
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:07:12.7811
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c5c4bb5a-5cad-463f-de28-08df506ccc97
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7784

Versal Gen2 and Versal Net expose a dedicated reset line per ZDMA
channel. Trigger a reset pulse during probe using
device_reset_optional().

The binding requires resets for Versal Gen2 and Versal Net and forbids
them for the legacy xlnx,zynqmp-dma-1.0 compatible. Since the same probe
path serves all three, use device_reset_optional() to reset the channel
when a reset is described while allowing legacy devices to continue
probing.

The binding's per-compatible reset requirements are validated by
dtbs_check, so duplicating the compatible-specific check in the driver
is unnecessary.

Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
---
 drivers/dma/xilinx/zynqmp_dma.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
index dd6679266d3e..1fd6e668604c 100644
--- a/drivers/dma/xilinx/zynqmp_dma.c
+++ b/drivers/dma/xilinx/zynqmp_dma.c
@@ -19,6 +19,7 @@
 #include <linux/clk.h>
 #include <linux/io-64-nonatomic-lo-hi.h>
 #include <linux/pm_runtime.h>
+#include <linux/reset.h>
 
 #include "../dmaengine.h"
 
@@ -930,6 +931,11 @@ static int zynqmp_dma_chan_probe(struct zynqmp_dma_device *zdev,
 	if (IS_ERR(chan->regs))
 		return PTR_ERR(chan->regs);
 
+	err = device_reset_optional(&pdev->dev);
+	if (err)
+		return dev_err_probe(&pdev->dev, err,
+					     "failed to reset channel\n");
+
 	chan->bus_width = ZYNQMP_DMA_BUS_WIDTH_64;
 	chan->dst_burst_len = ZYNQMP_DMA_MAX_DST_BURST_LEN;
 	chan->src_burst_len = ZYNQMP_DMA_MAX_SRC_BURST_LEN;

-- 
2.43.7

