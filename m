Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796213233;
	b=iRbYIa2Zbdp6isdEtJLDA2zeoVBU3DeNX9dVQgz4wzI7s/nweFMYyH/OPmaww5Rapllo
	 hEa8FDIP/1RgqULb01MuFaNQfDlqA9vlz0PesbU5W//wzJH6c4M8SEIUyuuEemTKhE8oN
	 zuoUQ7GtUncQ7b5iE9NccjmlsoSSD+zIB3785BwEh+F3iXy+tHXNqRif9CMpDLjztMOP3
	 xkd9B6N7jzQo3BsDXteoStYIXmnBAa45JnQbwPagYZlYVEeIUkoB1Nn2AKUEMQFu2BCUb
	 S4HHIMuhdxDe6dynkgqIYq5WPSuSKEoe/LXVBC3SGjASICEspZ5HSRm5N3ZtDsbOtgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213233;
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
	bh=ZYggumUE3YvGLT2P3rBeEtR9e6K5+EtJum16ZzBAE4w=;
	b=b4SQIKpMgdm0cGUbsoUS5LGx4lpDf1O6+Jxk++S6DzA35XEjcIKaJogzWyFpRKWiztqu
	 5a6llvYczmA1gqa9cumxzlbLDAIqH8Igg554hDnpf2BCIiWo9nhjD773KtSsz4cdwijm9
	 JpLV9wF/d+b19OWHppSJnZ3EJywkFcvlrckOugu7ZkSSWMQqzLgRko1Lk5ZKwdm+zl08t
	 kh0+jAlpbVm4x9kZbOf7/cOZwsxM2jMsEqPktNqKujIjzPbH4C0kc7yskupq8HDRT6Htj
	 yNjZdpSowPReesDx55fBvAsD4jp1/zKI+wHcoaAAu/HHHxxxYLdT2r5+rMFT6SgOc9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=b2GxcKIQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.53
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012053.outbound.protection.outlook.com [40.93.195.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD81606A690;
	Wed,  2 Dec 2026 12:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD81606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=b2GxcKIQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LYoM4Zz6NVuFndV+W2MAg2rWt722GBoo0BvIQQ4VOW7vEeghUFPKdWPuVMjh+B4UzmB9PENSAw74dpXIF3UsMeDjNttCIbJfUz//sEjsSLYWI0bwAxgl0/5Lcn80LwGrqiwO5NPgLChkxm0BdY1hr+abi+zn+1k0ki8AOkIrz7Do2uka1TaspqcBxSMP8cdIxyORJZx4m2S2+LN1JdpY2EXlzPQyabmfUtcyze69Zki8UT6gK6OtybIVFW0JlYiNDV1CNqnkSCchZFWxhiR9JvF25evsobYfJkXe6kDioNRwekxlNpy5IDK3zsVna5++vI2cJ59AfhuQAFRWnuMi7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZYggumUE3YvGLT2P3rBeEtR9e6K5+EtJum16ZzBAE4w=;
 b=LE2L7Z7qK4Up+F9096LDPcgsJDoKN6x4fqxgTVSFz05IatVkLeFfIsFC0kvyrbjpNurtw0xjGcJNwcOMyMYSipjrVNQgzQfSJn/mz9NpSI8pii67KiB8RogBWkakcbrEKUZCeVZGuPvXOlQr7muOHuSyhS19WksZgY6AuVrElyenjkqWXDMneZF+R/1nKdZbuuFIk1Q+zgmzx8a20xM8V65G6GachSX2U+rHOkUMAZxm0Y9qstvHriarMByZynShAUqmYVVRI6ZQ2CXtLL+f9WOo/HMKWtSlclq0RBuK5WkIB9QZIolLvT9D3eBuL+JvvJdHFNlbuAhCK2RXFHLR3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZYggumUE3YvGLT2P3rBeEtR9e6K5+EtJum16ZzBAE4w=;
 b=b2GxcKIQ4tvh8Y1P4NS3WODB8+Bg9jbNWNMwQeyW6y1gTr2bMYT99anLv0oHcMShZlriys51chXPt0UtER1o2BDn25U5GtQOzqrBx+5+E0YYBzv5HadvVcmbPZ8iBhFK50GujMFrIIlByX/4wUKCb1sXQXr1zxqwiTkC0cC66GQ=
Received: from SJ2P221CA0013.NAMP221.PROD.OUTLOOK.COM (2603:10b6:a03:5db::8)
 by CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:07:09 +0000
Received: from SJ5PEPF000001C8.namprd05.prod.outlook.com
 (2603:10b6:a03:5db::4) by SJ2P221CA0013.outlook.office365.com
 (2603:10b6:a03:5db::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 12:07:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001C8.mail.protection.outlook.com (10.167.242.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 12:07:09 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:07:00 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 06:06:56 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Date: Wed, 2 Dec 2026 17:35:55 +0530
Subject: [PATCH v6 3/4] dmaengine: zynqmp_dma: Add new compatible string
 for Versal Net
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
Message-ID: <20261202-v_6_reset_series-v6-3-935f9338ea1e@amd.com>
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
	<nagendra.golla@amd.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796213202; l=893;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=bGAlzRqqPABxfufjpNMQ06kImsyDeJJJIw+3TKVJuVU=;
 b=FUGs9mCF5nwsQWSp12bQhyUE1L1KJIcyRHI3v88vgVItcvAR8/9z6xzYrH3X3cROxBf6IFf9C
 UvAsyo1wUdmBhyfXxvrW3MZk7nMV71FUb5OznSqyYUB7b+xi+EJBsMT
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001C8:EE_|CY1PR12MB9697:EE_
X-MS-Office365-Filtering-Correlation-Id: 944f6ca9-5d7a-4dda-8288-08df506ccab2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|36860700016|82310400026|10067099003|11063799006|56012099006|261021121427099003|261009223027099003|261102123227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	EuGT71fymJLV61X5rZL6voq1xL223IzbeTcQ0DnijQv7LSuHeXCenWiPoZHQeZp10/gnpio0AoM3eI2N3W4uQxR/0oATsIvVt77Swc3wFldDLANcQLwKLPiT8zhw/RmH/qPRtv18hg39LueopHQK+1al/pX32wWN0q7j8rYZwwSXzloSkd9GV9ZSbDpTBZGydq6KL7Zgt82mUC5vXXRJtWg07KjByfhs0DBpunsyKy16gVMWDHnGsrtgmH5/SHB3JPN/QPuLNdXzEyALeNZIs2QLP6XDXsGB/3e5NZKuZ5E5Z7+TAZaxJ7S39c9/XDlBfHJEocwAS1lOJ5JJPfeLfwIFZ4tCZrk9AfKqbuRTwt+N7EPsmoZM/K+v++1VHqMXW+SgO5+sVRjFHQfDeEX9JG0rpR2Q8wsxpf9O6+hHmuAzum7w/0SDoVdSqh3iI9i55K9ugh3LkiSY0EqTN3RN9r58XtHJ0j1OAU90r+ytwmHgw4LLWCqWD+7qdCbaSA1Grvis35z4ABJU9P/6K1qtDC5es+ehLce3oVrX6ojeQ0T8SZ3/wneeAg7Loj7vK2L12qAkNVlUcYN+5yyDNrW59rGlT1dCJ71O5AWPeVS8jINw5qVidcDtpbmvG1R2TwjN1SGAqQLYVMghB/th9KIHT31mZT+eIh8vGx73mwCYgqLOiTX5excdbU9uHeWl4gsy5GO6xX/liU98HMUU96SkIA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(36860700016)(82310400026)(10067099003)(11063799006)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7thBD4iLC6pqwp99fOXYDWIeNBPdE7vGs5iRP1wDSzUr3Do6bwS99m5e+ds6wmsFiT6HY+FYEcfdg+VxC+RYGQaPM4h+UTqF2nT1xl5QgU3DhwoU+t5tIWaI7cS7YsT4kEfRyMqFiqNv49MMu032QLL/pAdZFkqSUHbXNL4dMVQdMS49BTJGckqf5A5U+wykaOYij+h5luFZ4Bl2vNG1bmrM5m7RUpwM/SP/t8sccy9Qgimcn4DjbqJwh9bgnM+u7iMdZ2IsKgbqngNJkXRr+rnvRf8GT6u1kuiCIMBqz4sj3uY44mpxc35rqoh1p8ujtCnEj0VQf8ULOJv9V8tnWbN6nxgpJTEHb09YzNRquVkyR7bacvdp+wp834FwC1FsF7ojQeyjG8LcPTnsO8PcXJn/ME/GeGg7/VIubLitpPFkNHFz6/Az21M6tyo9z2VC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:07:09.6651
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 944f6ca9-5d7a-4dda-8288-08df506ccab2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001C8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9697

Versal Net previously used the legacy xlnx,zynqmp-dma-1.0 compatible
string. Add amd,versal-net-dma-1.0 to the of_device_id match table
without match data; the driver uses the base IRQ register offset by
default.

Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
---
 drivers/dma/xilinx/zynqmp_dma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
index 3b7dfa53f972..dd6679266d3e 100644
--- a/drivers/dma/xilinx/zynqmp_dma.c
+++ b/drivers/dma/xilinx/zynqmp_dma.c
@@ -1193,6 +1193,7 @@ static void zynqmp_dma_remove(struct platform_device *pdev)
 
 static const struct of_device_id zynqmp_dma_of_match[] = {
 	{ .compatible = "amd,versal2-dma-1.0", .data = &versal2_dma_config },
+	{ .compatible = "amd,versal-net-dma-1.0", },
 	{ .compatible = "xlnx,zynqmp-dma-1.0", },
 	{}
 };

-- 
2.43.7

