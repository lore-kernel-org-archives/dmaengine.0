Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796315597;
	b=zXDMLrsZUnEv2H4dG1v3CpRQ7xMiAtP/ae4sRRW58FuIqRufSA4tWCXM2dsDshkyu+UG
	 jetmekqiQ6dgeNJ+JbqsMEP8YCIb2q6YtuXl7Rg1RHi6n0NqtAGjWISvPZYtbRd3x1QB0
	 ZLri4JBdx3sqV3Sz6GkH5IwZlqOP88l4i5bukq5vU3KC+jXssDchQyRPzFj1iomfkl0MU
	 oaLMTvRTkXbLjJKJWkAA9NPCPMWIUDveGUrdMtWEN5vEgV4SKp4qrj9ar2Ybq1mGn6l9D
	 6uA1f9qbCTPnSSSCkvGaslF4c0QTs7Y7KVAnECSUXpvu3FnQRoz/CKavE38kL76bNPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315597;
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
	bh=tZGzRovdRBWYN1+LWArB/Cw9Z5seThutEJcZMFWCtc0=;
	b=R4zsTgFtA1KVeFOsvxRXk9zLaJu86TWWv/f2Pn0Dxn068CpiKidKQh3be/kZz0gVj31a
	 RwmAUvygxixsK1npLoXzAFtWiJr6KR149KqkFjHNV7VgvOZUhoOmt52ei6lnjcWchMP4j
	 LdkvHRIdl9ocCci144rqMEwdm6rowJM/rvWR0ZJi4vTtOKehyQkUHvPIDgZEmQR0+oYYT
	 MJN5eKV4V3RZf7oCKsnQZpkqEr9a1TAs4ElTKMBgczmcjoflYlH92zEhDCSwYywqTeauu
	 hMh5Hgrn/dQyHrCJTlDY9sIGKdElcTFkd7TJGRKCpZ143hKpIoKgTXseB0Yx5QVd9WQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=STaZ4qEN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.1
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011001.outbound.protection.outlook.com [52.101.70.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EED260A2607
	for <dmaengine@vger.kernel.org>; Thu,  3 Dec 2026 16:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EED260A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=STaZ4qEN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d4Rgts6KTSKljd1byq3Lsgxo0MfPJIGzO26w3FGwJqzH57GrfhOP+3q9nimrJc1mS950dSaMHHIPxe5mTU2TSne50ldXOuKyq236HIVCUQLOGgZNRgH+/vX6L7IoT8Znz5i0ZSHHzJvjZ5T7j/thfTFAmKvD5xqK7lEnc8D6gWBAxdwGSH3TmDfGjny/KUz2VqBIfV7shIJprvdXieWWjETa5KCzx0yUTVOW7SvhDVsHmTMb/b914lqsjOpuYTkMSCnlmMJo9f0q10oxjNTuJb1emUZmIxPJdgE0A5T96vhCNxgGwmDj+CBWMhm8VkUeekSgFQ/0sxmgK9AyBuFJuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tZGzRovdRBWYN1+LWArB/Cw9Z5seThutEJcZMFWCtc0=;
 b=k6m2iNPavM8BUlF//RuyBchaV7WBiNuMBWuIa4GkfIq5wNqHy6C9AmW+2vBIFSqaTWfN5wdI8h/m0S4yP5+OYyO900qX8s4TS61+ApAXXkBMB6AA0y2nE9nwfrBVGCAxFLauWVyCT76ouXat1N29jw6v57avP5NgcjuSzfIP/9XEoX4gwzCa3RmhTGGcO2fQACbYMeQF1wzcpyNPq+JTUPE8qmpmpQ1MNAGk8zt+bTuERf1KsmRYX721WzFBn+GWXYZO1MNCmw/wucnLJFdik4xJtbBGmIWuBRgnjEPu2O6023vQyOxnACjspdvGCAby1+LwfEDZvcCgfsin2I0ZgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tZGzRovdRBWYN1+LWArB/Cw9Z5seThutEJcZMFWCtc0=;
 b=STaZ4qENMR/p7snXrBfAAW5pfrIPdQfEoqVnE/QzqY4vQxUn8yk2c8lNSR5fyQF2NHg5uQ8/vjatJoZWQzD5onCHDilxnVLm2x9uQ4M+tSEjRATt8iOeeeBWtf3+faglFfO41NLOAZEdPJMCJMTxlKm700S6ZnFykNUJg8EX+Myl3nN4DkU/3IxjCpfIIfx0Scq+yrjYa67jPqapU6KnTbU8oy2pkuABenUbxkcc0nzWExjjnOGiLHepGgHb6KdVZTjCZMQIizkxX8rDIuvf8jD9qIBXs6cLntZHHE25r2LDyu0/M21onOUrXeJakgeBKR9ukGwLFUtEtINPjsQdyg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MRWPR04MB12356.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 3 Dec
 2026 16:33:13 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 16:33:13 +0000
Date: Thu, 3 Dec 2026 10:33:04 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vireshk@kernel.org, vkoul@kernel.org, miquel.raynal@bootlin.com,
	ilpo.jarvinen@linux.intel.com, andriy.shevchenko@linux.intel.com,
	Frank.Li@kernel.org, dmaengine@vger.kernel.org,
	liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH] dmaengine: dw: dmamux: Unregister the RZ/N1 DMA router
 on removal
