Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796894887;
	b=uxfL8MemhGniXOMohD/ZnvCrv26Td05IqsM6MuPtM5fXiUKCH2y8Fxb8q1e9Nrc9F2tu
	 xDUfkNWT42t24b2oSi21X1oX67kZzgYKk2m4nTHEERx52A+G58xcNjgwravu7eHdKOv+3
	 1hXgTot859DUIK32YjihT4Nxf0zOKp43T71hRAhVbw3je+N6ersr+o5KQW40w4rNJ9I65
	 s0XdLgdP6U2DRuxSbNKy42LGw7+rdnataFntmPj5WdeucUVL9f0IMKLvfihJ6AErDwtsc
	 y0cTB0XUsvSshKT+n+y8X8/z/OgPBt4KTXULWhb7nsV5BNV9hbBUkiem3Uc1RXAx+fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894887;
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
	bh=eKOUrbLKArifMqg6z024lxOSEIIEQm0HfgIVVVZt9UU=;
	b=ELbHYMeS5rVB6GcTbLFHwcbf1+ohlTnTx2liZcykCB1fxFvAAGY4UsXIaC9azA67jp1n
	 AOSSb4+m6oJgbKkk0mpktjflLlGZOyRvqTbaJ7oWFSDjLogrDFLdv57dodGCE/cdnd2av
	 +yCxMHmzO696duBuxn4r6VMHtucDWYi3pGJEKUDe7Gqx2WREwWZ4R3QW2la1dZflAgk1c
	 bg4khruE/nB/IHk+7pDFt7ASRrygtYWxuSJ8f9VU8/pxSx0kopC9HvzFjGSLsvyJVbLK2
	 K7h0ff5MKDfhRplXJzF8cv5Uahqb1wWmVDO5gQ4+KQUQDIHgq3/WCTGh0MG96WYLx8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NugDhGOQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.53
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011053.outbound.protection.outlook.com [52.101.57.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E938D606A329;
	Thu, 10 Dec 2026 09:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E938D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NugDhGOQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M2xhUAnj9KPEbrtbReO4k9FrNCozBJMlxUP7/aIL8WW9ZZqfjwMkjKvA8ZVr5cHHC5Ww8tQDCsSo4hgYrRx/tAjZL+AKMFf1gRo1dpxBtNaFf2U1Q91vtTyQc3lK82NZQSafsRNdzc7k9tY9g6Ie4LNQMsUdxKdlVZZFTljboAUM2VLmF3OsFQwVAKkm82ucSxIgepXiecdnzJ8HvJcCtqNrHpIjK5FZhNHIIlQIWTCchsC0CCte9UfeXD23uY9chc195IoVYhUmnc5MdnfVidz9BMrnoPgV2nHPPc74ytx5JPdmc74XRtu8OYBGBpxie4lsmdauRw5kYWU0yLkmiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eKOUrbLKArifMqg6z024lxOSEIIEQm0HfgIVVVZt9UU=;
 b=gmWGYRLaaVCYmpU2CEhSwq4FwLXKy9VO509+n3vSWo/MO9oCf+rP0ZcnS0lvt8VRE4vWqgmOVsi2s31jvovdCW9ZJaqxM2oaB5CkNoWa6oreRcZD0Z7Y1z5qtlHK0xCd0IpqCaCsas8qDvpW2U/EQd9YgToNBVywuC1ab76t4w5e+intNNTK+KBa0MOHXeLGTfZpo7WzrlbQBi3slr8M9APgJDO52xqcF0iixyWpk4AI6rLZNQvSTkwCxRjDY34xOtsJCTKMfxm4k7n2ehj/L8Sk0bbFunH6sVU+68Vhf7vgtVA6ImbSVeDGc4MFSqRhez5VDyvzZFquaTL76igVRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eKOUrbLKArifMqg6z024lxOSEIIEQm0HfgIVVVZt9UU=;
 b=NugDhGOQaUPGNMJdQ6K/0zgfVPV0hIFI6/RgZfPnZoXGjQ6YPBSctoCCs0uSQjjEUiTBBVsUE0W+NkNG8KWCReeORfzdMEpZkLAb5aCQRCqWHQV9MyBdSbS2UGsW8IYWIMxpcffdg7rgzfSO5b46QpK337kzCTbw4LXsmRGFqs4=
Received: from CH5P221CA0016.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::12)
 by LY0PR12MB016253.namprd12.prod.outlook.com (2603:10b6:404:222::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 09:28:02 +0000
Received: from CH01EPF000BE949.namprd02.prod.outlook.com
 (2603:10b6:610:1f2:cafe::35) by CH5P221CA0016.outlook.office365.com
 (2603:10b6:610:1f2::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 09:28:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH01EPF000BE949.mail.protection.outlook.com (10.167.244.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 09:28:01 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 03:27:43 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 03:27:39 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Subject: [PATCH v9 0/4] dmaengine: zynqmp_dma: Add reset support for Versal
 Gen2 and Versal Net
Date: Thu, 10 Dec 2026 14:57:34 +0530
Message-ID: <20261210-v7_reser_series_adma-v9-0-381e4198ffe3@amd.com>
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
X-B4-Tracking: v=1; b=H4sIAIZwGmsC/4XNTQ6CMBCG4auQWVtTKP3BlfcwhpR2kC6gpDWNh
 nB3Cy50Y1y+k3zPLBAxOIxwKhYImFx0fsrRHAowg55uSJzNDRWtRFlRRpJsA+ZR+x622o6a1DU
 3olMcO15Cns4Be/fY2cs19+Di3Yfn/iXJ7foHTJJQgrZhUmnBeknPerRH40fYuKS+ifoHoTLRl
 4JyJTTrGvMh1nV9Ab+53AT5AAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796894859; l=5374;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=0llpqREpHj+gL0gxSrtp93/YlbQ2Ub3irTjNMr9mu4o=;
 b=xFnjtQwI9MZGCVFReNJ6gHAGKTpNkYClHoNhIGynjtaibR8NGNfnrCQNwmcjU3Lf9JSMnVG2j
 uHChHV8OstuDQ6ZuuVe24ANNU9NygV83HnPEB7OiDdWlcdPzjPezOvK
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE949:EE_|LY0PR12MB016253:EE_
X-MS-Office365-Filtering-Correlation-Id: bd02e5f5-2117-4997-21a4-08df569fe2ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|82310400026|376014|23010399003|7416014|18002099003|261028144727099003|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261009221727099003|261009220027099003|261021123027099003|261009223027099003|261009221227099003|261021121427099003|11063799006|13003099007|261009223327099003;
X-Microsoft-Antispam-Message-Info:
	Am+8JhLBELoqCl+QubTnQHMJ6/eXj1LO9vZruloROrbyqt/mkBrRDyBml1EE3HCxl2DLMKrrkL6/eXdHXceix/0qSHK7v/wXSghNBXWvU0fsAYqJux/46XmM0FNEf0tpjEsqQkF+0pqbhCyOhs+zvbeduGUjHJjcubAfz3TSkmizA5/RM+dT+bTSUHXwyIGhBqne38XqwRhOGpBJlxM2rW3jwiT98pv1kb6HzmiGgflM8TtLZWCaptRtOUwWlnHzUcr55Zw1rgaeKhlIemyJDekQyp02RBIRMHSGJKSVOHNlssKdCpZxI0Q/Sr6bSed1Oq8ThVdZwJbeg3mAHHXl2HFBAinj23uTfYBoR1Kda4OuSaLdlcuTjM9zIwSp81MVni+5wdgZ2Od0ufiJUunAEH3aWTVKBT/1FaXx9lnX8dKv3QmSzey4qrRL2uyofT02gcv4+kcW/HqQZmlZGG9vTaloKZ8RQN5d3/vF5nRe6CsBOVx8B6O3vD7Q5rFYB8JiQeBkPWfrATq4TSXbU8716cDRdlmwjufxzQHawAPrz1rBs0vcVChrDe3704o1Auej277+x5TPGnRO+Dy7SGXbZ+AbGGiFBtH5pBfiqYWSzwN4N6oGPJZFv6XaMw49sZVC2uDjrvmXgc4iJetRcdI4kA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(23010399003)(7416014)(18002099003)(261028144727099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261009221727099003)(261009220027099003)(261021123027099003)(261009223027099003)(261009221227099003)(261021121427099003)(11063799006)(13003099007)(261009223327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	a9XTcHEHaYiOHcrSy7Hb36iaOqC59/PrCLlQxgM56awbwPDJxA0ziCjp3aPa/os/RBFLng2SKLcO9XWzFvgS48OSzx2rpM2d2cUbxQGo3fsDsHn5fNaWXpHkqCGU0aN7YJuRX29JKH1brWdLdcSYOxirqqsMJKGOw32vItAbgc0wB9j1OFEgHCEsLVILmWOaY/jMofcSReuDU2CE+H+L5zOnXuaJ+nfgUk0bL61YW4bIgHe1NWQ3qWSj8WUuQIxfPBJsE2k3YBvCiaihnQNP5snCSJ8lyF5eQUUOSH1vmlU3msN2/DZxG3UfLXAJo/1tTSj3H8rKnO8p08CDL07JPeu8D8i2lQj2veMrYvrQQrcFEGkO6/W3cDTckLSuavxHIBsWuYX6whzi1mIFYl1id6wcsOW1zmEc5RwdPHQAoc0UWYZrXAoQv3CLVpHrNJB1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:28:01.7736
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bd02e5f5-2117-4997-21a4-08df569fe2ff
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE949.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB016253

This series adds per-channel reset support for Versal Gen2 and Versal Net
DMA channels.

Patch 1 requires the resets property for Versal Gen2 DMA devices.

Patch 2 adds the amd,versal-net-dma-1.0 compatible with
xlnx,zynqmp-dma-1.0 as its fallback and requires the resets property for
Versal Net devices.

Patch 3 removes the generic channel-probe error log from
zynqmp_dma_probe() to avoid duplicate reporting and to preserve the
original deferred-probe reason recorded at the failure site.

Patch 4 resets each Versal Gen2 and Versal Net DMA channel during probe
using device_reset_optional(). Legacy SoCs without a reset line continue
to work.

Changes in v9:
  - Reordered driver patches so probe-log cleanup comes before reset
    support.
  - Split probe-log cleanup from reset-support patch per review feedback.
  - Fix the sashiko reported issue.
  - Added a separate probe-log cleanup patch that removes generic caller-
    side channel-probe logging. 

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

Link to v8:
-----------
https://lore.kernel.org/all/20261204-v7_reser_series_adma-v8-0-f160586a3b9c@amd.com/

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
Golla Nagendra (4):
      dt-bindings: dma: xlnx,zynqmp-dma: Require resets for Versal Gen2
      dt-bindings: dma: xlnx,zynqmp-dma: Add Versal Net compatible
      dmaengine: zynqmp_dma: avoid duplicate probe error logging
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

