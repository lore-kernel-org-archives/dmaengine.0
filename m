Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796283584;
	b=YdDgwgq/38JUrlWRYm9B7cL75/hJ7rm188agNQmf+b9EkcHke0sT2aQKGbKi1JpUVAaY
	 PLRpysVWjAfO9i2pNzYy4hnmLNik6C8bS4/pBY11mZjfY/wrQNOtHHDohJOaolxWhNkuQ
	 XEROLs5gy3j8E3jwzztrn38DqByOMNgEFx1IAzTyL5w4oXPb/U05ECjPhCF1d4VVFqlA2
	 ir/p/dEgDMgoGc2+wdPX4PRMO6TAfSqOAECRImMUKBfm6uvAjp0pKQBvHvWGUwOIshg4J
	 CvRbKwcJ9eXgDXbRJy7EiJ/GlOyGA6KQgz6EjU0j6tdwmSMQHJc5PXfXS658TE6cmAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283584;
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
	bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=;
	b=2dOTJqtO7Claiw4puB7plyxoEUx3zHqxA+xxIyo1VQxasYxCukC586DgIVy+djdkOsII
	 TDYMeNGsSfbPmsWRJHO15hB30/u1hKxvnBhHWxirkEi0ztUn53I6JJpge9A0fB0IqXZQs
	 mhlr/sLvUTDyMv5Gy0cBaNAi+D27v5qw8/hHsOP2hrOvTgF7lvL5CUI8QSJ7W3fgyUM6Q
	 FVVamTwh+eGQd4CAuELG+fMPKNsl48gyxB4gd64OPOMCNfXJ4uBoMC5TERQqKhw2RSb2N
	 ZrsEpTjlsE29y9Po4oacZN9pClqtFuN821OlI+lc6P7J5FPVHnHt7Fgx7svMmrA0ZGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="m9TPe/2p";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.5
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011005.outbound.protection.outlook.com [52.101.57.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EF4606A68F;
	Thu,  3 Dec 2026 07:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9EF4606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=m9TPe/2p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jUjWOn5PGJpvNvOp9CjWLaq9TH6fPIA9WkuOp+gqen45Iq7ZwKGAbTDFlT+Rve5cxLxBoz9sN3bCdnKO3X2E+j4/Xk2lraq4dNPvrAtD/sC1JVqYWuiKsdcs3x5Y943Gl7MORjBeDLdcfHEjVZddDmcPAqMhIKdEW2w0Z1HnkFnCBwipVe8A36lKhNqoH3z9VWHwZXsco5iQRslMHMaATd+y0mJpahfFrdWn6AEUXdPSEFRo1Oo3meKAO1iWLUQDVCyCGOTYF2sKFFmGKYmiIQ2qaTumTHekUrRtf0CIOe0XC3dRWiHZSzmlQFRHGz8k6i6FgYANfHj7Yh+5iHKLBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=;
 b=dJXXow1/RY/iELtY60num5XNWDFGMoo7uL/mCjjQg8mri+Pa8lrUV8vh4mRPVGVM3X8DAxPZO5JLbJf5F74GrWnzjFGlMKhZCdNwzdZIIyEn+926AFlmpvMR9e8ZOMy4wJFy1o46PqKRGlP8c7vHSKd4gRBD41b4IUCOz7qPskUbdXOlEtbZA1qxGg8edxx1na8XVHlWz2d9asYenD0dln6hWiasu38vMcOvvBkju4wx2dtB4osd/QY2G8U01bHb53E4uNzuFCRq13hgCEtxu7poHJatxjXLo1V87V1YT9i25fKjQT92RgfZXBQbhZ3V/abzc3ytWmyLFXcKvPHDNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=;
 b=m9TPe/2pOpxzubUeul+ZY15TH4SWcZThVMHl4gvDtgH9/Bsp9sX5iKlF8TtIuX5wYR37oKS8f7RxZ9CV/URTmfPTXS7v4UKqWKU2UVp9VEMAHbmByJ+RuqNQCAULdPyJNahAqIvKVCQ2hnyykhkmCSBSpSVD5Z61KSzCSzQ/Gws=
Received: from CH5P222CA0019.NAMP222.PROD.OUTLOOK.COM (2603:10b6:610:1ee::20)
 by SN7PR12MB8026.namprd12.prod.outlook.com (2603:10b6:806:34b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 07:39:40 +0000
Received: from CH7PEPF00000015.namprd21.prod.outlook.com
 (2603:10b6:610:1ee:cafe::a2) by CH5P222CA0019.outlook.office365.com
 (2603:10b6:610:1ee::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 07:39:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH7PEPF00000015.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Thu, 3 Dec 2026 07:39:39 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 01:39:38 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 01:39:34 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Date: Thu, 3 Dec 2026 13:09:22 +0530
Subject: [PATCH v7 2/3] dt-bindings: dma: xlnx,zynqmp-dma: Add Versal Net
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
Message-ID: <20261203-v7_reser_series_adma-v7-2-ed9378a63f70@amd.com>
References: <20261203-v7_reser_series_adma-v7-0-ed9378a63f70@amd.com>
In-Reply-To: <20261203-v7_reser_series_adma-v7-0-ed9378a63f70@amd.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796283565; l=2031;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=8Qoff09fcU/kD+isfsQE/dSew2dN+Zu4TtHTOAmsY9E=;
 b=kj81+I5C3LKuqaqKT22NauIcGJtNBMt7ow9kAndkSZVdY65kcdVCWkCoWd8pModeDdb51ZoDy
 kQZjlXWOLHoC/JLmE2EWqGJgjhZrzuTDRs6OvPla120jLEODU3EyeOZ
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000015:EE_|SN7PR12MB8026:EE_
X-MS-Office365-Filtering-Correlation-Id: 030d4cbe-708d-4d93-d0dc-08df51109685
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	hTkfNUkrN0Hhbr7HPXdj8XFIZSul4vsJmJvEq9iD0PzEecXvQH/55AWE/Y53ULuh0v54WnD9DkP354HvxJhilz+tMgBtSRbc8XqjL4EDHAIWUuQ2vugS82SC+t4VxPzTDvd5AQcAmTUwyaftyaqoRJ2UC6YMfJonoENLOpaVZdot1BWRvdJwnRoaqx1bsNqJ9o6utWssE7F3+CKMN++6oQVJ7BWiYDnNJwkNuUo7CWh2iknxF2zdAtQP2SAWcDsfVHL8fxtdc7qZgIskHWqZMPw4dDvB7IZVGBSAdRQkUyDuCV4VRtUnOlAvbNSvsp8Ww7hiG4+70QikrB3FarN+jdWd8virhb7kxHN5RHNfqR7DoTzQxy5oVLDGAzVAXX9qn40KYhnuq6hHhA717bza4WmJ+2UxHXLyxmMnU0HVdHPteiB8o8JQWInJX9XfxTnMhiIMrMVGFhTLcqqRFs8voHMpt7jh4KZ1y+1sO9AoWlfCVWOJFbLW2KI2sR+EXOnlUobcnuhugIkcrIlSVXv0xHdTr0AkuggUirTbd8DuacULrARRFwRCdKPJJw6y9Ye+xsiPf7PggRDLrST1S58hgvJD5W6JKHy7kYyV0lNlD5tQtj39hRqMEQolEtEumgilzCqkO+TrXSVeIqHTxbiagLeEUqStEq99MCQqceqB75pD5RQoU/vVgnhaZxCQXSeOhA0mtFb7PIDAe/ga2L2+iQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ajyIXmJf+0DtUSLuRBQYa04tz/SgmY1z+RKB5bt8+RR89qEC1ZJQStEndDS5RGBI5x3YkC14fuBdfXhbB+G9rvCLZy+dbuzzHCegxjUWb2hmFfJi+O2nhYdgeDRZz93BTMEJhFu9neleY9JkeH7f0tp785hxHY0cMXsmR5XkXqlXqruJ8Ia2YaxlDvWBvhViNnQCkgvUHazrIujIqqbWh6tu+TaTwntrMSlQwCyKMPW2wiYVIcqD/UPT/WyU60GPZubKVH7ZwzSPrs8sNwFBZZLI7+AXwR4HWmlc2pXZkbjTLvcwjRzENdmc5zYRf63EmdlsDYGJ6epNhSdnffAk2pGUJAXVeddJe8MJjBZAMVyCSizm/ovJKSZGJHYCsHLLUObXIHJW7NVU23cQup+qQuSUoceEekT8fYfjpxuhRiig0vre7ZiuopobGgCq9H/j
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:39:39.6015
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 030d4cbe-708d-4d93-d0dc-08df51109685
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF00000015.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8026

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

