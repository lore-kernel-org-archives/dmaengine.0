Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.65.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797280598;
	b=W/+Qm/eXrm/hsWXYk5VkE6zw8KJ+BFEB8fbq5cqk7u2vjFtMuYhyr8BzD7FAMX754IN8
	 q1YXiTdcROAVGrlBS39g1dG77tC0Q4CCAXm+QiJEYLruJxaprPgoQ2TDA+4p+sH7CS2NJ
	 VypHfpSe6N8/UpHudUEtlArMWs782YOZAxCadz7T5CIZYO6skltq1MG8Sw7XgpwixBi0p
	 T8/Vpvxt1kYPOCVkx2dnfyVDbXKdqJb1Wd2DsdN7QNV9TjlNivTSzqLP7tlnUj8kXIWiu
	 Veibcg8/6ZPWUG0CLvxHFcSVH6fzHd9LjIPGlUnOepoSQR5yjuaqzelA09haBlYVlaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280598;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=ZeSVuKTvLb89hBXnLnDv+eGCnRQbfvO8Xb0RBjUM96E=;
	b=IoH0k2yrsjHTKrKAtwocR5JrIOUXjYTQDrXm6PeLHrB0zGBwJn0mIUPrtH4U6E1nu1UA
	 ggsAaTeW69ZwpglO74lwEZyLl8jS4zJAklzX5UFskn0FvjbWAlmQnJM7kzoGafr1ntF+u
	 JK8yWSVYyIcdHnifBcIvyZ9xJ3TbVp/g/JCmsn867zO8orTZ5CtmEljoPJZj1KvB2+gQA
	 2ptUCquGqvcaja4rLxpUqaqXjbER1t9JMb9peGh+srWwZpPFQNDlRqoYld8/6SxP5n6tL
	 Dsv1t/QflUbNlKyQwpjcUSvPnSt3nDyWcrZ12zHMrD2aVWG1KfPID+417iWavyfEQJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mHeA1qM7;
	arc=fail smtp.remote-ip=52.101.65.23
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011023.outbound.protection.outlook.com [52.101.65.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D6D606A31F;
	Mon, 14 Dec 2026 20:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68D6D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mHeA1qM7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L9YS5LkfEj1/hvW5PUnT+N7YrvnfKy6fm7+CqTTSlNEpBeq4W/onNKa+a/HIyUXnb6fHMTiJPos/knrK0Cb9J9dcyvCuC1v/fdtWhlanv4ytFsvTjagCnbqS0MQwgKAoyafBwYAWAbbYpaFQlDt90jSk3XGh8qyqMQTBl5ylcPeIQqYLEzPdFA/nehBBm9kAxlU1Hc8pbUYfMkF3AtdiK4fyYK34+WSCxi08e7Z6zcGTjdDuVyAlySAmjEkiTiwbt3BfS2IC6ua2Wo+sjsKel0EsCJ3lQX8XnoWhEmEiXNRL+QZEEjDleMuDDVNtkNRFJyICmQHpKVuV4wyWBwWzVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JawjPxef4qgJlssa8jCCm5biJAz+0amEDqBicyxvJZU=;
 b=Juf7rdM1cC679vj3tYjo+96Kq+gJeaOv1jQC8+OkglFQJhAUM896/TlwP3xxCkg/46853ISiYlzYy1QP1qyWui+xO3N/ZwUpEDVVPo6sFrGJ+jrdVHFIXgwU/4kBBEkp9+m0QS/IRAo14LcGti2p0AcKQi86JX6w3BEpHjF3ZF3x5YHqIiDBHHg7YmcNuJVz+wk51L/7l49OPyYtVKlgnWpI9NLMtLmuICfzBIbAOx3mnDFmUddJJsvLA1BH/b5+8fW0RbjStgjfA3WPUEhjaD0lO7e301KIPs47z+EsvG8HaCt4i+McjUHkMN7276+Ue3u6tcgE+60yg6fcUYinpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JawjPxef4qgJlssa8jCCm5biJAz+0amEDqBicyxvJZU=;
 b=mHeA1qM7OerameNPrs/H+iWDq+MfLW3oJQ43UCFim5g8lPC1Z3ujurbiD2twJfdW3aXzydEWe2KEu6FA3SCXY63dUselrUGet+NRM3iiYuEbJ3iwHOI+zodEva4eDEDd9fC4E78JyyMI2WggI9DZK/jYbAOJw/XMD/Tzx+/a5x/MasXSXtsejGDIWBw59/nnX9tSJrT6xjcGghzEAQTYYdHEycvBRmGMQP7aVEhpHrsXSN6FSWbm8ktT8HdKLxtbGT0eUxTvrAe2s/zmw7ur1hzdYTLoHaSWkM6VTs65tECMK00n/eXWsTSgY/XDUhzWorghckFelx9z8pgwXCLWew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VE1PR04MB7264.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 20:36:31 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 20:36:31 +0000
Date: Mon, 14 Dec 2026 14:36:25 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Sai Sree Kartheek Adivi <s-adivi@ti.com>, dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
	vkoul@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v14 12/20] dmaengine: ti: k3-udma: pin owning module
 while glue clients hold a udma_dev
