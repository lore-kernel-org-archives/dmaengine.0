Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796213228;
	b=Wk86ZqV1b5cJkV5yGlLd0tGCmWrn1V+SpWBa7STW/pcQc0FOE8oUCQB07r3udR+hmrQ6
	 2vopa3pMepof2cu09BMEgJgBI8fznu0uQvXhcMjaO6zLlpJtfyFu2kSqVyK84Zi3ggPcX
	 Xj5J9aV9D3yuYNSHWNFAduOxK9wEzVKkVLhtX5diwEDwgcWuqdrUzpPcXJQs3UdUqwm5U
	 YAWwN8m1dKTVFC4PaxnPt422VagbBNx5QYorcCbGZcSttuM5dS9ImfFXAwnEXjA17/kCF
	 JSgvyVjtawJtkNcHy1LLlJdFgXs5MJ3bmaFxhUJuy+cJs+ixBUszZCMhRC04ol5uIHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213228;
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
	b=q9PAU5iWXK2yY0j+tFnM+D/tDxgDcgGVryCKTKZEW8ZGOIzXtuKXXNh6Y900VD48O6m5
	 +xkOSoomR01+TAJ+/g0ua86zqXv82fAvekE2dgbqsDLFpdpcGviaaKJmg+KX9h2c0vd6i
	 gE2RfMNaWI2NSsaA2Da7rmzkIGu3Ph8Smv9DmE/DA4ucWzba82P9FTkWwaNVn0KVuYRqV
	 tAE1Y763otG2+jcqK6ErBn3lx5CD9TFsL/WAVwJ4CeuxZtFTyz0eg9CihFzxK8CEs16E6
	 HxXWJiZ1BEBjK7pQ9eHHuaYO9WxqYDlLhjfeAvxoKZbuii/LKqRgC7VMIceRR4zRRoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gmEDiy66;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.1
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010001.outbound.protection.outlook.com [52.101.201.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906FA606A33D;
	Wed,  2 Dec 2026 12:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 906FA606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gmEDiy66
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U0EAT85mnDMvfr9lp61wvW/FFPF0fb6d4+RWCLQujSsK0FqspZB13mHL68UP4AABoiVTqhMLjru0W7xZ+uXidBh1wjgNvfJfIQv8im6RSPsQHWFewRnblCDcA1A1KLW4F7HOCrnpPw3aqxQUOwuQM4vzAqPDIjgebhcSI+ro5r8ISvnZZflYwmWYxWtO1pST/QhoTe2Q84bY/JveQnYtsejK0hMiqNeLDDTxBP0PZgeouKqqnAyuOag7ywlEwHbI26tjmu4JDRq4U7uTiC0Mq2vnGjVk+nuAxtDbGVNUSsqdA13v02dCIkPrgFFSsSVfJu+Ho7hh9rN3emvFEaEqAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=;
 b=eoHpA3//9ehs7YIAT1tN9aICtwCKPJndtZDGCe3QlRMlZJkoleS9VloOESy1IULOYesnfsto9WBVZE6ThwIjECNPuGCDc1N0bZ0kJe1Q4dI2vrOIsJHtZtGTY43GnEig0vJCEOJ8rhwErvmPM1pKYx0WZ8x9ldJ3/44RwEMN+OlWUsl6OkvlpYO3RZxpHdFifTP4+ysT+fgsrTinUXtdg7L8D46K4mh6pwkO7BZVSB/7FBsPy6X2wD1gkN1j34gnre+Loeyx+umQSKO1X3FtoBNcO2DTiwmBx0OXlTmsucM1raB4IkuJiHhPCDX75Kd582VgIh+slicAPPFVzuvrmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=;
 b=gmEDiy66vWn+74ZB2T+4akOAU6XOmTujYAMMknJ/S2bspmK2R6G0t42MkHKdVmRmpFeeSTIVHaLT37tGIGR07Kc9X90exZ30zw5GeSLLHWTRSAd/vDc8K1Cw2o/ca4tWEAmlYbMKLOXe81ajf0uiGhbNWs2k9KWNAfo29gpzgzw=
Received: from SJ0PR05CA0127.namprd05.prod.outlook.com (2603:10b6:a03:33d::12)
 by SA1PR12MB8859.namprd12.prod.outlook.com (2603:10b6:806:37c::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:07:03 +0000
Received: from SJ5PEPF000001CC.namprd05.prod.outlook.com
 (2603:10b6:a03:33d:cafe::2b) by SJ0PR05CA0127.outlook.office365.com
 (2603:10b6:a03:33d::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.5 via Frontend Transport; Wed, 2
 Dec 2026 12:07:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001CC.mail.protection.outlook.com (10.167.242.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 12:07:03 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:06:56 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:06:55 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 06:06:51 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Date: Wed, 2 Dec 2026 17:35:54 +0530
Subject: [PATCH v6 2/4] dt-bindings: dma: xlnx,zynqmp-dma: Add Versal Net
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
Message-ID: <20261202-v_6_reset_series-v6-2-935f9338ea1e@amd.com>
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
	<nagendra.golla@amd.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796213202; l=2031;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=8Qoff09fcU/kD+isfsQE/dSew2dN+Zu4TtHTOAmsY9E=;
 b=tQ0JUQrO/grBtPFJCLEbxdvbg6IEWEg4lVXrre0zA0Lyu5FnRrU5gAaB5iPmFA8pBtyUnS/Ob
 3l6+1rfYCHfBRVCDXii790/4LAbp2739FOI1BeuXGP7BIWipuqKmEX3
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CC:EE_|SA1PR12MB8859:EE_
X-MS-Office365-Filtering-Correlation-Id: e7d34a82-0b2f-4cdc-77e7-08df506cc6ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|7416014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261021121427099003|261026121527099003|261102123227099003|261021123027099003|261022075727099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	9+aeT03BL5uxizNsgPhYAbdOHK+smpXRqPSeuMGSSFXNK1rWdxrM2vX4JedvpcmZN46QQubrdf3semNWSMqW6cMMxmsp3CKE4/suAxJVYaJbL55hhA9QtRl21lIHzY8fcF6V+S6G0x6WqS16i98v4CflhsweQFdNSQsRylLSoI8P9cEXE7TgwXnj8Qf/AqFBDnD2RjDgQk1lqvr9Rec9mQ3q1qflZPI2dv1Wz3mh4HMFnyHeuVFAlGjdj2ocADBVuMvB2GzgzCjc/zq7708VczT2REE6wUwTax37xuHSwkClJ3LOvUJtMfuJ9xSMjZ1RD3c3KY0l9OMEentaH0YRd7JianyOchK+MvL86fHAUAXO/EMkGsbzkOh7gFSG5hYhZ/9vE96n+BxWq2e9TsnLDKlRQgjJU1jdUt6TCSw1BRfkfJEN7XWzTgOqY7OFqD+vqGhGwl5VRjKbJlKMRCYkTIRn2Ap+f1/lo9J5opX7vcdmXEpyAZho+PYDofDciAkmLcCrRfwOo7L3Gt+9CAmUhFdMw68Q6RUR4MwWpd4Ke47Dh1hmygU4T2YDP/d0omWelNAjIQzPLtiIzIjI0QsOEeuvj5fbE2ZCVd2i7ENZSxDe5PGOdZQ0gy3O91TihVyHH6wfH1X5srq54w3/2sQ/qp4ev5ECE+y7ugVp/Hx6sLrhrYzTWfXGGLYKDTxvM89F5UC91z+jxuAQOCR+Uqlrcw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021121427099003)(261026121527099003)(261102123227099003)(261021123027099003)(261022075727099003)(261022105027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	f812qY7nRl5sKqzuorrIMj9aHHo0slrnxxLlktX2N0HiAA8d5c2dOz9/d4rVsmr3HnzgNkC+BhJ5+iPZUJHdTIxzh5F964RpmHtE172mdsH04yXVRcgHDDiCy3F2scGYcCj4yzkMXK65MAKnb9hTIKcJIxMxcI/6Za48scv1cCATudzo4KTgkl99HUAJusekoym49V1ns9TzwXuW91vDoPtacAJNmCpHBrlZ7LKrOl/8dPqt5WVY5DJwdwcBoXbY1SyUE0yB+xMEuQiLyR7y777UOCeAQSER5HIl7I6D6+8ICgKA5vzRC+01U8OF4nc3YJj3p7lBhuy+cRzut3Y8gMDTMPUL14pG2hxrwq6l9gwx9v+jOD4zKqe7FtUkQvuPYGKvnaRhfaM/E+e6PFCZUCoKRA3luRCmPIzZ+Noc6mC/Bp0gK+5G4dGjI0N7p+ob
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:07:03.2986
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e7d34a82-0b2f-4cdc-77e7-08df506cc6ec
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8859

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

