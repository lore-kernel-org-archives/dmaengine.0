Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796894895;
	b=psWBCg4dorEPgCL9tdL2DLhFgNV/11nk7+G61fetTg88Jn2qJMQyULIedoCJkuaEfHJT
	 cJcI6S1fZV0QLcZ5SfVM3fQsHb9mVrJy9o5qDp0A4r2BSaVN7UZkF/1PS+xwoeH/KNyRy
	 rpI3PTbF9n0mo0pF8HpMPRjrvByT21bvtDH1SJDpZfz1Xqr+wUwoSE7MgurJmrnOc/TFb
	 Pt9cRJmx7aVXS8TG2N08WQuko4raI7wgAOw+NCVr4Zwq/KrNtSj2SPkrrLxY7JiOrw6ZZ
	 8tX0bavR7JKGAv/xWmLLEZ0szQBwzgTHLUWYXOYYyk5wuxRG7MO52MJuxzQY9PRGT2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894895;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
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
	bh=FU5NlaXmQOuLxE8DFXcO1BV1/9K2u6B5ttqhoMxNisc=;
	b=Oeqe8nt5hMgPx4BXCCSz9F+qJoYrH8VuxFCLEBw0BUlHUz1LcFpUj27i45tf+k3Q4vp5
	 BH3gQ6tF7QNE5kqeeXKUSM24544Et7SNkPqyHfOY8h0fSxxToYHRm1l5eNMvY2QTlt9tO
	 grrJ7UpmqEeXLXXKKK1ZXtoe9Gsqyj8krRAsqsuahXEZIw/4RPlJvoq9iXuUK2uzzK8t8
	 VISUL3rqnVBXLxJAT1yB2BsPpbPI2wsPvoElaCHc45aadZMN2NXE9fwm2FAv4lpBnE2iH
	 xRrO3rwJXm/2lEKGfQSULY4/Rk+dmdtNdizKbwuFs7YqBckJtGm4wQA2MiIiEwv6LdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fAZFFD7x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.9
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012009.outbound.protection.outlook.com [40.107.200.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D81606A335;
	Thu, 10 Dec 2026 09:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D81606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fAZFFD7x
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gsNldLtfsJVXJjPNbu9XvT0HbJhXiE+ZvVn5Gm+Isya/WiQyxcxdLKLU25jlOw23OnL/RWguZiiwXmGWo/aS1mDKwNtpB7Bvvc2l/8f08JIc3FLegelI2ib4XojLguUBrMkQUZIjqSDj+C/yaVedhMn5ca0DKWGOINJa9isru5dND3uDaY0i5k/Qm2X+nPe7vkFU2uMbbjFNLR8TcNYe9e+jbIXna0Pz5Vfzi3Mi/R8tCdHeAkE+2cvuiVbybivkJMxomGEOVKuZ3s40QFbptRUoy8F5ZrA//skCQZPgHbKbpFCNwMnQwuZy1kmu1ojaisy7aluYjVcyaQwtBBuwDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FU5NlaXmQOuLxE8DFXcO1BV1/9K2u6B5ttqhoMxNisc=;
 b=w64+j6fdTPUEJgJLFl99qLf610klx04YW/Mfc++z6xrvtLkccbcvEnVPE50uG3tlcBd3zC+V3EKeqiiMyw+bP1ZcL1MvqaaXlEozODEBFFb/JAWiS+eyhgZR/njTABXiaNC1scd7kVRBGyKH85Ndnp7tWIbNMqKWItHhK/LaxrOsc+6Ym1RCiAuw3St0jJi0OXOHbisxmsLXyJH6SfVcqUVH9GnUjSfSa1Zux66a6XlZ4WZf5Zh6C8BzT/q66ZIxfr2bFAN5yps9lMBWHRraN27d/0tGQfyax8o982ftJHKCQF8NmJemYWGMJXzbtlu+1OOPi7+jwy8+wHu9Yztpmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FU5NlaXmQOuLxE8DFXcO1BV1/9K2u6B5ttqhoMxNisc=;
 b=fAZFFD7xYzUypHuPg+r/0ZfXviw0EJSUW+XPM7jji6kWe52/MTFzrOichQlbhOFlEmrARGdzTefCy+NZRgkF2XKdMkG2IkuDJajEyttjKts9AkQd2n36jAtehiLvrhYhDqN8wDdtrpBtNepCGJQ62Bf3cYu3Lf1bhRJBTrJrfxM=
Received: from CH5PR04CA0024.namprd04.prod.outlook.com (2603:10b6:610:1f4::9)
 by LV1PR12MB663552.namprd12.prod.outlook.com (2603:10b6:408:514::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 09:28:11 +0000
Received: from CH01EPF000BE94A.namprd02.prod.outlook.com
 (2603:10b6:610:1f4:cafe::5e) by CH5PR04CA0024.outlook.office365.com
 (2603:10b6:610:1f4::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 09:28:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH01EPF000BE94A.mail.protection.outlook.com (10.167.244.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 09:28:11 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 03:28:01 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 03:27:57 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Date: Thu, 10 Dec 2026 14:57:38 +0530
Subject: [PATCH v9 4/4] dmaengine: zynqmp_dma: Add per-channel reset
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
Message-ID: <20261210-v7_reser_series_adma-v9-4-381e4198ffe3@amd.com>
References: <20261210-v7_reser_series_adma-v9-0-381e4198ffe3@amd.com>
In-Reply-To: <20261210-v7_reser_series_adma-v9-0-381e4198ffe3@amd.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Michal Simek <michal.simek@amd.com>, Michael Tretter
	<m.tretter@pengutronix.de>, Harini Katakam <harini.katakam@amd.com>, "Shyam
 Pandey" <radhey.shyam.pandey@amd.com>
CC: Krzysztof Kozlowski <krzk@kernel.org>, <dmaengine@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, Golla Nagendra
	<nagendra.golla@amd.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796894859; l=1534;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=rYiyz/uq83lRsrMU5euZH0VQeD4B7McnDXY8qM7mDII=;
 b=MK0zjLu7X6Av0xGj5CJphwifayxBsHGpLSYn1Cy4nL54ovy3W31eyvA69PFoSa7RZeM5oVsPg
 nz5eOIogog7C4axQJI8Wsh7hMA6EmX5LuLfkztezkUDj85jaJ2b3H1p
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE94A:EE_|LV1PR12MB663552:EE_
X-MS-Office365-Filtering-Correlation-Id: 1184efed-5c73-42ec-ac62-08df569fe8c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|36860700016|23010399003|82310400026|1800799024|22082099003|261026140227099003|10067099003|261102123227099003|261022075727099003|261009223027099003|261022105027099003|261028144727099003|261021121427099003|18002099003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	Gyn6KPHNTCBjVs8aePMP/s7GcAbYfPGQNnZjqK/mLejWnmMMzqvhsgi3FYfRMCqcACvUjYafkUF+idCq2Z9Tx046MeOWFol+T4UmElBi6Z/nv76xO++Ua115tZx/aJsa5NJZF63IhhpwN4I5YgQ6tDXdtwv30jNikx/KLYf3l+RLYPG7v+/aPF3EHxxGwmCQzhKE0UqtcZjBsOrDSmFeDVzz3/YGW/YAGQbBO+zYPduHNnckqNDSDxEXRiAwhIk584BCyMn2EdFRTlNc+mm6g04LS1t0jyMRpuXIZYJ71GWzYyaMvgmzqZaVb0FPP37k/qMdMdijv1lgrFbPKKONNqyYK6Zp8bb9QQKCn74cfWwXMCuG7EeaoxmeCcZgdxDhh1H8uOltv4l8nwol6MM97i38v/Qwany3noVG+eQROxTDhzIxu3lvevSOnSypAyzbWEfxSyw90es9XLergaDUXcyviphhY8gzWmfK4Y/NNe11XQKttICND7MBuC1bxMBl81IfSscE04OQh8rkAvUJvknaY6t0V7+mj7NOMB8pTFvUA1DkNUEdhfEZ818pmrlGEvXeG1mozgZykKxj7RIHGLwwXiYFsDcEzB0cocB6AlPHOAMKh3oQ0bgvSMiVImH4FH0mDO+/82absqZIFzBPnoc/YGYlpzqu/egMlXl+zZUmKJi0VKG51A101kewzRSbvyUPFetK1BXhRgBnBX1oAQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(36860700016)(23010399003)(82310400026)(1800799024)(22082099003)(261026140227099003)(10067099003)(261102123227099003)(261022075727099003)(261009223027099003)(261022105027099003)(261028144727099003)(261021121427099003)(18002099003)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3jMxGmRSc5LQXOFUsQqHiNiCKt/MDYV5HF20JTTZ058RHK8vDgOprU2l0jDmoSPhpBsaDl4u8X2EJWah1K+VQv/vuAZ8GVUK2BEYM7+lSkafRZOG0M8D+ASOCLJb8rM+K8t7ZcaslQtp9nnl08Wbt6oUU+SFhGEQvG/OAzNGz1GaeykEtvV32LlpHJOuJi+O/G1L/1n8r8eBNZfQcqt2PIg20qFUSYmifsaY05nUD4zqOgrNt/o/D+JZpoCg3uzkOJAon7sapbXZCh/90TUWGqidOoDR0RrgdfGbfjV4rCI+aiTdKkkfpvCJaQmQaYRMhoGcfNHYMDUdVjrGG1ZvaQ5HH0Ey7DY8QbMNXaF7w0ZCxF81bLANIc/yaVB7/MznWdk70WQlU9Lj2RSwAKr5clx5PcrRtSsykYuqlz1Yi0UbfZIM++eQIU/Z3dHesjhD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:28:11.4387
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1184efed-5c73-42ec-ac62-08df569fe8c5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE94A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB663552

Versal Gen2 and Versal Net expose a dedicated reset line per ZDMA
channel. Trigger a reset pulse during probe using
device_reset_optional().

The binding requires resets for Versal Gen2 and Versal Net and forbids
them for the legacy xlnx,zynqmp-dma-1.0 compatible. Since the same probe
path serves all three, use device_reset_optional() to reset the channel
when a reset is described while allowing legacy devices to continue
probing.

Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/xilinx/zynqmp_dma.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
index 556b667f659e..f4085b3930fb 100644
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
+			     "failed to reset channel\n");
+
 	chan->bus_width = ZYNQMP_DMA_BUS_WIDTH_64;
 	chan->dst_burst_len = ZYNQMP_DMA_MAX_DST_BURST_LEN;
 	chan->src_burst_len = ZYNQMP_DMA_MAX_SRC_BURST_LEN;

-- 
2.43.7

