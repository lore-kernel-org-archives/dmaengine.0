Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796076575;
	b=GXgle4zSWAr66ffUBtXZaxiuPYzKR24Y6TyX/c1JGGd4DFRWwu7fSiOmf2hy2IqaPIVi
	 thQiZexzB2RdZeKvQMqq/XrvDyzWNGFDpi6xJ7v7yIybARJtSgwxfdecmfdD7r+v9TYMt
	 IkgOzBOg/QZed4r9f2qh+s3gr9LN09rHMzIAC2KdOiiDpNxegm37NrpGjXlXJlLt8wY90
	 eP3oVkMmbg3rv1V18hKbFdw323/1jqy/Qd1zAdRb0DoXoQ7uYbxbY54PfuoWfug7XVAGQ
	 4D+/L09FI+uh0/u8Fi+qjpEAWq824ieth8bhV/z56uVz4q4xcHXuaWyWZQLY8CPfmpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076575;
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
	bh=Ii5WiwGspWCvS1EkFnWlSqbEgpChT39Cb00RHp75bu4=;
	b=ztVuomWpOGMtEfxmrl1lixfA6pHr+iExrWkNlICIm4IzeVTF2IgOJO0erguF3YdTcZHi
	 2aoBnlHLPX+hZ0y4OQnQh45Ii5+/nw3IqtKCHt9vDMgHLIZDryGk9tIEZU2Ze8qt4dl7L
	 sZKUN4PDjnxNNE5JCo0TB9e+4NUv0m6sZKJ6ucNtUvd/ghxyYdoqnl4PfDnVgqN1IjHd4
	 qrt8aMdVItfiWJhzyXou0JOmKI4J5t+uNU05PZjKXaauU1nU9+y/dz3tvDoYR0iK8hxU4
	 sWEWXU5xKRQdwz9NhEXtSwTol0kGw+ZpmhB1U2uKscPjSrqgGAEtp7qhYi9VUZ1zqRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=a9eDXC50;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.49
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011049.outbound.protection.outlook.com [52.101.70.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57A6606A31A;
	Mon, 30 Nov 2026 22:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A57A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=a9eDXC50
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=liMA3ITbs9XX3AqD74SvpfEDaoB3ZDQhvg/jcTcPpfWGtuf3tq71nSRWhpLDm/5CZUcXthjMNF2hKSuSH5a3vnx3ToiaOMZgnMw4ag1Tk4ox8i2icyUmEsKaBIaS6TCGYSoBzYQygC4dT7UbwMPIzfYpKHkqrO9Q25cZiv0AsNG0eLXhuSTfdQDXgQ2apC7mvORkoPZsb9PZSSFUrOfkIV41BuuYaMIX9KbFSKav1fjIJiE+eRdCNCjY+h8o8I2enxii9Wh84MtSSoXkH5FduONg8oNKmCcH1w62mywT1d8gcsXtfPyHgpYeRzCe+n7NYHD2CFoJXgjMSkg4DdN+pA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ii5WiwGspWCvS1EkFnWlSqbEgpChT39Cb00RHp75bu4=;
 b=zMd1lPF4ybtkREcuJmqAeSag0YZuzjxbDSLMr49Tr6/WoEmAZavDeNdghfeNS/u987qkn8tBcg9IbA65HaYnBh85ADnPd8CvOfF0m6vAFkGawh3yZTxs6pDdgup7cok46TbaJ4yoQ3QHM9Rf5bpveKIUiwuppea/LG+1O5n6xRvl5dT2XJ/FDtgGK4qiLpRLbPP1zOoKPWuxH35oPMy73WmX1qfAFrKLnPlqdoBmkRQoKp97mhDv9ViUPF/49ElaxGyXyj74S6e7myfik1BFDUrH+Xu08q4VHtC33k/Qw4DA2dFNzbuLYL5sMUgZwB+qpd79Y0WhY5t4uvI68Acpww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ii5WiwGspWCvS1EkFnWlSqbEgpChT39Cb00RHp75bu4=;
 b=a9eDXC504CkDFtoaVYUuy0402d+kh+QP3uUAU6lNtmpxD5ZqH2sflFQRbuZgFfNk5/bm3EmCbzS+zSnwmLVej0NQM+sjjcq2ZwoH04TKnTqHPRUtdthFP3mihp2VtM8QsOP8+uyzRH9eJlPdU797Wi5IO8/T6jE1wp9Mh7G5hcmNZzc2qTO2koXkcT7f7fWBNi7hArkEZVnAdcSb93McvtvurVInDTTXGirm6qNd+VEsNGV6f7UQj9+4ZKGPODrgL+fChpSs2xwApSttBhrUTrIv71cvgwyMF7tfGmpFeljjLocFs4WxMRSsHvK+QK0Gwl79jcOK4CWVOck6pTZKfg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB8152.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 30 Nov
 2026 22:09:32 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 22:09:31 +0000
Date: Mon, 30 Nov 2026 16:09:22 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Dan Williams <djbw@kernel.org>, Ruoyu Wang <ruoyuw560@gmail.com>,
	Zhejun Huang <zhejun_huang@linux.alibaba.com>,
	Changyul Lee <lcy8047@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] dmaengine: rebalance a dynamically registered
 channel under dma_list_mutex