Message-ID: <axGZwK_S5bdGRwpO@SMW015318>
References: <20261129094743.1691766-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129094743.1691766-1-202300460064@mail.sdu.edu.cn>
X-ClientProxiedBy: PH8P221CA0015.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:2d8::20) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MRWPR04MB12356:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6441c0f7-c273-4598-b814-ef57eaf0ff3b
request-id: 8655eefc-746c-4abb-5f87-08df515b1ff5
X-MS-Office365-Filtering-Correlation-Id: 8655eefc-746c-4abb-5f87-08df515b1ff5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|19092799006|366016|56012099006|10067099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261026140227099003|11063799006|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	8ZOmWAHQazkofJVtBuOo7sVBLtwrjxSTDYANfe6lIrvId7oY8wsDEELIPUSyHqNATPH9304RVdiVSd+RXNdttSeSt/rNXDdKdzeFwgWiWVD8L/413C6ECRcgm7ya3IU0ZLHpD8mhwRdgoHz0RTxefs87mky9NEvnqGyMKURVR3aIzC9x1erM4oI2szJezkiDh6m/eNJLGE8AkaaFayW6MZoQ0OkdOaoCODwZMKycVxHmB7Dqf+VTjUjpQ8k6ptZWXe2uhBh36YmSuY9PD0GxvROsnbZimMeATFvLcaWYaTBSLVnbs37QLIIrZapS+46egxD7f1ltnVT+mo7C6FIohFH89SX1UDDFykLyXnkyd49Pvjyv2f4od+m/2xbhrf8RslwJ4/1a92IQzCHAnP+jSOfsg+ne+EWBltq9RWQ0PlJ4UVIfr5+VOZ2UwBPwqkww+9rlE+5jn9krtRdKZ2Afjsvhk9fs7wUfx9hgfoGTZ9V6G2evr6mIm5IcXkQ3rpMgpgo9OiBWOKIRS0+AHmvjP9tVnwTjXr7RCvWavNzcpPay4E8/cK812Jmk46BPab4aFwqvh/uWTQMfNoguNvt/mUEJw6AXMmQd3aiqrwlgOMQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(19092799006)(366016)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026140227099003)(11063799006)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cg2Akd9x7jgJKhS2A9yii1JyoYVeSe6EfrArMqb/qeVoHufJCYV0lVuiWAI5?=
 =?us-ascii?Q?5hcEqj3OZmffvg3ZWFXw/4a5T8m5xs/9DidUsUwVUJacbyM+mdg7ViQPELIM?=
 =?us-ascii?Q?2b/h4ajiT0USuw+CTItcIW+2kUkD5ESuTosC54nkazIRrU+TjxcWcahh0z/E?=
 =?us-ascii?Q?ZzGJznLROkTMM8zE9Wvy+ijrSMU0dyqveiOFbKSOLXOmQmrZbhMBeru0bQ2/?=
 =?us-ascii?Q?j5tvV2qq/pm4PDJ7FRX4SQWLIel0M2pcgju5k4tzapLMghez3kgZ0rL9pjIi?=
 =?us-ascii?Q?LTA5e04gBNU7EtIIoJzJ3BNbmRjqK6cQZNdhpnaYBBnVvfEXmqmDirhh+EMK?=
 =?us-ascii?Q?krxvo/GfrikSmDbzqNlZPmoPmQU7wgsn9HB7I8lAxmJagc06JttcXMIyrqIa?=
 =?us-ascii?Q?TvaSS3IVDkpZvmZHbR1quiA1q5OuDgD4SnMslYZEdJHO5biefAD34+aqhGbl?=
 =?us-ascii?Q?b6JOiSoN/aNVhSgQhV0GD2N7cZG2ZftmRP3WiKfsieCuHITRaKkizc3En0yz?=
 =?us-ascii?Q?dyH6De6W7BUEZS5A7WzdqQro6hQjAt0nKw3kVf8NAzbQw9IqPsYv8izeB5SC?=
 =?us-ascii?Q?ZfGPOcJP/sGm3GxGFaQbaedZl7f91IzuJ1h/3/u32Sy3SgABkufGVrw3VbTO?=
 =?us-ascii?Q?CZnwc8SVm+fzylJdVlFfF1kASTsPpqauc6hDzgM6zGJ4r6DFmjDbj+2P5EAz?=
 =?us-ascii?Q?XdMWN2aEZxMqZOvxqYTg078ed/CQykU0NhixiSXMAha1zuPqgrFphfEalFqn?=
 =?us-ascii?Q?kTHBIScxDw2YsyrRp/StWO6YnVT0CUjVuMWJmOUPh8BP9LAnrNoQZaAmp2zR?=
 =?us-ascii?Q?g6vyUbHw3hv5LWLzknoe7OWwaIVQPMwYaPt5JlWp6QQ8UCe1IS621QmQfuMo?=
 =?us-ascii?Q?gwOCr/l/fNXKx8m2BIaBlG3HA+H++OfsIe/XyQHSnG1R927UHLvjyUQI1k1B?=
 =?us-ascii?Q?kPRqxw9h5iUJJ1TYjhGDxjXWd2rTu8566KK6/0nXIonBFdTt1Pg0b/98RlRr?=
 =?us-ascii?Q?nq8hDbE6ChJd0pW1Odz7k3VHb4fP9dkzkzRMbW/rwuhOQGRXt3vqcJRqfeUP?=
 =?us-ascii?Q?KVlz5uckeeKYOJu2GMJP6Be8sHO9sXy9FgaJ4RJSF9fnr1bdCYDqPIL/LpJf?=
 =?us-ascii?Q?LwLuhCXi8Ba5oi7Ile+CCAWY7Pwir3nRJG0lSQ/6B22vJd+iqqhF4QIvwDkG?=
 =?us-ascii?Q?HMHjmAzGSczduU7jXGOWzaEYKx6N09wskwograYDZP62qE9iM6P7NyN3uL2h?=
 =?us-ascii?Q?dZhd9kTA3hOq+zbODA0kjBeJSlKzKcd0IlNu4UoyYVD9QE7RVFbTOjf1RviJ?=
 =?us-ascii?Q?oJQoj5JquIvVgpjapk1vIHZQ4NVqKODtCzoUEc86x/RIYBhudCOgAGqeRTmj?=
 =?us-ascii?Q?132U+PEac9dNraq6Yex+txbd4iwTQedmP4SEx89kehgv/kHayHUdiRBZeFim?=
 =?us-ascii?Q?80xETN4CfL/+8tpGlZdK8O+4Asp1PS5tIZ94gBx08uxtzBIZzpCq6FfL4jVt?=
 =?us-ascii?Q?HBBjP+Sjs9qj7lpvd+v/Yte6SbhlySTWgQdC7jH51K8Hvs3/mOkkWnm7J99h?=
 =?us-ascii?Q?xQM6nXj7GgG1pfZp3nJnPDAZ+p83FhZ08pESN1XO/KceVfz5XRCBHAOIlu2g?=
 =?us-ascii?Q?dqHByi8dv6qzBrEqqrHeuOPaKe60xMuho9wQ0lktaus/SqIn1PaWiOphC3tW?=
 =?us-ascii?Q?3CYywzz49qY0QV7ZU70Xd1wgrLbz6DeIk74HibMg6n77sqGaNBZWwvZD4ZQv?=
 =?us-ascii?Q?4yrFxJ0AhPTOwwn0LEKrngtNvPM17CaBFGO3OeQUooJqxtxPRmky?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8655eefc-746c-4abb-5f87-08df515b1ff5
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:33:13.2027
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 94uwouvkMqI4GvyvY/XVByLfwU9nuDxV83t2UTbd8w/5ZQEUPRYQq3XKyMkM+DbwAurQNt1zk60lJWsLtkcQ2WFP98DIW00+L3WYkLFw/87Ugzbp7uh1dpbRorJt5UO7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR04MB12356

