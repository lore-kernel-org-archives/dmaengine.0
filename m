Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329822;
	b=e9JI2mNeWf7fUNxZMtQzxdfttkeaBxOuEcKaCjihmAMJ/37quFADz5sxwldiDRZFFyFH
	 0AoC6yQOXZX3FiY3eYWdJ64X/WBVyl15XkO0EBJGZ32tKW9DOJWPotRCzKHW1SlP/0DvY
	 rDIywOIbZ23oew9awibWn/6GCGmJ+3B7GRjEvbeDcMT4PfuddVWfzzHSeoN8eMsRHJDPL
	 xemtn36ZtnpPFqTssVZonN6xxKFyDWSI5y66QFxZNbZC/3PQVGTyb9Cr/E6to94Mdqqso
	 g3632eymSmFMuM7DIaqKXSHGsQ/AeXXjzAHMJE1WieA7I0Iev6VLPB0p3rc1Mt7ALMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329822;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Hxvgw2HvHQjB1m0mw9nFVVH9t9Mgbv/HdoX3i6opL9Q=;
	b=D7F5VZdpChmcCYxR+bqB2HQqMKHU47ahQEx7zOlEYFl/rO/hJjybyxbX6tzmAr1TkteU
	 bvfumEWAFjo8r/5N54aHq4SQmYP3FGPCMUpb87N6+3JCN8c1VFhNEXEsUdyvdZlk+6NwE
	 TLXUyP4zSwN0fVMEWRSwFp36pnOuj9dJCHmmO7afM0HD2zj53pvLwbHLeqFHgnS1HbZAY
	 bQ2vLotz0Ki5dFN2dq3uQjBXnG/6eMxXsQz3hGF8VoHHDBUl21Dv8t4aJAiWIw+nPRZ+l
	 PrCtWDEiXzwAe+iHQCZ9MmcoHxbLEihm1tWOFVdf6fOvE5CZQqhY2gqIpge76y/uX6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RVze3HKE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.68
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012068.outbound.protection.outlook.com [52.101.66.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12192606A327
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 10:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12192606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RVze3HKE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C08zDgs+1JzlmB4hVo0GcxDdLCjLRuPg+dtC/bcIqrkSL9DzrHNN8ofS8hh6ohZxiqUI1DXJQ0yaV9sLC+JUaLd7kNY6ZC6SMizao07Ev5vvSzsYgkUm/yY69V28eQW49VIwDcncAONF84HMz/WYBamG2Ioe2Mxf0SD0fqCNP+MFqAfheEchMepBqGwPoMaZD6J/kuIyCKKpL7uGrqyNUKdQmg3ECp63VoN9aIVA9XyPT8OwqyT5NhxME/G4q2YbnXkdt2sDtgdFqc3s7NVWZTCIp4Dq3I7JyUEB5GpXPpi/ftJhz9QyvJR2VtoMJkdv3GWJxAURBTEE6k9Sg93UQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Hxvgw2HvHQjB1m0mw9nFVVH9t9Mgbv/HdoX3i6opL9Q=;
 b=kWftusAxdne525sY0rajmqVZibGEMJmCwq6jlEX6wgmfo37QepZMtqZ35neBR7Y+Pemi4VaFxiOIVENB62Iw9ZdaKtDjFpZioYMdoYx8SLDlbgJNnX1UXstu2flpklGJl0oPuyzcxx1YciHr7Q6nljIhuRFP7Lsc4wRdRFhTm3orWrpvFuxleO59RPiUVssaDwQoYdaCMO2U12lw9HJzsQhdGGUhKM6ZTO+Lhc0l/7MxC08H6/pzTQ4agtTcYPr7e2cVrVR+D3tUp5qPIndN5GmkAfsGNl52bUtrYOFAratTYVYt3EaHo+98fvFAsAuXseljimKoaW9ScVnjNQMPEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Hxvgw2HvHQjB1m0mw9nFVVH9t9Mgbv/HdoX3i6opL9Q=;
 b=RVze3HKEfZao8ilI1804EBAheQCeTZ9Z+JMuLiJ3cDDhtoQj4MvIv6oIIqQnZMtnW6W/8PXz5xuXtMSr2axhjaG+I1NnLis11E0keaI6HZHzX7yIYTnsi9XsVSb+8UgE/FTxv+GBjd5S3w9lEPoEak4xSSZvEg3sOGiZpI7tN6xpxIjlGRxoRiNNw2z8/nbM7kWxxC7sQ5RLEnFtIQYSw0VAKDpIpPzegsfWsq/eqQlF0aZx88oO1vZrYGOFjkViOHBrx9X2AFtRNFqqjf2II5T4Hy+j9KFLH/stakeyATB8QQN2qcQ++/Oba1k7rO9Id34PYRkEIoueQZeMcMUOqQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by VI0PR04MB10662.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 10:16:58 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 10:16:58 +0000
From: shengjiu.wang@oss.nxp.com
To: vkoul@kernel.org,
	dmaengine@vger.kernel.org,
	Frank.Li@kernel.org,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	yibin.gong@nxp.com,
	l.stach@pengutronix.de,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 2/3] dmaengine: imx-sdma: Reclaim descriptors on idle channel termination
