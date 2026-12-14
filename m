Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797243380;
	b=zdoBS/2VNNpVA7Z4iiqKJVgCX18LkrmgTqPjjUrdW6UvXpNdh2L15T0hqfLubQ1tZ5T+
	 AASLsms7FwNfIUg+uCCc+GdMwR4WWTul9Ha5rw42k0K+9uWqWZVpreBk0pgzQsuEAXlE2
	 iG9DMZodk57uujPhsZhEr2YO6XbWIEmhl/gc1ASk4fLrcrNho1z2u6eUzdJyf0yrqr9MD
	 QJ0gLeixXaAI1vqMn+HRTGIN5l94wIqdLVk6NnkUf/fXg/gCv9YVkk7EVcnujHogSsqJp
	 GN/wZhAY6cEHusSl2SeAteerbAoNdNN7jaSMwaYY44bUuDOv7CttB/DBGrEuOYpomtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243380;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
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
	bh=wXZYw3iJdyEh7Vtw8asxdtYpTjGp8RevtrzU5oD5ll4=;
	b=RQYQ50l3wUukl/C60ulMQqLME3MN000BTqw4NEkTLcW4MxZtT+Mrz6WxqyTPavN0mkeT
	 s2eubOk7QbujcJoBLTUTKXRg7I9zNboJ/XHVRfeiedcc/en6ZAJFXL8x/0m7H8TteiGI2
	 NQxOUCKapymV3Fb/nydeAIFJrwm6xXof9eYP7+/UaG87dZOUe2AlFQsfLnM+K21Q0UtdI
	 Bw/ImaCsN1UgKaDl0tCTxVMEXRpB6OkzTr3OG/OeC9ShQS1b6/QqdxtEdES/lMcp6HLR6
	 D1Xs9Vd3MjZwSUe/lagnzyOtJ2HP3KVdsctUlIUV1jAuScXL7g2yZH0p8OlPfNIYZfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=B+WhQkIa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.40
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013040.outbound.protection.outlook.com [40.107.159.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3BB606A31D
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 10:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F3BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=B+WhQkIa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NVYxlmm7ISBb8luky56qR3DlCoW2r+tl3W/nivkiqVMmuuwa/tPUaOA7CxXIS1WNOWeR5gLsdeU9gx6TMDVaM8xEmNteLp/1dlFcZLazfqeCK+jH/UsFQnf7JCGHI7lFoXLRvMgmVuoOarsCbZF2vV44sKHqY15XG7IJRMuefBmWS644esNoj6EMjG723VzWbZ2NY5/b6vA7/uWI1WZSJrYklSRlQMIYQiIp+skiKM9DuphYTwmyNFBJQQDO4Zcnlm7p7CLBYOTTkWpMZgiwOJ/giQv4E9f/GtowRFH//HTMok3S4FZJWW6Nkx8fsuP/rLx8p3Ua05oDbWk6zRH98Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wXZYw3iJdyEh7Vtw8asxdtYpTjGp8RevtrzU5oD5ll4=;
 b=DIpy31rTL0EAkMunVYmQVeIzkm5JscEc/TCQbicvT0X1w3do8F6wWZ3PQ8ow/rJu05yn833xokeAYK6ahhs5XfeLRZbPtmeRzjAXwdCs1OzjkY0C29Oh+351xoH6+3H54qllHdbVwjBAbJKF23VYl5ehiRnwLe4xSIaAebKw4Bm+RrvzDmxR8IegWzFqwdDA/hgXZ3/32zKyKahdkEmOH/mZUkbIS1+AzNXYniQ2Na5CzRlioPSf7OfGevpRkmPAPg+cK49hPf11tK9zMXQJiH1GCXZIB1x48JvWt/LiWyzqqv/OsMiDvUAJUpekNpQIHdylW5b3LRyxCguIex+A2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wXZYw3iJdyEh7Vtw8asxdtYpTjGp8RevtrzU5oD5ll4=;
 b=B+WhQkIakcdrJ8HUc6Q133hRoCUfhElpblBDUHGrI0Q8cty5AfU2hsgRwUVo5SUEZLYj87J6N/I7otUStBiF1j1nuZn1518o0JfscjL3FUb9oBCP/c/nxb1j2WJGwos6FixKHa2Q0z6yKwPZmnCd5XV/svbxUTSMmjzJKDPowev55mNpIra4OMl/mXio2u4Xo0Irm+tSUgaZc3te3dslFNncI6xCc0H2lqH30bPQ7oPI1DU2BwkyqTmRJEZOxDOt7X7IQcxipjrjjQhF/MXIdTPB6m6ngVkSrV6+qyL/E+2TvCUhGuCpbQrmVpCvw/uNCxtwIIagV8Uzum39WAU4iQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by WA4PR04MB897229.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 10:16:15 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 10:16:14 +0000
From: shengjiu.wang@oss.nxp.com
To: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Robin Gong <yibin.gong@nxp.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	dmaengine@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: [PATCH v2] dmaengine: imx-sdma: Reclaim descriptors on idle channel termination
Date: Mon, 14 Dec 2026 18:18:09 +0800
Message-Id: <20261214101810.2913059-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0173.apcprd02.prod.outlook.com
 (2603:1096:4:181::11) To PAXPR04MB9351.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|WA4PR04MB897229:EE_
X-MS-PublicTrafficType: Email
client-request-id: 16a2947d-d64b-4917-a9a4-b07793e7d2e0
request-id: 14c02666-3e58-482a-2f89-08df59cb48e6
X-MS-Office365-Filtering-Correlation-Id: 14c02666-3e58-482a-2f89-08df59cb48e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|376014|1800799024|11063799006|56012099006|261009221227099003|261009223027099003|261009221727099003|261009223327099003|261009220027099003|921020|18002099003|261028144727099003|261022075727099003|261102123227099003|261021121427099003|261026140227099003|261021123027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4iMkcORNxUpZh82C8nBeOIOqzPcTlvNMJ35jpMOm6x+LB+tWKjH9/sWmrxmqLRMPD2Hc/ULvsLMBvrDgKEs8eiFK8kyEwhob6BaTNUkE6SLQNRO6ZS1jB3ajlLY+ooK7kINaL2D7/9dbfH4WLAkvwnsLxXH9H1jmWgmywUi/v6n/yKtLhbSbZG3g4P7aeuS2n+LyZYhU4LUxf1mS3Q0AcuQF5cO5pmBw2i3Kxfv4Jhd4mMBHogGZ6XXuLs0TXJeTe81vb/5fNin0j4cuCwZdelA5s8zBExIkqWxDd94lvWLVPaW/l+iKYjV9aqQrchUcFENhJ8vR5zd/ox4JpQQf1gUU1oMCelcmwmlAXWRSrI7dt24rsXKGP6yhU5BTXpTpYk4eGU3nsPKW/XWXToSg+YBVHr6hZ2HCDa5MontETI8WWCO4Dk4yRoI9f6r1cz/6ZlMjNRygBjXhV4iMPU0yP4SrL4qoyIRkrXn4PgTS4ffn4aQmMarWhEBD3iabz5EVKCBMzD9yi5y+Q9D8D4hvVUrmgez6XMyUdaTdkWe6yC3uBFAGHEgIDwE/RSu4NnGmtBNavXI1/bI/zCj5Jbr36ShRa0mW9rMBJyyRLmMG7ebpdr9kLKmBAYI+69LuUeX+b3MKOfbVwFgxXGydIhcCrw7ehK/LghJ9ywPFzADIK0w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(1800799024)(11063799006)(56012099006)(261009221227099003)(261009223027099003)(261009221727099003)(261009223327099003)(261009220027099003)(921020)(18002099003)(261028144727099003)(261022075727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261021123027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ea5f1y76Py2gGH5DPk7Ig5iRxOoFCTkIu7pdonx8YnuN+5w3dOzLnKhj9Vjd?=
 =?us-ascii?Q?U8i/xxvM8wLz0PfYg7Ur3wuCNKnvkgjj0Wi/dNYyJb7yZGP1qwCdLiR495Ff?=
 =?us-ascii?Q?4rXrmU9Y1vM03SjOKoEREXPwvJV7IMDprCHrM8CvmCjJfC3z68LL5IvdpfAl?=
 =?us-ascii?Q?woglHIacVRiMVF5//0ZtNtk2XMpv4Q+iUX2PU1W8pd2BYdW5NgbfuZe4F9V5?=
 =?us-ascii?Q?siO8+8zfny4XjCyqLfY2tHlvHNF32gMLWVF819IIZogmCqzi8RbGS+EgSAIG?=
 =?us-ascii?Q?B5VaQxIE3y4qJIDBLahLSChwXFhBYN4Jp0iU4zNLlQmNzzWpzdeNm8PzV9A9?=
 =?us-ascii?Q?Zr/ivoVBBpzat+3zNxArK6UJPlJhsi1uyl9R7Myim6l3u1pyXD6YEAhoZJoU?=
 =?us-ascii?Q?ACZLsnTdAYxyF4ORYFhDCYL24JHNHIR4LJzyyJiwKH/HEPyNhO0o972yjuhE?=
 =?us-ascii?Q?truhWEpJcLPfUj9T4ZR9Ea8X/OTcMAM4VWRzkrdJroIPpq/rzJTojalsYZ4x?=
 =?us-ascii?Q?8Q63KBhX4Kexreum9YzWZISs4kdqjE3JmbI/HBABhar5zVN81fLV0Yd57/xM?=
 =?us-ascii?Q?KYsVlP7EHEipYSTNuLnrumsTuHppB9VR9chlRgEFNUo1Ch9IgcyRlHwo7WsE?=
 =?us-ascii?Q?ij0THKqbsQWEpgnS+uKkPVsyOB5GfCfAyACgnQ5r+/MQvc7rj4cXDDbPZrDU?=
 =?us-ascii?Q?7LIeZLZbYBp98m07ra0MVt0KtfNk3+dK7QbSG7AWGtrTyQDmPa3nwImXWd3p?=
 =?us-ascii?Q?oKuM3dTuLWGPsd3RMLKk2lkJbXKKvqmMNtlTCB+oqf5amIFomfSsdTJtZsN8?=
 =?us-ascii?Q?q0uyn8UlRT11G8xfmed+tVORWk/uMsiyraHtxbHnPlwrmtfbBChaWrmBYDct?=
 =?us-ascii?Q?PvAlm3T0TTsbHZn2Ny5OxsxrCjD0PZYa6ZZIuMCozU1doGBmP54yEI9j5CXY?=
 =?us-ascii?Q?nGtbHXX7eJSWWjxtaoCP+RjZRCdeIb3nnkNCkuKAVKcsrQyHK4nqtaBOn66G?=
 =?us-ascii?Q?yh/mGp7GIUkLbn58s7jXV2KiMilK6cnL4ph0elO0ItedXTKlIEqenib+zYS+?=
 =?us-ascii?Q?0gAuJeGNkLP6cuGKub5cUnNGsGXiqOUPv4/qV7dyCLgee6aax6O0iXdus0FF?=
 =?us-ascii?Q?IZR+5yWSi+RbaozJL1r1Bx88sCqmfKm3HE58SfQd9t5qFm2hLXLr2ny+BGs+?=
 =?us-ascii?Q?JY0hTwP3qE7+yfgtjhliulTn8amkGypY3EIu0fGocTm+S7UzCHEJyPHYgB8/?=
 =?us-ascii?Q?xbwKjl/Tqt84G6+tdAfCFDzlojmDyyU8zVs+lluLIpZMEO2/cdRxwSwM4EGR?=
 =?us-ascii?Q?S70zfjIQtJne5CBd/wq1PsoS5pY4ujWmZizBugyre1ZTpeHP/G5nrUiz1O1e?=
 =?us-ascii?Q?WzaoWnBJXtabOUzS3vGwa1FG72CQr/AKm+I769/xib2OcWiyMQjOzoB1RcjE?=
 =?us-ascii?Q?6+UrbcrNiB1+zq4Qb2uLTJpO8PJj4EwBHJreX6qWwoUJu9vCHKF/X0hP1Hx5?=
 =?us-ascii?Q?Wc+AAkeOmgscgqat4aIc4tyoKlOlh+vNG5JZJWsySYPnnqBd4lTNWV6wK0CJ?=
 =?us-ascii?Q?O+VnXpwep+mdVIeA99Dsko16aVJHu29hZkGlQTlcJYgy3yncs0cmysS1XDFD?=
 =?us-ascii?Q?MF2XSuPzpGqWqPZ2sYKUpCXAeMHkD4rmdgpHcrH3oj1ndjpFhH1MWRkFKvWD?=
 =?us-ascii?Q?8zn6UmEwF9h8wIg19fc6lWUYV0nsgeXCoCe3V1xgMwG5etQsJaTra4ckhBOB?=
 =?us-ascii?Q?fksCSKC6IsVRT01fjYWYh19pXcai4dNT5b0eiAeYdxDgswqZh5ew?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14c02666-3e58-482a-2f89-08df59cb48e6
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:16:14.8620
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jfox1/uCre+q7kmt6rRtQJQQvXikXd51UgMFwi0YHvjzizXuIqJT67Vy7+plPE2zKSpEcUTRDKwfwTPKNcGfDFUDhwxZgWYerJ+vLfuj4qtzL0pxoaP6XPzcQBosZaZZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR04MB897229

From: Shengjiu Wang <shengjiu.wang@nxp.com>

sdma_terminate_all() only collects descriptors when a transfer is
active. This leaves submitted descriptors queued if the client
terminates the channel before issuing them. When a transfer is active,
vchan_get_all_descriptors() also collects descriptors that the client
has prepared but has not submitted, leaving the client with stale
descriptor pointers.

Collect submitted work regardless of whether a transfer is active.
Leave prepared descriptors available to the client and reclaim any
remaining ones when freeing channel resources, after synchronizing the
termination worker. Detach each worker batch under the channel lock
and wait for hardware only if the batch includes an active transfer
that was stopped.

Fixes: 57b772b86871 ("dmaengine: imx-sdma: add virt-dma support")
Fixes: b8603d2a5795 ("dmaengine: imx-sdma: implement channel termination via worker")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
Changes in v2:
  - Preserve prepared but unsubmitted descriptors across termination, as
    pointed out by Frank Li. They remain client-owned until submission.
  - Reclaim any remaining prepared descriptors at channel release, after
    synchronizing the termination worker and callbacks.
  - Clarify that idle-channel termination cancels submitted-but-not-issued
    descriptors. The worker batching and hardware stop delay are unchanged
    from v1.
  - Add a Fixes tag for the original virt-dma conversion.

  v1: https://lore.kernel.org/dmaengine/20261211080043.2727148-1-shengjiu.wang@oss.nxp.com/

 drivers/dma/imx-sdma.c | 44 ++++++++++++++++++++++++++++++++----------
 1 file changed, 34 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/imx-sdma.c b/drivers/dma/imx-sdma.c
index 049d08ee9dce..c785e5b7af0c 100644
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
 
@@ -1200,15 +1214,24 @@ static int sdma_terminate_all(struct dma_chan *chan)
 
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
+	/*
+	 * Collect submitted work even if none is active. Leave prepared
+	 * descriptors on desc_allocated until submission or channel release.
+	 */
+	list_splice_tail_init(&sdmac->vc.desc_submitted, &head);
+	list_splice_tail_init(&sdmac->vc.desc_issued, &head);
+	list_splice_tail_init(&sdmac->vc.desc_completed, &head);
+	list_splice_tail_init(&sdmac->vc.desc_terminated, &head);
+	if (!list_empty(&head)) {
+		bool queue = list_empty(&sdmac->terminated);
+
+		list_splice_tail_init(&head, &sdmac->terminated);
+		if (queue)
+			schedule_work(&sdmac->terminate_worker);
 	}
 
 	spin_unlock_irqrestore(&sdmac->vc.lock, flags);
@@ -1511,6 +1534,7 @@ static void sdma_free_chan_resources(struct dma_chan *chan)
 	sdma_terminate_all(chan);
 
 	sdma_channel_synchronize(chan);
+	vchan_free_chan_resources(&sdmac->vc);
 
 	sdma_event_disable(sdmac, sdmac->event_id0);
 	if (sdmac->event_id1)
-- 
2.34.1