On Sun, Nov 29, 2026 at 05:47:43PM +0800, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> The RZ/N1 driver leaves its router in the OF DMA registry when the
> device is unbound. Unregister the router before devres releases the
> router data.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 134d9c52fca2 ("dmaengine: dw: dmamux: Introduce RZN1 DMA router support")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---

Can you combine all your of_dma_router patches to prevous serial

https://patchwork.kernel.org/project/linux-dmaengine/patch/20261127110400.379397-2-202300460064@mail.sdu.edu.cn/

And use devm_of_dma_router_register()

Frank

>  drivers/dma/dw/rzn1-dmamux.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/dma/dw/rzn1-dmamux.c b/drivers/dma/dw/rzn1-dmamux.c
> index ddcd111d57ee..a2b106eb27d5 100644
> --- a/drivers/dma/dw/rzn1-dmamux.c
> +++ b/drivers/dma/dw/rzn1-dmamux.c
> @@ -149,6 +149,11 @@ static int rzn1_dmamux_probe(struct platform_device *pdev)
>  				      &dmamux->dmarouter);
>  }
>
> +static void rzn1_dmamux_remove(struct platform_device *pdev)
> +{
> +	of_dma_router_free(pdev->dev.of_node);
> +}
> +
>  static const struct of_device_id rzn1_dmamux_match[] = {
>  	{ .compatible = "renesas,rzn1-dmamux" },
>  	{}
> @@ -161,6 +166,7 @@ static struct platform_driver rzn1_dmamux_driver = {
>  		.of_match_table = rzn1_dmamux_match,
>  	},
>  	.probe	= rzn1_dmamux_probe,
> +	.remove	= rzn1_dmamux_remove,
>  };
>  module_platform_driver(rzn1_dmamux_driver);
>
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.43.0
>