Date: Tue, 15 Dec 2026 18:18:37 +0800
Message-Id: <20261215101838.3028132-3-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215101838.3028132-1-shengjiu.wang@oss.nxp.com>
References: <20261215101838.3028132-1-shengjiu.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0029.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:190::16) To PAXPR04MB9351.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|VI0PR04MB10662:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3d024758-434f-401f-9e6d-eebdd91f9fbd
request-id: 5b256aba-9bda-4f35-dde5-08df5a948d80
X-MS-Office365-Filtering-Correlation-Id: 5b256aba-9bda-4f35-dde5-08df5a948d80
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|376014|1800799024|11063799006|56012099006|261009223027099003|921020|18002099003|22082099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261022105027099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	MfMLw898mfF6HajogDKTKrTN90mVUMGfWHIGJfr7phC3qFtTgzxCTQOdmoBo0i3hjfmkBUQEjNwAiA7pIh1Exhs4DU1JynhVRMrbe0FvRg1nU2Rz+w49t391bLVTD3N7ea/IzAhBAUjXgJPsY9g69JDXWJssUTVVA5mJauTYKxDODEN+LtbmsrVlCOkFJfusqbUziR4nMuc+Ntc8Sgv/aPqW2NR1Z45FAoiu8Eo2lE3vaiiJQh3CBe91al0nndMAk472GaQxV8h4V9Aah7Rh3io0G5mZ0LEQOfmXDeqRqRITxovzZSObe+UY12wshV4rhC5ZzlUuupModgWPBrlJlm3JNfX4PtaIe2UUpPOhprcg5h6kmwR0LM5BuR+S8LTjpu4s7moD3R/iSKAcRdLif7Pc2cCwxQ+KE8OOkNydUlBzaxetjaBRvSYQCL9CacUNT+0OVxGyHK4c/49vaGOteqDKBYbRUijSDmUb7drRQ6kBkizaRdqZ7Sb9bFDzMT6WicgqpPS7zZSznnqgdO0W6Z7A5ia744fYMtr7pWDK2Fnf4J6vZedX1+mjvz1nUsFwv7iTZWtH3Uwp6RCk2fwosvTHbWERc1TO/wiKnqScTyvpoxEzP5IvXKOuuHvEnV6pSh+xEF003B8q0mPy0DTxf+efZSKZfTPV6I7gNRH1g7iF0oHiTAJaO4iZ39ojUpZnF87/Rr00NpDNFrJYrB9vRA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(921020)(18002099003)(22082099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RqibCYexnYV9Cf2fwz9tHp5nz691dMHD7Wb5mzfm9V4+FcKpPCHv7Cvx4QSw?=
 =?us-ascii?Q?/7q4rO45UJ+/V11MdxNgFyCJZY1kGJkDNSZwKlElsR9AlsJF+QitOR12emuF?=
 =?us-ascii?Q?tPkZTnRD/XjAvKRex+rDe3CZc7dGzs/J0uOL4xFuUHqIZPfGIMJkRhrkOKpC?=
 =?us-ascii?Q?PlAQczq7qRm52StbEwvyt51NJBfNR6WnYvgnJsk1XYFX2A4BOnMSZbIZage1?=
 =?us-ascii?Q?eNaOleS7Wz9hT1JDOqbX2c9MEw+nEORmPnETDuIZr/pTVWm//n6i4uxQj+r7?=
 =?us-ascii?Q?pFiYrM25bZ8GG0Y35nyVkwoGkeOrJrFV2Yo9PwXRwHqwpnJYlIEOvi1ounj3?=
 =?us-ascii?Q?TByspQlMs9x862RHgn8rBq1XpM49E6ic4k+Gs/i6gcavF5wBZQ57TKqVSUzu?=
 =?us-ascii?Q?6oLqo0E1iWNCMixqDEwqRjlC/44/lMavUD0266A+uS+icCrYTN3r3OYOU9/R?=
 =?us-ascii?Q?ek6gy7jBb+S66cpT9YA4QQW1CrLQqX5dnTp8eY7jue68GyYyLjv11WW8Ba8g?=
 =?us-ascii?Q?2vgxtgYRFtbe2h8AOIA6TpaZ+lRGmwF0yF939CaZ8Pp8KB69VsTvmAH4P/m7?=
 =?us-ascii?Q?JObu8KErbPK+Zzk9ktBMInt0kBqKfUTRsHhs6y0C2NaMPI0UxKTgtTHQnn5I?=
 =?us-ascii?Q?HM5EiNVkuZ29OMweSBtboRdwHm/i0ZYLAqeiI8xxWFk6pXbOnYpWugMh940l?=
 =?us-ascii?Q?vNUV1C7+YCYxMOzd0wPdLvlViUY/IAX4eDmIe7gCS3l+FCvLvlCifq5ncKap?=
 =?us-ascii?Q?v+uSaxVCZ4YjTOjAzfdr4ld1ClHNbRr+lrWeyjctyP8Rtb2BMee81n8RmQVd?=
 =?us-ascii?Q?2IfycqKa5j3Av7kw2t+WVGbyM22fRa4WBGPSZ38/FcZNG++TyttRnMJIR0dX?=
 =?us-ascii?Q?gnOCb9IB6vTM4wfmuW7ZhupoTFKHKp17Bd48vbzQmx7rTW4B8/q+3CFsB5G9?=
 =?us-ascii?Q?ujUX8jcLJx2ob4P+MoUFk0JUQ9nQhEDTzvU8B9O7NUDjRegwDEJXSv+ld5JU?=
 =?us-ascii?Q?+cUr8rff+O92nkCi0sM/ldzMsa/Q66FOaHmOpjwdQKBc8N0ea70YAHGiEQSY?=
 =?us-ascii?Q?76wyMcImsy9g2lP5rAOQacC3Vy3/Ph/2kso+8tbtjnX5jez69nXVEX4gzjKP?=
 =?us-ascii?Q?oG/LCuGdZfVTmGSm29TA19DqoBao4d3LLjeLz8pMzxT3+lXa8TjKOGx52Ah9?=
 =?us-ascii?Q?MXMA03be3RL7e4ruTQQYYyIHGyIbTO4Z+bltn8RjZSVIZhkKPeqxvR5H1h7J?=
 =?us-ascii?Q?KHZJpy8BmmqwU2TxYXISzgsJBWNKRuhLCHN6A484opX2PSg74vNokc/qry/F?=
 =?us-ascii?Q?2KDDBcmBNSO5XStONKNeQbLavXLyeD7xJ2fGsPJwc7MjMPIhdABOU+IBV82t?=
 =?us-ascii?Q?SIeKBchzZYA5EBMubmtu/8U2S/xZvBmVj5Xcl6XKXy5+6/XSGz+IcfgMVPu6?=
 =?us-ascii?Q?XJnEoyo9q+Oa/Yt7yJW0N4/YYTH8emFGEsWr+cYtPWuvzFrsMfBT6i1A3ERO?=
 =?us-ascii?Q?yl5KABjWcK9EGR/9Wz9WRBIDP+MC9LPOpomoHBmvtIz7OQ4OwBCmLRNSBO7a?=
 =?us-ascii?Q?86dAiuj6MlcQ0kMFcVlPaiNPoRsFmg2nqUp8G5aDTp+5FUgp5N85R6JDIiar?=
 =?us-ascii?Q?Cg1OFcehZ/DgTCO6hTJbkTJISqIWamtr7QpTNyI0+Kxxny4zBH8glLnuzFx2?=
 =?us-ascii?Q?2IzGFJXM3Pz9iiyRCVGBmrirewSDCqMeL/68apFU2FxifIGkCJcwIQqkUPWQ?=
 =?us-ascii?Q?Qrdf82hLOo7OUIvBV2pfqVanIG4tCZrXjWO12WP4LdhUjupuLbXg?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b256aba-9bda-4f35-dde5-08df5a948d80
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:16:58.6776
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tlz2doVN62+UVFdMxwleSBy6lccOKL7uozfhijYz0aoEKeSZoYQIdVibnIx5W3qxKqDUQwHzRTxdbuujO0X/9Bg++b7Ic0rAsk3tf0XvWiGSUNSx6VOqkCeUq7W4kIpZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10662

From: Shengjiu Wang <shengjiu.wang@nxp.com>

sdma_terminate_all() only collects descriptors when a transfer is
active. This leaves submitted descriptors queued if the client
terminates the channel before issuing them. When a transfer is active,
vchan_get_all_descriptors() also collects descriptors that the client
has prepared but has not submitted, leaving the client with stale
pointers.

Use vchan_get_engine_owned_descriptors() to cancel submitted work even
when no transfer is active. At channel release, synchronize the
termination worker and reclaim any remaining prepared descriptors.

Detach each worker batch under the channel lock and wait for hardware
only if the batch includes an active transfer that was stopped.

Fixes: 57b772b86871 ("dmaengine: imx-sdma: add virt-dma support")
Fixes: b8603d2a5795 ("dmaengine: imx-sdma: implement channel termination via worker")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 drivers/dma/imx-sdma.c | 38 ++++++++++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/imx-sdma.c b/drivers/dma/imx-sdma.c
index 049d08ee9dce..8bc35b9a9fc9 100644
--- a/drivers/dma/imx-sdma.c
+++ b/drivers/dma/imx-sdma.c
@@ -435,6 +435,7 @@ struct sdma_desc {
  * @data:		specific sdma interface structure
  * @terminate_worker:	used to call back into terminate work function
  * @terminated:		terminated list
+ * @terminate_wait:	pending descriptors include a stopped active transfer
  * @is_ram_script:	flag for script in ram
  * @n_fifos_src:	number of source device fifos
  * @n_fifos_dst:	number of destination device fifos
@@ -466,6 +467,7 @@ struct sdma_channel {
 	struct imx_dma_data		data;
 	struct work_struct		terminate_worker;
 	struct list_head                terminated;
+	bool				terminate_wait;
 	bool				is_ram_script;
 	unsigned int			n_fifos_src;
 	unsigned int			n_fifos_dst;
@@ -1178,21 +1180,33 @@ static void sdma_channel_terminate_work(struct work_struct *work)
 {
 	struct sdma_channel *sdmac = container_of(work, struct sdma_channel,
 						  terminate_worker);
+	unsigned long flags;
+	LIST_HEAD(head);
+	bool wait;
+
+	spin_lock_irqsave(&sdmac->vc.lock, flags);
+	list_splice_init(&sdmac->terminated, &head);
+	wait = sdmac->terminate_wait;
+	sdmac->terminate_wait = false;
+	spin_unlock_irqrestore(&sdmac->vc.lock, flags);
+
 	/*
 	 * According to NXP R&D team a delay of one BD SDMA cost time
 	 * (maximum is 1ms) should be added after disable of the channel
 	 * bit, to ensure SDMA core has really been stopped after SDMA
 	 * clients call .device_terminate_all.
 	 */
-	usleep_range(1000, 2000);
+	if (wait)
+		usleep_range(1000, 2000);
 
-	vchan_dma_desc_free_list(&sdmac->vc, &sdmac->terminated);
+	vchan_dma_desc_free_list(&sdmac->vc, &head);
 }
 
 static int sdma_terminate_all(struct dma_chan *chan)
 {
 	struct sdma_channel *sdmac = to_sdma_chan(chan);
 	unsigned long flags;
+	LIST_HEAD(head);
 
 	spin_lock_irqsave(&sdmac->vc.lock, flags);
 
@@ -1200,15 +1214,18 @@ static int sdma_terminate_all(struct dma_chan *chan)
 
 	if (sdmac->desc) {
 		vchan_terminate_vdesc(&sdmac->desc->vd);
-		/*
-		 * move out current descriptor into terminated list so that
-		 * it could be free in sdma_channel_terminate_work alone
-		 * later without potential involving next descriptor raised
-		 * up before the last descriptor terminated.
-		 */
-		vchan_get_all_descriptors(&sdmac->vc, &sdmac->terminated);
 		sdmac->desc = NULL;
-		schedule_work(&sdmac->terminate_worker);
+		sdmac->terminate_wait = true;
+	}
+
+	/* Collect submitted work even if none is active. */
+	vchan_get_engine_owned_descriptors(&sdmac->vc, &head);
+	if (!list_empty(&head)) {
+		bool queue = list_empty(&sdmac->terminated);
+
+		list_splice_tail_init(&head, &sdmac->terminated);
+		if (queue)
+			schedule_work(&sdmac->terminate_worker);
 	}
 
 	spin_unlock_irqrestore(&sdmac->vc.lock, flags);
@@ -1511,6 +1528,7 @@ static void sdma_free_chan_resources(struct dma_chan *chan)
 	sdma_terminate_all(chan);
 
 	sdma_channel_synchronize(chan);
+	vchan_free_chan_resources(&sdmac->vc);
 
 	sdma_event_disable(sdmac, sdmac->event_id0);
 	if (sdmac->event_id1)
-- 
2.34.1

