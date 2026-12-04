Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796374717;
	b=cl9OMkS/CPVX/qpnUvof2/3FL0zsVZ+bn4EsiPWjLLrAIXX8hTWzYWECf6i/FlXcBfGA
	 PtAjs8vmRZmRsV1oM735t7kOYIoD6M9b4DWju8U3Q14KDrXkteCWkbxJGAaVppnzKNLF8
	 ThYmsVaeD6/gBA41ApEyRViXZQIQunTli3k1vhTKsG7XSKZOznBY5ppWrKH4Qq+QkDFWG
	 K62TCB7XHfCbvrf5+mfWshEXKauwW9T/Koj+nbIocH/qL9KMuEIz0u4+dzUKM0pk9iSQq
	 JVmMA6Q6socvq9HqQ12M+IJ2MJIXZGWZ7caihoBz1Jh8K1emUqh2/VlqNsJh2dq/jgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374717;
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
	b=U5wF2BPtNiOYKk5TyS+IzaZ6BlJKxHpswwHIdroY+e3SS5lmp/IF4G7PWsBQRr/+PeIi
	 KQHScW+hl7HXIsOntL8tUoBo/xcAArtPc9tXZLFa7/odODiR7XucJOzEel9Cqo65hB4FN
	 1PKPDke588OJk1IOwxs/Kux3wIOrlPMj8BFFjpjMnxFJ6CikTWhBkB9LHgAiy2QXoGln/
	 iZtkKgCdHR/rr/sqMQGUEm/17Cu//N5sIWriv68KJIq8IFjSVOhbuMuVuqVOONswnj9Kq
	 P0qYcv/yEfQncEz8P4Hwhi4AphL54iRW0r1RfU7cyOwtz+4r6z7qldrYOCbmdEgfybQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=47v+g4um;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.57
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012057.outbound.protection.outlook.com [52.101.48.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E019606A322;
	Fri,  4 Dec 2026 08:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E019606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=47v+g4um
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HQg5a7T50xdVDoOzU7Rem2GP84QU/HfFlWJf8jlWxXHVP7/sMUkpyUhzQHF0vATDGTHd3zNbosPFzHbfSMmoDpjnajn1MEZMXtpT88S5pAfwHALWHGCml0lm9SdsDid9DnBdqFPlXXojKQ+3Ax/jmQiUJyqzmFz/GdEsUtwkTHi/liAtVgEGosqsQ6tuGGXE6wfycmH7FQfRMoQpEPwWEgyNsImq+z8h+vAo0DspMbh0Pr8U3Kj/KtfC6CbzGDksf4tqQmUkqIQtrGuYYCZRKTcnj1wjwYw9MyH1x9vflCn67qzaC9EmBlYf+G2QgQ07zVU/Gnhe5tpSY1C0Y1CtiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RLIOEyTU3P9fsNe92DW/Vsj/ERZ/hgOx/iwyBP/8f7I=;
 b=GrUJv56XdEGx0+SIOUeBuBg5eeFe2L7Nala4QWpLebku5RC7h0QN1o7p0U+0299AOVa79S/AXTG5YdTv+HfwehGwVsiI9eSPoF7aDe7xv+bOxdKwQ6JR1rwRNGgg0G7caVD+LQAYX9NQjKYSozjW80srACslrTspbkORAsGr/9wC7oRhCtVt/G6tdlMZTLRTqSm40bww1KQjx+/V8u0PGH94lZKuKrznbN+qxID9iAJhIlAQybVzqZbwmmGaZGySfhgXIGosWmKjA8icH1FXaLRuS5eQDELTzraozsS4Lf+w0mlimtzj+lQoBHYQImMHQCU65B9dZ+hbr0xAltswLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RLIOEyTU3P9fsNe92DW/Vsj/ERZ/hgOx/iwyBP/8f7I=;
 b=47v+g4um0wcV6npunwFXZecUO0dmZ0A+E6S8Uhp8Ey99cIs1tnQ6uqDIjSjYEfWYZWQ26Qe5By7h/3XVjBMnLouS2EmlPt+cOtQajuPZ3cLxC1vVai6nCauOjMm7/10OlegDwc9c3ryuxsaJj622qFiTuUfmeQtg9zNeUz0Ma+c=
Received: from DS1PR04CA0001.namprd04.prod.outlook.com (2603:10b6:8:44f::8) by
 DM3PR12MB9434.namprd12.prod.outlook.com (2603:10b6:0:4b::18) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.12; Fri, 4 Dec 2026 08:58:32 +0000
Received: from CY7PEPF000000F3.namprd05.prod.outlook.com
 (2603:10b6:8:44f:cafe::5c) by DS1PR04CA0001.outlook.office365.com
 (2603:10b6:8:44f::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 08:58:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F3.mail.protection.outlook.com (10.167.247.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 08:58:31 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 02:58:30 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 02:58:26 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Date: Fri, 4 Dec 2026 14:28:18 +0530
Subject: [PATCH v8 1/3] dt-bindings: dma: xlnx,zynqmp-dma: Require resets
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
Message-ID: <20261204-v7_reser_series_adma-v8-1-f160586a3b9c@amd.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796374701; l=2406;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=6YHYi3fTn/ZzM2g/VOrTi5P1nFs5LQUp4qnElOuOz/U=;
 b=5fTNadKD5YD1XsApfjuPtBsk6VHBlCSP7+7xjqze212+DVlDnLJQsmfMhx5scbVLaZ9I738Wv
 Ax+9mLWSWPvBsdlGwmPi1Da3TGQxAFUdLkwqKGhUwJSqZlssRfhWFiw
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F3:EE_|DM3PR12MB9434:EE_
X-MS-Office365-Filtering-Correlation-Id: c3178562-d424-4f2c-9579-08df51e4c59b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|7416014|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261022105027099003|261021123027099003|261022075727099003|261026121527099003|261021121427099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	EnwOk+GYbOaAV6w+vrzdTR7WQFPAOii8jGh1f7gEypfzsNx5LqEMgPJeWSiTMydPZu5a1Om8YKrYm51Iwt+7WQewd1OGz9PmA651bL3xDMml5eXmIRPP843x4Do2oa8kM4tgQjJzH+3HxaW59XprzQlNEhUHET0wfgkrnT/LlSEvMNCd/+IzA75z+/qcUOL29KPSi0No5OXNk1VURGz7BSDMrYtt8jsB2BlhD5g41hk7vJbNxCF8Z16lfEklzc92K3yoTCMBwRFsPXfFOT1rp1FU5NryLf7P7FB3h4Tg+zobdQhHn9bt5B57grFONxsjUOUn1sVgU6uVvptMDMMaOymdiCg+oEipGjtqvuV9wLGdk1rSE6kgMOmAa8SwB48Nspwv/kB4J7S3m8ZLWxqQf3gyoma2I9DDIy3IL0drsV/RZMpm6dznD+YtFetr9Bhg+t1oBn51ou6hf8ukJpO+xjHKM9S5iZQ66DcK9GE+zSHuXOX809wOY4c+caaJUVsWrFohDoB3uID8V+KhRacfGRfaCauDb9K76Qd+5XjS9Lv4YX89xN4lPf2btHTar+WVz6Wc+eBz3PnaPwxOJtC8qKCJ1j3QN+uLcUxWFI89LH2lhC2gUZtYZrHJ2tUtLwnOkS2vptxdIiXcCEfnQ+KxDmDnMlZ5jJTuHnVAIyot6gwtfaRJkG+9tWiewSGCuAJJAE8gZ40KbPU77CH843ZG5Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261021123027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JGXT5ZF4/XTo6FxNKIMTVh1g9FH6QC9geny8Wb0FbOMEnlgQgPth3O5qEJU5M3t0RkjW80K8rCsJQG10Go95PqQvEO3smK29g8aw4I37u+K8kNyV5yYRc4OSK4J3gERokpV4stiAFjaJHs4SINUczj1XtrT5umHH+Vh044v/G5BWHisjIIN/mgIQpmQBvhG7hqnwsxLrw9X0b1hPggpyZZoitN0ed6MYDg8dCackfVjjwTGKzs1UGvlMgbcmOJkJFuC3aWk88/HDR4KpVoRrM1aLFJ9lWJ9OAKkBoVBy0mY7uSVnzQkPBK9mBa6s7GZEeaF4bgesMzIjWeFeKxlKIR0YslqBZGul/SKZykVUQH0Dh0o5018ce5p4esSIoY/tAHGkDR4U7xek1OP3cR2akzL0WrjT9vypYPofTZpHn8Wvgxbh25xIAEW7EZRHkJKi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:58:31.8715
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c3178562-d424-4f2c-9579-08df51e4c59b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F3.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR12MB9434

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

