Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449922;
	b=o44TClOeO15PigL4yrbGQ48aKHHqHUoKhPJTThxQSV5SxV+fQ0MWO+cl0G+FiqiewBzo
	 N2Pl4TQtTWJQ5xqoKmdWsrUAiWOMKWh9/NDiJGR9Mxdcy5/0zDErpnhLy2aPYyHpxOd0i
	 9FpQ+9nnNwKGsWfBqJTlXBZ2eMThtlZ4CHWRxvQ196fo+eArwyQO6QhPP0lRKkz5aWR4F
	 gAg5G8BthMvKL8cgcuYP9ifhSBtkJ04m14oPb6d2EqbzUMiKpjv8RD7xQvq0zPQFPK/da
	 p/DyUyD5DOC6N+rvA2+roAwe4+fnWFwcage9R1bFBFytqAkLCvrPO/x4PUvS2rAJb+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449922;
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
	bh=RniLtrPVl80WWNSwLp1+J/CXnHutZ2hHBdAtPqil7HM=;
	b=OxNlo8Boz7D0XinyGK3w6HCeBLl7U3gI22BZZMRgljm4XTd3WxtYY4HUDz+LYWX0Uzza
	 m0u/KazQGVgw56UcUQ8QuC3L+E9SvA0xKaUVdR3VJOP7NOsOtkzCK30s8e2gcebLINqU6
	 mqcH8WMGPaE4owlhG11rvgtAbjquFgg5JKMUdbNo1BXm99zLFZ36d4b5RJaZJom4hopDr
	 XaPm/70/PaZBeTlffV3SZRj9nELzpGDUMYRqsRp4wPTulQ4+qk0ES+zDuCEtgiAuUallA
	 k1EB8CgXBB321NOwn237XnWcW5jIXB6FcJ/rKYcHGz9rD6FY39FmmDpJFn+jdfTCarg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ug6UiYic;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.14
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013014.outbound.protection.outlook.com [40.107.162.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857ED606A327;
	Wed, 16 Dec 2026 19:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 857ED606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ug6UiYic
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vuwKqcwjIK/dS7DNlnqbJ1J4UxxqvOXPcT/+fFUcxxUXS0482IqcIZKtl6klbvGwe2EcQ/M35K9u5gnxUwZ2HiORgzReZZvkxlHHvMDBD144udoFfYDvh3tY5YvDCJigWodqSv5CkdTCQstbhZY89Pc/9YN5A2AdXhF8wFPaQfmX+xalzgqz6yp4KSWTIgMT9YqJSlOBXdGdaFwEtwZ/NpPZa5oxDw+Xuz9XJ3ukvJVXiu7ENQCYgrR7stZQM4DMxvtr8AtTJD49V6ajENG48RUyro3T95xHOrerkn84RvgEsM7+doQE3lqAQdY+ZwuGMXHgzW0s0lOUQHXghnTHEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RniLtrPVl80WWNSwLp1+J/CXnHutZ2hHBdAtPqil7HM=;
 b=bWFA7WDd4FNt65O93Aut/KgYAqKkJBX4ncMeOLJ7ObPwhGsteLQuYVaT87lQmcFX/lQ41AmK/gntoJUgfZK00vxU7GLnm2YYjdScOAIxjz1K4KKCGhW98pPLnsPRw0HWfr5oxdkLmmWlRn8fV1AVyUKq71hMIk0VcfeIHjl/L2F5FHFHeGLce2PmldVTpGZglu4n9M0BqcYAfRdai5Uehl3nCHN+vN5sJ1lDM1tTgcAsiF0FnElVQoPbm5BThwOybdGCU5couAA65zDoCQ0d51KSAYIu3cF17x/W+J6pAWhRr7XkUJ4IYZRG/LXo7ha20BfCb7x1mXiwL2BRNjSREQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RniLtrPVl80WWNSwLp1+J/CXnHutZ2hHBdAtPqil7HM=;
 b=ug6UiYicBQ2eNdbiy9tXTpKz4e3pbLvg/viiqVIDqNeLOkN+l5NbXQR3hPZEgfA5OZsLqwDFOfEoueocTLBcVxQ5l+hqobCd3Nt9tepB79d4NvVT0AQXhm67OKk4xZpt9v8zbMKhYIcv3aGBs2U0a/glsrUsRE4UTRyMi6oOmQKIyUuwLcBrUbCIj5d2SHLcmTVWC2qs6NAQxO3MVGNHo2kQ4oR9XZm9mGk9kTmf8cZlYj3B/FVEi4eW2ciJMXchF6Xyc38Ez/3SjhHgGXYXm6tKO6XEV9Ac+xR93WWPYGNwF4+In1jhond0TTJ7RJGewEEa0IldHIVs8e9BsL7Gjw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GVXPR04MB336369.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 19:38:37 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 19:38:37 +0000
Date: Wed, 16 Dec 2026 13:38:31 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>,
	Maxime Ripard <mripard@kernel.org>,
	Jens Kuske <jenskuske@gmail.com>,
	Jean-Francois Moine <moinejf@free.fr>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	Hongling Zeng <zenghongling@kylinos.cn>,
	Chengfeng Ye <cyeaa@connect.ust.hk>,
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 16/16] dmaengine: sun6i: keep transfer status queries
 local to the channel
