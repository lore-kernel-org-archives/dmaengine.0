Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796163217;
	b=ObXmLEwkNUqiWXmX8D93id/14au0LuGLUSA0u77NXTdhVdp6xI3gZ/QmSMiPdT6HKDnI
	 3EuavRJJRGixMX5Nn9i+YfayMY30HI1lKhb/d3+SlTp4o+3NbesiQPlgHloIqEP5y7zOM
	 WSG6Af+TytQ2JsIisNJ8376Ys6EEu47HsT4Ew4eXTSvIHho07/R3cLwlfTYQRRCoey0pd
	 hSUItYvpXA9vRHmtDcw0hxkAxpBOl2MAM2kNv6OxBIc8C8NvRVLnW/7EAivCaHEj/3x+h
	 8sot1dBacM5uZdj4S/m7F5XpWstgItFQm1R6H/MfUKvRIqaBcFVJJPbKgt0ETRUQzVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163217;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=eOPO75yauAoGbm+BXchw3QiBw/tFBI8HVhpoD26ULYA=;
	b=tcgUGQvEIZWYKtlGeAmBE1tEuJCLjBtV/T19OfaJJZGEi0MTDJiRQm2Zz3/P8gtPa3xI
	 OAawntCQxdJwWJnF2JJvEUCYKt3fY+7Ak8QkhstTmfu3Gt9yoQPsM5hkPzQIoZgzVNyx/
	 /7ubrAohOzZreabdg79g2wEHsVCKJi9hEpgDD9IA7H7iiB3zS985hNXNHXjSUaOZ1gF9g
	 oPmcDh+rdPeR7rOWgaBcXVWaeZWjlfphPjZKNcP1Ib4vCWGgRKDXlcBY+mtXrrEmtHud7
	 W9NIMqlx6EHqILpeMvVCpW0DPei5G62Ph68oV7JNy2L/yCiM5N2+Vbd/JMxCIJpZvSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ogbw3Ldr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.30
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010030.outbound.protection.outlook.com [52.101.84.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9840E606A31A;
	Tue,  1 Dec 2026 22:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9840E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ogbw3Ldr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hH9PnNELieV06u4McogoZy/7iOdjhjygql7sJdE4dWU3Ot+0qjcU4bT2Ea+8jpQAg6RyYYivO2jOuCx9eKNT0fF9kEiPyJ5aF2gjc+LiqtGssk0bOtG+vZRDZGx6Wd7tHyK8pTYTP1POB1zblFxm8AXSQffFGycUU6LzDbbq7EYTE2mbPzSnr8ly9XsQclLpt0TODDJuMTHifCYCxP7D+p/EXw/6DnMhwtEtKNIO7Ku/eMScWsq7rNbys8JwZEF9y/yBdMML8ZViZduzqJZeYVKpkXFbCuTx2rrmgHWY8TLhMWWbj+HbMlz5CNmoyqDBMa6ALvYrmCkbZmtRPlTC/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eOPO75yauAoGbm+BXchw3QiBw/tFBI8HVhpoD26ULYA=;
 b=itlEsdw1H8/U6nXMaiE4iiAfOHPXKC5vjjpG3Yr1AfCRTgbEA6gmad7wvT8zx4W6Z/WcyGsXAolk65qyD11wE2JSc+QBTmqcb7Y427uM9SoR6F2gihD4W7+7jw+kPfGpBxUT1tepw2niPerqGsSWxDdIZgkUMPFE/x27iy/FfO0BdOHm51cJH1w3TDLCdE7HQa9w0lH236lNpFGC3bONw1CTmNFjzwt3oeogns3mxqTAtwRCyPFuctgcUELjrjyQiNTjP8puGD4E/I9XLm4jBjs/ejYoEvT2WinvtVDpUsL2yhuklO35nLH78aR7vHtVCI7LuIHFECebS3IWuQ7+NQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eOPO75yauAoGbm+BXchw3QiBw/tFBI8HVhpoD26ULYA=;
 b=Ogbw3LdrvdJ38uTrEowU7ZTosSZMRI+yOAzIPfzHQXAQY04Spor6wHYl0OZ1hm6nTL0aoM6npa5ftRQ4tVllFAumYwBBvHBP1tvEDJBMW8IPHEOVY57vXRwa1CjtKG6475X70nDGiKDwB/yzeoeN7zV7/G1cFMGbA71NOL11JL1LONqX9txBB+WKbhMfCLWOdVIePutd5vcGsVHryH9ffvpiBf6gtBl8GHqWRqKq/AZ7M6/9fEPl0YsJTgR9O0Rk232nTgVdmh2jIRokQlTG/3BuzmTR4cqpgrhR+Y0PXLR/984vzsehNWtiR6KJUzLGGgXGGC4uKn3eDfS/GSmbTw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB9376.eurprd04.prod.outlook.com (2603:10a6:102:2b2::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 22:13:32 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 22:13:32 +0000
Date: Tue, 1 Dec 2026 16:13:24 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ruoyu Wang <ruoyuw560@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] dmaengine: mmp_pdma: Check virtual channel before
 scheduling tasklet
Message-ID: <aw9GhA0ZjedcAXBk@SMW015318>
References: <20261129152817.27494-1-ruoyuw560@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129152817.27494-1-ruoyuw560@gmail.com>
X-ClientProxiedBy: PH8PR21CA0018.namprd21.prod.outlook.com
 (2603:10b6:510:2ce::8) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB9376:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c40ab7d-f4d6-48cf-4e87-08df4ff855f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|19092799006|10067099003|56012099006|11063799006|261022105027099003|261022075727099003|261102123227099003|261009223027099003|261021123027099003|261028144727099003|261021121427099003|261026140227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	1wqCP6HxuGZJsn0SvrNkQtEH3bOePB/EdmMBfvmK6O3TgoOwtSz94l3HJNs3X4ncktufVcW+UVBWWvujg2ylfeipsbAWVTAAqwG5KMlg3euQ4oRuzhD8u2n6TxTZoBg3ZrFCVnOlN9CNiws1PUZ5GhDoad6Q7j6hIYT4H6t0g+EHOLPwcIRPJSCFBnmAB4FfZEJA/2IJBzz3JCrqqFjf5xyJsQu9+qBfkY96tC7YzYiaw7Gn0hL1FQpAqda/He/QYVIwetjx9R7C7O522oYO06Tx32lpVcpIMww5aGNLqoswRRYcX0jRkEj4um3FzzE7+2CBCZK6cpLmejyHsSvV+2GoFk+Grr1JE0SHhI4ti3Mu82n5GzVAUCH0cDpr4beMrvPMU0hXu+1lBeljHQTNr3FV03/YTa5cOMSbMunMQb1Gy+qUjIEtjkT8YJco3Ey4lUWB9H5m2t1RfweFdvZh4+oxAINFjUE7XOfflyWZLYlSrreXgoBB9mU6Lr07d496PdX+7jYAb9P5BsoVjdcBPyr6c1pYcEg2A1t4veaLQx/iii20jt9rDOPjs0EaDVcGiijDmfIsBogEluT92h56tTI8W3fdrsCVJ2errRzSVbWhYK4vVkg7ldTyL/+2SrOd
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(19092799006)(10067099003)(56012099006)(11063799006)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261026140227099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1uKueUXsj+Ict14Nrrf7OVb2ZAcuXnw/7J8HqQvw5n5uQbX7bfkWjb6WtKtj?=
 =?us-ascii?Q?YN/Hldr2jsXmffwle+55T1C0eRjUryaBkm+T85EEP6E0el2AsixhARlVcUPt?=
 =?us-ascii?Q?l/ndleeTyNtZpmDoEpOPKB9TiMZpSv/DlNuDBlU28bc3LX+KZArgTsOSH13u?=
 =?us-ascii?Q?/5qoocuR+/8VjTDbXeUkiP1uOiyReFEdp6ZvGm7RiZ1lU2hF+8xd7uPuamhI?=
 =?us-ascii?Q?PXuHNn7KGJJ6yHde6AC0zQ0u8t04SKFEnhflMK56p+tiJ1/AxE/0c7iehVXC?=
 =?us-ascii?Q?Pk1culRzUfuDRWjHknlLzaFmxFX1y/7KIrwrtpyoxDjnxdn/9v0pUwXFDohS?=
 =?us-ascii?Q?A6wF14rnPKMCnslkXNShTltlB+XRhPfEGkfQBOl03HOfMPgcMPEKMtulYOVT?=
 =?us-ascii?Q?kwrSjvybSQCujM8HQYMG3cx6aw1wjxeVlw8QfxbmcpS9kRCIOhpO2wXAT5kZ?=
 =?us-ascii?Q?uTe68zxnjDRyoCZIfLgwf+m2PRayhVF0X0hp1xvrCw5GR6f/j7x8PjVUbLvd?=
 =?us-ascii?Q?qGMv8ACp22AaDvCHRHAzZCKYgCGYGBrNo/lQF4X1QLK18tIREjjXG3zxFzjq?=
 =?us-ascii?Q?3GDwMQnVv6krdLtom3EKqciupEvHrX1ley1xwemNSVC/ym5967Ud3RnnK6hq?=
 =?us-ascii?Q?zHq3/0cMBuA907fIKmjPTFd6d6UgrKN3TqXe3EkmN8hQ3c771dy3rPg2LEoN?=
 =?us-ascii?Q?TkDHikCV71gbbQ9Ev+eyGmqWJeczCU07RtQHBjN2lV9swIFVB07qk/oVMy8K?=
 =?us-ascii?Q?ewbJvaGD91HGa8Q7Z0vRAT9Ng4KLIzowAu5PJ94eCtyNeFbfGdO6lDzHp30h?=
 =?us-ascii?Q?rvMBO9NxbRmgABblQoBHPAMfzODqtWALoHZcQMjStkXCr5pLCIvkLWgFHB4j?=
 =?us-ascii?Q?HoeMG4VNVYwt5avqGA/bqoTCBjeAZG18g/4ehfQ/IMKva/T1T1Jtt8HT05C5?=
 =?us-ascii?Q?gUkORsasxGrC5iAzqVGUof5klQ3BUEf309+iDvsdoCv1vv5Cnc+Z4ih6/7k2?=
 =?us-ascii?Q?ynAFCBYEPUI3QopNncQrHaRyg7726nJHCaE8GDLHjIY2X/f45G7iNHHTvHnF?=
 =?us-ascii?Q?/0jV2WhH1Izmi1YWFDDZ93cbAWx6KllZ3V7fKRV+WlzrTqRYHhlMXSoCJVUd?=
 =?us-ascii?Q?C/tbkHerB3OeV9m4rJAToilkCKmdtEsLYYnNh1ET+j5jGu4TLAHkmaWpmzfM?=
 =?us-ascii?Q?7XcAjt3dJqv78dT/ad/PsobhOL8bKGdtUIIM9UgbIZOqvyHS4kSdr/IEnZ0e?=
 =?us-ascii?Q?+mZkFbWGlj2mUAjx8NmghmAPK94HWPZ8HNDk1iYN/KQV92JveeflPHUz7nPV?=
 =?us-ascii?Q?Ne/WT+IXeLJ6NN5ooga7qllXfdccOFMqt4xdZ2c2r6tfR+sEtRldOHyJxCF5?=
 =?us-ascii?Q?t4ERxxXTZbEsN1gbaRvOw2B8vD4w4Pm65LnVdFjOZSD6RN5EFFOMKSwuQonM?=
 =?us-ascii?Q?VcGrNZAbOc27aYrDdQVFz8w4z31VGdINOFJ/kgPHA4mqTusdhNrrpvw/sp6a?=
 =?us-ascii?Q?Uk/6o2KquX2gifgg9Ly4CFiUPJmC1OcQVdLzJ+4biAmXKwPJj5L2+8kLZr8+?=
 =?us-ascii?Q?ytvdlJ6sUL1hzkk/c1Nvweju8VC16t295cvJNb0HqvDXCNd4uj0RF8kM63Sf?=
 =?us-ascii?Q?N1NfURnGswY6tGt2e7a64cTVFh965Ao7O5ZY7o0q6RYzoD/vGq7Tz873RJyw?=
 =?us-ascii?Q?cwF7tk7B0V3609XQhMU+3wkXm1666rj+5C/RjzgJ//cIboOsWoNqK2rfly3x?=
 =?us-ascii?Q?UvbT28WpO+zdYIfG37XB8sNM+at0JNKGks6Cbg5/ASQBMJ5VJOsI?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c40ab7d-f4d6-48cf-4e87-08df4ff855f8
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:13:32.4818
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KECpm70xW6pK4D7jRjjzb2B4tXGGaeAQxmvCW/1eFGI0aSVLERVCCbNu8qj2hLTzJMviLUmR2zlsPKmjQWQUVfotz/GZB2xe/7CKzNGjRktbZ+LPSBRVHw1F/OxxuoDl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9376

On Sun, Nov 29, 2026 at 11:28:17PM +0800, Ruoyu Wang wrote:
> mmp_pdma_chan_handler() clears a physical-channel interrupt and then
> unconditionally schedules phy->vchan->tasklet. The physical channel can
> be detached from its virtual channel when the channel is terminated or
> when no pending work remains, so a late or shared interrupt can reach the
> handler with phy->vchan already NULL. If the physical channel has been
> reassigned in the meantime, the interrupt can also schedule the tasklet
> of the new virtual channel.
>
> Handle the interrupt and read phy->vchan under phy_lock, which protects
> the attach/detach stores, and skip tasklet scheduling when there is no
> virtual channel. Call clear_chan_irq() in mmp_pdma_free_phy() before
> detaching, so that a pending interrupt is not handled for the next
> virtual channel.
>
> This issue was found by a static analysis checker and confirmed by
> manual source review.
>
> Fixes: c8acd6aa6bed ("dmaengine: mmp-pdma support")
> Signed-off-by: Ruoyu Wang <ruoyuw560@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Changes in v2:
> - Take phy_lock in the interrupt handler and call clear_chan_irq() before
>   detaching the physical channel, to address the phy->vchan race pointed
>   out by Frank Li.
>
> v1: https://lore.kernel.org/r/20260707150356.2257833-1-ruoyuw560@gmail.com/
>
>  drivers/dma/mmp_pdma.c | 16 ++++++++++++----
>  1 file changed, 12 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/dma/mmp_pdma.c b/drivers/dma/mmp_pdma.c
> index 6045d6d1c..38c187299 100644
> --- a/drivers/dma/mmp_pdma.c
> +++ b/drivers/dma/mmp_pdma.c
> @@ -134,6 +134,7 @@ struct mmp_pdma_phy {
>  	int idx;
>  	void __iomem *base;
>  	struct mmp_pdma_chan *vchan;
> +	struct mmp_pdma_device *pdev;
>  };
>
>  /**
> @@ -369,12 +370,17 @@ static int clear_chan_irq(struct mmp_pdma_phy *phy)
>  static irqreturn_t mmp_pdma_chan_handler(int irq, void *dev_id)
>  {
>  	struct mmp_pdma_phy *phy = dev_id;
> +	irqreturn_t ret = IRQ_NONE;
>
> -	if (clear_chan_irq(phy) != 0)
> -		return IRQ_NONE;
> +	spin_lock(&phy->pdev->phy_lock);
> +	if (clear_chan_irq(phy) == 0) {
> +		if (phy->vchan)
> +			tasklet_schedule(&phy->vchan->tasklet);
> +		ret = IRQ_HANDLED;
> +	}
> +	spin_unlock(&phy->pdev->phy_lock);
>
> -	tasklet_schedule(&phy->vchan->tasklet);
> -	return IRQ_HANDLED;
> +	return ret;
>  }
>
>  static irqreturn_t mmp_pdma_int_handler(int irq, void *dev_id)
> @@ -452,6 +458,7 @@ static void mmp_pdma_free_phy(struct mmp_pdma_chan *pchan)
>  	writel(0, pchan->phy->base + reg);
>
>  	spin_lock_irqsave(&pdev->phy_lock, flags);
> +	clear_chan_irq(pchan->phy);
>  	pchan->phy->vchan = NULL;
>  	pchan->phy = NULL;
>  	spin_unlock_irqrestore(&pdev->phy_lock, flags);
> @@ -1155,6 +1162,7 @@ static int mmp_pdma_chan_init(struct mmp_pdma_device *pdev, int idx, int irq)
>
>  	phy->idx = idx;
>  	phy->base = pdev->base;
> +	phy->pdev = pdev;
>
>  	if (irq) {
>  		ret = devm_request_irq(pdev->dev, irq, mmp_pdma_chan_handler,
>
> base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
> --
> 2.43.0
>
