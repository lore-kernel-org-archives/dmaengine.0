Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796894896;
	b=5Ij7eSw5KhKU/Ly494UBBfDFIpxEegWnU1wP6QsjsTq01uB6xqYEfeMDnk7lkX8LVTT0
	 J8Uy7nW0GUC6JmbPDNnfNBx7nL5qHAp9afL61Xxr2BqTEcAdYxSAquEOrgEVK4YKx8RPv
	 8VgKL3cVcwTSW6nViXx8F7L1JbF7lF+zqbdekzmf3OHiN/m3ZgXv+AJeBWuvWAAy0UAb7
	 5eKEObjJcjKpxPA2moCVjor/c5+R7KU/rhntmmCQX9DYpRJWKfZVFxZLioUbT2WdWf+pq
	 cB1vBPcglsJGlL2bGtI2J+5IHe4hikX1t0TN4yavbBsdR+fePxDW/rnC7jnAPONnJvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894896;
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
	bh=lS+kmmeEFeisytqknsItiWOG41ImUJ7xdrHiQd8DWjg=;
	b=BIIb3oFET9T3V/yLI/K4qjI5/AQR5X9B6rhs/cooEQ7pj67PEArMUeXRI19T7bs0xhu4
	 R8U8zKZ2Kp+oL8Pdwo2ZSeU2I4sjjSO5NafsE0AGpwuvki40duKBCBYdMikfCIsW0L6Pz
	 ZS5KvsyMDYW/cNlEMxFKqnVRU1MaO+3QD0dsQGnmNzwlGNh92TKSM/cCKbkft8c6F7l1h
	 oAs4gMHeypAttI3Q+ADFaTweSHuY37Cm7ce0ZT8MTCVxiv3CNaSIVo4adU17PMWV3CtXX
	 JZmn9f2PImiiHoF+dw9zwLxmL4KfrCqNfSjXpDDermqYs/MAipY6lESVndPn5H/HkYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zEpLZPuV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.66
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010066.outbound.protection.outlook.com [52.101.56.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548A3606A681;
	Thu, 10 Dec 2026 09:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 548A3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zEpLZPuV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mq0fOI4pde6Mkiu3EqNz8U3ZVYoor3/GZGklpsRer/YOYYtclYzOpkcuTOv7elcv1qZsMPJspQwz/Idc3lBMiE+RFi0wzYlHwAcmz6BFMWWCYjF4Dd2yqQA6jpXDKqfAYvnx9Z3b8wxQkOL77Cjt8pJcudFFTnNK4Z4fEVFf6b07jDEwsHRqUA7cDi0ueMUQfVyBPm3bGfwnEEIrSiIWDApf83Rc5xWZDFtCOrrXB4f+G2FVg3Nhik6OqZEIHnZ/VhufNScC1Hg+SuUy65luvsrSfPOdlimB3ZpNUVvd7gMqxjrIaOVo6o64Em5nMWh1V9+zhIc8fuJ3dGcZPFMZ2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lS+kmmeEFeisytqknsItiWOG41ImUJ7xdrHiQd8DWjg=;
 b=kTVpkzq1Cc9DbI8l41qJGIHhRMiDFIpzY35eRKzetNMTyYIEhzHSqUTmlZdkeJ03r2UCGH212keTaqQzAbQHwwExVrA2iimsl+5bvJh4aBa0h7NpHWB3xvMZGZoRO991VAUhR9vPe2GCfnAxLReds1vcMkZ9WaF8lD3krxk6et1HNf4AjOodK7DobrjK5vLt/oFzE/T1jRzjQdNR5JeBKx0RJdcd2lk6Usou1Dni3YqgQlhDprApK5mZYTG00BKGJ+VoBlPkV0ZZur6Ijpg9uneDqjz+a07YDKqfz5Q/6ulbCDQCRZrge/sYmzWS90MIeb1Rbhmj82xePo6domMn5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lS+kmmeEFeisytqknsItiWOG41ImUJ7xdrHiQd8DWjg=;
 b=zEpLZPuVnCEkIgmjv2TRA3kgWfpqribPm6JoBCv6A7w9fGPopjtxITSQ74EPtrOqPfHk+1CAOtoJDdfu5evdo5pIsex/4T2sVdiYGu3iLFhT3Yw/f6Ya1rBLdU+KLbdvmHvt56dYQIU2pkaIg/M9a3JiP9MpWJJ5QbsgK5mnTdk=
Received: from LV3P221CA0010.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:2c6::11)
 by SA3PR12MB9179.namprd12.prod.outlook.com (2603:10b6:806:3a1::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 09:28:10 +0000
Received: from BN7PEPF000000A1.namprd04.prod.outlook.com
 (2603:10b6:408:2c6:cafe::64) by LV3P221CA0010.outlook.office365.com
 (2603:10b6:408:2c6::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 09:28:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN7PEPF000000A1.mail.protection.outlook.com (10.167.248.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 09:28:09 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 03:27:57 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 03:27:56 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 03:27:53 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Date: Thu, 10 Dec 2026 14:57:37 +0530
Subject: [PATCH v9 3/4] dmaengine: zynqmp_dma: avoid duplicate probe error
 logging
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
Message-ID: <20261210-v7_reser_series_adma-v9-3-381e4198ffe3@amd.com>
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
	<nagendra.golla@amd.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796894859; l=1403;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=my8ju7sxRWLQLnn3vN8zo2F7eps37iEBjiQd9XuNDb0=;
 b=4s77Pk7DuFsy7dbAOjNrubbeHaf2b9KVeOxsUBQ3qPo91YY2KMe9jYr0/nrFurdxTlqQiZ3aJ
 e7+xwKGKPKuAZGdxnjj/+WXXAaoii8cTz5tyoZGY7Ff7MmkysT/tVEJ
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A1:EE_|SA3PR12MB9179:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d340bba-5e0a-4f63-2806-08df569fe7e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|1800799024|7416014|82310400026|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022075727099003|261028144727099003|261026140227099003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	GAP4QDhiNYZ1ys72ZlqGQZJ8DLu3S7X14+SYyoyT8+PgPd29PHXI2DV0EaVBQktLClgSNx4+0PJEpv/CitapcgIZO2OBZS3T+5jN3W5AYVgo2dhsBnp0VDzii0rpBT44fJ/zvUhuiCKKT6HNfyvkACz0vodkjyoLnJzrhsGNGQY9sgoA5Xd9o71kS+NeJUws91gDqIqFjN3URDqhrKSryXP1DHqS25es0KLfvnys6srW38mHPZVoMb7LFtywezwzOLDBiragzPw0LBi27WWkcDRwqowsM+7kLF3tt8PJZ4agvb9bHRaasWSgImN1b8yQSNi21xhFg8cuxbuyVG1SevkAjyQe6P7JWk5p6Ujy8kb3UpZLokK6sXDRf7fBg8v5oCxy0M55w15a7gbCnHTjElFfHV0lU9zn3jb3MtnSbrk7dGu7D+nCuQHawofRdeclaEqaXfHan9GWd0t+zFoh5LNT0FYraWB4pVgWFfmcozCJiQwz0T9/0xL08UBAQ7QFyCyGrEHMo/UH3IqYSNwcmHIWhYhH+IrhYdT80q4BSyFtFWvn3ID8qutqjB2gkcmBViP4uyQvkjfUvWszrqGDvpm4RQul/PFrcWGYZopeGMn8thF6HROZlbKMmh9XQfs7bBBx3b6HeuYmiAhoc8lKPt58BUQQueFOZ5/OzxYb479yllfCJ1tOzHSlg/LeYJ8XyQZbexfRr/4EkITLeUfCoQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(1800799024)(7416014)(82310400026)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FtNBgRJaF13VDWWTifFSBKnUAEB4HTucGzJ0LaWVtHTWc5bJSqURZtKNOJSmE1DY4L7Aj8bi3dCNm6hNQHP0WfGc1Fhy/clf2/3tXEk0jcXz2M9Zc5LzSurdeJlcWYkqRtyKq6IbuVd7Yno/sqZNia46NAlNbkrwTOVWCjE0gGCDlr0aAh9yb+hpYNx6JxDD/gkuygvlFhpd3lhQZpzysSZqZ4u6Ek7AxonO0hHkqXd6tIEzsHTTIAyBUSuoxS7wV/JpyboegxLC+3eFTkLGRVIZetw2hwcAaz/x171ajGRsL+Fmb/q0ja4jMLxGToWv8b5m6SrkffEPg1Jb8riNLDZ2yCY2oF33RQ5hwlXyHXXOO7yNHA+XRHvbUTM0zkG683izUfU4PlqM47KiB1cy5AWonKEkjgOWwg5Wtf+UKVjlS5DxG3+Y8ywZ/TJFUlU9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:28:09.9750
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d340bba-5e0a-4f63-2806-08df569fe7e4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF000000A1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9179

Failures from zynqmp_dma_chan_probe() are already reported at the
failure site. request_irq failures are covered via devm_request_irq()
internal dev_err_probe() reporting. Logging the same failure
again in zynqmp_dma_probe() adds a generic duplicate message.

For -EPROBE_DEFER, the second dev_err_probe() call can overwrite the
previously stored deferred-probe reason with a less specific string.
For other non -ENOMEM failures, it produces redundant error output.

Drop the generic caller-side dev_err_probe() and keep error reporting
at the original failure site.

Fixes: b0cc417c1637 ("dmaengine: Add Xilinx zynqmp dma engine driver support")
Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
---
 drivers/dma/xilinx/zynqmp_dma.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
index 3b7dfa53f972..556b667f659e 100644
--- a/drivers/dma/xilinx/zynqmp_dma.c
+++ b/drivers/dma/xilinx/zynqmp_dma.c
@@ -1140,10 +1140,8 @@ static int zynqmp_dma_probe(struct platform_device *pdev)
 	}
 
 	ret = zynqmp_dma_chan_probe(zdev, pdev);
-	if (ret) {
-		dev_err_probe(&pdev->dev, ret, "Probing channel failed\n");
+	if (ret)
 		goto free_chan_resources;
-	}
 
 	p->dst_addr_widths = BIT(zdev->chan->bus_width / 8);
 	p->src_addr_widths = BIT(zdev->chan->bus_width / 8);

-- 
2.43.7