Message-ID: <aw30EuN0a9N04z3b@SMW015318>
References: <20261130195203.1901143-1-daniel1.byrne@intel.com>
 <20261130195203.1901143-5-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130195203.1901143-5-daniel1.byrne@intel.com>
X-ClientProxiedBy: PH8PR21CA0014.namprd21.prod.outlook.com
 (2603:10b6:510:2ce::28) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB8152:EE_
X-MS-PublicTrafficType: Email
client-request-id: b46489c4-6643-47e8-989b-b72407ea84bb
request-id: 3895bf05-fb2e-4dff-e91d-08df4f2e9c0d
X-MS-Office365-Filtering-Correlation-Id: 3895bf05-fb2e-4dff-e91d-08df4f2e9c0d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|7416014|376014|10067099003|56012099006|261102130727099003|261102123227099003|261021121427099003|261026121527099003|261021123027099003|261009223027099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	oKQNVOVZGhZ8LJOQCaqp1YJxOF7CkCWTVk9dIx/c2j/AgSg3cBWww8hLb+dt6TxEfOCYwrz6sXKFYxUHSmbWLKQn+dAe8u+EkW0dC+ZcrKk1bPJXjdolJA2XlXUx0sQY4srVGam079sK9GCf4VJHYqWLq9FuiBroGGxRc7kyqOiRyrAOlOjxZgj0OfUut7QzPUCRc0LA2+/18lMc8o8YDfKBHbDKt9o2qVeNLG1fFXhMthvhSycCyc6htxTxaZQ/MoFAm8iQaw/sn+BYlt9Qoae9ajSVamYxCXOyagHITNGXlcSjrAikWhUfZHiOt+QsHuLyNwhbPS1YzHUSdSbDshSpEIrjjGb7LHnxFMVGtluFyFl3J1KlsVbKAbiLNwDY0oRQGz6dF4gbxeViK2eYVoj2QX0B7FkFeXkyHaJbpr5pI7gNkoAOxqrRxQuySXFIRcujmyDpM1ahnxm7kWEolcksuLLUstGcbrHylOTDuAHuJQs6NggtfU01tuDqJslZneOUG0OiC4sVEBUPiHlborHW6YlOU7v2azElaibHwjeRoOnaeUtXWtyGJED93SCfq7e+g46gC3WndEMQFfPyogWzfVIiuKL2NoQBOdHYFLfjgqN7M0F9Zq4sJXJPHQfGIt8AJ2bcg+zy1fHQdUhspM73ElP+dNKQdHrACjFvz6E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(7416014)(376014)(10067099003)(56012099006)(261102130727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tHl3XNZQbZkcL2lecsVljDrlDQof6MsELWiDNrvV490yuT6mF1XlriJl9tI+?=
 =?us-ascii?Q?ijvHhgxraAdFz6iAyqjDig0ZVdhrYXiDflWUOHI33BR3dv6KvO9t3QCsiBM1?=
 =?us-ascii?Q?s5tbyv83VPx8LkH8BaqGv9YG9lQ9Ls4b7za5oh7m0PY3gs4rbQZ8OZMBENn0?=
 =?us-ascii?Q?4Tqmxx6gOlqw5UtQpj7X2Sn2dTCPwvyag2kivqRE4EuN0SUvzcweWaL4kNda?=
 =?us-ascii?Q?6nKKyQxWcpAcFjP/2NzgVSUTi6PCZRVGJ0ysX3Ri/2EzF25l6NYicEQ4rbSZ?=
 =?us-ascii?Q?g3MYqmRDNX2ZzZLilRpe+zWh7+K+klm3KsWLs5WkbIsig/38PZUwqHpYlOuY?=
 =?us-ascii?Q?ynQBj38HpXBjjAS5dgvpsk77qX5kxpcwWn59o3W+CNuA2KYfjlsPLtM8vr1I?=
 =?us-ascii?Q?/xx/KqawhiiqR818B1t6bK81FGdZ01DhJ1nO1QSu7h4ZkIoL4hH4nQbM9eDv?=
 =?us-ascii?Q?CP7tKMGzcCzEGfee+028grtkPDZP6vBonGUxoPFrBIKffuLfM8X9MEw8DBHw?=
 =?us-ascii?Q?Z/djd2Vhx1rqdcaaNeJeBGTI+KGmgBpPOJ2/Baw8Yf/WbZtZZY0496O4UOJh?=
 =?us-ascii?Q?BKSu+LR4G+m0wiDXD6pWCAamJKv4TxC+Q7kfJEBoDeii330xzLQeaebHEVjW?=
 =?us-ascii?Q?ve44zMcK5m535Iz0TI/aOG9FrbzCZEfexyJQlmnhgn99EFGmaecENPG6cGmd?=
 =?us-ascii?Q?qdhIRJdncsk3GUKfS076/h+GOGyhpAKvMoRMwqk1eejZNv/QUPlzOFyumV29?=
 =?us-ascii?Q?NYjVeklOn2OXIQO5z0hSJRY5CMhJ83eoRkHKXfUlwf8Ytn0WXkwLQf3M5AwC?=
 =?us-ascii?Q?nIu3rAfSvGzH+F+Qhj7u5yVJapj2nLQTSy6XuVmic0uXdyXnqvTE/2fNoaD5?=
 =?us-ascii?Q?OuBk3x2oMP0mnvPWAsHZ8W/ijevAsTFU2na+gC7wGzmHW2d+uINTr2kySpqP?=
 =?us-ascii?Q?jpTmMJgPEnXXB1Blgl0+FhrL4FgJtePR+xCeQcl4N3/8quQlO7JMB+cEeE/u?=
 =?us-ascii?Q?vlgAhUFyhklGFAjYGy1D+zF7jlrtOp0iOgZWrhzFcc7ej8FeVD8aVtZQkjMR?=
 =?us-ascii?Q?3WLCphhIhCyilDpiw5pe29AEpo2HBGdhYcM2NyphVokG9GoEBzIGZA2yo6Qg?=
 =?us-ascii?Q?MUnjJ7J4ammHnXy8p1rzYnOyWR845WbzM2rViPfeAS6cteTSuMgYhTzVw1hg?=
 =?us-ascii?Q?2yit3kqiHxQtGYZm62h2uEkL5PBmu+Q/B+nn6td3u4Ryolw8iA8Hax5Maw6X?=
 =?us-ascii?Q?jPFnlqBDJmFAIEKcPDGCarZ5+QT1US6ezbX+QTXjlgjhaURbtZfLg7M/FJ6H?=
 =?us-ascii?Q?lYgaqkIpQDI3eHR3DrTQ+nWPp7hZ5fnCR/+8lL3N5uqCokz+GRJoBe4KtcHg?=
 =?us-ascii?Q?CLwOY7ZDGKLgMxdiliILICXW/kQkqQpSMgsZR6Fhi5mqaA5fVfRvFrzGM35u?=
 =?us-ascii?Q?cT+v7VS507EP1ZzEtPNBVxejLODt4QaRkJ1JrsF9mJcC1pYi5o/HnOdZQQDJ?=
 =?us-ascii?Q?b3dDWjJ/gWuD8hfj2eG15pVMbNtGa3dbKp9A3dHQOHm8VGuIoIXQN6EYMczg?=
 =?us-ascii?Q?B/K7dPs6IX9g6EiVD9lO1J9tYGaTYO1bIb7pDgQnkXsdJvIHBNNxw8oZZxQo?=
 =?us-ascii?Q?80ij51NhLozP1n/DoC1WkNdnqWh0J0nnX+TXhRvCBO4qUp5kM475HGVAuv3D?=
 =?us-ascii?Q?cXBn91OYUVJWo6RTfF4f9GU7SDliZjq5IFLJeHpdsarH82DQ50Opubiz1oGi?=
 =?us-ascii?Q?rny8VDmY8j7SUOnDflxPf5hWsP+nG3b4j3bNF0l4LVZf/tzkuvDY?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3895bf05-fb2e-4dff-e91d-08df4f2e9c0d
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:09:31.7958
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cthpR08uxeETYYdyLygXHhw1eS1pufrK3ikac1UhLosBp96NC2V5VVpbCOv0fbL+NpreiokfovoQZ69lnm+LXvet4dSDmi0ZJu0fmxoVn99dhPFSnxHih2X6wimW6OoP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8152

On Mon, Nov 30, 2026 at 11:52:03AM -0800, Daniel Byrne wrote:
> dma_async_device_channel_register() and
> dma_async_device_channel_unregister() call dma_channel_rebalance()
> without dma_list_mutex, which the function requires. It clears every
> slot of the channel table and repopulates it from a walk of the device
> list, so a concurrent locked rebalance from dmaengine_get() or a device
> registration interleaves with it. Public channels lose their table
> entries until the next one, and a device release can delete the entry
> the unlocked walk is on. The device's channel count is bumped without
> the mutex on the same path and dropped under it on the other.
>
> Take the mutex around the two rebalances and the count. Neither caller
> holds it, and the helpers underneath take and drop it themselves.
>
> Fixes: e81274cd6b52 ("dmaengine: add support to dynamic register/unregister of channels")
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> New in v2.
>
>  drivers/dma/dmaengine.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
> index 85a98aae6a97..49ecbdaf6dbb 100644
> --- a/drivers/dma/dmaengine.c
> +++ b/drivers/dma/dmaengine.c
> @@ -1137,7 +1137,9 @@ static int __dma_async_device_channel_register(struct dma_device *device,
>  		goto err_free_local;
>  	}
>  	chan->client_count = 0;
> +	mutex_lock(&dma_list_mutex);
>  	device->chancnt++;
> +	mutex_unlock(&dma_list_mutex);
>
>  	return 0;
>
> @@ -1159,7 +1161,9 @@ int dma_async_device_channel_register(struct dma_device *device,
>  	if (rc < 0)
>  		return rc;
>
> +	mutex_lock(&dma_list_mutex);
>  	dma_channel_rebalance();
> +	mutex_unlock(&dma_list_mutex);
>  	return 0;
>  }
>  EXPORT_SYMBOL_GPL(dma_async_device_channel_register);
> @@ -1227,7 +1231,9 @@ void dma_async_device_channel_unregister(struct dma_device *device,
>  					 struct dma_chan *chan)
>  {
>  	__dma_async_device_channel_unregister(device, chan);
> +	mutex_lock(&dma_list_mutex);
>  	dma_channel_rebalance();
> +	mutex_unlock(&dma_list_mutex);
>  }
>  EXPORT_SYMBOL_GPL(dma_async_device_channel_unregister);
>
> --
> 2.43.0
>
