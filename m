Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796894890;
	b=KzQnzV7t4uSTxUlmM/d6i9VsIAbR1nK9TGy5BK71gp/oowB+Xle7NUZFUXygZP8yk1RX
	 FmYhuvaxX3FeUmZfRxIvWtOqDP+Ux79y4INxl4N4qhKRs6fZX/qGUxRPiUe9REfVuR4TQ
	 SKbgDAcZA59kXs+HXDNG4mlOjuAG2WidU1EGc0+kVpaOOOR2BEm3nkqrSiRMccTb5YFuf
	 1Ob2mbdxoG4Rx7VFNK/IHHPICXi7ndo103VhiZ6cDR5UsTkIHYG5QrvyRN7skXVjenRAw
	 5iPQfleqVNPoO10QbrjBdwM2JJGj7/zwSmwWYpIjAXZLp7oF3IChZO0+7OJIQBEEMqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894890;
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
	b=cj5SXhncjuDw+oWi1HLQmWYYLVOzo6f7y2S+/mc4xZBBltsL5bd8CsSYBXZPBKT2TKjM
	 HZ/1tgPfGbC+8M4zbmAy5ssxKzBKBRDLCze+WN9IpgNPq5voeanY3tkAzItU1LIliSSlz
	 G1r039BkHRrbOkrmZg7y0tqwiZatVSfU+RnRUcp5Jd5VmAsYiMLCSKPcZZtxoPHZpIYRm
	 yDt1NghMa4jPfIhmqrO4wcORTiVgHQQailSEN476l21TUdNX+VW1PpJdq9pKaN5fAFPfu
	 cVY0HgpAyaG79+dGaGhSMM53j//KYC6kch71uH/FlrGP5rai1di8MkzzR7++Lsm8CDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fukEZ26u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.0
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012000.outbound.protection.outlook.com [40.93.195.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28433606A32E;
	Thu, 10 Dec 2026 09:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28433606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fukEZ26u
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fHOY2/qMFdbzl56csluLvyN5Fhe7qTbct7sPwSWetbSNa4/K+o8muqS0IbZSeMKjcan+E8635TvVjhkEkXbXfbd2pTzsXpOQWsGKsfhv+wS90MipvH6Z3m5TBl8LyhlE1B/jKxe8vNPvPet8CCV41N/dCJDZ/IrgmTxBgMo+b1Mi6mRkK+SQyAaZeRtUwRHX8L8Tfu1J6LBI0SI5aseUPmyiPlcuqUS6CYBc3WSTIyM3pc9lILMLMUN7rJ6tI+GCqM6ZJT+orIT9MqzwBflszimFaSYquy44MHUpCpXxn6fGAGE2aqxMLpLQ8kGJ43lupJ8xTK/iWKOVx/gXthFo3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=;
 b=GUFOGCzemN2kyJ11aGidOKQ9yCfoQjofsaJcsqIJGAoPuFZ26cwGa1ykzIpu6WjQs6w04m6uZcHO5ReVYqY2aXpm49Lnkxq3HDx8JjQmsWq6bue3Z8fHko3KldaW2LOKEINEDC6AC+QYFM6xRfXVn3XC5Q7K2DcYShUV0acAr2KYEWtquRxsnOTKk+xyFaCuQx4y75tAfWC0l44/jqTfclAbNZoufQ0kPd6P4oGeZA9ccO5J+sIYu9bqOhwUTWr1GRJar+p9+Ngm1Gr1IwdIakk0Gx0d+C/1tVP1yWmaY/HXMQnrAkmT8qsRM0Khd7pTOlxZapY2aB1Ak+WUeM6yLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=;
 b=fukEZ26uKsiuo7eRxWOQqKvc+OZaaVSU8c3h7ruRb896q+poj23K/zl8Qg8mLXWimwIXvHCTmnC0z6cEhGHJqce9CIjD5EfQZyH3YhBFrGuH5tMfnZF3qBwYAM0a7ckIcPyqy3P0ljxMBx2QJT5XvgzlhFdmByeJJAVj2qzfNm0=
Received: from LV3P221CA0004.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:2c6::16)
 by SAWPR12MB999270.namprd12.prod.outlook.com (2603:10b6:806:562::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 09:28:07 +0000
Received: from BN7PEPF000000A1.namprd04.prod.outlook.com
 (2603:10b6:408:2c6:cafe::8e) by LV3P221CA0004.outlook.office365.com
 (2603:10b6:408:2c6::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 09:28:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN7PEPF000000A1.mail.protection.outlook.com (10.167.248.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 09:28:07 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 03:27:54 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 03:27:52 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 03:27:48 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Date: Thu, 10 Dec 2026 14:57:36 +0530
Subject: [PATCH v9 2/4] dt-bindings: dma: xlnx,zynqmp-dma: Add Versal Net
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
Message-ID: <20261210-v7_reser_series_adma-v9-2-381e4198ffe3@amd.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796894859; l=2031;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=8Qoff09fcU/kD+isfsQE/dSew2dN+Zu4TtHTOAmsY9E=;
 b=bpfEthScPhQtPqQ3Ykjh0V3pbvAzVVLXAwOM0iDphmBtB0mI264dpBQPiBLlQtJu3d0PEJuRJ
 wJbrvwg0joGDy9LsENT0KezgnnpwIECuseeKXO4YlLk0Aj098ZY0wk3
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A1:EE_|SAWPR12MB999270:EE_
X-MS-Office365-Filtering-Correlation-Id: 3fd34226-942f-464a-4edf-08df569fe692
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|7416014|376014|11063799006|56012099006|22082099003|18002099003|261026121527099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261022075727099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	2dtw8Hf3dFdjXoeJskUjSizoPLlmi8cbSWbOpQa5DvvH6q5JL3Rs4Je7NIGONx1LrMXQXuhsswSTIW15/i5IzSoDBaQ8UOg5Muum0CaKznl8CQ4kgJlvewKLtKTywXzA8gDGbCTg0/0wKo7PZg+rVoBvUsQIqZdtMuHzYjh2TmmMwRNTscX7eoXe+zXZSGNYb5QJQXIl9QPHpuT3KPP6EMS3S31+zU7VRIaoum4f9ijCBFJPjibfmphZkJvfyNE2iRA2cFuF5aJOq2MR0KWkkSftQAgiyzUTYl20vAC072Nbcpv4esQcvpIToCHjksc/KNhB/mIAi4Xb5Bwchs9LJZIQmWFUBHbQN6+AO8ylU3BfiPc9i1daeEwFh7xFoPg+DI8na1QpabkdPm1xJ0g4N+WAQiD3JI4XqO6eHmFHMLM9at0fnhKEsai6SIgrkhl6gnQ1z20LgvR32/e/0fen1JteasLbbxQtVXXjrNQ3EpSvBx7fsHZd7wv4sUcdhy6tFNvK1E53prPUfn6RyebvdKArlpC4iRV9m1reT/1578VIamky1GJPhu2uyDaUeb9ZJvORdtpcm2Fd55zP9lRCKp6HH4/E6f4Ey+h7mz3H0gVJgusb/fmedAqJaIXHpR/SXxh4lLtAonnJsUD2rwVNByMyo9ZcQ3ulq90cw42YLoHUB0L6Q9bYqlbfx+dJ2azc5AoRRhwWAwA8HWKbgFFgTg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(7416014)(376014)(11063799006)(56012099006)(22082099003)(18002099003)(261026121527099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4714uPLNAzCGdoX8oXb6bhPGzlmlY4ngFuJD7mJzOYBMWAFxmUiPyvoWy/KFYO5WLfoMqFws78VJvSzqKz2BhOE0OjF2YZK24h6+9aY2CfrvjTlpGbRH+css26YR5juInTsF7AXgFau+JakoQ+W/cPDpJIBEFYDMbS9EwzAzgnorAzfwNUmGIlXUyLg6I2klshvN3Mz3+GVkTafxtlQImoaUaA8aimPkZ2+5O0w06WotC2WV0X9pY0p1VnlUoDNYEAn5Vl0HBeJcgd1pmTTajluuZni7oSjByFoSI//CY4W8aYfyFc4vxAlIrascr8gm46PoQvWv63KOcMuXRu4zkdzw9h4G4Ij4jgaRKYYnEQ5Bvigoy4EkcN0DnzGXz3N297nZN258cyORbqEIk+OgfSxl79O+B4jJpkIB/FDjD4I/t28EJK7O2Bgo2d6hiyIV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:28:07.7593
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fd34226-942f-464a-4edf-08df569fe692
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF000000A1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR12MB999270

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

