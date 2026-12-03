Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796283579;
	b=lclZrIx/YKU1awcL1Z+vOkeN3VPq9mH6N8oiGdkhVDeKAVQg777wXbkfeof7HL0QoobN
	 lBSgjn86YSCD+/sy295YV8vWQUjpPFLaktfkUjgZII1agbROYT62hfzsqSW6rvJuFfKAA
	 YpShI9px+mz9WbZgbBlfOmi8K+Pwnti2+Y6S65LxjCAtgMTjrFoOdhb7KYPjHxhKM/J4x
	 hQSr32hnXecCU2rhmsLxF5c5ledmU2s8sncTCZSysIy/yX6g5PrBsh9M8EO/kS6Lqcmy/
	 B0NggKOeMpBMifZ5LYZl5JCBh9FCXb8wHCtxvx6y80bq079j9tfySPiDWz/fvvgFYTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283579;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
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
	bh=1w0fjcP51S7LP1IVKAasiX5zo2ycFxzRqMxvXlbModg=;
	b=qOYA8/LHSSTDHnX6+ghLG7gTCU8YI3V3ccUX/EAKPG24FCawrVykkU4EAOj3n6EIOaSj
	 uHCgKBYF2oP/PGNU4KcBDVRdbo3BT9/lZ4sQpO5HTfHImeDUrmb8+6s/vWv9ODBuLZIIH
	 a8qmcwcvCZbl+EJzbSD2nIAySK61xznfEEDVS6J4nlOMBAFDEar+nBQcN0qtNorNBOLC4
	 1AwkvKh9CjJLJqkpa7OA7GQZZmZwvbF8eEF2SIr3E79cf4z+KRQlXegFIxHG5mE18HVIt
	 puY1hJWIT4em3coQWlZkgkSi8kP2roywt+XdspkrncNYFJtVqAj6oUDjtEDLkOV4isA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ReLNekUx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.48
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012048.outbound.protection.outlook.com [52.101.43.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E681F606A32C;
	Thu,  3 Dec 2026 07:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E681F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ReLNekUx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lZQsA/akQ3PmgcKrMiULtpixwszlpICbSvNj9QH1YA50vOWOzX8OMufMvip4E2xIeOfpDwXTRH5wOnQWD4bYHU8yNArcf0eLQuEGutKOqABUtfGE0Rwqr5b2EHFdxUCp4LEB1+c92M7X6MMHYOQm8VOaJo0k4GLaRTZ+VFZaUK3qbAYJk379L/9f1nZGHH0r9JAtotvOql/jzoC3JkLUgkO+MR0zCpgbfqJNQCToWjMqAdV8r5hRlid7lJVrulBWkzO+FTbiGpj779gC2e80j/GLMqT1KpJbH72n3o+0xhk2+HcE8QtBxQleDo1LvGXb+JrQZn4Pk5AWdaH5GgnUdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1w0fjcP51S7LP1IVKAasiX5zo2ycFxzRqMxvXlbModg=;
 b=lLug+hC/YwgEAIgP5Cp5rpWdgQWioXIBgw18yMYYVlUX+Hi3syAnPhWWoKs7XrFcPZkyLnNyzqb/3W7RH9RD1N1t/9ljYjggUZUrRSN9HFeP+vOhTkfIYvmyd1ezaS4x+rFuySkh+3sF5xvt1QHH4QNtpLFziAzs+yeMu++94NRqrwlo1tjxCQsKlm4wNRCIsvRH4l5WHxiG0LOcI5fSug7eM4svCd2AIfmG+LnYxcG5vnFuxfv9pytiH9Ih/aeXFKGY6p+1zLVqxvbhm3ZfQtirWuVdDucVpgChpCb+bwjQS+2/AVQFvIx6QrS8dXjuKJQjj0BKXr2eLPgHT742Bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1w0fjcP51S7LP1IVKAasiX5zo2ycFxzRqMxvXlbModg=;
 b=ReLNekUxhfy/NohBGbIauVdDMCd/DyDTUfU976ryP9dNnQfukc+52oA8Is9mX7xfuTTYYmWt4oOo42j3zyDRRFUf/kZuad7Sa13vzcP0K5jmZIrNE0qwF/EXzyGwZOGnFdJwstqlAZ1YpSpWmjCaZtDPSwC7j8Zyai7wJuhL6RE=
Received: from CH0PR03CA0361.namprd03.prod.outlook.com (2603:10b6:610:119::27)
 by CYYPR12MB8732.namprd12.prod.outlook.com (2603:10b6:930:c8::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 07:39:31 +0000
Received: from CH7PEPF00000018.namprd21.prod.outlook.com
 (2603:10b6:610:119:cafe::8d) by CH0PR03CA0361.outlook.office365.com
 (2603:10b6:610:119::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Thu, 3
 Dec 2026 07:39:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH7PEPF00000018.mail.protection.outlook.com (10.167.244.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.639.0 via Frontend Transport; Thu, 3 Dec 2026 07:39:30 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 01:39:29 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 01:39:25 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Subject: [PATCH v7 0/3] dmaengine: zynqmp_dma: Add reset support for Versal
 Gen2 and Versal Net
Date: Thu, 3 Dec 2026 13:09:20 +0530
Message-ID: <20261203-v7_reser_series_adma-v7-0-ed9378a63f70@amd.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAKgcEWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyzHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNj3TLz+KJUoKZ4iMb4xJTcRF0TE9NksyQL09QkU0MloNaCotS0zAq
 wsdGxtbUA4lB2sWYAAAA=
X-Change-ID: 20261203-v7_reser_series_adma-445c6b85eb51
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796283565; l=4601;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=2xgWEf+ZiMpwOqTSMKmcjNuYwRvygNcTP2r4VxbHed4=;
 b=9iXK6H/sJSESwVIpcDCF8wVrnHKcj6LakVpkk1ABS5JBOCH+T/TUdrq289okQ4Erh8ts7i0/Z
 bhVE5mxx31yAJQKkgWasweBNcIEgQbPJ7P7M/F31qhp+7C1SnYUPNJu
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000018:EE_|CYYPR12MB8732:EE_
X-MS-Office365-Filtering-Correlation-Id: 8fa78181-34ae-4984-d609-08df51109132
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|11063799006|261009223327099003|261009221727099003|261009223027099003|261009221227099003|261009220027099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	wbBpU4IHDpzk+aweUSGxj0i9SCku/HB0MQIf6I4yMrfLi1nejlpcSfP+G6CLbJ4mHxJrSv7UkRrKXsNJDZrqW7oyzONsiHVS/nPMNumFkR8MyvTrMfPAHY4qBeTMDhPBmEuIXDo3vvihOPTHqzerIkCfeuMaWRvvDUmhx0U/ZHTcLhC9TDpgbtQR0Hw532Aqq96rAfVohfCzSVrN9f6R+2OhHYIro2cxJtfpaULw8xW+xcyGlBENjCPjAFNr+3R/kpU5PrH2OTcrywR65LlnLHIjzAOKiAj1QN3MG97dKlF/o0DDZevtz3yZYRW2SJIfe+2SilQHyh5RYjEe6s9aKgOp5ZWZcldrJqSB8dnkUObXfT7UxiRBT2bM7Fw32EpaJumzNuVmqK9ajT04WU8dG8RKbIaUmpPBUXt1YEiTukWvziyFxLr/z3eUIQZtWP2KJF+Q9qIYJK3nLwItvXJEGw/Zm99XffcBkIPJ/qK35yRRX0d5Ewa1u33XratjaozeBaM0VY+UlYCthyW8gqOZtf9M1TnIulQfW6lYxz5aFn6joYhLpjgHOubKXVbJO630PjTSD49197gyL979iaYWvjA/IxMn7qYJ/ACGD1rtRNuVTS2y3rLiUuQdHzkXQgAfrbqdly1DXDtFXHENNHjUwse41wygDC/hvhd6hBCHaDk=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261009223327099003)(261009221727099003)(261009223027099003)(261009221227099003)(261009220027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YJXEXLCrLDlt9olyIly9/gZ5erGmbZkalRleygfk4uwj/D70DrcAgjlY34uL9icBDwu07UkkQ2NkB8OSPUKaI4kEwyhw4v8YaP/srxFe+hTKz4IYxVGfpsWgLNfwTqZsx4yaFDhX18jymYhA+ZQb+KCcSMIl8/XJO/GTkuFNyyAnCO+9bpHKvWtQiQJb5pESGG97SVvM/F2nqedARyeQpwNo84Ts3Lt8WbDa31I19StN4dRnAkzTiYQnYUyyBrX/3OYMIelWTpmBAUqUl6kVZ9UCTvGyNKVWiQhNmeHpA2BQ4PnxSCmgDdBBxXrgXi9mqs+qf42OCgieqTVxG63V9ZhIyir3tRpEg4EwvuLctJIoEljy/001rO/FRsWFCBz/s9/VN/YQAnmc+5tno0iCt96eQfcHbtGiGPdI2+5iVGMyTWXgzOsqjDe/IiwZP5hT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:39:30.6701
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8fa78181-34ae-4984-d609-08df51109132
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF00000018.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8732

This series adds per-channel reset support for Versal Gen2 and Versal Net
DMA channels.

Patch 1 requires the resets property for Versal Gen2 DMA devices.

Patch 2 adds the amd,versal-net-dma-1.0 compatible with
xlnx,zynqmp-dma-1.0 as its fallback and requires the resets property for
Versal Net devices.

Patch 3 resets each Versal Gen2 and Versal Net DMA channel during probe
using device_reset_optional(). Legacy SoCs without a reset line continue
to work.

Changes in V7:
 - Drop the separate driver match-table entry. Versal Net uses the legacy
   compatible as a fallback, which the driver already supports. It also
   uses the same IRQ layout. The shared probe code handles the reset, and
   the binding requires the reset property for Versal Net.

Changes in V6:
 - Initially, used device_reset() and checked the has_reset flag in the
   driver, explaining that reset was needed only for those Versal Net and
   Versa2 . So we decided to allow the reset patch to run for those 2 
   compatibles, while it would be skipped entirely for the legacy one. But,
   following the Frank Li's’ review and suggestions, the required reset
   property is validated by the DT binding, so switched to
   device_reset_optional and removed the check from the driver.
 
Changes in V5:
- Drop the probe-time PM and unrelated IRQ-guard patches; retain only the
  patches required for reset support
- Split the Versal Gen2 reset requirement and Versal Net compatible into
  separate binding patches.
 
Changes in V4:
- Patch 1: Use PM_RUNTIME_ACQUIRE_AUTOSUSPEND() instead of
  pm_runtime_resume_and_get(), and fail probe immediately if the guard
  acquire fails. Add zynqmp_dma_probe_pm_put()/_fail()
  helpers so every error path releases the reference and gates the
  clocks without goto-based cleanup, and pair every direct
  zynqmp_dma_runtime_suspend() call with pm_runtime_set_suspended() to
  keep the runtime PM status in sync with the clocks
- Patch 2: Bypass the guard when pm_runtime_get_if_active() returns
  -EINVAL, covering disabled runtime PM and CONFIG_PM=n, so interrupt
  handlers keep servicing interrupts instead of bailing out
- Patch 3: Remove the IS_ENABLED(CONFIG_PM) condition from the guard
  error check, since patch 2 already handles disabled runtime PM and
  CONFIG_PM=n inside the guard itself
- Patch 4: Move the allOf block under the required field
  Add the new compatible string and the resets property in the example
- Patch 5: No change
- Patch 6: No change
 
Changes in V3:
- Patch 1: New patch - split PM usage count fix into a separate patch as
- Patch 2: New patch - add PM_RUNTIME_ACQUIRE_IF_ACTIVE() guard and its
  backing infrastructure to pm_runtime.h
- Patch 3: Use PM_RUNTIME_ACQUIRE_IF_ACTIVE() guard instead of the manual
  pm_runtime_get_if_active()/pm_runtime_put() pair from V2
- Patch 4: Use allOf:if:then: to restrict the resets property per-
  compatible with resets: false for non-matching platforms
  also expand to include amd,versal-net-dma-1.0
- Patch 5: New patch - add amd,versal-net-dma-1.0 compatible to driver
- Patch 6: Introduce has_reset flag in zynqmp_dma_config to gate the
  reset path; PM usage count fix split into patch 1/6

Link to V6:
-----------
https://lore.kernel.org/all/20261202-v_6_reset_series-v6-0-935f9338ea1e@amd.com/

To: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Michal Simek <michal.simek@amd.com>
To: Michael Tretter <m.tretter@pengutronix.de>
To: Harini Katakam <harini.katakam@amd.com>
To: Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: dmaengine@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: git@amd.com

Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
---
Golla Nagendra (3):
      dt-bindings: dma: xlnx,zynqmp-dma: Require resets for Versal Gen2
      dt-bindings: dma: xlnx,zynqmp-dma: Add Versal Net compatible
      dmaengine: zynqmp_dma: Add per-channel reset support

 .../bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml   | 35 +++++++++++++++++-----
 drivers/dma/xilinx/zynqmp_dma.c                    |  6 ++++
 2 files changed, 34 insertions(+), 7 deletions(-)
---
base-commit: 2576c937f7b442df7de8e39332ff585f08b666b8
change-id: 20261203-v7_reser_series_adma-445c6b85eb51

Best regards,
-- 
Golla Nagendra <nagendra.golla@amd.com>

