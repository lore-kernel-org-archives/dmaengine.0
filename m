Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848124;
	b=dZYBEVlr8PhLjvzLzxaLQbFc9KAFxRocZ7k8xpR3bEMMWs5ztqoee+7kFyb51WsdvM17
	 Iwu2Az6xJMRz1LY2Vgs+qI12JsJJxPn6A/uH71m++j65cbjPXzFYA7IderYJlGeMmMbg5
	 9S380HKYnNmCqiMP4dOCVc4Te7oQpWn8tpbZpR/nItPOVM4bKefQju3xsvM41rtkGn4T0
	 ivPEBLx4r1khMksyhOaVAKJSx16vmZBSvAA/PajAoUNgDg1QQ1rLAvaPAlfWsNQqpmNvv
	 HCk6QfQNlpClEewd9xw8a1uEVwglAvkP3UnHCeejrhWqEA8p/UhKVtVCkpUSfE4SEkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848124;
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
	bh=69SiSqZWjSqo+MeqKm0ttGWUVUGjmxDPtWzQRqAIh/s=;
	b=KTJnlI27a54Cm7Mjr+to86Wk+DDLSKira8YiLAaMDZjBbSGWOqdXVyYNLGZ2icWXmr2d
	 kzU7soTDJxSvMDqNY9gDQkSNWOZTnKUfHwPcrfLYZb1Smt0uxlVMAJR64fyU1g05TMwCG
	 LAj8cCFH57aBkh4Z4MCMpGFEt7mYxzN4fXl+B5rxJt1ITSSw6dmhWgzZb2Bxk8hTagZDD
	 DaPuv05qSp7PJ12balBGDu8HPz7iDLJtoZ9+/KfNcq9iM9SQZSU7rqqMH4nicawr0Gjg8
	 haHqFAYbzqGwa6SPW/pV7UG5RZ8yol2zAEhueeFiJGMMYiTP0JMpn1LwuinQcEHEN3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Va9Wkk8X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.17
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010017.outbound.protection.outlook.com [52.101.69.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE75B606A33E;
	Wed,  9 Dec 2026 20:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE75B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Va9Wkk8X
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cPci6tQrjiuU6Inh65FbPzf9EL3Umw7exhNM5Vj/PpG8Piif16i5odqsWq6Ad8nNMBo2f6aM9JbNiElUC+w9gJewcZVBFF1Z5TFS0FVhtyZS06M9y+1D/0XdOto6/syDdshV/rOL2wbsxvm2V4Nv0TcuNEQvHEg8ihTPA+jUsYjsR2Po46w9X7qgJmALLOn6kul07T3868Ngd7GAXUihws+wRCikPO00XcNkb+OSuIVwCaPck1uU6x65WjmIer9RrmIb6U54gLBq9OBRJdn0hf8D46Ad6iEXAx7SSiYIZjDx0dnoGjQwUqSAvCXmolfmgod59ONiD7Jwh6XAHTfKEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=69SiSqZWjSqo+MeqKm0ttGWUVUGjmxDPtWzQRqAIh/s=;
 b=b0K/hhp2Jz5aGyKIGdYXLUTi8XbsfbRFhCW/0F6+3u6RoE9XqXQCYqsTOv6cODpmBoWnmePVYS1h+8CjqMBZKxQ7s16dCP4wR+ui5UciAy/X/xa+GJC/bVxKEl/ZdPErE5mx2JOyG7BkhiEZZ0JKn01BpStuhQewMsNQ/wuj71fJoRttkulVmaeD4lnnEKKvmRGw+SYRPIKekseXPiJ82obMrYwzzYdv3pyCmYstcPRybRg434i9MrpcQD0/JPle3N0usIQzwM/NyU6igQFEumjbmdmxfiOx4eEMDhjp9p6q9ye9U16GAsvTvuK7vqAQW9U7rWtLIocx93RmALtEAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=69SiSqZWjSqo+MeqKm0ttGWUVUGjmxDPtWzQRqAIh/s=;
 b=Va9Wkk8XjvyUR1ioHLfqZCUQfiuFz8D9cZwBuqxV/OVXvHmh47+0g2hlMr2+gOrHIw4fBlUr5oJgCLGPpdi+A6I7OEoyqRKkm/uqpO1g1ZpUSBNqW382vqtsQApAD28iqmcvwGb5i7I9hFfOuBAnnSLavrYj4rlspFc+WXdrQyjHTNrYye4TvifnKeBDalLqML4dnVEjlQ2897z4VbzMe9CdgHsbgOfiu8k/R2tRBYNBEw+p8W76sCwaiZavFiW5ZzFqrRys89ysraujGgFQqD1tWHR0GSTa5Ru0fLiK6GdO/n3ZbUVrIe6UsaSknrOs/JkKfcVVaYmc/oXrsvttFQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV1PR04MB10521.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 20:28:40 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 20:28:39 +0000
Date: Wed, 9 Dec 2026 14:28:30 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Allen Pais <allen.lkml@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, Frank Li <Frank.Li@kernel.org>
Subject: Re: [PATCH v5 15/30] dmaengine: nbpfaxi: switch callbacks to
 dmaengine BH
Message-ID: <axm57sw1WJhvdwCG@SMW015318>
References: <cover.1796741955.git.allen.lkml@gmail.com>
 <13fd5d30eac01d1877091a413623b78abf5875e2.1796741956.git.allen.lkml@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <13fd5d30eac01d1877091a413623b78abf5875e2.1796741956.git.allen.lkml@gmail.com>
X-ClientProxiedBy: PH7P220CA0165.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:33b::14) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV1PR04MB10521:EE_
X-MS-PublicTrafficType: Email
client-request-id: fa0d2949-1644-4aa2-9f21-95359fdc2d90
request-id: 9e063f60-0667-426d-d577-08df56330294
X-MS-Office365-Filtering-Correlation-Id: 9e063f60-0667-426d-d577-08df56330294
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|11063799006|56012099006|4143699003|22082099003|18002099003|261022105027099003|261026121527099003|10067099003|261028144727099003|261021121427099003|261021123027099003|261022075727099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	qNA2tEa8ShKDGAdAyDk/kEpPAv6ub05LG/awe4uMTFNfz0mqyN5dhM2Vk1Vjr3cpofMyKQp5Ymhj3GdT7IvTVl8lHGo+mzdMQ3C3FXnyNjSLu1CUdeLUjVr7TPR1HLh0KKTa0bf0ZGrJwSZOnGpoXTG3tbhfCO74LOm3vM8RQLv+JKfrsju1CIsqdwQ1FjRoSd/uEG5eErGT4vz8SOf2IR+qpuQu+45V5OYxAm/CAC6Bx221IwmzN6LvfBFerMRjpJ9zxV+TvWAfZcZFg9jc5wLj/oIyFUPqXegWjvxHWkFZvJxZ/yefl7vd/jI4UkHro5EknEmQIKI3VDT9cKbhopXnhJalTxZRRK+Ekvyz+aW3EYEh9BdYOEsPpVuwwE9zHAaq2Ml8PrFn36ryB4IPeM+yVVRUq7+Twxs19qwswxAvTIuzCJO6qN8tODrPH7SiZ0ysoL1xaYPai0bG1zfhNhRobSmDvMLOFspQH7wEQmsN5lkb+XYKs0ECQRb9IQOUyqODZZz9+vXGcwZiwZGasMSk7X0Uabq3Jzpo7bAijs/xFwVHVaMFseYvq6mCVqiM6jjhL432hFqtzNXQoQx9m4/yK9lFSRKeQ3IjSOL7+IQPZJCIZzAr4XtdkMCYhyCo29p14PcBillcCuvfXF22ZuEvX9kLMCDzFUrOXAc44u8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261022105027099003)(261026121527099003)(10067099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022075727099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tHywbdqmRVbB4CgwBAMlqNWisj7+UT8xSpgyO2zHCuECi+IW/SnJJ7+5GnpL?=
 =?us-ascii?Q?xkPqUiYp1FXWfH47+6OTaVGOnN5ZFcdpCxcYApa7yKslZqaZENT0EyIyaDbW?=
 =?us-ascii?Q?LoQyNMaAdxjuHkd8iikPisefNbesU78sCWdarCaL34E3Klt+xwH0ZKLiUFGY?=
 =?us-ascii?Q?Z1LGB+bJhTt03CK9mvm3jQj0WuFKuPq3TSGkk7ITKb6DDEuPdJu/GqWAO/b+?=
 =?us-ascii?Q?ckBVz0SKH3DTk8aa/+IAKoDLxK6gQ21GydwJpncfub+btvpYvXRwVUmtzxsw?=
 =?us-ascii?Q?edpWIYpqcS9dBbNypiyFfoWbs0SMbdXMjGCm8eCEnRvhnLmKH5dVwQNN6Avk?=
 =?us-ascii?Q?6QNnEACIDq3lHpSHwEj987MGhgTzH9WvSSC8kbGgJ5uouz1iQ647pY3bHzJM?=
 =?us-ascii?Q?83BISU3/nRviepIgp7vKvOYQJPd8l4EKmjb1VEbIyl9+Pq+z8U7OTpi8Dv9P?=
 =?us-ascii?Q?DcjGFrRFfTzdQgVqQc2BObnrdLdEQlvxYnnrtXB2PgMtlyEmJdAVHQ5MkTCK?=
 =?us-ascii?Q?UqSCOYQtR7lYE5ndnjYjhqNepzZnTaD/8J1j23FFWzM32Bk/kG8oQaTd6I1O?=
 =?us-ascii?Q?XMGdUu/FWFSJBQ6TwkNpl0Yn+5kW7xMQfhxuU4N2DMDvUaK26ToyjEXXAAad?=
 =?us-ascii?Q?2NO+zFNqqmsRm5MtGjS7ei3npVtvG0K+Bux4pQRMeeav8xUtH+WBR8KmHiNn?=
 =?us-ascii?Q?Lu5aGBkNpckH2JHfMauSxohQlKRcCWMbkhjrthgq93iIfI+UDeioxjFlME6m?=
 =?us-ascii?Q?gS7o7yVq2Jk9WgGRJNA+/Ntryx/yhu0tE3xBb35STT5u1HGbDDNnhDoNn+BM?=
 =?us-ascii?Q?vnJ9kYbu/+TXuqecmrcRj0Aoq0tu5lrJdtFmgA/KfGJsPcU+sVz9f15P3aI5?=
 =?us-ascii?Q?qdb87hRrz0KJzOXYqCdWRjgtcrJSR9p3hpYO/+h9I0AcrZUh1ubOlwz176Lz?=
 =?us-ascii?Q?lyjA/pagg9iT0KuTfk42sHsTMUdbRbIKp5l7cWLaJPkh4gtsZEW2LnlLNFN6?=
 =?us-ascii?Q?OHOr6DnBvSkcN1mFJ/ZBjSnPe+fuGd1tswqCxGZbAHAbHR3CNWMl4wuSYsN+?=
 =?us-ascii?Q?vdi+ma8l1fCEQPleTAJciknp6nXYKzzzRpArPcV7a50MpG5JfzLceAj0bJ3x?=
 =?us-ascii?Q?0RyrbA0O9lolPRHZ+pz+wnthjEHxWeRFOaJ0sAeXdFQaCg77IPpJ8RN6P4V0?=
 =?us-ascii?Q?NGYnkfwT9NvSlMKnTdXc8tpu3PqfcsuHl4WKBaMrfZkQfs8zD0groVc9WFUE?=
 =?us-ascii?Q?ec/VXESVI/y+2ACorpAWV8J/zxby5ktJ0ByG8XiIvaaBiJJrZAi1EFssYEgI?=
 =?us-ascii?Q?BhHCrq3yW1BPGzrZojjA/XJjRMW0i6zWVevWd3fSfBHWKSk7xctz0C5EzSUi?=
 =?us-ascii?Q?ap/3CdzQnWL/7I32n1LIvbmjoVXeeCZ4LIfzWFZlCyGXguDLvv+6LNrzk/Wg?=
 =?us-ascii?Q?bnMaIJRfsMYln4MqwRYxH9iA9St8Uj9O55pBDqEdweVro12b4riO0euAcVbt?=
 =?us-ascii?Q?pfcsXMKL7FuTIJN99Q6x05rM/Dg+YnCWHn44oGGbEcwX02ezIj+E5dmCsEQZ?=
 =?us-ascii?Q?/jcVI8txEu0amP1iLLe/cJWhYqEF9BUYTloe+iIFjxFXcaKtiWGiwL1un0ky?=
 =?us-ascii?Q?jxNY9H7mVPC4cJTBIyE7gzOcRn7C8q7Vbilzs14mzbyuM6LAXtnkSkSzAB0z?=
 =?us-ascii?Q?QPgv9G9Qly5u8LgcFQ0yp+IZTAf9Kppm/J1A4N3xQfQHA7bkHD+/8D8UsQpa?=
 =?us-ascii?Q?rc9ymGrso9TDbhhKwDLjA73KgK3SSmg9cbup6ngtYr8GmPVMIVEq?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e063f60-0667-426d-d577-08df56330294
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:28:39.8768
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c8OYzqhnqPorAEx5ynYPF1uDfFfvSBcbrAJrUERZfyF2VqWQ4C3VscJwAdKGvYPAPRoI4wYItbVu7oCIYkv64xG2fiTfs5Xtyk2ttHuY/sUJMXC4jy3RyqkdE6a5cQvb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10521

On Tue, Dec 08, 2026 at 07:19:32AM -0800, Allen Pais wrote:
> Replace the per-channel tasklet with the shared dmaengine BH helper.
> The handler continues to run in softirq context while dmaengine owns
> the common scheduling and teardown mechanism.
>
> Signed-off-by: Allen Pais <allen.lkml@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/nbpfaxi.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/dma/nbpfaxi.c b/drivers/dma/nbpfaxi.c
> index 744cd14d78725..cba397360f0f7 100644
> --- a/drivers/dma/nbpfaxi.c
> +++ b/drivers/dma/nbpfaxi.c
> @@ -174,7 +174,6 @@ struct nbpf_desc_page {
>  /**
>   * struct nbpf_channel - one DMAC channel
>   * @dma_chan:	standard dmaengine channel object
> - * @tasklet:	channel specific tasklet used for callbacks
>   * @base:	register address base
>   * @nbpf:	DMAC
>   * @name:	IRQ name
> @@ -200,7 +199,6 @@ struct nbpf_desc_page {
>   */
>  struct nbpf_channel {
>  	struct dma_chan dma_chan;
> -	struct tasklet_struct tasklet;
>  	void __iomem *base;
>  	struct nbpf_device *nbpf;
>  	char name[16];
> @@ -1125,9 +1123,10 @@ static struct dma_chan *nbpf_of_xlate(struct of_phandle_args *dma_spec,
>  	return dchan;
>  }
>
> -static void nbpf_chan_tasklet(struct tasklet_struct *t)
> +static void nbpf_chan_tasklet(struct dma_chan *c)
>  {
> -	struct nbpf_channel *chan = from_tasklet(chan, t, tasklet);
> +	struct nbpf_channel *chan = container_of(c, struct nbpf_channel,
> +						 dma_chan);
>  	struct nbpf_desc *desc, *tmp;
>  	struct dmaengine_desc_callback cb;
>
> @@ -1228,7 +1227,7 @@ static irqreturn_t nbpf_chan_irq(int irq, void *dev)
>  	spin_unlock(&chan->lock);
>
>  	if (bh)
> -		tasklet_schedule(&chan->tasklet);
> +		dmaengine_schedule_bh(&chan->dma_chan);
>
>  	return ret;
>  }
> @@ -1272,7 +1271,7 @@ static int nbpf_chan_probe(struct nbpf_device *nbpf, int n)
>
>  	snprintf(chan->name, sizeof(chan->name), "nbpf %d", n);
>
> -	tasklet_setup(&chan->tasklet, nbpf_chan_tasklet);
> +	dmaengine_init_bh(&chan->dma_chan, nbpf_chan_tasklet);
>  	ret = devm_request_irq(dma_dev->dev, chan->irq,
>  			nbpf_chan_irq, IRQF_SHARED,
>  			chan->name, chan);
> @@ -1478,7 +1477,7 @@ static void nbpf_remove(struct platform_device *pdev)
>
>  		devm_free_irq(&pdev->dev, chan->irq, chan);
>
> -		tasklet_kill(&chan->tasklet);
> +		dmaengine_kill_bh(&chan->dma_chan);
>  	}
>
>  	of_dma_controller_free(pdev->dev.of_node);
> --
> 2.43.0
>
