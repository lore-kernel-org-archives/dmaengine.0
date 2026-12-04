Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796406891;
	b=lDGNlpTDVm0mPONYoB4w/nKrp/bGt7fzDYZFkJ8PEVi/SqmIYlRoYpmoFBjg98yzCmwI
	 jjf0BQcuVpeyytJVWrJ0ZH/EMFKp+3mN4U37taiICDo+O+NKfN48eE0K80hyJ1hjFzgRN
	 5a0n0AqzDKng38IBuE7aPazVW8UUKPUwgZclU/JcQLIHX+jt1V4wZTWChQ4NHoxzj/4gO
	 97PCUH67PydFwZNWkZP8VpEUg0tYiU0ZSvid+zUrb9MugakacV/b5mtj+WH3ihJtMY0Fx
	 pcnt8kp+m6H3zi+96tn3Zyy2yjiaDjK/6G7yw8mp3Rdg8SMZOR1vkDFommz/+aLdVFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406891;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=n757CFm8gxq3HGWBMxAHu9h8jKBYwV5DhWGpBckXiAY=;
	b=GcZUqezci7JjvMMGxbM9KgJmMxcaaQK3ENlGN49fiA2u9aCd/r+oKVbw/x7coxP9C3yr
	 evm1BsdHsH/3LVIlYAuPLsOK31OGxC9L4dHxwLXLWjC+3+KeCzULdzFQF+B19lIqJ/NjE
	 1YwmDwl/c+kVI76PXTnivOHlAToyxAe5hT3SV4rg13czv7tfNMf3C38suo2p+qInYivdN
	 NZx02ITE/EUhwXQa41pcaM9KloXxCRCsRYXCW1X4nwDV3/CxBl+xWBFj01WnWHD6dqvUO
	 bbpyS9SZiAkHoWPlC9/pGTisZgy8b5MqahgrztA94zeRJuGLTP/AE0hPYsDlE/xNxKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CnScj3Ai;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.34
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011034.outbound.protection.outlook.com [40.107.130.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95FC606A322;
	Fri,  4 Dec 2026 17:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E95FC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CnScj3Ai
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vay6S2L/Fb35X+MrfuIzwup1Anw3pklt9qhTKuvADEkJ4fzDZgvkejfmIG7XZS5kD6l97t4K6S5KWvXeHMNXO5vvMqH3fAwxYVQOtiQTtYSejUdToBSAjRVYuOnjgOhUct5yHj/qZkcrkc/hioj5xnd7xVPmCspGxz76YtHDgzHpN/Krt1ASHdgQoK0gF2eVOBEJ7QmrrSVsPqYQamDgdrA9yZEHhYeDOQ828j8oqgLniLPEpTVHajC6nZxjJc8SIldIMhRpNTUOo7obfmQakRTikBwbenmwG1jVI0EV/IRpiNJgc3IcofgQeDNRTDB75NdvKeXiY9R6MsvMd2120A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n757CFm8gxq3HGWBMxAHu9h8jKBYwV5DhWGpBckXiAY=;
 b=cBQvbyTxPolPM6ZMIkLZaTOVjOup6Q0dmL6WHIg1qJzuOWTov7ht0rw1ZCxMKQUQkPqMgmoGFuvttAYq7wKNXcqQAcw7qeyFBcL51urbs+GCdEqyzjA/ho97XgII2TP2Ohvc5huzA3BDvtQsGt6LR+WZexJYfOmPyWYAxDLJjQnfLsPtnHNNyGk3yqT4N2BG2pKSk1EO8Mq4zvGTKh6l/TCkh8ri2AoMs4a9IH5bELCnxBdH09tnByqpGTgBIxY8FtwPzjdryim8xeEAYJ9qF/8kS/ZxDUFKjrwUTmP4cMMuoQvjXRA7MXEppxQmYXBK0sHVrm9rYqZnEgGClMEg8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n757CFm8gxq3HGWBMxAHu9h8jKBYwV5DhWGpBckXiAY=;
 b=CnScj3Aid70vbAJiGOo4sHA9J5NUJutpwuOQXEqzRSMzlwyN0MZDnF1rVZtCZsBQzGHlG3mGi/3aZlkTNoTxqR+wsrR5SuP2J0pNCCkSMhoZ5fsot354j6zs0UXhbnR8oEw9CmhIdM/cn285r3RVBKhGU+qG2GZa9fkcI+Srb6Y+CiG0hUBY7KF7OZv39T+kW0T/fRkeD4SiaXTrvsnsygH6rvv58njXVyXO53kaaoxUw6NjUXMrGLDToiWJMHqshZkQpYQroB9HHO/tjibvUV93CJSCO4bzNkDv7bWRxFjf5lCBl/ZvAFZF4u0itK9aNk3X5vMPpnk6kEI5eC99QA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA3PR04MB11179.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 4 Dec
 2026 17:54:48 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 17:54:48 +0000
Date: Fri, 4 Dec 2026 11:54:40 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, dmaengine@vger.kernel.org,
	robh@kernel.org, saravanak@kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 1/7] dmaengine: of: Add managed DMA router registration
