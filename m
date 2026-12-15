Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329830;
	b=cPyTNEKVidGhXk2Cg1pgEw/x2lah84Ohl4Jx27TYR1neMyudbevQsoJNfp6nn85mbE4K
	 N6iKzZBNCO3K14KCEW8Cp9u/uCHBh63joWc+nPcevTHACHuZpaWcBljL0FzBIT296F313
	 hnpFit6Wv+rtZvJRGjqIri+LNrSdORS7F+OVyswRzVoxhxAwV+5LOuaNq5WD95QLyfoAt
	 itxWLs+cQrdmkIfTJRMfTgdanzz6SwIYCzBGTK8LC4a0OjIegFBgQ878i5BvxI6pzZdwo
	 Q1YYRvr7yIqYyniY7QPkhDvLpNxng4ouSoKTpfTpepMsaUsk0yElbmEPtNzobI6oT3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329830;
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
	bh=yBfM2L/A4yTaEDDfMpv2Mnm6NPgnhibmeiVPLLHdHzU=;
	b=XGLmnmQ5VeIwx/1aNGyZ5YFsJmHPkKpaEo9VXXMe/Mbo0TjAKaLMmaouvrSaopYMsk4u
	 kbobLXgdu+MZP4uwdFjBSRsPFaORI8vqpWbi1gD3hXOKSqeA5pkG6ysV0sb8u4wqTnREd
	 ehZPYTWpCXam0m0+cMcd1DRlwnAEFF3KddgIzZYi9+tSoOMz4iBjL7SZwFCyS6NEf8aLJ
	 0F1kQTZU+4AKUZ7OaSFVdlTWl3PPrQWGS9/LTTZEPWCNYAxymfrdbovyM78bmH8LiWfWR
	 6hM57fU+6GYaN881HH4pJ9Xd5xL/ZWerum9Ez0F1fw8wKChr9U9w/Jkf5N/91mjqQWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="VUY/dZ0d";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.66
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011066.outbound.protection.outlook.com [52.101.65.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B97606A31F
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 10:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B97606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VUY/dZ0d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PFQKXWht8oq+W2bGH0EoZvDfeDBEcAe8DA5CCWDY7uWb1EAaIQusA9XH+0S37/b86ZgWFY8dMsvCn+x8V/16DdA/p/vqd87R8lj3kd7kvYdtufxLKjhSvl9PpwpAZ4Y3hw8jHhKqWjBcLoEy21lTs9WtZXpln+JCfRXZu2KfQPQtGGbJ5YlD4X/8F4p8Y3hA9USrUKND5yEPoO2nScQcmg71Y8zmCa9HpyjHG+JzI54CtjK4Pp/eC3RMte8NczFy42qBzRjBq7iMPb8QkLXLUtK3K6C1kt6q9wYzOZzeSWrWEgWQfnaG9jEd1mMV7B6YfzYmx09IeyWxhXww+vL5Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yBfM2L/A4yTaEDDfMpv2Mnm6NPgnhibmeiVPLLHdHzU=;
 b=OcMLGL57RX4hoOyorQiKg+GEypraBPgFf8qUaARibD4TsrPZ4bTsDhBWDdu/o0cRir+hzVdCtx0dflw+kPpxJfaZhRQFOoit6S1GqFcEo5COGrrUnMzxvlmyKkKdAecxHPtU07rvWnhBLXsyWg/7M2FQt+P4yk0KgPlr8eB5++Dv1g4v1MOMTt5D7dJCRqr1XygXMbsw5XwvRC+OxfAIhpcPPvTxiDgUtNOkXScIUXBJTqu64iLl0TraLSEv1kqvKZZy7sad++BmrcvhdFk6FvJtCy44B4qfKN5l8qpa27tUvfuXB0zL4DYHryo4BLbqTqZd1Gg7u22pJJ+T47krrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yBfM2L/A4yTaEDDfMpv2Mnm6NPgnhibmeiVPLLHdHzU=;
 b=VUY/dZ0dK+j4Hsw1TyI/Rc0l2c4aGqBp3MGbXefPlMx8jHB762mU/Un4hhexxQTHynvwh1sfRRX6GN+MFWz2jQGJ0JzM4ZgL+ZKZYQHuLSrWJuIzNEGvFFrt8z/0b+plHNvCb3C3TObLBfLgeWJ34ZuIFzMIHnT4EmUlmFvDSeRT2hwu1pi5sFFoO0RyQ8gFq6I3WXDoUDzjNogW7/eetLYD+P9KYtJw5sMeg/GyMu/Hxm5ccCDOSs+lL4ReCmq754WarnwbZNNOvKz+hhRkY4uu4xnouA15cqxThrmBimq55uNdw+zZ7k+rSyTe/S3wLhwyqiKpoclNhc9ZMtzF1Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by PAWPR04MB10005.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 10:17:06 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 10:17:06 +0000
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
Subject: [PATCH v3 3/3] dmaengine: imx-sdma: Set transfer status when starting a descriptor
Date: Tue, 15 Dec 2026 18:18:38 +0800
Message-Id: <20261215101838.3028132-4-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215101838.3028132-1-shengjiu.wang@oss.nxp.com>
References: <20261215101838.3028132-1-shengjiu.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0041.apcprd02.prod.outlook.com
 (2603:1096:4:196::20) To PAXPR04MB9351.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|PAWPR04MB10005:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4f335b75-7e3a-4f28-a2be-21f39539a2ff
request-id: b66db60c-17f4-4d45-5a94-08df5a9491c9
X-MS-Office365-Filtering-Correlation-Id: b66db60c-17f4-4d45-5a94-08df5a9491c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|376014|1800799024|56012099006|11063799006|261009223027099003|921020|18002099003|22082099003|261026121527099003|261022075727099003|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	UoL2Uxk70exUL7l60tqBLH1lXJHbUKzLVRu0EBlHkgQ32DUilkdyi3IE4inIdVYAtARgtbR2sZjIBhUuzzvhyfqzGMRoEhZYMGX2HNsol1b7luagEPo/fvnTDhMaidNroCAUeYnGspqJ56B5AOAicLkREZM1tvC2FfV6j/U+gRAQ4A6Ci73Qei+PwjvVUYMBJ0nrQnlXqT/48GfyjL5iAtVwPcQb8xXylZ2Jy6/9nDZPFfT89EwOUG82UEvMXx7P6FIWuWa0JEBTCXsE6ZNERYykAvz9hJxcJ6qBm23fczymB4W6r9+OflJVrfXCfBXDtZV6ojJt6dAaKh+WVp5whQO7Q4yAMSY9P+b/YDdaSsjaGa2qNwEUyhVebmAkVzXE6+rfpTrsa7yUdJO9A5isOtLqc32QSOFmhI3RbBEWBO8kKKtBeaCkLyxbC8xD9PJRe7viCFTy5yLQLOWFHT+LlhMfLelyf0q+4QEQp//ANhpTCOgjIleZepCKv4hEiMUDALVttsCjIgw0Ssel8piZTytDKQux6iZ6nLqxDA2wqRsPqaLhpuX973O91N00UogUTjZB6D3mY++DHba1mm5HxSdD1hiTVUDjGDzBxKX3bwct/vM8i9w4uUzQObfKkOolT2v9XKg+EFMAE0jdiyvMVnHrLhwwCE3JE7kAtBVxF5Qzg0TWZGvAfAV7PhjIMLLr3paXTOMi5TUiUJ7J9+zgEg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(921020)(18002099003)(22082099003)(261026121527099003)(261022075727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Wxn8z3d5aUqXNpFxVM0XOLxKktdVTUfWJX2Wft61VgSUJCrzb8hG1PVfBXjV?=
 =?us-ascii?Q?MmoZJcGQd3Ebrudi7pADkhay65o2Ox46pPdSbeSiJpmIMAbHhLmDlZhFcfpH?=
 =?us-ascii?Q?toccOTYpZkDJC8yfC28LZwbAm/+wo9iGlFpDJQMSjIuxf41hfv7to7TPEop2?=
 =?us-ascii?Q?v5M40cBY4IGZhbdBa2M1YKr70DO0yE0LOKnC7P5GiB9M8Oibfv9cisCkMI5w?=
 =?us-ascii?Q?K35fIguD1Vf/CEax0gsJLSbsbej1HzyNX+XSWfrzQTLw3VCPFtfMQbrmWeAd?=
 =?us-ascii?Q?tCh6CqjAFc6xlZrSUKTP6lRtZMWk473ONxh0/ExVxBdiCyq4DlfWkvkV1Raq?=
 =?us-ascii?Q?T+xFfGJAzXEHY8Gh7/r68wlxVdtkm9tcPPZtLTFGQz6NSOWBQQ0c91r84L9r?=
 =?us-ascii?Q?Z+Z0xqLuKjMElbuI2Sb7dozOBXbYxPJsqYBjgfIJ2fPAKZDfvqJ8FZReXXtn?=
 =?us-ascii?Q?42JLdXcOzY6is3sUcbTq0WoJF8SgR6o4039bviPmMEfNbVM0wlSV2YtpVzIv?=
 =?us-ascii?Q?XbLripfcW/oOd3S/xV4nV83N89WnSHvi7FQSYM2BaKZdrOmHqoHGISKtF3Yc?=
 =?us-ascii?Q?fBsXX8j8/lTNhQbmZG5ZCoYroGjCcRmcLkzc4GIuBWZDxHwm7TYvQ7W/zNmG?=
 =?us-ascii?Q?Ld1BkzkXLpnPrdw6ZJnBfZKLgYUKwK/5VHVMH/RS+f9ZQbLyOgh5IHqOdCdZ?=
 =?us-ascii?Q?buTKh0WGH3SZ0oEmnz1SDs1MzP1Tc9D5qz/WXWnW2bqxuL2xaNc91UfFolWY?=
 =?us-ascii?Q?AjrKyPX+orUWrvOaBlUXNR9T+AirvMeYBslmaTGmYqn1j4GGYLgTQHaiwyUM?=
 =?us-ascii?Q?Lzh5JhcX0bvl8MAru4WSD7nIFbhxW4bB+vD8GH1O3tl0Dl8tmmgnB/VHnBaG?=
 =?us-ascii?Q?uL+At90T+GnDqo5Os8LpC8fk8QkOwp13+vlPsKSOKteQjUbD3S/WUyXw3y9o?=
 =?us-ascii?Q?Jg8tvhElw5BdgzBZdzP87PmVHJfKh7lZYN0ncgCx5Ud0iQK6n67wIV90WMDK?=
 =?us-ascii?Q?BuAxXMA/NKauhKVLxYtfnTJwdalNDK0RE8e/vyagFYuJHUP6xbBjo+E8dXB+?=
 =?us-ascii?Q?s0+DFjpnsFdLQnSEwARqAUxLTGRWn8d6urNsO10mfjc9T3rpNWvq4yO/58Mg?=
 =?us-ascii?Q?/7L8lKu7AMiM0bLYSRkI1fwq7j4bKXWpH1kquAl43xC8HDR1RF7Z7GTQ9lOA?=
 =?us-ascii?Q?rdotAEHDpN+CsPcqCOINZ6NtctnrXWv41MNSEm5wWzsGZqiA9KjnmpXASOpy?=
 =?us-ascii?Q?mzKN8y/DLftJFaV/s/Ey+JTgoCJ/C9/s0Q0Dp+kl7BF68h2SpCYzC5VKNd5T?=
 =?us-ascii?Q?DmmEOhUNJrrxgcGc1b6ApUtakjJI4QhOeP7BMq0cnOBwBSQrRwWd4fjPR/zU?=
 =?us-ascii?Q?VLZ0R6Hm8VlcmC/QlhUO4C9ei+FoHOeeJW0aqzUnSdAyS6FWU8pkrJxBzBhV?=
 =?us-ascii?Q?1eEaYVdGU9lw3oebKF061acybSR624uZTW19xQ8UhABPQtTsSE5rrSmYh9MZ?=
 =?us-ascii?Q?VOyE2IlIbHWHrNbqUus8xfb/jD19EKpFau9CZXH4vYd8va5hB9ELIuLvwjCy?=
 =?us-ascii?Q?rRXi2BpNkBwZsYO97JK7eyEBHum6bMH3TnB76R6NCazayMRdJok5n/y+AREe?=
 =?us-ascii?Q?V8dD88gFXzbcp8dQtDhm7+vWw5Xvb/647dkagxFEXDkiz8v/2UtC/3R+uQuX?=
 =?us-ascii?Q?1ZqG7RdyngESkYMNb/19vvoNogsFgrIqCoVBUZrvsdGFhexRVyCD50D6BGEF?=
 =?us-ascii?Q?Z7keygf8BzLdPoP/wau2+65joCsUEEDKaeq2p2/wEzbOK697BUCM?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b66db60c-17f4-4d45-5a94-08df5a9491c9
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:17:06.0011
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ue+kywatYOR4+023KlwuXgMv3u0gqD2nSriAKQSAXcwFvMz9kCawn+IgGSOj4YJcjhQMnq0uK7vHM05WI4ktD4wtk467EeiiXPNAM0eLZUropNzBarLwQPTKIiH3OR8D
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB10005

From: Shengjiu Wang <shengjiu.wang@nxp.com>

Terminating an idle channel sets its status to DMA_ERROR even when a
prepared descriptor remains available for submission. If the client
then submits and issues that descriptor, starting it does not reset
its status. A running cyclic transfer can therefore report DMA_ERROR
and cause snd_dmaengine_pcm_pointer() to ignore its residue.

Set the channel status to DMA_IN_PROGRESS before enabling hardware in
sdma_start_desc(), where the next descriptor becomes active.

Fixes: b8603d2a5795 ("dmaengine: imx-sdma: implement channel termination via worker")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 drivers/dma/imx-sdma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/imx-sdma.c b/drivers/dma/imx-sdma.c
index 8bc35b9a9fc9..0074e5ead2f9 100644
--- a/drivers/dma/imx-sdma.c
+++ b/drivers/dma/imx-sdma.c
@@ -843,6 +843,7 @@ static void sdma_start_desc(struct sdma_channel *sdmac)
 	sdmac->desc = desc = to_sdma_desc(&vd->tx);
 
 	list_del(&vd->node);
+	sdmac->status = DMA_IN_PROGRESS;
 
 	sdma->channel_control[channel].base_bd_ptr = desc->bd_phys;
 	sdma->channel_control[channel].current_bd_ptr = desc->bd_phys;
-- 
2.34.1