Message-ID: <ayBTSb6i5eL51JSx@SMW015318>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
 <20261212-dma-upstream-v13-v14-12-016c68ce1fba@ti.com>
 <sashiko-outbox-264549@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-264549@kernel.org>
X-ClientProxiedBy: CPBP307CA0005.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:1::8)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VE1PR04MB7264:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1c9ad4b8-86cd-4ea5-bde7-93d508f75c2e
request-id: 53e0f6aa-1e2a-453a-d228-08df5a21efce
X-MS-Office365-Filtering-Correlation-Id: 53e0f6aa-1e2a-453a-d228-08df5a21efce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|19092799006|22082099003|18002099003|10067099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261026121527099003|261102130727099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|6133799003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	cuVpeU5aTIgTRSS/LL1FEVFkav3wEXsLusCjM8pXvVKR87OVe+88oygWqlm3s6rvMgOKbRB+pbeDhmDWUTOoCaInMPO8CTAkel/rKrQqaCLYC/9V40xhjTvq4Ds48MBjvgpOQf0i+RBhI3AF/Dql2gnQQlTjEVtdLG1jbNNUuDDeakjlIeqKbfs6bp6wlYrlZHCI1GuzRz23H0gSAVDjYhUS6awWs0cAaTeLisohum3qwaX2UwQAVddcGf14kUi9tVMdlYi4rDs6ht4SQHtdwZj9qdmhahmvVnBobenMDIo3foDAfAO9RkowgcV9Jvh8fULZpuz0a2eOM4c5F8VgcWjXK9LoTJNz0EwLDHAjQx5Uxkk/11lLHx3U2GHCc8wNMCXc1Esm2BlccxhgHfUJsVeyzIiSfCo2M/XNVuky04KeFAkPl/bfByO7vP3ygudP0iUML2TPZZix5bRtym1LP1vDhbXyhWp8S4sC1801Fv87EFz23YJavsl8AHD94HteRHfUHVufFmL9cHWDjNBafiaIIdQt5aIFE35+8sbOhIve0Evjbe6lloK0naiWRjL8s/fNONknKN3G+XJmg29UxGr6+/jKHKipZrbp6GbP8F0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(19092799006)(22082099003)(18002099003)(10067099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026121527099003)(261102130727099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?GFLLpxnSf1du94o2kzY7XSWLl+hE26uTE2LXKmf3QrfAa8N6oAl3TSQOH1?=
 =?iso-8859-1?Q?tFTcLt8Tkp4oHknL8s15zm2KPrGUXOQZUj7/lD2TIX8ciyC5zYXesXnrOr?=
 =?iso-8859-1?Q?0RDqzu2Ooi+45gaKKDb08n3AAOcyq4iKNhDQPxwLKRraIrIn4QF4Zv2l7W?=
 =?iso-8859-1?Q?NrD8UW6A22XnCxcvYIuzwACe+0UqOnlKb8Wo5E8IW5lx/BYM59Sn17a+zp?=
 =?iso-8859-1?Q?WruU+89WkqEOsU87122zNUjM/5tMhYXJfAEkGLdaLWUn7oIaX6QfyfynCt?=
 =?iso-8859-1?Q?4pMPvErvSya0TNyFhQN5HQEUf1BWW3pKAmOASatHe5LNVYNXc+1Fq4eXA7?=
 =?iso-8859-1?Q?v4gn8Vu1DfygtDAXx/ADPaTtTvhVp+NJ/DfA/2NiRsaKQNhuoKrMeBXQsV?=
 =?iso-8859-1?Q?VAGlxr/J8GdOBYH5hHdoank7rQNGjf+etaqp8le2CkGJMrGImXwnJpHQi0?=
 =?iso-8859-1?Q?SpdznUc/s/H8uFZeI1d9IwuI6QyjALzeOUGkjh5O+CxygytlYYF5uPwISa?=
 =?iso-8859-1?Q?vfaaNsYKYfKlfv3GKYUO39RXdyBc6jJvWKp1vDvJOBGxWuQn9hr2dMWXY6?=
 =?iso-8859-1?Q?IWFE872OGkCKVPGhhpNW643ORtwN6WU00WDk0o2mceGGAckc5UJmmhD/gP?=
 =?iso-8859-1?Q?C6UUVIOQ84NT3wji2Tl0UFbY7tS5fY6xD+j6CYFNqG6rCLhCcyAl6kt408?=
 =?iso-8859-1?Q?gioec/FsEkq4yls21vF66hBBjS+fGlXCoGw+6vHV/dNQrZ4BHxky7Vhqs0?=
 =?iso-8859-1?Q?2vSJe4bqfyWZ3FpTcrhEwzJ5vip/SD/x9pwr0Sw2nk5AmyVEVDF4FLRkKy?=
 =?iso-8859-1?Q?IgwyHFVZ6X8c/Tg2tlMEm6FmTcxVRsfWaVjVEC8P/dTZ4LveVxGXctp+WV?=
 =?iso-8859-1?Q?GycqccANzZZC1tS50Fr3Cqsp1t0oDisTx8HEM78OzeSuCMbC7LddlQUxrT?=
 =?iso-8859-1?Q?4yC4NSj30taTbL8ovYH2S4fL0kNkykPIo7MRN7NtKK1lJtpdzZS17upDLR?=
 =?iso-8859-1?Q?i3guF9grui7gqQOvJqhxm/dTRcW3Z17fIZl5vzXi2R+1f7qI+vWWk+ryf9?=
 =?iso-8859-1?Q?/Fy4XYg5p56ujyI1M8i3yOcFlA3lt5utsQ67vZkOnWD4Fk+n4bT/Pt5cSf?=
 =?iso-8859-1?Q?qWEI+bE8tc+8dKr1dti2fEiitlAZUrtAm8sd7U3pbgGoQ8n+ngsiWJdvZJ?=
 =?iso-8859-1?Q?ra/8ZpeZYKTmIBSIVCLw54xmKg7Jkx+h6vA0d8SDEim5bwkDh0K5eNPHJf?=
 =?iso-8859-1?Q?tqOny7XEppwqQ5SNtEobfOcIzbelwQKZZSpIvsfDVr0JEkbGYjPGiO1/h9?=
 =?iso-8859-1?Q?bZsDnVlCHNHYdL7/RMYPbHsAVhwHqam61qGnReLEg+OqveHy7R6XI9xOhY?=
 =?iso-8859-1?Q?xo6N/t5wah4yAqDa/ojwLa23q+7y8oLq8Xu5VoZMWNXv0PniYgru/98/9C?=
 =?iso-8859-1?Q?FDsvFV3dejEbDMUtx5Qqrp70loTKH1UikM3ibyGCTpT4jAUrerkqs70VIc?=
 =?iso-8859-1?Q?bFAwhnFAOIrtb7NEjO1NUfisWbB9CNeE5iVcuvBWo9DaDe52IDxkU9o/HH?=
 =?iso-8859-1?Q?k2QHjMcjW9Mj9d7WzJs2OVmm4kTz7CRcRzS4JGQicyUZ+N0Rv+tgPY7YyD?=
 =?iso-8859-1?Q?+hvn3O+kFy9msr50s9DRMrRybUfbmSIDmY478QmXTCTHNF6EbJrf4tdqtj?=
 =?iso-8859-1?Q?4I3YCf+keOEu2c1ZfaRoGtSXwaqrKch8EnPIdyRUHHfiaAfLTnmDJrYL0E?=
 =?iso-8859-1?Q?5aIkdF7ySaPjpaZIjgMRN9f4+qgXZf3N4cvD2QXCytXMreykwzFRJhy37N?=
 =?iso-8859-1?Q?IRu34xtuCxyVliO/HWq9dH5zVirHuTt9H7z5LiBs3m3NLHgx54qr?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 53e0f6aa-1e2a-453a-d228-08df5a21efce
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:36:31.5870
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wWWNTf3AK7CbxLT6ltmVSoqPhh44BG6K3GADGc2gn5fIoS7e/IFsz86t58Kjag2uAspzqA81vWOgDQhb/JNyTORxdFSke4ib6W3LKekXjhM1QFyF52mms6/vvOQUZiZH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR04MB7264

On Fri, Dec 11, 2026 at 08:33:00PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] dmaengine: ti: k3-udma: race in of_xudma_dev_get() without
>   device_lock()
> - [Medium] dmaengine: ti: k3-udma-glue: double module_put() on repeated
>   channel release
> - [Low] dmaengine: ti: k3-udma: dead ddev.owner assignment in
>   udma_probe()
> --