Message-ID: <axL-YITkaZ3VOz_J@SMW015318>
References: <20261204121630.1720746-1-202300460064@mail.sdu.edu.cn>
 <20261204121630.1720746-2-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204121630.1720746-2-202300460064@mail.sdu.edu.cn>
X-ClientProxiedBy: CPBP307CA0002.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::14) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA3PR04MB11179:EE_
X-MS-PublicTrafficType: Email
client-request-id: b633fa82-3a06-4a89-b095-7239268f32cd
request-id: b95db40f-5bcc-4f52-b6d2-08df522faff3
X-MS-Office365-Filtering-Correlation-Id: b95db40f-5bcc-4f52-b6d2-08df522faff3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|376014|366016|23010399003|4143699003|11063799006|18002099003|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261022075727099003|261009223027099003|261102123227099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	unxrFqZPuauxfBkDAeWhIJ3rxudsUVdM+n+O5vr45SmyLi+FNaK4WJSVnHg7xFPtUMEEFMrwojj4YBavrU5kvqZXAxO0xYUedwYzTlneijbAUOEw7rFIRLTdwaPeeCIbEj+19T0dY78knfEtut867uAu53HYpm0gsGKI9YxnGFRZp36QWfIdo0sTl9etMmIq+dH8KSLzWTzMvHFCpC8Pvgl9rAKv68VAfmLy/O8rsKsGEpzxioaEwoEGDKTMbxqCv4QNpyENnQYcCWf5WSQ7DE6pnylk0I852PEFV245BbGaLd5qfL7CnUxQX/rT1OqBTDcjQ4lOaBR0G7/ZkqZDILwmQPW009jvUiPJqIdr9+6dtEo+3FU3STyumWYKQfzVfmTwnWNcIg8av42RMTp+GJu+ydQsOzgTFt+6kQC9MhngA2DNDtuTM8Xa9dFltvuiwda5fIBqRM86lxjY2jCfqMZ95XXkQAzXZOwXciPtsIEls1fPzrsFDU9TwPTbAWs3QqNOvFEPQrX+AUP7xLUb7OjXJYH+B6s1Hg440hWuG7xwdtVyBWLS3UfRWEgxaqo7FrLIB+pyHeHGkMU2Kw2UojXKv6qhnCX9WGBPaE10sk9Xz3J6P6aRR44NU7uH/jq9JgzMU6n9FjvOnoxydX+OVJ46DMItLQZzvO0Zw64oCG4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(366016)(23010399003)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022075727099003)(261009223027099003)(261102123227099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bAoMdL/zv/yoMR7KNGuKnZ9NC3kb/IScdNQqRXg1r5SK/rkrVG8VU4Dm1q7N?=
 =?us-ascii?Q?/pkLggqIewGbM9oh8xXMOm67FAIpASS+/VvNbL5fKPZXZpHX7lnuu+tFFi83?=
 =?us-ascii?Q?pQyPoTh/p2pz+OIJtAYEwyKzhMOLNdSevd4ADh5UABqHPcxOBI1SqaUUZH2d?=
 =?us-ascii?Q?jzp8tGh3Qtv1oDE2lg2RQZPyA5HUILhUJZG39hMt4PAVeh6fTl1fKc0UVnQZ?=
 =?us-ascii?Q?7SveqBcVTf9ySPdoFL2sOYFt65PpZzmnDbIrsxc913BXHwELjXUl4aMfsMmw?=
 =?us-ascii?Q?5peDFLh2IYFK35nq4S5txDjdFyXIJzDHydBN+E77jcRdypcJesRrGdZjmZbo?=
 =?us-ascii?Q?avrbXxvOPwj0UNt6XuusDpaG9+02giH4u3x5FxJI6orbGoOBa3MxPcw53XkV?=
 =?us-ascii?Q?wxKOlAMdUMw1QYted174DqieK5D1tErXo1gLOQFZCuRj53bozuFGobopjpnu?=
 =?us-ascii?Q?BpEibRbGzd0O9n3l/OYkEFJv/qSU40CGIRBS+wJGRDNhX7U7Sva6B+Rbxl+v?=
 =?us-ascii?Q?+me2invQwN5qjWNvFMtDWX70mPidoVqxXuWLZ4hxwtw0Pu8fU2hP90l3M1G4?=
 =?us-ascii?Q?z3x7kk5PRCxlb0r12xZxCPBDkkAR8vmfWWHrBI5fJZ1oC0tSzyRPJkyH78Tg?=
 =?us-ascii?Q?vJj8f1mTuP0QuR49rdA3Qi1v/iimhVqLS6Mf0Zizd5lf2Nsp0iDm9aTCKjRR?=
 =?us-ascii?Q?JZxg5nBWCKia/3IENWMlEuDnW/s2QkoF563MU8QAaVjHPCLpf9dftRcJWrBN?=
 =?us-ascii?Q?LSPD5WM/sk3jSCV6pW7l3DKdwEKbgeK7tFjejSjTchFQ+yL9Oj0/URqZ0Xds?=
 =?us-ascii?Q?q8wAwukwTEbVdZEcxrIa2awTm22Gj/Yi65I85XV3CJgrqDt/z+c7q7iYCntc?=
 =?us-ascii?Q?ZvWX5LluwNk+tLGJwraB0j3sMIR/pxvyFjYbGSZsEFd/4cGnU25DbmdBDH1O?=
 =?us-ascii?Q?H3tO4BtU6jVfVcaSjeTeX+ZbflZIvnA/q2kElnRpYGERnP409XdLUQrObKY1?=
 =?us-ascii?Q?8bCtCPZBwiwuYx/6X45w1UrcZQOxaAZqz+Fy7ps+cMp+Zfuo8swchPwiYQCM?=
 =?us-ascii?Q?KsntCj9jlJ7hbbFt7Yu5imGs3OEHTF2mDlc1AYlBHZl4tBI204FvZ8QP1rzn?=
 =?us-ascii?Q?lvVokoCcusYAFcWWtZdc8LIUCrG3EK/BcAKYWi6//sMllIlVcGJr0o29gEvB?=
 =?us-ascii?Q?WYcEiDScFiVOASMmzA+QxEj1OkrEiqHGgPiOwYEkMN1c1o8TM1V/JFFrguSX?=
 =?us-ascii?Q?aaJuvvgsmcRMjLiCzS3/lIkE+0atHx5ffQTVeWtlUavbPMVjPGYHeM8GQXHH?=
 =?us-ascii?Q?rRD4Hn3qCTdoCsr1Sk/mHZ5YA/gQh2L4hIC/H8ak0gaEFJ9WDxEQDPCaw624?=
 =?us-ascii?Q?9CC2uJKEsLM1bzHnlLMMVkSOWHXCjBHrQVheWuqZyiui2xhk5RHXEfNK49+8?=
 =?us-ascii?Q?toMblmJFpy4C5WNsSZ5KwXoL7RSPF1mxGhD5kxSXVujdW0iCHNP8GbiZOQ8p?=
 =?us-ascii?Q?3EtJ+wj3cecsImTPUClkafplzmDSVEPSpxLEKKuYECEDEJNcYKi0cdkSrZsx?=
 =?us-ascii?Q?IryMSa9wYHxcSboZGsCqFBjHIEPN3DioHzqfrcVSsgXS9UXtUh0mE/AMphWX?=
 =?us-ascii?Q?NUYBTPEaMNAVS2g3ebh1KEqzndqVOIJxTnLYLubPJXybcP5SuZfIUOmyr/pH?=
 =?us-ascii?Q?YiOWHvrAGJaAk61KVQCDgh2DKEu78IOb4+9K1AyP9YOXPdwNz1kwmBZG+AHW?=
 =?us-ascii?Q?yfndm+5CZRm+pr+Wci1FWIDjNAKOnmlKxE2rc6JSpgPscJTosT5q?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b95db40f-5bcc-4f52-b6d2-08df522faff3
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:54:48.1138
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sfVmOxyjH9Sf2ZO/IZCV6/EjUtwjNRbIlGXi7pAvdRmB4HuEJGkYm+NaHShuPky6Do84ap+0T3I+DSsTYL+tOG2l4f3miFSXUUmc2fuPV5xw2xd0dXqShyMV5DkcVZDd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA3PR04MB11179

On Fri, Dec 04, 2026 at 08:16:24PM +0800, Tian Xuechen wrote:
> Add devm_of_dma_router_register() to unregister an OF DMA router
> when its device is detached. Reuse the controller release action
> because controllers and routers share the same registry.
>
> Install the release action before publishing the router so allocating
> the action cannot fail after publication. If router registration
> fails, remove the unused action.
>
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---

I remember I reviewed this patch. Did you missed my review tags.

And also missed Vladimir Zapolskiy's review tags.

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  include/linux/of_dma.h | 28 ++++++++++++++++++++++++++++
>  1 file changed, 28 insertions(+)
>
> diff --git a/include/linux/of_dma.h b/include/linux/of_dma.h
> index 16b08234d..df200c0cb 100644
> --- a/include/linux/of_dma.h
> +++ b/include/linux/of_dma.h
> @@ -64,6 +64,25 @@ extern int of_dma_router_register(struct device_node *np,
>  		struct dma_router *dma_router);
>  #define of_dma_router_free of_dma_controller_free
>
> +static inline int
> +devm_of_dma_router_register(struct device *dev, struct device_node *np,
> +			    void *(*of_dma_route_allocate)
> +			    (struct of_phandle_args *, struct of_dma *),
> +			    struct dma_router *dma_router)
> +{
> +	int ret;
> +
> +	ret = devm_add_action(dev, __of_dma_controller_free, np);
> +	if (ret)
> +		return ret;
> +
> +	ret = of_dma_router_register(np, of_dma_route_allocate, dma_router);
> +	if (ret)
> +		devm_remove_action(dev, __of_dma_controller_free, np);
> +
> +	return ret;
> +}
> +
>  extern struct dma_chan *of_dma_request_slave_channel(struct device_node *np,
>  						     const char *name);
>  extern struct dma_chan *of_dma_simple_xlate(struct of_phandle_args *dma_spec,
> @@ -103,6 +122,15 @@ static inline int of_dma_router_register(struct device_node *np,
>
>  #define of_dma_router_free of_dma_controller_free
>
> +static inline int
> +devm_of_dma_router_register(struct device *dev, struct device_node *np,
> +			    void *(*of_dma_route_allocate)
> +			    (struct of_phandle_args *, struct of_dma *),
> +			    struct dma_router *dma_router)
> +{
> +	return -ENODEV;
> +}
> +
>  static inline struct dma_chan *of_dma_request_slave_channel(struct device_node *np,
>  						     const char *name)
>  {
