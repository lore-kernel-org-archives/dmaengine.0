Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797448604;
	b=4ZkTLeyiOoa71/csMBn14w2fd9t90wTdNxhj0e+SQ5GlvqZKAe9JISmiWRHbRECMos5x
	 oX0/yZtx4gfjk5leXfjBJS630B0jcawOb4h6F2XtxpzSK91ykb8yGgLWNv6kpBIi4EuiH
	 PnLvwrN3MwilQkDc2Tu5EqMS5pVHj4Eyb4X4DBH7av0kMxqsrNlXoY+uISLzJj3kPMc6Q
	 lRr1bEL0Q3dDzGIfVwr/ZdfQiiVFH1DMND6uhk6UhcFxtlFBTnuifWKwqkqx1v6/osW8g
	 6499XaE3NdzKd6Uqdo3P2pVPe05OvuGWHz/OeJq5b5rXvExxj54r2aIlcCEXSGW4kwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448604;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Subject:
	 Message-ID:References:Content-Type:Content-Disposition:In-Reply-To:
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
	bh=pT6wYa0pRduD/UuCdgepMLyJ3R4N1+22QNgLN1xCskE=;
	b=23PDyFO9BG+GT23uDXxSXQWaNAuqsDCbr1SfxunZKcOc2GfLkc2NT1KNEQN3TX2G50a+
	 Y8Yp0ys0ZsjFIFuhQi3itWruGgpREMHVDjWeZkvHFsekCaWCCPCdeKDaHSduqKU80kYyA
	 e7tMX7wsdj56D3uV/iLDgE/iXKlsluq9444ohOhbZcYaOqSatqrUu2yPsU9LmmbGCtH+H
	 ViDoGDMp6LRBOvDMAOEHDXTQ8fmQHIbt0TCOgVncp/WT3PUvxK7gB5haY5fLWw/G2IGrQ
	 /mA59OjKxTkceN9Zq5BXLog+/MZMYEdIVQuoBHb40Nf1ItfxGdjhmgAGFJMHTk1jS4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XiS+Yj+P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.70
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013070.outbound.protection.outlook.com [52.101.72.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BEF5606A322
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 19:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BEF5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XiS+Yj+P
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bnWeecLmSPjrPTjQBNNJC3ti2NGPXUF/LslrwC35bMf2n4SsVSH5SDIOCChSC4scMmgAYbAtamb7kmx7gp9xjO3AZcMiVk3FwNpiB4sPnfylQXzAgSDtVLe2vipPLiGpFTTXcRDCmanY+SNK9YjKhXlGa0oCbnf8RTuIHcHjyqvaVmB1b+fXd/Iq/Y/AKpMRVDaXeGwNgjK92sM+bcE8c5Ifov2Y549W3kUgNnBkLoiu4ZX9hsuXvKyWMdoa8gzgMzht+ezp4ZSIjOSSVjjnoYkK25OikCDKxcHUlzlM3+f0uAcNgCWvr/wwqQjweOTmz2Eby++gwzfaPqltDdJwNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pT6wYa0pRduD/UuCdgepMLyJ3R4N1+22QNgLN1xCskE=;
 b=fob0/KdJUYpjMlnMwL6vmoa6IJskVlDkJKliR0nrZovYraaReqBaPdwfPyzLEI3ZJ5iHWldjY4IivYlGZz63W9JCLuNaL7sxXpRzijV5by5d1U7KbV/SiuE5Vnl/sbhS7chqJMFfhdxULR1mBXepc7EYD7DETmlZ0zUnXqR+zOpVPiejuWO7TYC3uJa8xxOXyAb7zwZXN8wAxLvh7PW/raWHH8dLfIuamYaPlDo+kU4t5/MWKw7JGgdmQsjDysUGiPKt6oo/h6W5jHA2+KBfYygawF4ZIYp5gG9kkm3mLk9e3cTxO2rgNIwHs5kcoV7ynCFA6EOplY7m1BYy4dLvkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pT6wYa0pRduD/UuCdgepMLyJ3R4N1+22QNgLN1xCskE=;
 b=XiS+Yj+P2Hkw8KM0nbVwAGGhPQQYiXeSyBxtl4WVA64R1z99Pc0x3HHnG7lDTS4aIE9HkAxhUe/AzlaQXJ4GKsj+Tu9yL7K60WWuFpHhoLXXGWzJFxZMjLAVojrrkI46OUePv3F7+jj7u1wM/bnMjQaPt4pK4ncHO3D8tWuBXddokvoPzLhEvwDhX9cIj03/4Rfy1C3bAFT/1L/nCNymqQ/tR/DE2rb78MRF9EiscU0g38NKWc7TebZo2a24h0GyazuCJrEYN373YVOJyyz980wPEIG2KjVHJwC4IAPDJb+S/KJTiDQulQNtyTz91qhu/8Sn4yNX3rPU445LuWUUVQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by BESPR04MB029352.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 19:16:39 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 19:16:39 +0000
Date: Wed, 16 Dec 2026 13:16:32 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: vigneshr@ti.com, vkoul@kernel.org, Frank.Li@kernel.org,
	tony@atomide.com, dmaengine@vger.kernel.org
Subject: Re: [PATCH v2 2/2] dmaengine: ti: omap-dma: Bring back errata i378
 workaround
Message-ID: <ayLjkNBpJ8lu64Zp@SMW015318>
References: <20261214053147.372439-1-zht_304@163.com>
 <20261215080558.479620-1-zht_304@163.com>
 <20261215080558.479620-3-zht_304@163.com>
 <ayFf9PoNmg54vVc_@SMW015318>
 <ayImxuMTaRdXXzUa@thomas-vm>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayImxuMTaRdXXzUa@thomas-vm>
X-ClientProxiedBy: PH7P220CA0020.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:326::8) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|BESPR04MB029352:EE_
X-MS-PublicTrafficType: Email
client-request-id: b5304ed3-f05d-4106-bdaf-737899c7b33c
request-id: 4a38faf3-a946-4b61-445e-08df5ba91c17
X-MS-Office365-Filtering-Correlation-Id: 4a38faf3-a946-4b61-445e-08df5ba91c17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|19092799006|366016|22082099003|18002099003|10067099003|261021123027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261022113327099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	jGZhIJ2Mq0kBnRcriz8eHXXNdZXbDmsN4bXyUWcvWXUtCRRDmMd98ew8m2eU4t15F2TCa16rgZc1nduJ7uiWKJWKsPFnA5vWqdv3YN5tFykzmX1/fvk6m8JWL4xyVa5xE1BIjYB23gR5HdXDGN9tMfEnyvYv456mpR80E42HBHBI1gQPMtl6JD03FzxOF337Zea487Eh3ty+9jZaxjBJhGH0IUCfXAHFpKbiR9gJVQfBsYH3zkC+QHLqtszHSbj4C0P6K+DPi2KY9HSrmJ5LDKOsAWX/5QZPdIm3FG47pBi6LriLpHxsK4DDhklaPLFwlFahIFShvcOnX45kG6O9puKcvBKpX5f4zHK+rb7F5Tl5qgBK3RRmvx0eicd5H5RdEi00sQdJoEhsr91kCgfdSUqksnronTb1+73JGJ06K4Sf4dudKu1lgq6Eq9IieXC4gVJEu9G4UzdDS5HUddsua4my5BNlN4Nmfm9UwqlA+pC9BKIf1XJRbNcC3mEvqHVmH6HkYxHLSvB7Iz8MG4SrsVogL1buLx6R08jHHb0VmRWf7Ra/m0bv8FuoJHrIib8MArN3d/AFRw6VcVLvNsFF33Soxzt6C9HHql0eapcNC0mo/E3+KS73laSTzjenIvRX8mK+KjRYH6XqmPQw7wBoN23OhElyGuCAP3kw9bP3EAk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(19092799006)(366016)(22082099003)(18002099003)(10067099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022113327099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hXRNLbe2Zt4SH14f1QrByqre2W8IfWCDz25miVmt5aFcRhPXOyWDYg/fuGHs?=
 =?us-ascii?Q?ndtl5dc9BeooG7po06UKmxiqHsSIULVozaI0iuqeaLQ0/Ww6yHKvvmV5Unls?=
 =?us-ascii?Q?fUq5XlkaNqt/jwLVTq2p04o/mPb10QzCRwHpIQvH4/dOQM7+Vl+BxBsWzwVS?=
 =?us-ascii?Q?HWu6SgZhw+2bmHVkcH4Ty/e/oIewaylQ84OkXtS96MPQNKNF5TbbcFTf0SBt?=
 =?us-ascii?Q?PI4K9N98BMmNaSCSnb7fFYUvrpxeJcK/Oj22FbKcCJIbxzsaNBxR578cDPy5?=
 =?us-ascii?Q?tZKlT0I+oADdH9ruUooDpgE2ynmkFzVG4qXQVL+Uma7Ej4d6fDWmkY+qMKFy?=
 =?us-ascii?Q?tlQditDm2gjZeChYGsMtj9XPSCEzkIyBhGoFfjESNxn9oP1QOxQEI5jKW14G?=
 =?us-ascii?Q?f1A44FH/ka6+GTPZ0aU8Oh97E0lFBMSM95GYDUs9UduE73yNAIrrK2irOYqu?=
 =?us-ascii?Q?dNykBzdPHhagTOpn4vM5UZY9UCQuWmSYbAd7J0NavtM0CpwagYHWpE/gOjrX?=
 =?us-ascii?Q?b4X101nXR2SUyy4VKJdMbO2bsWu0bxPGOsLhR/r+ayvX6dnvCEWFmVF45x50?=
 =?us-ascii?Q?9hVNifBHXzvkre+zbS+sAJybrwohenyZZgm9S6DuB2VUSEo5loYxt6vAElAt?=
 =?us-ascii?Q?masAYOp6mvfYB+5ttC914QmIMpkFFqWD1sexpsGrrZBn8MsrJKg5tgsRLhaN?=
 =?us-ascii?Q?h8MfC/Tm9tvojp9IEaIjaMyBRm7YiMAofalVKGOqp9orlrPXFSKZf03onmC8?=
 =?us-ascii?Q?PwevmkTq2JMEODdSl9m58yeEY4DsNAh+e4PftOG1+qxU7IBHNXb0ejyX5Zy2?=
 =?us-ascii?Q?hqHEletO18jrK34XLTJPpEN/oRryxIesIOqQmp3obXpvaw7goFLM/ETthSG1?=
 =?us-ascii?Q?EdsKzQ17fBqm49nJsO+9udXtR05QoftTIE7ZurmGMiNzM3b5vKVAJmb9G/Vf?=
 =?us-ascii?Q?zi8GOPz1hlWUHMz9uHZhR8Jw3ty9cu9lq3PXY3JEwSImSMFPG719ZF4WlgZ8?=
 =?us-ascii?Q?40bBokRglw+1tOaHgH4HnbXtqxnnCWiVEYiQXLIJUrYc6ExaRVQCT6OuOXVB?=
 =?us-ascii?Q?OH05MIWHQ3Mmp+p4TgjIL8uEql9FCf2xRXwZP7N+JGGWuvFK6CVDnQWrHRIE?=
 =?us-ascii?Q?v63Z/scTjf/76a+i9xeerG8pb8xvT+lxt0Qv/pbwwBeX5bJK/UTVQvIyvCv3?=
 =?us-ascii?Q?MriTs3fO9YLngjoWi14ieCoJs1OJ0Q0eWzBhGWAzVcfydOHrioN194L4L0Xj?=
 =?us-ascii?Q?XNHteHJDvd7QUFu6z8oCgaMsUasfos40abHQ5K1t166sFSVMDbOl+0tkazfC?=
 =?us-ascii?Q?1ZcXrb3sEV8HyGUGPXc9qG+/vCAcKl7iqW+W6bJaCOPqVlSqCogzW3DXZ7Dz?=
 =?us-ascii?Q?mt6e9LCSupp7jPD1kJ1AKBLrlh9AXGurVu3t9oYScZSCGHzYWpwQ5qyMf0Ed?=
 =?us-ascii?Q?tIqMdkIz4CAz4GNMAOi58lL9I6p5zaPY3JRZOuAQcyoyO0F3dPIEcjd6uaby?=
 =?us-ascii?Q?SGCzuvczzzgRaoEjtZEGPmoqbt8n9PvoAr4Jibo8ApIs3HMxPRUU1eugKUmT?=
 =?us-ascii?Q?dtfleQkX0P4xJcwgpDpjhD5KYSxBpniqyhdsIC1g6NZRDuXxjDWcxTFGabe/?=
 =?us-ascii?Q?Mk/qheDlw991gtuhswD5riVmr8NEGXIoy8DS/s0pyZ64OBdmAXc36AkVxc4G?=
 =?us-ascii?Q?7ORwqgGDAn6e/Qk2dARddhcjr07HWSCdYIDRFi2Oh3ZFlx3qNA2+91rxEmkb?=
 =?us-ascii?Q?ySzPewyB4SSA8NuaTlnvUM3QxGMYyrbses5TR+v7IoVzPXgFdKjr?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a38faf3-a946-4b61-445e-08df5ba91c17
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:16:39.0932
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ORdGyvAa57fMW6rDwD2F/aB2YNxA/mHe4wXwuzt/RSbzTmN+kNpgBqZGdb/F5o6bgADesZy6WDHxGxpULm75UmztPoRcHiQcGa0B99Vdtr3obrVFh6vy2Vyw8nx/1wo5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR04MB029352

On Wed, Dec 16, 2026 at 02:15:19PM +0800, Thomas Zhang wrote:
> On Tue, Dec 15, 2026 at 09:42:44AM -0600, Frank Li wrote:
> > On Tue, Dec 15, 2026 at 04:05:58PM +0800, Thomas Zhang wrote:
> > > Errata i378 requires software to explicitly disable the channel
> > > after a transaction error. That workaround was lost when the IRQ
> > > handling moved into the dmaengine driver; DMA_ERRATA_i378 is still set
> > > up in arch/arm/mach-omap2/dma.c but has no consumer left.
> > > So bring it back.
> > >
> > > Fixes: 6ddeb6d84459 ("dmaengine: omap-dma: move IRQ handling to omap-dma")
> > >
> > > Signed-off-by: Thomas Zhang <zht_304@163.com>
> > > ---
> > >  drivers/dma/ti/omap-dma.c | 54 +++++++++++++++++++++++++++++++++------
> > >  1 file changed, 46 insertions(+), 8 deletions(-)
> > >
> > > diff --git a/drivers/dma/ti/omap-dma.c b/drivers/dma/ti/omap-dma.c
> > > index 26103bde6a21..9a24c8ef97f3 100644
> > > --- a/drivers/dma/ti/omap-dma.c
> > > +++ b/drivers/dma/ti/omap-dma.c
> > > @@ -538,6 +538,18 @@ static int omap_dma_stop(struct omap_chan *c)
> > >  	return 0;
> > >  }
> > >
> > > +static void omap_dma_abort(struct omap_chan *c)
> > > +{
> > > +	uint32_t val;
> > > +
> > > +	val = omap_dma_chan_read(c, CCR);
> > > +	val &= ~CCR_ENABLE;
> > > +	omap_dma_chan_write(c, CCR, val);
> > > +
> > > +	omap_dma_chan_write(c, CICR, 0);
> > > +	c->running = false;
> > > +}
> > > +
> > >  static void omap_dma_start_sg(struct omap_chan *c, struct omap_desc *d)
> > >  {
> > >  	struct omap_sg *sg = d->sg + c->sgidx;
> > > @@ -614,19 +626,45 @@ static void omap_dma_callback(int ch, u16 status, void *data)
> > >  	struct omap_chan *c = data;
> > >  	struct omap_desc *d;
> > >  	unsigned long flags;
> > > +	struct omap_dmadev *od = to_omap_dma_dev(c->vc.chan.device);
> > >
> > >  	spin_lock_irqsave(&c->vc.lock, flags);
> > >  	d = c->desc;
> > > -	if (d) {
> > > -		if (c->cyclic) {
> > > -			vchan_cyclic_callback(&d->vd);
> > > -		} else if (d->using_ll || c->sgidx == d->sglen) {
> > > -			omap_dma_start_desc(c);
> > > -			vchan_cookie_complete(&d->vd);
> > > -		} else {
> > > -			omap_dma_start_sg(c, d);
> > > +
> > > +	if (!d)
> > > +		goto out;
> > > +
> > > +	if (unlikely(status & OMAP2_DMA_TRANS_ERR_IRQ)) {
> > > +		dev_warn_ratelimited(c->vc.chan.device->dev,
> > > +			     "DMA error (csr 0x%04x) on channel %d\n",
> > > +			     status, ch);
> > > +		/*
> > > +		 * Errata i378: the channel is not disabled by the hardware after a
> > > +		 * transaction error, so make sure it is stopped before a new transfer
> > > +		 * gets programmed.
> > > +		 */
> > > +		if (od->plat->errata & DMA_ERRATA_i378) {
> > > +			omap_dma_abort(c);
> > > +			/* don't complete the cyclic descriptor */
> > > +			if (!c->cyclic) {
> > > +				d->vd.tx_result.result = DMA_TRANS_ABORTED;
> > > +				d->vd.tx_result.residue = omap_dma_get_residue(c, d);
> > > +				omap_dma_start_desc(c);
> > > +				vchan_cookie_complete(&d->vd);
> > > +			}
> > > +			goto out;
> >
> > Not call vchan_cyclic_callback() and restart DMA, if err happen at cyclic,
> > does cyclic silence stopped, or hardware can continue?
> >
> > Frank
> >
>
>
> Cyclic will silence stopped as we already disable the channel. so don't
> call the period callback on purpose, to expect the dma client could
> detect it and restart the dma request.

How client know it stopped?

> Or driver shoud restart the cyclic
> itself?  What's the preferred way in cyclic dmaengine api design?

There are callback
@callback_result: error result from a DMA transaction

but not many engine use it. I am not sure transfer error really happen
at real world.

How do you test this case?

Frank

>
> > >  		}
> > >  	}
> > > +
> > > +	if (c->cyclic) {
> > > +		vchan_cyclic_callback(&d->vd);
> > > +	} else if (d->using_ll || c->sgidx == d->sglen) {
> > > +		omap_dma_start_desc(c);
> > > +		vchan_cookie_complete(&d->vd);
> > > +	} else {
> > > +		omap_dma_start_sg(c, d);
> > > +	}
> > > +out:
> > >  	spin_unlock_irqrestore(&c->vc.lock, flags);
> > >  }
> > >
> > > --
> > > 2.53.0
> > >
>
