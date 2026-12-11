Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796975928;
	b=biXhritejPw0+OyvjF/uu97tNE2l0FTpf8iYQy5d7ZCDezeiUgs7IXWLmVZ0uZqP7ekc
	 f9RxRPrLIKQRJq/cYx+XPyk6W9PQBAbgTLeW7mYX3EfyyVcXUivqxlV/ZhohhBm2LBh9u
	 jezlOqgMORCKq/CwdPZPFL8a8xy4KTg5/iKLh3GFKVGLIg29g6MXXlMnnA2t01gY+se9M
	 4lSdl2aMNhxdhzocj8bSKIdSijxQ8kOMcHfv6FZf/hDEcAsabpb5SrvArmOYGhaTaK7Ih
	 K1DpbX209ydQxzbZpDNBFcu3HlJFjDp4fRFh7zimE2CB8JS6vBu8RRHWjvn6If/poQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975928;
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
	bh=wVwz1tQdVYrdwP3QPFoBEAQOot1PbaGqS3Ps/j3z3Ag=;
	b=nBH3th7vaE6oWOQibTZXr5tn9WOqATzm5YoIN2TXFKWAIeXU1490k+hZnegTZDRM00RF
	 EwIo2kkBN9alE47n342szWVw4U2uYWarDVOZV2XgilZ1t41NF9+909aczFeUS1/9IevLS
	 FmaZCLYu1H41AZFWWLyCvsxh7C+KuIlKLnglEmpnnE8oj3nT3qjDu3VJ/zEhHdG8LKQrm
	 q9Gldjs/uQa6E84Alq1hTLdwnv2gDmlT+FsVo4Gj4DzGkCAOhF0cHA13WfQ7Ze4Lj9p6/
	 0krtu/m5tQiOfCPKFGlsvDWhTh+aeM3ZhRuYnbQK+xjq8DoHGmIRT4iY1pRGBQ4BkKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vy4AdkpN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.53
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013053.outbound.protection.outlook.com [40.107.162.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D276606A31A
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 07:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D276606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vy4AdkpN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zRddTs7MTMx3kKwhR6x8Zh61BiU1Zkgp/i124bx+EbdNPhrSM6rlV1dpLLFoAsRx4wRoCvKgDJ0SyD/B+gUX+bzEbPDn1ADPXC0z9bbSIa1imGy8IkYGV9wAQuanAo7AaYIhznBHvZ2mNQ/ugIrm/DQY8oURjbNfYkRaHbJ399ilDtOtUZiMwoSduVHtIy05L3BTQpah4/mZzt4/eF9yITT5YqWy+dAWMpwMzoJlExA1G76+EF5VDV7TQxviYxltjt/oQROMhfTN81GEc961SRgU5SjsR+C4N/Jcok9q0ryd1r9QroOvuQUO1XHU2ZPGyxMgsFsOG6k8VpxrrLINDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wVwz1tQdVYrdwP3QPFoBEAQOot1PbaGqS3Ps/j3z3Ag=;
 b=zQnNH2nG2TiRlJxm7Sy6Md9vpcEgm7KvDJduAAgCnNhUl6SOicduc49Pc13mUpLn0TlxwMzQYosS8usoY5Nhjf2Suepct3Hd7Vt2w83gW0HNF4GniKQmWHHVl9SM8TPnDrIv7wgd96uzZgg9mFT3yWCfLUSMQNNUOAhJJ0EHDj069+RbWPEI39svT+sueutL2DzKudt9/+Zy6lreNdhRXsoF/cAU8SMFMe0ZDBewaDdxTQX4WObxHQ0XySif6L6z8o8xouUUEWoX9EDJoc06ZnC5aRAyI3saC76e0o6nIqWPLiQx0OpxXGQ08h18CaWh1mq/dy/no2iCTknTxqQXlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wVwz1tQdVYrdwP3QPFoBEAQOot1PbaGqS3Ps/j3z3Ag=;
 b=vy4AdkpNcWXItMREN23tb1XZ/tXSBgG7xTYatHsLhI7ugVQYD1V7tyG6Qs1jBiTntin8M3YFQOR6PBxF5D739FpTq8OiK12SNM8wJoSeNF1Re196n+qMpT5/YIfWe+9vaRPC+ft0UjUlBqjb8UwMTc159zbr4MaOpNMOq6H4llvPRdvSxeyXAzEkF+WxTpYUyLpSNh5JWlzUnboma6Y4ICHxN2IcTB41T8Hmzh6HLuDqzOh8CcgtBdgvdUi5UBmY4/IORJ2moZjbnd0GUXh2E7uXv3TCOJRqzuQyrXdci0G4bUfIWHGc9wQpmce8EnqkovUtSKiJbHKGubJd6KdoMg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by GVXPR04MB901471.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 07:58:43 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 07:58:43 +0000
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
Subject: [PATCH] dmaengine: imx-sdma: Reclaim descriptors on idle channel termination
Date: Fri, 11 Dec 2026 16:00:43 +0800
Message-Id: <20261211080043.2727148-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR04CA0012.apcprd04.prod.outlook.com
 (2603:1096:4:197::14) To PAXPR04MB9351.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|GVXPR04MB901471:EE_
X-MS-PublicTrafficType: Email
client-request-id: f6b78539-1ee4-4b6d-ae32-fbee3faf3133
request-id: 9f1748e1-a9a4-4d96-0c01-08df575c934f
X-MS-Office365-Filtering-Correlation-Id: 9f1748e1-a9a4-4d96-0c01-08df575c934f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|1800799024|376014|366016|11063799006|261009223027099003|921020|18002099003|56012099006|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6+dyEQcBQpExFZ6bGItU4RDTUd33niZslNBXbdZWE+YmT6vgfCvZveIQrhGmgjTA+108ZZ3bpR5IDZeVUsohicRFj5j2JgKtiWgD/iR8SE3oB5lMp4l5IRTG2SuPP51K+9ZW1GEj+NIu0fAySqbS7BJ10AOisi0aGSr/63ubrN8DQS9M698xvOoagLEjsx1pHKY43hbZMWcptmiax66CgUEsMCHS7fJRxfHHzOlgFaDelVJkaH7EKQhs59LQVsknSPk2FXznpu4CH6TuszRiCeq1uttqitYgQeUeRHtHTrDLqqsSx3ufI1lxVGhBCAyeJcDCYurYC7Clg9yP1bl5WXMpR2ZvXc7fVs9IH8v/YjMNXVB1sgd63h/tpgSdtqaCVzdRtYote+KsF6ZoXw2cacfW2XpsKUin3Jm6+Mlp/C8mcveIg1C85IpiGztijtxzJcsmhfZ0NC7kzhkSKtjrhfTbphd/Ablw/qY2mIfn1wuX6fYlLqiSeb/R1/f4rh6i0oNAkKNfOJPe/qHUxKAr3fr0PnCr+JovcDH4cAyS//TNQNwhaoWLkAclhJZi/McGHrSQZ5JI3tZMI8g76/7kocgXW5g/lOurfN58nzToiYOtCmDz/1zTpK8EB4ReoL+8CWTfjhwrVrJIzdXRzKld3TUP8fJBf13tpC3nXWi0ZCMZ+No+C2XHSttyMFxQESg1mm9F7hi47n/NR420cpyVtQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(376014)(366016)(11063799006)(261009223027099003)(921020)(18002099003)(56012099006)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fzcId9tsHvdocOonkjeSXkMwD02jMcUUNE+B+4RoiuYBmOPyon/iIJlXt4Fs?=
 =?us-ascii?Q?FBrorVlu2TIu/CiM6ue0S0AS5wfi8HBFhWc1whGqQimJQnQ7RTUU1a4RUqRS?=
 =?us-ascii?Q?upl00KwyfJl3xtQoy0xEcMvxN5tbncg1pJmRrHWrBACmbMo8JyVnMhLzgYmx?=
 =?us-ascii?Q?4+Cir0zuaBlz/QXAbyKffUxmUPWYLX1fm6YOT+ivdaFN5QS7c34MMccmZQmW?=
 =?us-ascii?Q?5Jn6ZaAG2Q+hXIZn4amYvvSdhzVV7pkjCYl7s5miv/2DlftMXPejBhRv0JhE?=
 =?us-ascii?Q?j8Ek3XrxeYIRO/4EXmXKFjRwh1zNOYjz9If1jY51lqaAAI3RIjbg9tk+2m7e?=
 =?us-ascii?Q?cIn9ZCLgCuw8G7FA2/LByfwpVslCLoruEX+gg96E3PIOAjwf8xEWQcv6ipNy?=
 =?us-ascii?Q?F9JInQkP/dr03PL9ZGkDx1TizoMVuHx3LlQQGNWzWmCXfyIKG8clGpvWikJM?=
 =?us-ascii?Q?QF8Jldo0N5kUgoxLE/9CSEB7jQc8R9GBVgIPdSZ3R3q4dv1bfvU0VYtH+T9b?=
 =?us-ascii?Q?jVpMVBy2PmFuQGPVBw3erCQ6U6Y4dSHXkgRG3hxxkMxZcmQpb3BmHEZYhAJT?=
 =?us-ascii?Q?gGrPHG57INJnpAqGcR1YeyOIHPHAktEe9rIslxnDcYY5qyiMpc9x3I8slwif?=
 =?us-ascii?Q?59kJ1+0u65wqiBTKghSpJt8lZPcRwYJ2ba+k6oNa5yQK3fBxv5LFAzELhXVa?=
 =?us-ascii?Q?J2de9knv4fa/G+Hbf7I7Z3a4Ogd1HR7JwAbY8b5EsBjtN/GIfqODzoZhTiK+?=
 =?us-ascii?Q?wvXJRKlMlCl2hCyAoI9icNNj9V24vqR79z6Xon6/8zMGSbPA+Ye9tXz+4DrW?=
 =?us-ascii?Q?whPn+kbgi2+z3Uxps++/p669N5eRVXMOUfXc/+3iX3HC61N3SJb93aVQUxcc?=
 =?us-ascii?Q?4ZHDpivOdN9DsHiTFnlh6ZOppuLoq5ZOb+dq4dB9Gu2TVIIwOswb7e/kb7WQ?=
 =?us-ascii?Q?7mOvYT9PuorhyM3chV2jo30bEKmsZB6oZgxwT02m6gIjfmyEIs/5bAABCiVE?=
 =?us-ascii?Q?8j6jCebbXmYiViv/l0hVVKB7C+I1K/KauXfPgMuNdJue0gTjGS5WC1I4QkgM?=
 =?us-ascii?Q?RL1EShNIlaoJFr7RJSyZF7tHlFREZPlWDvovn3ErJmPVwLYiGd5Bdn9rPmi5?=
 =?us-ascii?Q?zRfJKqP15Ttl/DGWy3v5LKexWpEsqsYGD6SCUqLe2zlL5rm8kvdwaMPAL33W?=
 =?us-ascii?Q?r5EoWO/t8sQj4PFu/XTI8DOmjk1+ZFBljJldhymBSNzLOrz1ZePt+4NRquXM?=
 =?us-ascii?Q?G74wnBViCGZdgEdZHgMwPLeZs8riNj7yAGO6rI2FXbg+xiiG44FqMlAlNgVw?=
 =?us-ascii?Q?lEKa1ddndpxTmCGgmuTDUboVe3ORFF9eIX/U1yD/rh4G8EtftecONeiIkUgp?=
 =?us-ascii?Q?agEHGAwOojWS6TGsmbwpTcvPHgLBzSkjsyGodQ2uXncN8fuqdA9e/+QvM32X?=
 =?us-ascii?Q?M3BBnSFf2wRlepUkGQ6ySufQlkTwIrAiqJBzBfLBDs2psW8Zs/Gn6vXlJFpA?=
 =?us-ascii?Q?Gp86uENvafo8hRLElkv+ClUKAXnNP1N5u5UoEa8Xk7zHhJsBIkvuAP1De8LJ?=
 =?us-ascii?Q?MiDnOh/i9TDNt3Q38ITLE8lsGOTNI0/ZUbWQ0YsBUc5AsxaRUSOLCblYWiPq?=
 =?us-ascii?Q?IEIyJdXjjLXfw5k8Ujxu2ZYggu6aT8rl633q9nXkGLTnHkAx3No1ou9SICN2?=
 =?us-ascii?Q?p8vWoWTc8GdleozKPcay/yG3VaAVpPUMwg7BFAHyjTBmPiBHuXn12+z6nXAY?=
 =?us-ascii?Q?HZn9jPFWTZrPzZNpLkVnJw4+DVjV+16tyAIAaBOAYcHJZqW5vw6J?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f1748e1-a9a4-4d96-0c01-08df575c934f
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:58:43.2608
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5x3bQ/VECShhsTzEiuItz0z6qYcvXj2F0yfzdd5QO+BUg2NfI4U6FwlFkl994myje8iyJrOqPRFNfYDwXBNYA2IMWN3sBLYrYCWf/bt3v3W0Te5LN8nGtplTkX1CkPIP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB901471

From: Shengjiu Wang <shengjiu.wang@nxp.com>

sdma_terminate_all() only collects virtual descriptors when a transfer
is active. Prepared and queued descriptors can exist without an active
transfer, so terminating or releasing an idle channel can leave them
allocated.

Collect descriptors on every termination and schedule the worker only
when that call adds descriptors. This lets the worker reclaim idle
channel descriptors without requeueing it for an existing backlog.

Detach the pending list and its stop-delay flag under the channel lock
before freeing the batch. Wait for hardware to stop only if the batch
includes a stopped active transfer. An idle-only batch needs no delay,
and a transfer stopped after the worker detaches a batch gets its own
delay in a later batch.

Fixes: b8603d2a5795 ("dmaengine: imx-sdma: implement channel termination via worker")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 drivers/dma/imx-sdma.c | 40 ++++++++++++++++++++++++++++++----------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/imx-sdma.c b/drivers/dma/imx-sdma.c
index 049d08ee9dce..82c6c374f1e2 100644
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
 
@@ -1200,15 +1214,21 @@ static int sdma_terminate_all(struct dma_chan *chan)
 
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
+	 * Reclaim prepared and queued descriptors even if none is active.
+	 * Collect them now so the worker cannot free a later transfer.
+	 */
+	vchan_get_all_descriptors(&sdmac->vc, &head);
+	if (!list_empty(&head)) {
+		bool queue = list_empty(&sdmac->terminated);
+
+		list_splice_tail_init(&head, &sdmac->terminated);
+		if (queue)
+			schedule_work(&sdmac->terminate_worker);
 	}
 
 	spin_unlock_irqrestore(&sdmac->vc.lock, flags);
-- 
2.34.1

