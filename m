Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796406937;
	b=UaFM07J4ASU36cEo5W+WkVypCYQxFqFohUqdZYixqjvBLhpt7N6lMAhhcEf+zuFil+wK
	 SHB/i1RPanBoIKmohvM00Mb/mWwJSyWNFtjCjMj7acS+wQpL08fpuow6LX4Y+j4mcXpC9
	 S+cBcCJmwj4yI7/gpWc+IQVVT0iNqT7n/7FqHFd2l+I/5HIN5v2Jo9/2EW3Iw/YKeT30b
	 iT2Yra+73jzRIQP6RnqHXR0cqoqZvi07LgBz1SsQoKqU5VKucOA3EJiEWkIl8mfR/MPnV
	 tECTnMIa8y1/plreUgC2NCdGo1zpRR/UmHdVAsJBpxhaUUlFdv2tBB0VHQjDO08+y6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406937;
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
	bh=AcIR8Jmj+tAkZ2+PFiH4aHqjekTPhN/FR+rO+/CWRdY=;
	b=hs0zTtqOQAEEWc16MIYZLcJokgdGb8XIDcO46v9yct06/rq82vhz5ifhPzZEuDu+JgpT
	 Ei7T/Xv/dpGrFUg+JvyXrnBZ2wgGRa4xxmLMW1gOYqAyZKqmLuidG5K2XIpvoD25ZQIZx
	 6hHNVUSXTp1kd+ic6Trdy2RG2xb2vn9DL5Mv7EIxp3AmBdPO/ZKfpntuzZc2LWznIXAb+
	 IRxrGhOd4JYF+UuFZHz0gxuvIKkr0zz4+1IZFarA9mYY4mnN6Ib+aZlEqRdknqbV4lSzt
	 263dPtC1vbfGqP2YjxEvP0dvk4Pf8QxGrDnLrDinN2fPWUY48NzTe+09LHm660hfGnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=t0+MvWac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.33
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011033.outbound.protection.outlook.com [52.101.70.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE66606A322
	for <dmaengine@vger.kernel.org>; Fri,  4 Dec 2026 17:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE66606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=t0+MvWac
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k3lup27G7PhvO+PL1O8lF7EOhjPm5qBvK2WpSD4UPY1E7i4slVly/EcZG8lpg93ghobUo88Nq+vsvkeYm7pt6N5at53evfUlDfNHXYRK83+wFPSqToDEflMixEnxKwulkMTKCbpUpgU3Q92MTFMIRzjZDZq0jnPysbcLYJyjhPeTDcDUzX/dJrCQJcSGoONp0InIiTDCsq7D5tmwfT3rV4fXIxlxw3NLjtI1qxS+H/XbYMrS/brz/9SyVreREpCVsfoPE3BVFcvjV0lUe8LKBSAKi71pXQGQFie9iSIo8gca6fp1RGWAKVKXQ0Eh1l5i4BnoG00hNhMZnPh0Zdiisg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AcIR8Jmj+tAkZ2+PFiH4aHqjekTPhN/FR+rO+/CWRdY=;
 b=D14MxVMa6oqGpJauO8ffzpJZTWVrHnMG5KCpNmb+ohdcmCvbxnd1kLAxg/A5VXNdPhT/CqSRJu0B8MAAsh1SR4Pk+fmwdS5Hy/ML+DhOK9XG35W1acSmRxzEnfyk+5NBwv2riFL92tBIsnn+XxI2qIt2/Jv+t68QjBR2mKXP41q0fzpyL5kuCA7P706dPBdp/DTvrp0CkeRdHzxXvpJqYfryFX3KjjolHcN1CBkV7ofCxEqkErjkOONrvPOSLIeyeH4KBmhTTOuCrLWsZPw9kFwv9txdXOfNkZFx3K8bOCmGtb6KtQqxwcTdrHjb42MngLAM31aMZOsRhqMQwg6TJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AcIR8Jmj+tAkZ2+PFiH4aHqjekTPhN/FR+rO+/CWRdY=;
 b=t0+MvWacWYYD0aAqdEmclUVfEqtW/CntJzgHYLIJGKrsKJsLK42JRl4WRkWrqeAvqJzJWTKg6vvYyBDiqfScyFHLFFrHSY5mHlWd2b5JyrTsOOKOyxuw7GZQM5Gze3ZRlF/0cJCgqTHexvE9qKc5zMu6uQnYErSkPtRZfkzwb7z1j7rkVn4azEc2O3tQhIoLhLNPml9qif0nB2eIh3cuoy4pfN2GcARETjW8epdXH4MJNWuaTUbLO/AYbryXIIPbquETfeXYc9k1xXVwpVDIRojq2XLflyHCg6Qx+rVUTjWiHOFjFHKfY2KCcL5r09RJ8vIH8n25JzUByhTRF6OoBg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8927.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 4 Dec 2026
 17:55:33 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 17:55:33 +0000
Date: Fri, 4 Dec 2026 11:55:26 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, dmaengine@vger.kernel.org,
	vireshk@kernel.org, andriy.shevchenko@linux.intel.com,
	ilpo.jarvinen@linux.intel.com, miquel.raynal@bootlin.com
Subject: Re: [PATCH v3 4/7] dmaengine: dw: dmamux: Use managed DMA router
 registration
Message-ID: <axL-joS_lMuMXrU4@SMW015318>
References: <20261204121630.1720746-1-202300460064@mail.sdu.edu.cn>
 <20261204121630.1720746-5-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204121630.1720746-5-202300460064@mail.sdu.edu.cn>
X-ClientProxiedBy: CPBP307CA0018.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8927:EE_
X-MS-PublicTrafficType: Email
client-request-id: 33f45ede-fdc8-42e2-9b07-983da424ddc4
request-id: f0384a75-f9f0-4f5a-cd2e-08df522fcaee
X-MS-Office365-Filtering-Correlation-Id: f0384a75-f9f0-4f5a-cd2e-08df522fcaee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261009223027099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	bmtClUfhLKNhMdymYkhoqYjw3cLMcwhQrvJV3hEccZfUTcFv3U2RT0P76UUwXW+NIE0xkhJdZ0495TU5vqtgTF2EF00Axca6Ka9F6PjPUwpMQOff1vS6h5Xw7HYqoGxPa0eBEz6ayGOoRvR9s1TGyRN2+HYvANxhVH9DtRuvhDfnwTw0BOdm//9KHO59fmSpVOgeQIb4SR1LUp3JbmM9+gVOZXjOSiv8t2emaDBM7cn5PkLzQrxzSjW/EDs2EUyu8WDPGpHgSAWMofzQY91UAhDaGRCqS7crqTSP2z0LHyrek4J/cxxmzIbfyRkXh5evBfH2McwfdMp+fxpr3cV+Zpy6XPLzn/q66dNlX0M3fD7Pdegx5hYay5tGYGaLKjif7SjC3DmLeC6eLtKS7g6tRnSX1VbPmtcE2jDTmzP25kOKdl9YmZobNi8qogL3PyJgbiL8/AXFVgprO4BBVCebk2kzVj1GkaB8WttP4cJYoJOpFiRW61SBg36cqEHxPgh6WTeI552Ndh+/PXfvnvFWH2Yz6vNrBbatXLnpSfkPEEGvkmJWprWcnwWpiFqIOJMxDXrmbgZzNrh+htYOExsZbFKWQfzvGHii52Uk9YlzXpvvGT6gnkXuIzNwi0QsYawRePdDo69a8rFxSqrcpP26Xf3PTesCRjF6USPSq33xWLQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qHr5WbEJefY2syGndqmcJrhbzBQ5dHYx496cSeLuvmNhbmqPQ2lm14j4ZcKI?=
 =?us-ascii?Q?1aI7+3EdY+jC55WkcCaLvX5MRpWUKcoRWIYj+t4XNVPSnIEWDcQMCkVhfZti?=
 =?us-ascii?Q?gWZzfcXNvOMwPzNVxURlKq1KmxSTQ3es5k8KcxplItn7ou5vPqR7VZyi5K3O?=
 =?us-ascii?Q?1lXukI/rr9zIsbSPllH+GoiX3mdNSkHASj056K+PfCqR8R2SmL5UxjgqOb4Y?=
 =?us-ascii?Q?Tr5+YYtzYWsbz9J1Nh5ppQg+8CZJQ3voXEn+vSwHa20Dr8WxihczhTea+ZAU?=
 =?us-ascii?Q?DPUSQ/1GwuUBA/V1YVcZ4DNDn7sd3DZhJFb96WmA+o4yDmq5mVxdmzuhKdia?=
 =?us-ascii?Q?lSnUN8WjE2S+4hmQfJZsgb3+HwNyt8in2HXgbyAtzAb9hc0+1YD5A8wOXTZ7?=
 =?us-ascii?Q?frdPyZqbv/SmZV9HoMfYlDEBU5oIXcf4V9hXB52SYTweMkyi83x8dMLzfejm?=
 =?us-ascii?Q?gbuD3owwnm4Y73zlD86pVIzRT+0lBz9Cqw8HgVUztAMz/b+7YRBfA6JcIbMN?=
 =?us-ascii?Q?YNDxKAm33osyQLQbsLQD8SYYauWJ4SsO0d0xItzjNrAmjdGCnaZpPj2CT1wa?=
 =?us-ascii?Q?1diGBkwklRJZuHMOF6EW+qner6IIRVW69y8IaUWvRPemoSFzWnve0t+pQw+8?=
 =?us-ascii?Q?pKDvauJOVDlxmhZWwiWdJ+mha/B6xPQOOBDo8HCXt4fjXDRtbzqUklrdHm7H?=
 =?us-ascii?Q?PuLIffrFt98oVzPjCdR8woQxkloJxnuL1aSaclIE6akDVJ35czMAPkeWk53t?=
 =?us-ascii?Q?b70fsQ3OJwnA8Vg/IuiSEiZBvcrPQIPakKlzboVOx6nBM8Kgt1vNGcH695+X?=
 =?us-ascii?Q?6UsknODnUDNpk2XFsalc+iYpRSfPFvCxEeFdexE3IFVgorzQpcLPgLQ3GIZ+?=
 =?us-ascii?Q?b+JBu1uQmbFIoprIPU6zqXvhT20F9X58FbxHzsNCsABBedtLdQRI4yeCDnJj?=
 =?us-ascii?Q?g1PbL83Fx71GQ+9D9cWL54uVbCoeWyJn1DhkXP+pzOBD3c20n9V7humYLDtL?=
 =?us-ascii?Q?rieopxw8YBbh/hP+VHSqhmAy+MmsglZZFjUG6Wgukn6oXAz+WXfHj2slCTGk?=
 =?us-ascii?Q?KIM0PPmpaEOKPfWwGVO8w2z0Ebf/AcUyqoe2VsT8GqTC1ZDBRq4gkdascHjl?=
 =?us-ascii?Q?E1TcRBUQpvkZhI3+XufL3XC6p2EwMSeYpP/j/rlxZtB7lrOyTHde6jFbjaM7?=
 =?us-ascii?Q?LizvMyoOmPr6PZrunr7dlbWrcdTPGb89Xp+KOVLbJmp3eBqdgRM8pXUcAqt/?=
 =?us-ascii?Q?wrhArmC8yIgYNPpobf3RE/Ft16yxWFRil0nk+ody1SVrGAiIQOQwiua8SKek?=
 =?us-ascii?Q?JkQUrD38RN2UJagix1DXRQm99bDGsqKcYI28Hn8dLUA0nl5UtaSHaG4W9RjP?=
 =?us-ascii?Q?y9Ak224uHO8keL1jLU6OrZb6lmGzoh6SvPQHTfU3L0mFSnr8LdGLa0RaWYvP?=
 =?us-ascii?Q?ZTvtI52FIyAhhb5BA3RlzP0fYzFrFVto4v687rT3pKxBQhFJ2JQkcF+n6qjC?=
 =?us-ascii?Q?/O2N/LEe0Ip4f983o1Mnhu0Z1QZwknJm/3nwu3Hw0kvyIA6it89ZTxswd7QT?=
 =?us-ascii?Q?pVZoI+SVwibdsxbXe5h4WDBGlH0U9Q8PXLovjGbAuJprATrBH58BWg83Q7NW?=
 =?us-ascii?Q?045AeQoodqPIqC4VgjXo6NPpI5quH5l4g1+ZJ/6O6cEmV6UOTA4VKCewpXyC?=
 =?us-ascii?Q?kEwPmQOK8a7aC10UvMNM3TkWbX+ephehoh1NdbO0eXacOmfvAkLgcyFEibA5?=
 =?us-ascii?Q?QiD8XcQjNTWOgA6cIjk2ok3Sc+M3BXmuyG7Aa9C36pwaxJBFPoD/?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f0384a75-f9f0-4f5a-cd2e-08df522fcaee
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:55:33.3561
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A/trRaiULVhOiEteHVyL1jvHcMX7Ca0g9hg/f2OtdGR9TqP2AznNvPZ1ih5xAdfEva0HF4RvUGpL0tjVuWqAc6xks0vYsfo6/lJ4ADX2iPxxZ7wz4C+wkLwdDbVgLNuD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8927

On Fri, Dec 04, 2026 at 08:16:27PM +0800, Tian Xuechen wrote:
> The RZ/N1 DMAMUX leaves its router in the OF DMA registry when the
> device is detached. The router data is then released by devres.
>
> Register the router with devm_of_dma_router_register() so that its
> registry entry is removed before the managed router data is released.
>
> Fixes: 134d9c52fca2 ("dmaengine: dw: dmamux: Introduce RZN1 DMA router support")
> Cc: stable+noautosel@kernel.org # relies on new API
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> ---
>  drivers/dma/dw/rzn1-dmamux.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/dma/dw/rzn1-dmamux.c b/drivers/dma/dw/rzn1-dmamux.c
> index fb495ee6e..4fed7f40b 100644
> --- a/drivers/dma/dw/rzn1-dmamux.c
> +++ b/drivers/dma/dw/rzn1-dmamux.c
> @@ -145,8 +145,9 @@ static int rzn1_dmamux_probe(struct platform_device *pdev)
>
>  	platform_set_drvdata(pdev, dmamux);
>
> -	return of_dma_router_register(mux_node, rzn1_dmamux_route_allocate,
> -				      &dmamux->dmarouter);
> +	return devm_of_dma_router_register(&pdev->dev, mux_node,
> +					   rzn1_dmamux_route_allocate,
> +					   &dmamux->dmarouter);
>  }
>
>  static const struct of_device_id rzn1_dmamux_match[] = {
