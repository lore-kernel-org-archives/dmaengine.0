Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796894890;
	b=nXCNRZXiPKvp7gRtjVjokwGemZEHzNOloR4cIAbDbxlBb99gDE6OCKohB11UZi0brXJU
	 n2OhPJzOTbuXGabQOdQCVr9OeleBTWEoRYy6PupePnajeyHcuCnfWeRM8g6aVYLTgWF8c
	 oYBsuq+7wYD4Kwzjij4x4Pwjt07Km5YHvtDZf69dCtLEFkW6TwvuFpb1pNHsPMHFegmCc
	 aznjx2ITY6qddLDzm77SINX8bYrn/qPoWdhqE7wqb3g9BUxBd1io/ZeN1mGNChOvLYpWE
	 C0VJyXdPR7AsISZ++ARuj9Z7VWKZShTwwmAvLUZDJMbqKsnZdzYVmxj7ANyOhHF1Ljg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894890;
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
	bh=RLIOEyTU3P9fsNe92DW/Vsj/ERZ/hgOx/iwyBP/8f7I=;
	b=3Y8SCsDtj/KlNvteSo1Uj059uldzFQ/Alaxgc5MZ9E3GsgEDL3JSSIW/Ra8rH8z+2D9Q
	 Mlrelg4B7wju2AnDH5lMNrthL8+AIQ6BfFeIpTr1wxTk7dOEXHjtcfYRnlno5QRNmOExi
	 kmqVX3UAP4SzlZbWCJ6RmRhcPvZJuFLvQL8ny5eL8krAedvTGb5QWSjFEeflRpR6hAH2H
	 EiZ+2DFLktU9V984EZD7GbS9a8rtP37pYIPjrlTKS0MJdlOCtHol0SQuLDn0TzMzUTMgc
	 X0rN5bkL6HlNtcFqX6/znHpaiKy5s7+ce34R4UF6iGow3P7i7Hhb0iHHr9ZY65XM3gA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xVQGZHdc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.46
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012046.outbound.protection.outlook.com [40.107.209.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B47D9606A31A;
	Thu, 10 Dec 2026 09:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B47D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xVQGZHdc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aDDUsP/zjX+M2n8efN7iKLwdffvxDR0H1u5POmfH2TeNoz46Qs+iFkS38d6I1rwu/5Rw/hSqGBvhLW5fjII7/OVsQ7a+zdgewDz1wap1k+kJy1b/IIaKnwjMXxvG89FabgbIIQgCO5mtUW2QCbBd/y/A91T12eDIbe262s1zKDIwWo3ZexpjlT/WhXqdrzcH2OfwHR3IPjI12Htos9cYe0RadUV3XIRlxPWqIyZiDEoactRqD04n+Rdrr2C3SGcxEaDI8JC4OF2358MVcc6e9SiLvAc22AQFWvc9IVg2PZEBoBGFKVSvdpDYS4loH5s8yQE6HpXCL7s4IDTM+FF2Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RLIOEyTU3P9fsNe92DW/Vsj/ERZ/hgOx/iwyBP/8f7I=;
 b=TFbRqvOF7pffcmo24oDbRCCdXupqLtsJWmxrQ2V12OVqZ2dIHkQCZDUAVBhjpwpmWoT+qL5XazM+Bu172SuybU8+5nsagerGTUjdPDc1avaLsu4cYDd7qnouJ6HCvNec5IwXaeioW0kaKGAHW/vHx1oKsMhlow/HwRpKRLSOJIomQTwSJll7+BNLfwDgcY5Rn+gh4vtLuH31u5LnXIN9QmGP7P7Wq76fqcnsE69Q4QQhL2sw47GUXBeE7QuDtlTS0XDJisRDParHiwfpBOgBfM2TRpn5VdafgmbPtmsvr1+2rNZTFTuLh1QUkwzZzC8WZ8MUaaNHYaVj51vgZX+Jgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RLIOEyTU3P9fsNe92DW/Vsj/ERZ/hgOx/iwyBP/8f7I=;
 b=xVQGZHdcohDMNKooiDdUIT+shyy0aOIjZMFtWM5W/TUuAk7KGV98E75n8cy02FBqKXPAwhYdz/Xy63RZllWltqKCOa2Nxcb2x5kvD8yCMvwHFoVTWjMTTkOAFPBD4n8cNU/d5u2B2LZoCZiAvwGn3DtZkoeATmwC8tKQ7Pcxp+4=
Received: from CH5P221CA0015.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::9)
 by DS6PR12MB159332.namprd12.prod.outlook.com (2603:10b6:8:4a5::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 09:28:06 +0000
Received: from CH01EPF000BE949.namprd02.prod.outlook.com
 (2603:10b6:610:1f2:cafe::81) by CH5P221CA0015.outlook.office365.com
 (2603:10b6:610:1f2::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 09:28:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH01EPF000BE949.mail.protection.outlook.com (10.167.244.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 09:28:06 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 03:27:48 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 03:27:44 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Date: Thu, 10 Dec 2026 14:57:35 +0530
Subject: [PATCH v9 1/4] dt-bindings: dma: xlnx,zynqmp-dma: Require resets
 for Versal Gen2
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
Message-ID: <20261210-v7_reser_series_adma-v9-1-381e4198ffe3@amd.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796894859; l=2406;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=6YHYi3fTn/ZzM2g/VOrTi5P1nFs5LQUp4qnElOuOz/U=;
 b=w1R0z8prbRBr23UxLOD8cLwe36vjs6PpVDDMbcJgkU2+DgbdEW0BZXH/AWfNTcfYACtRq0rEa
 iKHpzRNAS0aCiPWetMvi6m24rkmgCfuBk630p/keaawmJFFjugpVfHc
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE949:EE_|DS6PR12MB159332:EE_
X-MS-Office365-Filtering-Correlation-Id: caee40fe-d697-443d-6766-08df569fe60a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|82310400026|7416014|23010399003|22082099003|18002099003|261026121527099003|10067099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	GPkfurWMBESctXT5zGFR1zJWeQMqX0Tjm6kaAZBoU9DaEuWHOJ9lObm40KBFOd9cAEn4rudsj01bIig0Y7LYf7pXD9r9tY3MC8+rR/sbuFzOhQw7WEAaCNv1gvotmdGAMf1nOZsdD6XYdxxmalju6s8HyFhBCBhbGZd26R9xejCCcvVguRDgRpe4CaI+44yWGLdJZrIgh8NJelHSoC88HSr6PZOuX0N402iWgje26IPnWGm3DiI25dGJzrpDFIIVQkAWHpS2fKh2eFndTSfB6kPm/bJ52YzipDvfDNSNDA6i5NoX1Wd4fuJ4CuUPrSu0GhANchXau+6Os42b1oaaxW1wv6hI2z3A7NJ/qLmddzVRPYhEN9ZoUftEZL+K9P9ReIgjl/x1ZovZ8px1nSuB+Mv2dAwdBmE1fd6+pnQ7wRA91/aRgNWVqC3FJUB+oGOkWbArP8l6OBLk0YNHcRJHbocPqFgVo1r4WRWTP8CK6UIz5vvbxawu97T1zPgly4EeHUO8w8ciayEp6OgueNUcJ41FjX7jO9d0bWmhHI7hldqiCiglh+zdkYMOn3AlunuJ1RAot/7MVaW6O2vFPsY6KfUYI5i8AeDr84k5nrCULxZUSNedUs2k5G2zs9h9RolBK8jwbZlavlY56jtAKe0ShT8sw7T9oO1RvgX38HmoARVHnHbTJk3ox4yGjxMmkHeUcuFDKkbi/sBWXadQkyPFeA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(7416014)(23010399003)(22082099003)(18002099003)(261026121527099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mhYR3bbIyLCNQqKo6DBQPPCrC6lRMY+LnPxN+4q1faTW6VIVi6Z7tQdF0HidKKYd+7F2F/a2XuaTN28JunSjpRDYumNx6IEgX6e26LuFxapF+HeftWyTjJtvDTIYMnPf7HWS2W72rMRsQbvVt9BNHmq770ShTKwMux7zihWcKlFP7TulCMMX2v8m6JJCzD9jk+L4dVuv3IpDQJt/dLkP5YgOT6UYHK3oLGY2MtlHIAVMutbh2wX4pk071Wi2CXlmHeQKlD9Q67t4UnqVLJedk187BlquUWnDWxTBNcYXla/AIXeD82q2GwEXR6mauHG7ngygdizVhNWpfIUUcu1dwjocqqmeOj1aOzpx09dxqCjvbQRJMRNLH5xBY3AntqLAXZ683i18hvXoWl956jQcMf3o8XBeZW0xBySAryUtub6C78vUuKszMvl21XsaFenM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:28:06.8576
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: caee40fe-d697-443d-6766-08df569fe60a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE949.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB159332

Require the per-channel resets property for Versal Gen2
DMA devices, which expose dedicated reset lines.

Making resets required for Versal Gen2 results in an ABI break, but this
is unavoidable. While the driver works in many scenarios when no other
firmware has used the DMA prior to Linux boot, there is no guarantee the
channel is left in a clean state. In observed error scenarios, a reset is
necessary before Linux can reconfigure the IP after previous use by other
firmware components. Due to configuration differences or the DMA being
left in a bad state, DMA functionality fails when sequential software
components use the channel (e.g., firmware before Linux boot). The channel
can only be cleanly re-configured after a per-channel reset, making it
essential. This ABI break is only applied to Versal Gen2 and where the
per-channel reset capability is available.

Fixes: 36545c6a68b8 ("dt-bindings: dmaengine: zynqmp_dma: Add a new compatible string")
Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 .../bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml    | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml b/Documentation/devicetree/bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml
index 2da86037ad79..59dec441307e 100644
--- a/Documentation/devicetree/bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml
+++ b/Documentation/devicetree/bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml
@@ -16,9 +16,6 @@ maintainers:
   - Harini Katakam <harini.katakam@amd.com>
   - Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
 
-allOf:
-  - $ref: ../dma-controller.yaml#
-
 properties:
   "#dma-cells":
     const: 1
@@ -59,6 +56,9 @@ properties:
   power-domains:
     maxItems: 1
 
+  resets:
+    maxItems: 1
+
   dma-coherent: true
 
 required:
@@ -70,6 +70,21 @@ required:
   - clock-names
   - xlnx,bus-width
 
+allOf:
+  - $ref: ../dma-controller.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - amd,versal2-dma-1.0
+    then:
+      required:
+        - resets
+    else:
+      properties:
+        resets: false
+
 additionalProperties: false
 
 examples:

-- 
2.43.7

