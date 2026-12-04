Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796374722;
	b=tVntduAmZFWRb4YHZ007cqZIS/3hqxv9DJAKKI/dRhVJvpOj3WzgMG2Mvc5lq3ynwuJL
	 lheNyIRXMo9VPC7ZjahtekqQX3Agv0917nLtQDG5bNjZ5nez2nA5UibfaowdwSZzxzlqI
	 +EjNjMnigT+A+MsgM66rK6RRx243fPMSDZm9+zeMgZ1rW+lTCqpkR4mEoSUMk6KFXZlEd
	 hlf6NDY3AGpHDtHPgHxc2dPIabvzp8OC5K3Q53TXnfx+LvARWCG63tb0njpXt5eN+mR8d
	 g+crKXyBORaClB3F+veUC3Reeqby8kX7w7W+kAVRtRdJNFpAJmVugU2RKpBGA7UkE7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374722;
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
	bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=;
	b=drPD4V66mPh+Ix69uY03ebsmYvPXcfscw5YNg1Z79cTy9GF5+FySORQvhKqJhumEUkIA
	 l/blk3LXWWutBB4BwBKxqhnU6QPPBBLE3E8l5tP3xIDyJUOLpnlMkpOMUJAP4G29BJ3T5
	 2uRMVRqLQC8ins3H1bBggFTzp0ATfS3UVv1F68h20rSNTXc5ASSU8ORFSKRQb6VHiRld5
	 maOLifOFREZ3wUfRzY9CB1v0K3T0zbAL86jd1IJkWaooNpkEWmO0oGT0hsvnZTCNonQS2
	 1uZDGv23g+cpqLLjnDuknVinm/c/YWGRVBFCwBs/jnBsG8kEDqspdmYbbHkIOyQA6WA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="xjKkS2B/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.4
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010004.outbound.protection.outlook.com [52.101.201.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF27606A32D;
	Fri,  4 Dec 2026 08:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF27606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xjKkS2B/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TQvwk7AGGDDYx4MtA3/BQrVlXKm+jLVn503CPupxtKAzDh3VZQyQ8qiAZLIqng60VJmsZLbzNoOmyk2uNbcyLUZlphqo1bnsxX4Sg3VDl+NBgsHb9mrqGEB+aN3m73TT64Ukew4AdAffoK4OpcirATUWhlxVqEIFmpsrA6iofrZpLSWuJJKplTRwN8qTEHaHaXQGG7wqlo1lNr4qdTrjaVtr1xG22h8yniL635HhR8LWBw2w5wLNHfnwhRV80s7nsVPNNRJnlImyQznLqxDNJ9fuu23kextG7t7Z0nvwEwyBjN7tzeF1AQJ7pIWh31t8UgjDkfh9vn1wAqDD2WJhpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=;
 b=Ia9iWcQucHWtx2/mId8UCfY9d8x6dgyMfF4XG3GRZh/hPFvupWRKI11PmQNkw6IpelM0vc/yg+uxUt/cjIvLy+QqDTUOrzia5nNUJQYRYFJZGDJbbFzfi//1CFDeqkmTpsqssfYNTy3x9PRYC1N6FPyknuw3RHJTXJrhsgGLvW29KRLQ3dICjuRD7ihnS72YDEOTNKoE4Gi/vQsxRqsaXx1E80U4W0/Kxjv8RMVKrPO/d3rTq/FmKsGT5IwQ/w/riyn7kZrtKRLCPaRU6jR4hs5z2vgUvNkkjF+eCgIH9VyZnnH1eLuvDbMWSCFwUef6Iao1gx0zSY37qGv1AzRpOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=;
 b=xjKkS2B/SIHORnYaYRdA9WjRMl/Vdey+reyEWnZ33Vd54Ej2NdqL8plJNOT4vh73CRKmB45Wz1eah2vfzxaXjhqYw80VBApyOqXHVuThYt0eE/WIO6vMAlH4whR7niwxHVDoQi7PW/X2B6d0G02EMUCg0ercZw8MU4JMG49yCdw=
Received: from CY8P220CA0038.NAMP220.PROD.OUTLOOK.COM (2603:10b6:930:47::9) by
 SA1PR12MB7319.namprd12.prod.outlook.com (2603:10b6:806:2b5::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 08:58:36 +0000
Received: from CY7PEPF000000F0.namprd05.prod.outlook.com
 (2603:10b6:930:47:cafe::2f) by CY8P220CA0038.outlook.office365.com
 (2603:10b6:930:47::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 08:58:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F0.mail.protection.outlook.com (10.167.247.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 08:58:36 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 02:58:36 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 02:58:35 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 02:58:31 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Date: Fri, 4 Dec 2026 14:28:19 +0530
Subject: [PATCH v8 2/3] dt-bindings: dma: xlnx,zynqmp-dma: Add Versal Net
 compatible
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
Message-ID: <20261204-v7_reser_series_adma-v8-2-f160586a3b9c@amd.com>
References: <20261204-v7_reser_series_adma-v8-0-f160586a3b9c@amd.com>
In-Reply-To: <20261204-v7_reser_series_adma-v8-0-f160586a3b9c@amd.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796374701; l=2031;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=8Qoff09fcU/kD+isfsQE/dSew2dN+Zu4TtHTOAmsY9E=;
 b=7hYjQu3dABgp6su4vGuYxG1nqfpPQpX+Yt47qzbN07afZ+85wlgaDRgGkkJX6HuevEiBiMIid
 0yUNZR0sydzDQkDjxfe3ura404b2R1Y3l4dvdBbCJHmlaA7d+Fefzxw
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F0:EE_|SA1PR12MB7319:EE_
X-MS-Office365-Filtering-Correlation-Id: 34d04fc0-bf70-4970-756e-08df51e4c868
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|7416014|376014|1800799024|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261028144727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	EWiV0flwCD0RkXl5M53PKoRFrnVqJB9O9CrA/o2zqqCll3jv3Lv0woRsUVXhlWAaJiWAqkW3hCJe9ePietyOPbptq3zUsEzN3abIbCLmTsuPje2Mzl3LuV47Hlj86jmS87mlXCp6p+CFZj+9wljADhW15qeQcaSee4uqoawvrmebDPihZtVqjh8qKckXHvlVD532aht/rVzl7Ikm5O58TpnXP9lJuNAa2ZfxO5XPuhdkbFJNHDLCmwSg6kR7j3+CmOAfUVVA/f1zvk0x4+zrq/Y6AhtCqcBAeYNTSSfZjOIl3swweRqQ5VY3pOZRMv2WQcIoxoE6j3fpFPpj/QGoGaj4mm6kkOm8wgEG8gNqT5vJ2tduAB3ndhgDiC4qLKNOmLcdmXYmz3NPTatd5LkEvew3bAjFvl2Vt1lJuskldtgxlcT20if9eln8T0Mb1PE16Ee6ykSEx/GIxgncy1I28L7Cnc6f/Sx5rKQhkweNhcfztomvAifDl8z4g8N6dd9TSLw6uDkeEU4iW4JHf5eB/K3Z+mOMs4h/dnRQ3t2QyPdskoPlr7j/iKdI74q01Wvy5CHiY/C8JVm+GzFzLKWPkJDVB9qUBBObxVS10ZuWWGTuDRnV4rOKNUbsWHrIDIZOIk4GTcaQyYlhNt9Euh6tq2NaXKPQKV6BhAd44WYrk1iQroPQ4FQZ0aRq51QGYH03ef2al+DnLkoKudH6a6zMbg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(7416014)(376014)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	y78mdTmfVpsiOKNrkUPiDOW2uWeM6rNrViy1ebpvND3z4rYnrB+L6OefWt2HOG0bsyUe1+OYqkGxV8tuI2Lr+E4JWQLWWJQKrHZd6gvThQbbmQBFT4LMKdYaS1/kJb4QNyQdHbGZMvJZYU8sclWi1cX7ZV9vJYW2noietI4FWAsejDYEGIoITqcM8Kq3ewCCIpE/+6mm6OwW69QDn1kFMoTXPnHQbhE7SDOAihfhotlIr9nYor+XGar+O3GLOQcG+mLZ9K/CCIK8T5iYtaRGsc5aDdMRAlyTBOk/Q1/BG2Uh1LuvJQc/LpbSswQTVoFwmT8ocM0RfdSivXUMySwwlm/nSR7LpkI1N4COzxbbpcjg1xeLvjKQTV1NDp56+C5GnPPhcsQRoJ+1FES8I9DGf4l7ZqAx8/G/Ri0a1S+/+OPUOb316cuMZFCMRLS/S/F5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:58:36.5706
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 34d04fc0-bf70-4970-756e-08df51e4c868
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7319

Add support for the amd,versal-net-dma-1.0 compatible with
xlnx,zynqmp-dma-1.0 as its fallback compatible.

Include the Versal Net compatible in the reset requirements,
making the per-channel resets property mandatory for Versal Net
devices.

Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 .../bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml           | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml b/Documentation/devicetree/bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml
index 59dec441307e..7efbcf282a14 100644
--- a/Documentation/devicetree/bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml
+++ b/Documentation/devicetree/bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml
@@ -21,9 +21,13 @@ properties:
     const: 1
 
   compatible:
-    enum:
-      - amd,versal2-dma-1.0
-      - xlnx,zynqmp-dma-1.0
+    oneOf:
+      - enum:
+          - amd,versal2-dma-1.0
+          - xlnx,zynqmp-dma-1.0
+      - items:
+          - const: amd,versal-net-dma-1.0
+          - const: xlnx,zynqmp-dma-1.0
 
   reg:
     description: memory map for gdma/adma module access
@@ -78,6 +82,7 @@ allOf:
           contains:
             enum:
               - amd,versal2-dma-1.0
+              - amd,versal-net-dma-1.0
     then:
       required:
         - resets
@@ -91,7 +96,7 @@ examples:
   - |
 
     fpd_dma_chan1: dma-controller@fd500000 {
-      compatible = "xlnx,zynqmp-dma-1.0";
+      compatible = "amd,versal-net-dma-1.0", "xlnx,zynqmp-dma-1.0";
       reg = <0xfd500000 0x1000>;
       interrupt-parent = <&gic>;
       interrupts = <0 117 0x4>;
@@ -99,5 +104,6 @@ examples:
       clock-names = "clk_main", "clk_apb";
       clocks = <&zynqmp_clk 19>, <&zynqmp_clk 31>;
       xlnx,bus-width = <128>;
+      resets = <&reset 0>;
       dma-coherent;
     };

-- 
2.43.7

