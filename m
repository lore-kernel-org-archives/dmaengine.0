Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796374713;
	b=aMo6co8f1tgp5TXiZnw3SDn7UN8Eb1bCrpb8kewyoRT782WAIiVcnxfpsKbjW0G6+08z
	 Uq+VA/XMaZ4GQOGkM2VSzJcvs2YtJzyEfA9HJg8u4JprRL1ogR35mSD2QvWW93qu8000z
	 oyq+r4/zrI+/H0nJbCXaee6xSpHC4zVaFX4YKGxdXCoE86zV5vHgkjeK1c8i+hriSKMMN
	 FIAGtC8c83dU7wFZpT35ul4z4XLIWZkbwcs+sRxQl2jp35Ihgxp+HRFQphpiBd2aWMxZ3
	 Pd3tj+LEyq2JgHa5nSJl3ZtlgAb60zdEpxKfiLTM4L7C23rgrPnkwJsGOGI9pLaw3tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374713;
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
	bh=jr5u8pBvQYlycfdh46LTOAND8CAcetfOUAkFS8xphjw=;
	b=e9F3f0VDsDuHxUUJXJUZVZcrDLJdotwff2RbAU+bTAisEv434ROnkTo8KovgzKUIDn9J
	 LDaMD6oyZ9inOralhwy5f+DZuJd5yJBwEQJ0l8saJzhodV1jVrdw0G7OpZTixBYCbzbvO
	 e3mBrvDSntVZMzarlG86IbwYo2eAdTDqa6oqhOReQUTqyB1D3S/Ds39vWbiFkfZSsfICh
	 x5BeRpK70S+SZ4FmAq0SKZ3cdLyoDgQFObOaDVdGPCzXgIRCVYbWrZkfeRcLbWm578YKA
	 6mVMQKtZYYb0aYy/hm0upunr9WC+r2Ikvifh7aqBqlgI3Tz9DNMHnSUrkiWFzm7GY+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zbdLGVKA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.52
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012052.outbound.protection.outlook.com [40.93.195.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A38606A32C;
	Fri,  4 Dec 2026 08:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A38606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zbdLGVKA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hL2FCcl/weD7nwT2iwyj8Po2oCoGTLAR3FhZux9GJ49UzMVkxSPYT02cC12cUdI0uFMh9nzaC+heF7mpnIaAFJkP8LdSQx4gVVGkBMgH7tkOlumNfVGvMudi93xYZ3dfngWzX1ekD0QIGMDM0lHbLI1fVAspSpib+sbdFFwMpD97QQl231/DrTyHm2WJZJl1wpIbQOp+uJoZGU+k3asql4PBl3KmozK/7YBdOAENXsacho66B6JQf3GfTufsPyeLSXjqO6ftflvjkOg5c9z3cjSQ55Wdz0KnDdhIHtVvI/jPMJaGlvIpT232SFxQ6B804yvtYeTh9eVR3KukKYM7tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jr5u8pBvQYlycfdh46LTOAND8CAcetfOUAkFS8xphjw=;
 b=Q6E3VzdyW+TAtIoVhq7v1qMvD5+ym22Z7c21HBERcrZ9bdneaqPAWlJWoYnQ70W/onzDj9NSNZfTBncNO4vbjEbkF8X5R2Kj8V9SyMObptVd9pcJK1nfh0XCBsaXvOqWuqYnJ96dDWrHTXOiYsPJAxHH56FHRbKcmIVKiaDsDwrPyFR6Vo7ERAAqfzVzejq7qZdR5j9rj4etRVaVMzG0q7+FDuyvQcGQ2cWo0A4iDs3f6A7MoW8z2PznDptEsgFp6p8WWTz1zuDWjXWsSwV8SMQEfvSIr51AKiHmHJUB3Sa8NfGIadXK0RYy99O3C3wRfhiowbcYi8xTuX99EJyEFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jr5u8pBvQYlycfdh46LTOAND8CAcetfOUAkFS8xphjw=;
 b=zbdLGVKA2mHzTgNbPZXyetqumXSCmkwQH+PQ+uY9kXWnQuOM6UgcSszFbJCBZTOjLtBkDfBjecTWpMDToPlsn6WjU1rfs/cZpi7QqV5UbolqvcNYfPNNyngqQuxEUvpTH07zABhbiT3Oq2sfyZe+632RtXLfgvOO6KAxkHdmI4g=
Received: from CY5PR13CA0113.namprd13.prod.outlook.com (2603:10b6:930:9::26)
 by DSVPR12MB999150.namprd12.prod.outlook.com (2603:10b6:8:388::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 08:58:27 +0000
Received: from CY7PEPF000000F4.namprd05.prod.outlook.com
 (2603:10b6:930:9:cafe::a8) by CY5PR13CA0113.outlook.office365.com
 (2603:10b6:930:9::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.7 via Frontend Transport; Fri, 4
 Dec 2026 08:58:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F4.mail.protection.outlook.com (10.167.247.152) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 08:58:27 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 02:58:26 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 02:58:22 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Subject: [PATCH v8 0/3] dmaengine: zynqmp_dma: Add reset support for Versal
 Gen2 and Versal Net
Date: Fri, 4 Dec 2026 14:28:17 +0530
Message-ID: <20261204-v7_reser_series_adma-v8-0-f160586a3b9c@amd.com>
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
X-B4-Tracking: v=1; b=H4sIAKmAEmsC/4WNQQ6DIBBFr2JmXRpEBdpV79EYgjLWWSAGGtLGe
 PdSe4Au30/e+xskjIQJrtUGETMlCksBfapgnO3yQEauMAguZC14w7IyEYtkfqKxzlvWtt0oB93
 h0NVQ1DXiRK8je+8Lz5SeIb6Pl6y+659gVowzdJdGaSubSfGb9e48Bg/9vu8fONolYrYAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796374701; l=4794;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=Tuf4m6IOZCgJmgi6Gt6XL4FgSwnDW0m5FC/v/QwGRiQ=;
 b=Egi19o8CYSnj02QTEV7vqOfY8ItRGHAzIzOnYA2tpYglvkWHFSiNgYAvTwqCi8X5vXArOBb57
 CA/DmqtmKUgC7y7Ze//McR2dwEK5Bd/9eTp85+oSRz9Wti42T5aCoVm
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F4:EE_|DSVPR12MB999150:EE_
X-MS-Office365-Filtering-Correlation-Id: 0afefc47-69b0-4486-ef82-08df51e4c2fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|36860700016|1800799024|7416014|11063799006|18002099003|261009221727099003|261009223027099003|261009221227099003|261009223327099003|13003099007|261026140227099003|261022075727099003|56012099006|10067099003|261028144727099003|261009220027099003|261026121527099003|261021121427099003|261022105027099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	xoxtGfDMbCVIPUK8WXOK5yaOh2+SVr2dp1C8H3KggiryXuJKBwtytFpk/RV7XXJJ68en+GBOP/BggwneW9OXwuMKhFFbAG0NOfCQu8gO7+87hcu5ulZl9heW11UBa49EUyq7G9R1n7zw+7ClA/H88T3yGm+k0UFYnGU7Ygt5vWLFZyaST1cUf9kpa8Oh5QndyeHOafPYleqbEpxMmGy5KcYuINa3ZJAxy9QEo7FALTEPhfP80ri7E5TnoV0LOiBfPTZit2TVr/fCvoi/s6uvAmFdpNUIthwsidnZTlh4LAC8AWxM/HM9NWt+G9imzOduzluI3QcfLdYQtTgh7o9sC4KaVmVy5ypO4L3rFU6QBzT268ocjNJWwLCRFEZ5veEnFWbFPLAVaA8vr85sUxNPFvk2JG50BCuMVnPynTWP5oMGjTQ+8E8B2FWB+suh1jlyGD/whpBp87nT6g3qE2orS+Pw/B3/yRuUxnRULZ9k0nkVkFFtaeOUXhTWoCGoIFjiL+XQz2aHKqgA4x2qP+SLRvgeGvE+rqEX6Iezhklo6pKMpJorXZMXgRgAP0mImRVs9LsiZntkPRHfl9E1FuW5Ht9lAO9rtevconFr8RAqJ/32X0WWMzd0pD/yoswAgYZXw7Iu3NEmgu4KtAq04Z9brybwIT0Gi2S3P7l546kwsmE=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(36860700016)(1800799024)(7416014)(11063799006)(18002099003)(261009221727099003)(261009223027099003)(261009221227099003)(261009223327099003)(13003099007)(261026140227099003)(261022075727099003)(56012099006)(10067099003)(261028144727099003)(261009220027099003)(261026121527099003)(261021121427099003)(261022105027099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	SgW/unrY2gLvfJARatBjbUt/M5P7RAxi2sfh7dtrRLrAbp9fqg33rvoTXsIUF+GWB+rfgt5dmiXXastEEUr3VI+GwabKZ/FCbS8auZJ5nme3DDDe5ANFIinGz11oU4S8Jv2iBK5vd4xX/jw6j3hMMQ6BclXEHQGv472WawK2m6Ux1AcrZELf6tkjIZOzf26kNpN8HQXTwo/yK8IH8ywHCZuu5KKNkSyEw3HJ5nNrsem40eosccRqDssQUUC4lfPn7nu2ESIVe3DGTBvXxvQjzyWjYPKRKtpaFnYzu6pXQ2/9YX82Z3YJYvIXGKL9MbsgLnJZSOuBYqT1SYPpcJNl4gHlQWpOL+xljMFWfewJ+LzpxX7uIo6SrjbbnPv72+5sUPxQ8QJbteCVkarzafpvgFv5l5Nb0pTvBuxgKT3/WRsCKSY+cOX0GcSQmC9zOvH4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:58:27.4625
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0afefc47-69b0-4486-ef82-08df51e4c2fa
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB999150

This series adds per-channel reset support for Versal Gen2 and Versal Net
DMA channels.

Patch 1 requires the resets property for Versal Gen2 DMA devices.

Patch 2 adds the amd,versal-net-dma-1.0 compatible with
xlnx,zynqmp-dma-1.0 as its fallback and requires the resets property for
Versal Net devices.

Patch 3 resets each Versal Gen2 and Versal Net DMA channel during probe
using device_reset_optional(). Legacy SoCs without a reset line continue
to work.

Changes in V8:
 - fixed sashiko review comment.
 - Remove the generic channel probe error message to avoid duplicate
   reporting and preserve the specific deferred-probe reason.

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

Link to V7:
-----------
https://lore.kernel.org/all/20261203-v7_reser_series_adma-v7-0-ed9378a63f70@amd.com/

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
 drivers/dma/xilinx/zynqmp_dma.c                    | 10 +++++--
 2 files changed, 35 insertions(+), 10 deletions(-)
---
base-commit: 2576c937f7b442df7de8e39332ff585f08b666b8
change-id: 20261203-v7_reser_series_adma-445c6b85eb51

Best regards,
-- 
Golla Nagendra <nagendra.golla@amd.com>

