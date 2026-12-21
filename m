Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797834450;
	b=V4N4yv4vHO3uUCNvgEBCuPP6PKkNS9AB5EOEBIeKyDNUljCdQ1Kkhz96YpC+mPpvv9xz
	 xel4f5wzR8CnhmpvLM8IhmZjGby9dkDwf6xmNb4UxDDQFJ/RnFacNFsq9e0G2l1KYyR7j
	 kcWYVOllm5dtbWQ5yp8Jv3fjxGg/AwNVs2ia1l+9jwjk/Ka56oIHH+ocucaIumuJnKHES
	 G5PDhhfA05etn3FWg4gVJj7eahqak4GCZD7Lrgg56/io23+lo7SMqof5jfNxwbWiK+xl9
	 5TQam2ZX+c64C0RVrg0q1jXVp1EUiHezwhXTDwwd9A0Uv9gFH1iqxAkrvNtv9REGvjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834450;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=kwzkSGMqZD+wwFa/A8xAsnEUO15tv3qv5SJ5Ygso0YY=;
	b=oAO5iTyHKrVJxL7EGChkg5UFHZwDjkqz2DZcgC2HOXAFo94xRC0Xk+28Fb8CPFIc/0nf
	 sfey/J6SoNR1+/t/EzimgbhwkI8uuoe7Iu31o1iFX3wb3SRHJhfb4hL9JlCBkIzEoSfAK
	 LrXbgmczwZpvlWvw97ee5RN0Kja9vfd0VDfJ3KLPYTwVh+EXFY3/XkcYDHcdiUXaFc/nn
	 4Xj0HG2vwyoTyJf8WU3EXNkfvnB/MZIRnvBa/R+dTTjXyf3KjQkKGI98SpVC+aYxB/thW
	 OvJmLWlXdinS1pPEdTIxIVa2xpkBHy/9cBt8w4D55I/xJkRmuFIJNt/UZ4W+3GkY5Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MphG5KxJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.37
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013037.outbound.protection.outlook.com [40.107.159.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402AE606A31A
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 06:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 402AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MphG5KxJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JzkkaNi6M0YS+PtegncFIo+JZ0U0lvJ5lOfRHoEPe38Bf5tYhDQTQ/QxYn1BvBDHRjB8NsG23iyCkoCeiuytFcH4kbfLtZ/ZUW2fli/wY0LsIcLLirC9gIoxK867YnLPswVIk86F9ZKeVfe52OFCo/oHfLGU6lDwLcRfn+i3wb7eac7I1/VRJ1vloBghbEa/0yKCGxyWq1mIFABsRPnyaP730p1KwqbNHTyLMGSxm5ZiRmoV/GvYX1e8VMnjzAPXvNnNeESS5saBmgOy+tVVIQEWxCuEBh9MRwhjV1Ail2MWU8M1VFLA/7amG5RslQIaaIJq7HRz3ualbYEEwHBfsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kwzkSGMqZD+wwFa/A8xAsnEUO15tv3qv5SJ5Ygso0YY=;
 b=NunbiNXANf3DyLHlmqqXJ23e4YeA4Dgdxs19NJO6ZS2u7mqpePPLrwT5L71+oDK+xOvWeBTgb0IPwt+Fw5S91c1+wGfnAgecwSNgpwSlifwC/BjV748WO7nIllypetq+tOHVGcdCYQgUxUmd8x8BLb1ncf95nV4C8m1X77sidQFClHuZxPYFVziBFfitOEjLRMKSACbYCtFKHd/R+ygA+ZZbbfKdKrZ+SxX9CPGPYSWFuyYDnDas8D1dVPKs3MUxYcAutBYayryeUFzet70Uh9G+nb8hH97ITfL4fM0cb4r+z97MnL0mf+6W8+AzZsZDZP8lFifbujqV5HvGacra5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kwzkSGMqZD+wwFa/A8xAsnEUO15tv3qv5SJ5Ygso0YY=;
 b=MphG5KxJUiKiGGEVOXuf1PYezYrXICTaOY9uRvhOa7xiqzZKtfdBPGkmCloc5+O1yM475NjKQ2d1m2ONE91AGuzFR36JQWIJKnB1q2KmP9Nvb9apHWYr+XkRofEnZEYEe2MDH9Q3tfCMLEfKMchMkx6IRxBfFxceWjEAStWl4X9g8J23wSBSh5c7ZM7047H5VHfSHxBdNIUyJ78lmpmQhwne+c+karpyZhNp06Ck9rJewNCXR1WsnUbe7+j9tX36c8S1+2ZNLhTAYDhru4we3Z5q1seFMUniqhHgI7qSmmt/cpCGkDyOr5eqraYn96lY/4yhqUQJOUt6o2HDNdjQcA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by PA6PR04MB11715.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 06:27:27 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 06:27:27 +0000
From: shengjiu.wang@oss.nxp.com
To: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Vipul Kumar <vipul_kumar@mentor.com>,
	Robin Gong <yibin.gong@nxp.com>,
	dmaengine@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] dmaengine: imx-sdma: Exclude three-byte transfers for S/PDIF TX