Please check these problem

Frank
>
> commit 1485198a9ca5f63f6104b4b1778e85909884fc4b
> Author: Sai Sree Kartheek Adivi <s-adivi@ti.com>
>
> dmaengine: ti: k3-udma: pin owning module while glue clients hold a udma_dev
>
> This commit sets ud->ddev.owner in udma_probe(), takes a module reference
> in of_xudma_dev_get() with try_module_get(), and adds xudma_dev_put() to
> release it when glue clients release TX and RX channels.
>
> > diff --git a/drivers/dma/ti/k3-udma-glue.c b/drivers/dma/ti/k3-udma-glue.c
> > index f10f61a40f914..34b282d9a727a 100644
> > --- a/drivers/dma/ti/k3-udma-glue.c
> > +++ b/drivers/dma/ti/k3-udma-glue.c
> > @@ -466,6 +466,9 @@ void k3_udma_glue_release_tx_chn(struct k3_udma_glue_tx_channel *tx_chn)
> >  		device_unregister(&tx_chn->common.chan_dev);
> >  		tx_chn->common.chan_dev.parent = NULL;
> >  	}
> > +
> > +	if (!IS_ERR_OR_NULL(tx_chn->common.udmax))
> > +		xudma_dev_put(tx_chn->common.udmax);
> >  }
> >  EXPORT_SYMBOL_GPL(k3_udma_glue_release_tx_chn);
> >
> > @@ -1258,6 +1261,8 @@ void k3_udma_glue_release_rx_chn(struct k3_udma_glue_rx_channel *rx_chn)
> >  		device_unregister(&rx_chn->common.chan_dev);
> >  		rx_chn->common.chan_dev.parent = NULL;
> >  	}
> > +
> > +	xudma_dev_put(rx_chn->common.udmax);
> >  }
> >  EXPORT_SYMBOL_GPL(k3_udma_glue_release_rx_chn);
>
> [Severity: Medium]
> Should common.udmax be set to NULL after xudma_dev_put() in both
> k3_udma_glue_release_tx_chn() and k3_udma_glue_release_rx_chn()?
>
> am65_cpsw_nuss_free_rx_chns() releases rx_chn->rx_chn without clearing
> the pointer.  If am65_cpsw_nuss_update_tx_rx_chns() removes RX channels
> and returns early on a TX init failure, a later remove or ethtool -L
> retry calls k3_udma_glue_release_rx_chn() a second time.
>
> Because rx_chn->common.udmax is still non-NULL, the IS_ERR_OR_NULL()
> guard at the top of k3_udma_glue_release_rx_chn() is bypassed and
> module_put() runs twice for a single try_module_get(), underflowing the
> k3-udma module refcount or dropping another client's pin.
>
> > diff --git a/drivers/dma/ti/k3-udma-private.c b/drivers/dma/ti/k3-udma-private.c
> > index 44c097fff5ee6..2f40dc1b01a73 100644
> > --- a/drivers/dma/ti/k3-udma-private.c
> > +++ b/drivers/dma/ti/k3-udma-private.c
> > @@ -48,16 +48,35 @@ struct udma_dev *of_xudma_dev_get(struct device_node *np, const char *property)
> >  	}
> >
> >  	ud = platform_get_drvdata(pdev);
> > -	put_device(&pdev->dev);
> >  	if (!ud) {
> > +		put_device(&pdev->dev);
> >  		pr_debug("UDMA has not been probed\n");
> >  		return ERR_PTR(-EPROBE_DEFER);
> >  	}
> >
> > +	/*
> > +	 * Callers keep using ud (via function pointers stored in it, e.g.
> > +	 * ud->psil_pair) after this call returns, bypassing the dmaengine
> > +	 * core's own try_module_get() protection. Pin the owning driver's
> > +	 * module here so it can't be unloaded out from under a live glue
> > +	 * client; xudma_dev_put() releases it.
> > +	 */
> > +	if (!try_module_get(ud->ddev.owner)) {
> > +		put_device(&pdev->dev);
> > +		return ERR_PTR(-ENODEV);
> > +	}
> > +
> > +	put_device(&pdev->dev);
> >  	return ud;
> >  }
> >  EXPORT_SYMBOL(of_xudma_dev_get);
>
> [Severity: Medium]
> Can of_xudma_dev_get() race with driver unbind and trigger a
> use-after-free on ud or ud->ddev.owner?
>
> of_find_device_by_node() only pins struct platform_device; it does not
> serialize against driver unbind or probe teardown.  Since ud is
> devm-allocated and device_unbind_cleanup() frees devres before clearing
> drvdata under device_lock(&pdev->dev), rmmod k3-udma can race with it:
>
> CPU0                              CPU1
> of_xudma_dev_get()                rmmod k3-udma
>   of_find_device_by_node()          delete_module()
>   ud = platform_get_drvdata(pdev)     driver_detach()
>                                         device_lock(&pdev->dev)
>                                         device_unbind_cleanup()
>                                           devres_release_all() (frees ud)
>                                           dev_set_drvdata(dev, NULL)
>                                         device_unlock(&pdev->dev)
>                                       free_module()
>   try_module_get(ud->ddev.owner)  <-- use-after-free
>
> The same missing lock lets of_xudma_dev_get() observe ud and pin the
> module right before udma_probe() fails in of_dma_controller_register()
> and frees ud, returning a dangling pointer.
>
> Holding device_lock(&pdev->dev) across platform_get_drvdata() and
> try_module_get() would serialize against both paths.
>
> [ ... ]
>
> > diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
> > index 8a8e2b5e0f473..1df869ecab2cb 100644
> > --- a/drivers/dma/ti/k3-udma.c
> > +++ b/drivers/dma/ti/k3-udma.c
> > @@ -2693,6 +2693,7 @@ static int udma_probe(struct platform_device *pdev)
> >  	}
> >
> >  	ud->ddev.dev = dev;
> > +	ud->ddev.owner = THIS_MODULE;
> >  	ud->dev = dev;
> >  	ud->psil_base = ud->match_data->psil_base;
>
> [Severity: Low]
> Is setting ud->ddev.owner needed here?
>
> dma_async_device_register() unconditionally sets device->owner from
> device->dev->driver->owner (already THIS_MODULE via
> module_platform_driver()) before platform_set_drvdata() exposes ud.
>
> struct dma_device documents @owner as automatically populated by the
> core, so this assignment (and the corresponding commit message claim) can
> be dropped.
>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com?part=12
