Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.70.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796847971;
	b=VhVDqSTm3Wn64jANxitZSUWTvH/9YCA+1aZPtc6azCCtmN7bDtiGOZT3+YLwSQBUnALV
	 UDw2RgRDFFn2CNUmibYyL1J/VjcwN9Ddl+iBCC8UervzUNcxXCpPuiFBqtxxm0lYzj4l5
	 snS4ArEk4xDKjAqf95vvyuLg9nTfE3uD0zhx2QNGt+TIm45uMGpipLWNjydDTPLEVeL1U
	 BtF5DFGSQ5vtiGjGNt8rfr1r2ZWAeezwjTipVQvVSNuKjAttrt9vuq323fDxUHzcBSRT2
	 3BXpzXzuRCtfcP5c/v3nhwhFGfRQRTFNJ3l8qDPycte8nzOJJZuaAggntKzahhnPOZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847971;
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
	bh=MGSR/J/4tPtRUf76LmN6X7Bwp7slYkXzl1vREICCyCc=;
	b=30za5NP+Fwc3RowoVI0s2hUPZAOffMWaoxH08+dr5J+RMB2mP+3KXvLtyNDAA5QbLsu2
	 ME7/Kvd+uabDGgHpJJXQ1y77hDkSAnWQXGT6TAb6ehAzAS8p56qUpSAjd0HOEyZYbHqh0
	 FBwF7cO1S+pDy/9+EsObYNMM0upYG1n3Dj1FHKKcFs/IVmfi+BM7DoDBMya29pbEJzyTX
	 SY/sZyjTJC/6Uefq84G0nzURmLRMlvKhTQ1CPj93ze6M782BWP3JtVfwq0lcPKD72a6TK
	 KJDMWNC+SH2YmjnREOywG1LFScsk+NyC4qTydKJ+V3yydbPFEl42swUorc7c+7e3QWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MzpMgQTd;
	arc=fail smtp.remote-ip=52.101.70.10
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011010.outbound.protection.outlook.com [52.101.70.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05066606A31A
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 20:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05066606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MzpMgQTd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mnqnW4YL7hFgs43SSTC8vZXbosXs4uhKOLb/UgVz9TFro/pXyr3djZq62VcEgRi2eW9Z0+rzWFE2VYIVjQI1KHnLHR5My1u6tqx2X9HnZ5znJbpvz42muqFOazgdpJlb1Mz1JraBOE6ivXw041wVGgdnjiyHAiOHI/5er3ftCbkmAm0PQ0Gc5PJiPpLWrhEkBpyuwkCeuYBlli261s3LpKOlL5Ex0xJQC19ICXPO40f+ajZ9wdAIg+QGasbsR4b37WDXpozQYsW/OnQt93PfGgmBNUsnXqAuF/iUPA/2HYMayJ9lJn7Y0CqQ0MgxkT0DcqhXigSDuWqTUWSTfGBobw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3tDC8hCNkll5swtBCFOl864z9bsoU96qWfAsJNVHG1o=;
 b=xAGn4sl1YMg1lYVyYAYZcf8+HklLj5WA18EB+Z5M4Kq9M+gFc+fuupExp5cRAkfnHnmNYK7rSeHgAAvC0ixfE0W9qWzP9eWZUDdChbG+Krualbio+ag1OUYgER4JSddUh0VUdJiCXPOMTAMGcFyWHSU2kHSfil/NWhZx3rvrZC348XZBmYchQhaetB5x7jWUB48WnoWqg0vufpJCmV+RfKrvFBpkO+30NZK5EuqZ78FCDjYJneem+fRoukhH2HDBfZTBM2moKNzo1+xKWZsIcBdwxheijz8YNMdgo4RYKxKl1tLvNcNvE38nzSymjgbsLUtah1/EggrMzsMXCcMGwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3tDC8hCNkll5swtBCFOl864z9bsoU96qWfAsJNVHG1o=;
 b=MzpMgQTdVZDKL11z/BocBHhpVTO9iGdc6KkaTdZsAtWFNew3YJaBLpTDkzCPVL8xRbRNwdRlCtUS1AEiZd8D43x2PbQsR8TNZIsLx3ls9oHK634ekvk0oLlPKx7xCDIhKa+H3TeOmHS3hcXK3Dqebcnm2PYqSWSO/XuTkccZ9ldVMqqri8hZllcgPUBkbXqor2Zgifh2LUQctNOUqFQn5Azz3h0IKEcJMTgSau1nlZ1RnJTui321Yoyq4OnwCpZXWywUfGe44njX7+dEaSZEpfrBM8714/3GDAxA7IFy1ViiM/o0SCQHED0/Z0SciD641HDiJ9ujqFyCJnQueK6RzA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8428.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 20:26:07 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 20:26:07 +0000
Date: Wed, 9 Dec 2026 14:25:59 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Allen Pais <allen.lkml@gmail.com>, dmaengine@vger.kernel.org,
	vkoul@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v5 23/30] dmaengine: tegra20-apb: use channel BH helpers