Date: Mon, 21 Dec 2026 14:28:58 +0800
Message-Id: <20261221062858.3480650-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR04CA0009.apcprd04.prod.outlook.com
 (2603:1096:4:197::8) To PAXPR04MB9351.eurprd04.prod.outlook.com
 (2603:10a6:102:2b6::17)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|PA6PR04MB11715:EE_
X-MS-PublicTrafficType: Email
client-request-id: 208c11e8-c013-4a5f-9a6e-6a94a9700f3e
request-id: aadfac3f-31cd-4c0b-83df-08df5f2b7b8c
X-MS-Office365-Filtering-Correlation-Id: aadfac3f-31cd-4c0b-83df-08df5f2b7b8c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|19092799006|18002099003|921020|10067099003|261009223027099003|261102123227099003|261021121427099003|261026121527099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	xb21dQpGihLy/ogR0QVkQQPI3Mpar73/dJSMbCgHXLzidlrhPRB4U9nlpNp4/2V7fweXMOy9WZSaPeDcVHYIAxUrGjIV792RlIRJUZZYVIAK7+NiSvX+oPcldxtHJ96EaX0z1LYYxRpfH034oovWAZUKG0dvGw1lhdFTEh4jO0n4xcubIpb7V1AOu73jxP+ydaXjbF9GYoKstkxcVQ5KMyYUqy/wOHoPY92ThMcs9DEaKLZWF8S2XLVMSPdiYi2yONHomlIvLgij1y2JJ0+mmsIfF//2+T/e9U8JEZFb1gg2xgOjnsq0fiOwms+zMeVf9GcQk1PLzm/A/v+3nvY3Tw6A6ls59lAEGbxaVIHeqnni7d2x/B3IATHchM2oLdllOwwPs9Pg1RRBX4J2H3ZEdws/hcTR+Sv+P2ctrbiuOvWeLpYtj7DJo9+b2/jzBTl7xsQnqj2OBrPW+JXLf9hh2nUTRuzmaQbxkXIK8YIhw4A7gWZ7c9y9XCuhfYjYnz/zgNkBx+SDwmFmKPudYm1ZwQ6swLO/MPowml7msRq7W51+OafJ4g5DOTfIqq4ZZ3Av116LgB+uSRgZ9x18oBOlj5FP4DpaUneUEnU2inT+VMM8LPyPjLPUDfVoXgKd0yVsQaMKRUpaQpavk9oH/qc7pFJoV/caGxhDMac1/nVAQsz+FhX7AEZ+mOl8IVu0gGyK5GJbgpPYviahJOTKciAKbQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(19092799006)(18002099003)(921020)(10067099003)(261009223027099003)(261102123227099003)(261021121427099003)(261026121527099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rlggZXF04KsnMZKzWANAQOS4yedYhPJhtG4L1ep8c8BIl1GzAxWKYw88XpW3?=
 =?us-ascii?Q?WmDy4rrD7tmlnHjX7USsUnGhlkUOHDWp8aR2IGiSN/ONFth2jcJJnPnB8z/y?=
 =?us-ascii?Q?V6BYA+vivcUVoZem+8WJ2r11LcXnItLrRd5FhVFHNc8rM1pYIuNxF+CmErdI?=
 =?us-ascii?Q?CSwo3iudkf+P58L49973Zc6FgUhN54kdeVP61YFbm28/Kjcz2leN6MKHoH/H?=
 =?us-ascii?Q?++Xj4SuLmvoQOUf9j1mDE3dWa2twqbkLY5zfVpYE4QXCbGZFd9mUDbeZPre9?=
 =?us-ascii?Q?JwBjZu9DEh9jK1300S116fy8Eu6AJma6Gs7bzY2xO+hxuX+LSiKlofR8YvHL?=
 =?us-ascii?Q?EsgDKTnE2UoJD21dTk3yI+K1id2gObnVNUwygQ6+7qUGHtY35LPtnFZZhjq5?=
 =?us-ascii?Q?uI+s+Gc3SLepJzRoKuT8UMLOPvpa9HqY1a/m195Okcg3P9ZqNytuXeGtadti?=
 =?us-ascii?Q?2evyM/iHUqj18aPtEALP7YP/PypoLvLGSBgZXHWCi8C60IixrSng6uVy4EIo?=
 =?us-ascii?Q?zKFbu6eHPjmw4ZmFyQ4FPTRmLeuurI+nUXvhfIEvlhdQdA8XxmSJJhe00XSw?=
 =?us-ascii?Q?YElJ447j56qR+C/EZVkgknsaojRhAvLhKuyFwDd5AQDButrtn8D6DyYM3Rid?=
 =?us-ascii?Q?cJXlSj6duIiFL0W75otF1GjIQpTDiRqKB8PYCUPo+R2kG2Ia4N/F3B9zt8q1?=
 =?us-ascii?Q?QSysAq5bFP47JDL8GeKYGkCjAmOlmnjnjn1E5/2I6v68sXL/1gxdcjMJ+lUo?=
 =?us-ascii?Q?VVXSMGMJTObh/D9wGVb0GHuYTHds3Gblxd0rKwUFWCnMFhUfxagpSg47HALQ?=
 =?us-ascii?Q?1oHCEaIxJoCtzR56N96Vm4ldP8p/BfBYucnFOoXR63mbmglyxue2XTcR3J/p?=
 =?us-ascii?Q?2eMNAn92Gk0ceYLlqHx7rXMO9B3fqB+huKtM8l8UJt4EQoSUrW6IeTgcPgcS?=
 =?us-ascii?Q?HXWN+EAyZNdJ8huZ1dcw0O1NKKHCSGicHBmohQM4idWspNLOcO94QA9ilm2V?=
 =?us-ascii?Q?rjntmZa+UGrJUF0ObfHBCukWBtgEbvM7MdnDvg3tj96vt3rWs2n1n1H27iKM?=
 =?us-ascii?Q?MtjDkb+83OdK1ZhvMqPnJt1cvHPzkch6ECKFSUATV1ls2oTbMwu7xjdR8C9d?=
 =?us-ascii?Q?NzF8SOxE6wqhsMDVQ9NgzfGHfGphsUXS+6dNsgFvimfRfb3Nvp6rRthDpbeI?=
 =?us-ascii?Q?fvqaHvXZeqRrwTfbcv1YhAOk6ide7LDG/0NAQJX9oDgO+G1Bgs9aNMsE3tQS?=
 =?us-ascii?Q?P0TVFWVqo2SfF3Un9aoaYZc+ABpPTUFfOM+eNXBurc5F+uATFqsPlqY9k1dk?=
 =?us-ascii?Q?M+bIGfzzMmwZ4Wqnv8t/NmcP1i0LeUA9EnCxZKVCVY5wbpY6hgQiq1vlPzwQ?=
 =?us-ascii?Q?SDdVw7EHtY5kdZ5dVzrWUVsVPMo2A8P/rrQljx6cp4zztwezw/9gmhZO9Xcs?=
 =?us-ascii?Q?/ZCnAkmnnVJNTmBhliW2i13qhSl1aEpdTiPYN3n0qBGIxlXE3SyWMF/uW7E+?=
 =?us-ascii?Q?zo1qQvItcvrtYk87m+rBbCZfh0RaS8Cb3lVt7xpw+oGl2X/Hk2fz37Ue0XfR?=
 =?us-ascii?Q?AQtZbXDrXwEF7afkUnICrHpD2HKnxwsog2wq7NrZ8eHvIR7JYEgg/eq75T1+?=
 =?us-ascii?Q?hAFqWHC0cOo+ocEUDUD1F9l79N7OErGQ3isfTgskBTf5pM7F/8Ai59ug5ef1?=
 =?us-ascii?Q?p/xJMmjAm8fLBeYl8RuOaWmvkeeguFuy36Jxq4yBAkLOiQIgQnVR17G8CmO8?=
 =?us-ascii?Q?i5pPsb1nz7QV4tPnQm1AP7+y5tiZUtSwlfI0wItFp/cleLSbTF51?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aadfac3f-31cd-4c0b-83df-08df5f2b7b8c
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:27:27.3598
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Li7qok8luA+B0zWyDvQGqm0RW6TNm6/ICtWxhtrX+fjQyjhdhGlAPnkUpUNG+F0/IELWaNP7MddPt4hGLfdjRotqler1sokVa80yp0aWjf0qDPCwuDzh3v1zq/CN7eRy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA6PR04MB11715