Message-ID: <ayLot2aaYbwy5kYF@SMW015318>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
 <20261215-submit-sun6i-dma-lifetime-next-v1-v5-16-71b695390a7b@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-16-71b695390a7b@gmail.com>
X-ClientProxiedBy: CPBP307CA0006.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::16) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GVXPR04MB336369:EE_
X-MS-PublicTrafficType: Email
client-request-id: a75d3385-ec99-463e-9f8d-7bb1493d834d
request-id: d63af6d8-0cf9-44d2-f307-08df5bac2de2
X-MS-Office365-Filtering-Correlation-Id: d63af6d8-0cf9-44d2-f307-08df5bac2de2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|23010399003|366016|11063799006|56012099006|4143699003|22082099003|18002099003|261026140227099003|261102123227099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info:
	jyvT83FJJ+pa77z+3ePBtroByoq4NG4ZCOjMXxY/RM5jpjyYiMajlVkfJtgvxdkPzUbbm7bbm+oqVmNoOE1BL9l81WokiTv/v5GBN1LpeTBPzUEC3ZF3hi8RQytRF4btH2Xj0mfXPRRlIDVvl8v5+S9vg+3t9tj3fdVKzHZnYfGHIc85WoppdZ542IlC24wsvHMxpoFKhx8fShj9qFiyYdLjW6sbi2zXgm5j63l3goTX8NwYDWKRSG/aJbZfCXB0D1AEgDOUI8KC5ThYaCxB+/dQQtG1lHKEZ9y4SpYacfnSM1PFat7AqB2UJS09gE2Fv1xJ1FszstT0kB7fWmaqLyJqoOofsmayDZF18Lct3IrLM3VL2jA0ia40JElZYf+QdmyZJF3xRjftJoHX4KoIRhYqTjhDUwm3gVLyIUvg/WgYN7tPvxGMQ6ps9anXYobq4dWNjY7aqpDFGdasbHEs0qQN6a7S0wG/+zOrz+81YZDN7lG0m+Rx/LqKwAzw+ZPmK3TckN/fsFwq9/S7ojKRJAcRPe1HBErGOdrLa7rGOuSBh5goDH56zippEQ3MqCg/KPcKnRjrId22ZCH2PWMArrbDXrReWu8fe0GpCnkZNp7pF72g4RPXJyAVHjaTtrJApXDFRtOUcwXFI4RxagXXxa0hXfmuwpvVB1KSqWeJDWLjg4FGilMXfQlIWhiyd8HQYUqYlg93sRphGuD2va/8VDJqpm1MUkMNhsXjddaJ08Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261026140227099003)(261102123227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Tv21bfWqdOkNl7xerF7lHPFbGN/hHD1zm0IXPMgvpjpJzrOkvfXMe6Acw5tm?=
 =?us-ascii?Q?XY+lttgm2neGQKH4hMH14K6ayVmG+8hX5BX4LyRA+JP36GgHN/SHXW64amxE?=
 =?us-ascii?Q?oAB43Q+vfqtPddUsR8w+ISjkYzXoHyvjeqY5rJCSVLhRTFeyKFWQgQn0cC36?=
 =?us-ascii?Q?pRYBM222dn0j16G5iFmVy+lzVX9abFhujkY4boOGx6PvNPD32W8VdJjO/C16?=
 =?us-ascii?Q?k3eqxYeyCqxsoiaOx6ZByYRe9qJO7lPgixoFQUaDU98+bAnnQv0Zijv40zJ2?=
 =?us-ascii?Q?VGGtQH7YvFfoRfsiPVvAOuXeIQ6aCjstlNLog6vgW3m8nk6/nIvn+K24zg7u?=
 =?us-ascii?Q?aCS9UwfY7nv9vnoXoir1vqUZlMEGMxFj3lZI8AKmaljzMFvZbXLJc/EqihOo?=
 =?us-ascii?Q?WLMKQzGk/XAbgJKHeZKFgRLRwNHP7cN4dlNqjQVhc0HE4Uluvrsxy6lowJ/t?=
 =?us-ascii?Q?ajz1GTr+1v6GqPgHrvW9JQsLvQuslfOXdOkR2e4/6fZjAVF5khVu/lcKcEdP?=
 =?us-ascii?Q?HnqYhYRAKunoDyjuRQCvj6A0ZyWm3bn/2y3St3EJ0O5W5BrDldwLTWtvhTAb?=
 =?us-ascii?Q?r8PPeKR91DFGVycOb0f6nmu/PLTfltgD4kVhKpTyNLLur+FMeWRhrPvGion5?=
 =?us-ascii?Q?dNYI6wRv37iuTagzIRr/5wEV3Hvz2+Shsc95RMV2f+YEYTaRHZIsYPbQDfO8?=
 =?us-ascii?Q?ZImJ+VRI70gJ2igxqqckP7O6H6sm5ntBOeJRUmZRwk1a2A0bVdqasBOXnd/1?=
 =?us-ascii?Q?iQebVH/Zu8YHhULX11e6wPEWyBBcYKDGUI0XXEm+d7/+oVR11J6facVN8Kic?=
 =?us-ascii?Q?sbI+vRsfxUad7YvnNmteK3BUFp4FrSmQyEKL2GacM99FgNJrt7gYXAcK/7+a?=
 =?us-ascii?Q?FoP4jMi67TXQDv2xu7k6GzwJ/56IC6qCI4ELJgJxPu1bkVRnoaAg6NHYRXr5?=
 =?us-ascii?Q?z3PNc9yKxgdmtP0zAnOt3EY6DKMT0ToIYlL4QaPxjWBco5+L9uVs3tozpze3?=
 =?us-ascii?Q?AsGSh+GORHioDhxNw0DjNeMXdV+TQQ9w+z2bb4J5RqIaBaxP0jl/2fACY/nq?=
 =?us-ascii?Q?btMqOU2DijYbblqHtDkghEiUhixhO1yQLWbEKh4UqT6voUW7pyGil6R9Ok6x?=
 =?us-ascii?Q?MFQ5aeIGLN9/VG0TGijqcXdKlXnxbG4Z8/OuYj7oGEPjSWzmSwBjwEudg352?=
 =?us-ascii?Q?cW5l7ACUeBKiR2anKnqjD39GU8FEt96Ar6DefagjdR+507iM0sRTvabDPS79?=
 =?us-ascii?Q?8B24t2fSA7r7ykaRi/cgKt76OSSRAtLPqkWJIlmOrBHvaH/b31hMwmyqB4N1?=
 =?us-ascii?Q?++AIUMUoyyHtDKbTPVgpssq9Bg0XyWfILyb/pDN66DarsWMAmCMoIhNo3neV?=
 =?us-ascii?Q?PQZ9DlKqjcjZzFegByyLJwA2R6o6DISsbvE8DroUtMeGYJyS1dF1QvXMOnSK?=
 =?us-ascii?Q?1HJhWSiNGD1UMmoK4jwDg/8eWzTIij/L2aQ7Uf6x9fmp6O8QMJAe9Ch6ytP/?=
 =?us-ascii?Q?xxjq9wzsXQmEdzWgbmbAM37HgOOLP5i/1miK0Bpo471tJdogBlfeoluV5Bg6?=
 =?us-ascii?Q?ZT9bnb3cjJj9n2hebBM4iXTsIqYBRep2D4evxdNufX0nsqsiHKUXUsfYclXb?=
 =?us-ascii?Q?ML7Baz4ZNE3KIFTYB/uks5WW7IBWSeiyA0Q9bBa9VlgpdLod1bpuNEpvP7g/?=
 =?us-ascii?Q?PoE4lkYerhtIuQnuLImmdp4SiOFpCXfX1pNWNYuL1PQgQDrCsJzjVONvIBhe?=
 =?us-ascii?Q?mu9HRogbJaKv9umL7jGT74wyArj2kS7etPp+Eudft8y5tXXhCtqE?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d63af6d8-0cf9-44d2-f307-08df5bac2de2
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:38:37.4270
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GkqZnC8Cmh3FHEiUJ/q+BqXP0vbD7uXH9ddkDNVU3AR5AMOKkLOEVKFnVM3y1iFjCfyQACWAsExfsj+t2EJ2QSKDQ3YHHezhPGMlFEzFvFAactg8yXc8AB0iSq4jpT8e
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB336369

On Tue, Dec 15, 2026 at 05:03:15PM -0700, James Hilliard wrote:
> Polling a long scatterlist can delay interrupt handling and starts
> on unrelated physical channels while the driver retries the register
> snapshot or walks the link chain under the controller lock.
>
> Assignment, completion and termination already take both the device
> and virtual channel locks. Take the virtual channel lock when pausing
> as well, in the same order as resume. Holding that lock alone then
> keeps the physical channel and descriptor stable throughout a status
> query and serializes the query with pause and resume.
>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  drivers/dma/sun6i-dma.c | 13 +++++++------
>  1 file changed, 7 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
> index 0f71bba0cc4a..bac82b2bc527 100644
> --- a/drivers/dma/sun6i-dma.c
> +++ b/drivers/dma/sun6i-dma.c
> @@ -219,7 +219,9 @@ struct sun6i_dma_dev {
>  	struct clk		*clk_mbus;
>  	int			irq;
>  	/*
> -	 * Physical channels, pending list and registers; nests outside vc.lock.
> +	 * Physical channel assignment, pending list and shared registers.
> +	 * Nest outside vc.lock when changing ownership or pause state so
> +	 * tx_status can sample its own channel under vc.lock alone.
>  	 * virt-dma also takes vc.lock independently for its lists and cookies.
>  	 */
>  	spinlock_t		lock;
> @@ -957,6 +959,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
>  	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
>
>  	spin_lock_irqsave(&sdev->lock, flags);
> +	spin_lock(&vchan->vc.lock);
>  	vchan->paused = true;
>  	pchan = vchan->phy;
>  	if (pchan) {
> @@ -967,6 +970,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
>  	} else {
>  		list_del_init(&vchan->node);
>  	}
> +	spin_unlock(&vchan->vc.lock);
>  	spin_unlock_irqrestore(&sdev->lock, flags);
>
>  	return 0;
> @@ -1078,15 +1082,13 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
>  					   dma_cookie_t cookie,
>  					   struct dma_tx_state *state)
>  {
> -	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
>  	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
>  	struct sun6i_pchan *pchan;
>  	enum dma_status ret;
>  	unsigned long flags;
>  	size_t bytes;
>
> -	spin_lock_irqsave(&sdev->lock, flags);

why it is safe to drop this lock?

Frank

> -	spin_lock(&vchan->vc.lock);
> +	spin_lock_irqsave(&vchan->vc.lock, flags);
>  	ret = dma_cookie_status(chan, cookie, state);
>  	if (ret == DMA_IN_PROGRESS && vchan->paused)
>  		ret = DMA_PAUSED;
> @@ -1101,8 +1103,7 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
>
>  	dma_set_residue(state, bytes);
>  out:
> -	spin_unlock(&vchan->vc.lock);
> -	spin_unlock_irqrestore(&sdev->lock, flags);
> +	spin_unlock_irqrestore(&vchan->vc.lock, flags);
>
>  	return ret;
>  }
>
> --
> 2.53.0
>