Message-ID: <axm5VyWTwP-ZwEqi@SMW015318>
References: <cover.1796741955.git.allen.lkml@gmail.com>
 <e0bd87865faaf07d6ef8ded60ab88aee8f48075c.1796741956.git.allen.lkml@gmail.com>
 <sashiko-outbox-257023@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-257023@kernel.org>
X-ClientProxiedBy: PH3PEPF0000409D.namprd05.prod.outlook.com
 (2603:10b6:518:1::50) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8428:EE_
X-MS-PublicTrafficType: Email
client-request-id: be04a111-120b-498f-8d95-e1e055fe344c
request-id: e60294bf-ebc9-46ae-a39d-08df5632a7ea
X-MS-Office365-Filtering-Correlation-Id: e60294bf-ebc9-46ae-a39d-08df5632a7ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|22082099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|18002099003|56012099006|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	NrlpPU0RkGcPKv0CCr2f8dolxysd1bQLkPDq5PxSRTD1KNUMkttkaLl7sJjpA86Ec+6Mii7gFokvY5dy0eqhww44rxiCnYOI0ync4vGEEVCOnQANlQCsS6VIIwjCLqDYE2o1tYx+NauSe7FEDHoPJPjtD3DICdVzplAcOMuLSCqJKHKTwd+WjgAYmbWNghL5iRZgai+JLvjyIb8KFBUCXSGE2DbagyGJB5eKZBfQ/DsVPfoV3wsOBYJB7XymxC4vaJVki1yN4uYHNyCWpMdIQAiOZHMuP48RxdSGoEbcjW9HO+GO6gTJhiUjq/Hylex5phisNtLdZZvUO78VMAlbkC9HTUlpOGu/f8goQvjY5pH0Cqu6RAusE0ESdzqsXuO1ZCjpUdqD88j9WQxZq50qd3XQ7G0cSRexIssd0XaAs9aI7cReyOo4dPflQ+3yvnqqa+prFEk4ymP9SVRj8b1NExgWtsoFerUuWpncc+mZ1yKFz+U40jeytQXT7KVCunXdxV4Fec/iRo32wnMEuNVl8qcKZuBWJ7tJFTeIVrdEMG9z9lT4Z4ovvIpGLAFke78XKOGTx+NVIUIoWUAxV97YLByS18psBFHDBIApCiagc00=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(22082099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(18002099003)(56012099006)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?G4C0SPV3j/nsp/1XpMEGosJIh4fLPd1jBGnLgl/H5M4HsX77OywwuvLM4e?=
 =?iso-8859-1?Q?aCEb955nwc04cDOiBSEcedl1eIQ5GzVHiuAmL5wO4NgJyOK5C5pj4CGi+R?=
 =?iso-8859-1?Q?JuSoeYeFzqRLmA1V5Vkn+rWyqpa00Q3XGsj95Lx7gWPED6CPpeV9dUoBcj?=
 =?iso-8859-1?Q?bXAFND8yKxM5sXgmV5v7FoJyLtyOPN9CNtyEUFAB2NJjfEp72cEPgnnC6o?=
 =?iso-8859-1?Q?AYpN6PoyeaagKK1Z4V2xuwJwxb6g7oOSwm6J9D3+uoIAA4xwrrvM4FrDT2?=
 =?iso-8859-1?Q?b3PhYivt+60C8PQ3FXUK08M26WngTbi4DlxkYZKx10foq1ehYszp8MKV1f?=
 =?iso-8859-1?Q?i8rhTSHr2rDG8zxWWu8Hk9YdEDck4kjSYa6vEC1eTh/NfNTuyjzhC2KBZ8?=
 =?iso-8859-1?Q?WxxNY2p4gUIiMa1xHPbkGLYTU9BaDeRrk+eK1dBx7J08iybmdZjOIBcDbC?=
 =?iso-8859-1?Q?aXfi17g+IHUgOWkFybkASMwyW4fXwYL2l2N3jc9GN38+J1q8G4T7FurSEq?=
 =?iso-8859-1?Q?2oLcT9NzsOudpFk7fZK0ZQXhJ+m3fMva/r47RsnDiygJOj2jcbPlbWlZVI?=
 =?iso-8859-1?Q?4/tDItAd8+GwnrfqOCMOqeiqL89i1zpUi3IegsrtWBmhaimWEZOSGGYpzk?=
 =?iso-8859-1?Q?iUx3rIT8F6u9r6SZXxhbpldF8YDQf3mlfgyLc/M5dyR7Ww0KYEylSosXB8?=
 =?iso-8859-1?Q?vDjGeojvwFpfduRWw9aRfovHbbTSMvVyerxxqA6P79sEvaq5k4lgwupjmY?=
 =?iso-8859-1?Q?hjuWo41C4vGZ97R/4yGxbVMjc/FQxCjA1lApn8sRFtTlkwk6iFzV1YvTLA?=
 =?iso-8859-1?Q?aGgBwNk7h0UFXBWzwyD+Q/dsuqF0vuIGoyKCWhXEQ9M6B3d1fq0bb4wGSv?=
 =?iso-8859-1?Q?Yk3r+H6oEAQyaxQelKpgZcyitXRpPOrISgsCQ3JEHeY6IM96mCFxHA2EO0?=
 =?iso-8859-1?Q?YQTl0ETKfNksLZHhegSAOJSkNpRoFuELVCUSQEbt6b3fXhAOIcrRVZ9iT3?=
 =?iso-8859-1?Q?IGylZOs2hSCix4H9+K+kpk/pZgVAr87/0KXxseWJ/BGTA6kxvtURhpMBn1?=
 =?iso-8859-1?Q?cHAc2RrFepabCMRcr8xcvQeKRSSFu+cOF79m7uOS8jKyZP0vPRXcgqP6WQ?=
 =?iso-8859-1?Q?6y5giTvSet6xO3j25QDBExNKRmSyx7tgGEBNou2LEJJ52fS0QGAt61/MYx?=
 =?iso-8859-1?Q?8CTTbG6HwSEtRZhd6DtmH82WZu8PsNCcGnj9YexN8U4ikR1kwIlYyxmaFO?=
 =?iso-8859-1?Q?Do+9ERJJiEeksreC5JLRjlFXOOleawBXuKD7t6O+UByaWdvxeeWNrvAT7Q?=
 =?iso-8859-1?Q?U2ATA5ycE2Y1mAa4qwmr+wtv3VhIQrSRluQ2DK/xs51fV86dPFNh2TA95x?=
 =?iso-8859-1?Q?T/MPCX++rUlabtx+DuEVk3dfabvHQwm7NpWEDYm4QhHXGajw4r5JpSSblI?=
 =?iso-8859-1?Q?7vcrgDxVHfGU7+vsVvFFvS/Q+Sb2o3ZEySOsJ5rZPMdlWMfSzjjZevCfr4?=
 =?iso-8859-1?Q?hhpNdRyk0qOrmNj+ZCx8nJZO90B9KmCEbTCIkX5ow02zo/9oCpIKpURmC5?=
 =?iso-8859-1?Q?2r+CMRmbDpg3pFiJy0ZkiSB0obCIffzSMxUqHBfI/396b145Ad4OFAHXvq?=
 =?iso-8859-1?Q?wt2eZpesBAOwzb9YIaNLwFXLELPNgcNNW/nUtx7VXPPG7lz1t3a9O0Eser?=
 =?iso-8859-1?Q?D2PRGapNYidXu/PbjjPIohmga3sb79osB6uFz1mbFdc3y098Ri7FBepDCA?=
 =?iso-8859-1?Q?rUnmczSUgJQbcVjonDRMdLHoIvvox5eq3CSpaU6sxZBL/2iSp8bX9YbkS7?=
 =?iso-8859-1?Q?YGL99zRNJVC7lGemBL871odgCo3mM+o/N7wJYJcculD2YMkztHir?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e60294bf-ebc9-46ae-a39d-08df5632a7ea
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:26:07.6930
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rpx+yf+M5QqXwWdcir/21dlDixAnj6+45I2miHouKffXTLL2IUz85HI6ySwnN7Uzw7knP/QP5euWGIMyKzGt2D5Fw3E8itclHi76OJydt2DPlH85qU1EbfmBDojmkACr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8428

On Tue, Dec 08, 2026 at 04:27:39PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] dmaengine: tegra20-apb: dmaengine_kill_bh() loses
>   concurrent-caller sync
> - [Low] dmaengine: tegra20-apb: tegra_dma_tasklet() open-codes
>   to_tegra_dma_chan()
> --
>
> commit 6a123e5c2cfd96065da8820341e7d31d34985089
> Author: Allen Pais <allen.lkml@gmail.com>
>
> dmaengine: tegra20-apb: use channel BH helpers
>
> This commit replaces the per-channel tasklet in the Tegra20 APB DMA driver
> with the shared dmaengine_*_bh() channel bottom-half helpers.
>
> > diff --git a/drivers/dma/tegra20-apb-dma.c b/drivers/dma/tegra20-apb-dma.c
> > index 7ff8c0241f61f..2eca4a2567cb2 100644
> > --- a/drivers/dma/tegra20-apb-dma.c
> > +++ b/drivers/dma/tegra20-apb-dma.c
>
> [ ... ]
>
> > @@ -632,9 +631,10 @@ static void handle_cont_sngl_cycle_dma_done(struct tegra_dma_channel *tdc,
> >  	}
> >  }
> >
> > -static void tegra_dma_tasklet(struct tasklet_struct *t)
> > +static void tegra_dma_tasklet(struct dma_chan *chan)
> >  {
> > -	struct tegra_dma_channel *tdc = from_tasklet(tdc, t, tasklet);
> > +	struct tegra_dma_channel *tdc = container_of(chan, struct tegra_dma_channel,
> > +						     dma_chan);
>
> [Severity: Low]
> Can this use the existing to_tegra_dma_chan(chan) helper instead of
> open-coding container_of()?  All other functions in this file use
> to_tegra_dma_chan().

If have chance to respin, please fix this one

Frank

>
> [ ... ]
>
> > @@ -819,7 +819,7 @@ static void tegra_dma_synchronize(struct dma_chan *dc)
> >  	 */
> >  	wait_event(tdc->wq, tegra_dma_eoc_interrupt_deasserted(tdc));
> >
> > -	tasklet_kill(&tdc->tasklet);
> > +	dmaengine_kill_bh(&tdc->dma_chan);
> >
> >  	pm_runtime_put(tdc->tdma->dev);
> >  }
>
> [Severity: High]
> Can dmaengine_kill_bh() return while tegra_dma_tasklet() is still running
> on another CPU?
>
> Unlike tasklet_kill(), dmaengine_kill_bh() cancels a pending work item and
> runs it inline outside any workqueue worker:
>
> drivers/dma/dmaengine.c:dmaengine_kill_bh() {
> 	if (disable_work_sync(&chan->bh_work)) {
> 		local_bh_disable();
> 		dma_chan_bh_run(chan);
> 		local_bh_enable();
> 	}
> 	enable_work(&chan->bh_work);
> }
>
> With no per-channel serialization, a concurrent dmaengine_kill_bh() call
> sees no pending or worker-executed work in disable_work_sync() and returns
> immediately while the first caller is still executing the callback:
>
> CPU0                                CPU1
> tegra_dma_synchronize()
>   dmaengine_kill_bh(&tdc->dma_chan)
>     disable_work_sync() -> true
>     dma_chan_bh_run()
>       tegra_dma_tasklet()
>         dmaengine_pcm_dma_complete()
>                                     tegra_dma_synchronize()
>                                       dmaengine_kill_bh(&tdc->dma_chan)
>                                         disable_work_sync() -> false
>                                         enable_work()
>                                     <-- returns while callback runs
>                                     snd_pcm_lib_free_pages()
>
> Two threads sharing an ALSA PCM fd can hit this via concurrent
> SNDRV_PCM_IOCTL_DROP calls, since snd_pcm_drop() -> snd_pcm_sync_stop()
> calls tegra_dma_synchronize() without pcm_stream_lock or buffer_mutex.
>
> CPU1 can then run SNDRV_PCM_IOCTL_HW_FREE and free the PCM buffers while
> dmaengine_pcm_dma_complete() is still running on CPU0, causing a
> use-after-free.
>
> The same race affects the dmaengine_kill_bh() calls in
> tegra_dma_free_chan_resources() and tegra_dma_dev_suspend(), allowing
> tegra_dma_free_chan_resources() to free descriptors while
> tegra_dma_tasklet() is still running.
>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/cover.1796741955.git.allen.lkml@gmail.com?part=23