From: Shengjiu Wang <shengjiu.wang@nxp.com>

SDMA advertises three-byte transfers globally, but the mcu_2_spdif
transmit script does not support the three-byte descriptor command.
This allows DMAengine PCM to negotiate packed formats that can cause
playback underruns.

Clear the three-byte destination width when reporting capabilities
for S/PDIF channels. Leave capture and other peripherals unchanged.

Fixes: 288109387bec ("dmaengine: imx-sdma: Support 24bit/3bytes for sg mode")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 drivers/dma/imx-sdma.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/dma/imx-sdma.c b/drivers/dma/imx-sdma.c
index 0074e5ead2f9..443f63269671 100644
--- a/drivers/dma/imx-sdma.c
+++ b/drivers/dma/imx-sdma.c
@@ -1842,6 +1842,15 @@ static int sdma_config_write(struct dma_chan *chan,
 	return sdma_config_channel(chan);
 }
 
+static void sdma_device_caps(struct dma_chan *chan, struct dma_slave_caps *caps)
+{
+	struct sdma_channel *sdmac = to_sdma_chan(chan);
+
+	/* The mcu_2_spdif script does not support three-byte transfers. */
+	if (sdmac->peripheral_type == IMX_DMATYPE_SPDIF)
+		caps->dst_addr_widths &= ~BIT(DMA_SLAVE_BUSWIDTH_3_BYTES);
+}
+
 static int sdma_config(struct dma_chan *chan,
 		       struct dma_slave_config *dmaengine_cfg)
 {
@@ -2350,6 +2359,7 @@ static int sdma_probe(struct platform_device *pdev)
 	sdma->dma_device.device_prep_slave_sg = sdma_prep_slave_sg;
 	sdma->dma_device.device_prep_dma_cyclic = sdma_prep_dma_cyclic;
 	sdma->dma_device.device_config = sdma_config;
+	sdma->dma_device.device_caps = sdma_device_caps;
 	sdma->dma_device.device_terminate_all = sdma_terminate_all;
 	sdma->dma_device.device_synchronize = sdma_channel_synchronize;
 	sdma->dma_device.src_addr_widths = SDMA_DMA_BUSWIDTHS;
-- 
2.34.1

