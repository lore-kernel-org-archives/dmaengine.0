Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266728;
	b=AmQHB6BMkUJjpiYglqAS6yM1oYk9Nc9B87kc5yvSESBewhdbiWfIZ3TD1jyphgHxcPxB
	 kPYDtZUvwCnr5+FMXLg+DtzAUVzKiWJNSEvALqGEFEwl/7I1ZbRUo74MA07WKrsMwdwXH
	 wInRWu+nmWQXLwTQy7m6152hEBYP0dO3LbFw3CFNwgfjfSg9mw96b39fye66DhG3bKopn
	 Kr/RNzUKEsYnQv+I70a7s9dds8Y8/lDLtET4rfYz50TgN8CDPqIgjosjJTqop7WO7Q/Jh
	 DJaQxMVw6mgp4makf8fb9xT+kpuTv9Nf3xFNmDIzMIf075Igk8wMQu5IDSPsVf8iWaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266728;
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
	bh=xMRBncVf3kkJ4MHH2F4TiX5vwWWJLx1eTxgfEUmINkw=;
	b=F2D1M/0Y1ee2Ebb6j4Az8KjUX7zT4O3QISGOYLFKcTcGeDwvHqoLmbieP3xSgRGXQZU4
	 +kukotrMuciVpd67vY9jF0YJJPBeidcRcezifjH0aRE2kvsSgSlkEVkpeSnMDVF7XCbIC
	 jhsCBsuaFuV61NFcQWTjNzHe9gHte8hu8/GoFdVpa7qgzm2jFS8feyblYG3QLl/3nD7gL
	 gBH3bxtQApkU9gqZMPLWrGNTR1twIX5ckAnGrMLzqWC0mkmaFDUN/Jp+Tn2szvd92/Maj
	 mXodFHucUuCANrfiRM7c5/N/pEkATsxBHqYy27h6cFv88ItbzVd6TticrmcfV9hnutg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wX2CA0VL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.19
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013019.outbound.protection.outlook.com [40.107.159.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79AE1606A33C;
	Mon, 14 Dec 2026 16:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79AE1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wX2CA0VL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P3SNLhQTdiHAenOiPP7jAy6nXJo4pqOnK9CgJzL+4H2+u7ceg9QzuBiwzlSBifP7I1mQN+7wwv+5T7WoqWmnNmkEzPpviNHb498Rk2uP6/4JcRCSkEYdGHp/tbyZ6b+tQSsBekXlstt0Xtf+WpWf715xsmfmW/xusM5KOJBVfUFhhwDCV0KIvCVb960v8kR5Ofz4lMWe8BHFbkEh69XrqVQ5g7vqtwvCgr7AgzFwa2MX1AoCTpQM3zJ83kWhmedppxYibz2WaujpgjNQCTzwLlaD+BpSBIaC/Vddb0ki1NBVRh2K0RUDGxHxnEdvGuXQB6wyuJv7zoSBDwJx1yCdtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xMRBncVf3kkJ4MHH2F4TiX5vwWWJLx1eTxgfEUmINkw=;
 b=Jfrs0O/djnpEIIWKf5OZ1aqhnHZx0sbWA49KNAXWKpKDeY3GgO72LNjFmGIUuVWyjzyTPQ9kJOM9jyJsWg+ibIm9qb5CrB1eEqE+U0V59cugIesuCGSK76fZH7qDr7EI2Lfme1EbafJ9Ruc/YEJWgOsqhlzYs/T6NyuB6FTvMxF/hK5dBipucALSygdx8MVvRjC5JTvgSNn8eIQb+A11q7riGnC+BNrdkH5ZmFRnSODBn7WdzbsY6RQFKhb+MWJ26Kih/tm+hoZtOwHf+5QKXhxJT/2i+X73xAlv7MZ66AsvW32TEAKznuQC6pM9VdwFezXt4kuNRWYKaNtEwzLrow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xMRBncVf3kkJ4MHH2F4TiX5vwWWJLx1eTxgfEUmINkw=;
 b=wX2CA0VLFnghxSh0V4sLvRN+Dj8/Bciww9D4P9kqg1j2KXjq+7pjjI0DcjAlQGodDPiKfzavrv55JNWm6Ra+/ukTVfDPWIck5Z4worjbSAtm0fFRvc7hhXO9LxlrQs0sZsQ7P2636ok4HvCX7SBYULz9fEzinMK6bhEMyploXOBuRF5qFdEsncGAMwSCE+mi5Ry+0PJ30LK068RzTg21b/gTj0S37W1jilQjTVTSoTzmhT3mzZ9N1QBD96oP5xTeUjpeI+1goYnTe5qn6lCe7XX9jRD0BT3OsIcxw6feFCiL3F4BeoARuy4ZpP3bQEjIrgq8KCC3CAFQN24yBeS2og==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU4PR04MB11984.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 16:45:21 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:45:21 +0000
Date: Mon, 14 Dec 2026 10:45:14 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jelly Jia <jelly.jia@cixtech.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
	devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 13/15] dmaengine: arm-dma350: Add cyclic transfers
Message-ID: <ayAdGlh57jx9dEh7@SMW015318>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
 <20261214105632.1938335-14-jelly.jia@cixtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214105632.1938335-14-jelly.jia@cixtech.com>
X-ClientProxiedBy: CPH0EPF000005E5.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::63b) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU4PR04MB11984:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0a25b991-e525-4789-b2e1-13f94b2ab9ee
request-id: 9ced25d3-b603-4d2d-a701-08df5a01a489
X-MS-Office365-Filtering-Correlation-Id: 9ced25d3-b603-4d2d-a701-08df5a01a489
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|19092799006|18002099003|22082099003|10067099003|261022113327099003|261022075727099003|261021135927099003|261021121427099003|261022115727099003|261021123027099003|261022105027099003|261026135527099003|261021133027099003|261021130227099003|261026121527099003|261026130827099003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	/RCKXeh4y2SYj+w7VVkxD+Ufatv9wqzHLRQ5G2LTbyX6XUs0UJAYWMrXpk87Btk6Q2Kd6rUvjcLW6lEyDBV5DAGXb1k9440WIMk5afVAMWmRyO0WmLPA84tp0w0ZwzRme3DtgkTZ/7qatixcBqEj13ZT3C2eYSnuMmTIBLepZNQFkydlkTuUbX76x6meuXJDbgrpST95H/RKgi0XmUTUA+uOUwcMOnhtib9Ah0LaOUwPuePKGzhfls85owpBNiDw1Qri/lE2zq83tW0OrIliUkA/C484kFJfdrhqwl9a3a56YEc1+9nqFAo30+LPGfGoVw1Gj+iowwlIDpP698cXrn/UFVK6aScSUTKI7AilF56tLTel5b59YkDvcSPaZ7uLjIxwSu2McyFOO/T0ZTlcnPM6bgAOL2uSRylINY5JatN+Kd5M316plv6SR+hpALiFpe4fw8btPTMLEZn4vHWdUBCXNYzN6HvxV+lb+EpfTNmJE1G/FTIwNMEgbyTd10HTQv8Cu9Rta+9uJc7r4yle2oXKe0S1AcaPGHGjQq1M9RIpWdtj8wG2lAHRr2oOq7uFu1ufmCJSaWtmy9ds4vz5h0ZgfedWcnkJHduWbSdhMSv6mv2IpPh9BxhLtofv2yPw
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(261022113327099003)(261022075727099003)(261021135927099003)(261021121427099003)(261022115727099003)(261021123027099003)(261022105027099003)(261026135527099003)(261021133027099003)(261021130227099003)(261026121527099003)(261026130827099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VL4EQlq26/0U2pSgMazMNaGKt6XuH7jrj6IVMP9BoRMH1P3UjhJlO4CWN23k?=
 =?us-ascii?Q?nAvYKEz5hQKnnpqw2dJYONbMCSyBqkWLcFrL2khH+YyCwkFrbgyZGRvynKSQ?=
 =?us-ascii?Q?d0kwWYCtDHiK/Mwekm39zVKd23B59REDnwfQnkURVeF/k3yOmkmgQB8j+G9u?=
 =?us-ascii?Q?LTpIsbTRYyaK3PJMBc67mPc/3QFhDbzca6NeMwlGn7tuCBUiPmoeSU5C4QbU?=
 =?us-ascii?Q?AX84djNFNcrZjokAAC4aeDUWyiukNN1P8KLjDrfpSBDdsoAPdtyPC14LY4PD?=
 =?us-ascii?Q?CB8EySrf90FV6Jh/VpTm8QwEaLFgcGflABh4EmBjVz3nmHM+pxlF3+NljBU7?=
 =?us-ascii?Q?EuE4NpAzCcPmo8UfQLOgJe7AbPOUOmlMxr7hZt/l3zgusDKsAsXm9r5RNy5S?=
 =?us-ascii?Q?2CvrDQOD1krAGSqhcn/XkxAcgjfYuRQKX9mz81sfM/PA6xP+kE3c5KITsti/?=
 =?us-ascii?Q?3KZeU43l1q3ae+CCXwwJrRm88cSfdB7l80J7udF1VF1VSfz8itjn9DMlLa7v?=
 =?us-ascii?Q?EgC6tC68BHc3SslMjPA4De90XN8rVK2ueYsr0C34TcbtOagdqNY+2hpawpbn?=
 =?us-ascii?Q?JTWD6HHxH+p0UlSMcwMqhpp8qboQbD3h1a5G2pAuTi2fFRGfyHfaj0P0RpNC?=
 =?us-ascii?Q?z5OD/LCJTT1kxN+YF6mHm3j+n3ilidoZRyz3YrNuTWu5+okFJwSb8kjJ2N2P?=
 =?us-ascii?Q?LjhRXeJuOjXFQ0uDoe4bGASW7QqOSXBXP/qkVfm2dLUdz3aqwA04kc7+ggTd?=
 =?us-ascii?Q?BdI5LMqwcazWCVnrRrjypPWBicml7MKgU6cvNqPWYAUURBW9yjbu1amQo0tx?=
 =?us-ascii?Q?Igh0UeMF1Owt84dgI7CnVM3YzUuRBlxJ1QiMOEl6vJ6d5N96vngG2hn59hd0?=
 =?us-ascii?Q?MqUCVqXV0/lNVjXOKBdm3w4V4pe5k1ryHn2mDYvfVVnDI938x+zhq0TRB7Cr?=
 =?us-ascii?Q?OzD4wCbZM/LeRuL0+rzNddaUR4ssdRBbDM8UvoV0kWDiXkgHI+ei3WzYklle?=
 =?us-ascii?Q?HRj+sdkeeyeOXqPAbCsSquDkfJ1Q7mUK2t4mFNA9fXG79kplXD/38heKV0ew?=
 =?us-ascii?Q?XB5o6k5/OPM8Nl/nerfKtR/SORI88HfmtlhBfjopHZEkCqS2ClK1HyZn1KA6?=
 =?us-ascii?Q?pUDBbcmuzfCNprHZB4beC/rRqM12MUv1vk/BPY6YkImJ2be7cR07AdISFB0F?=
 =?us-ascii?Q?SUt30e/pZ8Tj4ZtlK0m8J+4x0zyf3mAD4JmKs67EWoVLHGSkf21ptOqx7t8O?=
 =?us-ascii?Q?vtg6dcZb2Bp/RJT04eB2+A4JFSFER5pt08uy1M3K2E7cTvPkwnEt9l+sWiiH?=
 =?us-ascii?Q?EJW2U4YyuJ2VbHM99+txxVFIe4jAXtY29DGbWPwQUQuxP81DMKxRQ2t1Cidr?=
 =?us-ascii?Q?IW4XCPRnRjOL/a533QhCGe0a9nGCXHlHrBGyrBllbVtD6XR5X6nrzLyfQzrd?=
 =?us-ascii?Q?EsCwUt0K1ORDfapAAo90Usly9SfGaYItDuf2T2DV6DIuI2oPZVhwR6MTvuE3?=
 =?us-ascii?Q?w7PsFpWas52LMDfucZWnpFMqWA5QjeqyVgldSdM+PsRP1STdkHAI8jRAINHl?=
 =?us-ascii?Q?R3wHGoBA8A5lMlYbB0InUgluRce6jBHfZVu65CM6tN1UxpqjMjAzLBnJzpip?=
 =?us-ascii?Q?GJyFf/1qb7v36/bG0fKQQnmGqutevvBu4eW8pcffIsw1GUs6Hj6BQawAFNHu?=
 =?us-ascii?Q?GIK3IRxSEZQuPOsr0uEd6eSnIB5kqsM3dTsHeiFopFUv06C3Z0JmY3P2zszE?=
 =?us-ascii?Q?JxYoX/YFvlAYGzTzwwO/mlVXMOysEKCdy+I9yo1DwEQhDKxCJZv/?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ced25d3-b603-4d2d-a701-08df5a01a489
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:45:21.4389
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PTEOWA7iSL9k/veBa6noip9sl5qSmThaKl1a7s7LRCgHMdwRCF9nZ23Q8/xk4oKH5CdebAx77/qbl53j3wpp5VXkayTyEEcCfkNz+gYyyrdWZvkfJRlM4LgD4TUNV3HD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB11984

On Mon, Dec 14, 2026 at 06:56:30PM +0800, Jelly Jia wrote:
> From: Jelly Jia <Jelly.Jia@cixtech.com>
>
> Build a coherent command ring for a peripheral buffer and report period
> completion through virt-dma cyclic callbacks. Derive residue from the
> hardware link pointer instead of counting interrupts, since completions
> can coalesce.
>
> Validate period and buffer lengths before constructing the ring and
> retain the descriptor's mapped peripheral configuration until release.
> Terminate an errored cyclic descriptor without completing it as ordinary
> queued work.
>
> Link: https://lore.kernel.org/axMZG43wX_tu2Qu7@SMW015318/
> Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
> ---
>  drivers/dma/arm-dma350.c | 152 ++++++++++++++++++++++++++++++++++++---
>  1 file changed, 143 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index dea89099aa3f..2baa6b7a1dee 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -241,7 +241,10 @@ struct d350_desc {
>  	struct d350_peripheral_config *config;
>  	size_t ncmds;
>  	size_t bytes;
> +	size_t period_len;
> +	size_t periods;
>  	u8 tsz;
> +	bool cyclic;
>  	struct d350_hw_cmd cmds[] __counted_by(ncmds);
>  };
>
> @@ -662,6 +665,59 @@ d350_prep_slave_sg(struct dma_chan *dchan, struct scatterlist *sgl,
>  	return NULL;
>  }
>
> +static struct dma_async_tx_descriptor *
> +d350_prep_dma_cyclic(struct dma_chan *dchan, dma_addr_t buf_addr,
> +		     size_t buf_len, size_t period_len,
> +		     enum dma_transfer_direction direction, unsigned long flags)
> +{
> +	struct d350_chan *dch = to_d350_chan(dchan);
> +	struct d350_desc *desc;
> +	dma_addr_t dev_dma_addr;
> +	enum dma_slave_buswidth width;
> +	size_t period;
> +	u32 maxburst;
> +
> +	if (!buf_len || !period_len || buf_len % period_len ||

Move these 3 check to dmaengine.h to avoid each dma engine drivers to check
it.

> +	    buf_len > U32_MAX || !is_slave_direction(direction))
> +		return NULL;
> +
> +	desc = kzalloc(struct_size(desc, cmds, buf_len / period_len), GFP_NOWAIT);
> +	if (!desc)
> +		return NULL;

kzalloc_flex()

Frank

> +
> +	desc->direction = direction;
> +	if (d350_slave_params(dch, desc, &dev_dma_addr, &width, &maxburst))
> +		goto err_free_desc;
> +
> +	if (!IS_ALIGNED(buf_addr | dev_dma_addr | period_len, width))
> +		goto err_free_desc;
> +
> +	desc->bytes = buf_len;
> +	desc->period_len = period_len;
> +	desc->periods = buf_len / period_len;
> +	desc->cyclic = true;
> +
> +	if (d350_alloc_cmds(dchan, desc, desc->periods))
> +		goto err_free_desc;
> +
> +	for (period = 0; period < desc->periods; period++) {
> +		dma_addr_t mem = buf_addr + period * period_len;
> +		dma_addr_t next = desc->cmds[(period + 1) % desc->periods].dma;
> +
> +		d350_fill_slave_cmd(dch, desc, desc->cmds[period].cmd, mem,
> +				    dev_dma_addr, period_len, true, next,
> +				    direction, width, maxburst, CH_CTRL_DONETYPE_CMD);
> +	}
> +
> +	return vchan_tx_prep(&dch->vc, &desc->vd, flags);
> +
> +err_free_desc:
> +	d350_config_put(desc->config);
> +	kfree(desc);
> +
> +	return NULL;
> +}
> +
>  static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
>  		dma_addr_t dest, dma_addr_t src, size_t len, unsigned long flags)
>  {
> @@ -908,6 +964,74 @@ static u32 d350_desc_bytes(struct d350_desc *desc)
>  	return desc->bytes;
>  }
>
> +static u32 d350_get_cyclic_residue(struct d350_chan *dch)
> +{
> +	struct d350_desc *desc = dch->desc;
> +	size_t period;
> +	size_t next;
> +	u32 linkaddr;
> +	u32 linkaddrhi;
> +	u32 xsize;
> +	u32 xsizehi;
> +	u32 hi_new;
> +	u32 lo_new;
> +	u64 next_cmd;
> +	u64 remaining;
> +	int retries = 3;
> +
> +	/*
> +	 * Locate the current period from the next command's address rather than
> +	 * counting interrupts, since multiple period completions may share a
> +	 * pending DONE interrupt.
> +	 */
> +	do {
> +		linkaddrhi = readl_relaxed(dch->base + CH_LINKADDRHI);
> +		linkaddr = readl_relaxed(dch->base + CH_LINKADDR);
> +		hi_new = readl_relaxed(dch->base + CH_LINKADDRHI);
> +		if (linkaddrhi != hi_new)
> +			continue;
> +
> +		xsizehi = readl_relaxed(dch->base + CH_XSIZEHI);
> +		xsize = readl_relaxed(dch->base + CH_XSIZE);
> +		hi_new = readl_relaxed(dch->base + CH_XSIZEHI);
> +		if (xsizehi != hi_new)
> +			continue;
> +
> +		/* Retry if the link changed while reading the remaining size. */
> +		lo_new = readl_relaxed(dch->base + CH_LINKADDR);
> +		hi_new = readl_relaxed(dch->base + CH_LINKADDRHI);
> +		if (linkaddrhi != hi_new || linkaddr != lo_new)
> +			continue;
> +
> +		next_cmd = (linkaddr & ~CH_LINKADDR_EN) |
> +			   ((u64)linkaddrhi << 32);
> +		for (next = 0; next < desc->periods; next++)
> +			if (next_cmd == desc->cmds[next].dma)
> +				break;
> +		if (next == desc->periods)
> +			continue;
> +
> +		remaining = FIELD_GET(CH_XY_DES, xsize) |
> +			    ((u64)FIELD_GET(CH_XY_DES, xsizehi) << 16);
> +		remaining <<= desc->tsz;
> +		if (remaining > desc->period_len)
> +			continue;
> +
> +		period = next ? next - 1 : desc->periods - 1;
> +		return desc->bytes - (period + 1) * desc->period_len + remaining;
> +	} while (--retries);
> +
> +	return dch->residue;
> +}
> +
> +static u32 d350_get_active_residue(struct d350_chan *dch)
> +{
> +	if (dch->desc->cyclic)
> +		return d350_get_cyclic_residue(dch);
> +
> +	return d350_get_sg_residue(dch);
> +}
> +
>  static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie,
>  				      struct dma_tx_state *state)
>  {
> @@ -922,7 +1046,7 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
>  		if (cookie == dch->cookie) {
>  			status = dch->status;
>  			if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
> -				dch->residue = d350_get_sg_residue(dch);
> +				dch->residue = d350_get_active_residue(dch);
>  			residue = dch->residue;
>  		} else {
>  			vd = vchan_find_desc(&dch->vc, cookie);
> @@ -1049,7 +1173,7 @@ static irqreturn_t d350_irq(int irq, void *data)
>  	struct d350_chan *dch = data;
>  	struct virt_dma_desc *vd;
>  	struct d350_desc *desc;
> -	u32 residue;
> +	u32 residue = 0;
>  	u32 ch_status;
>  	u32 irq_status;
>  	u32 errinfo = 0;
> @@ -1082,18 +1206,26 @@ static irqreturn_t d350_irq(int irq, void *data)
>  		else
>  			vd->tx_result.result = DMA_TRANS_ABORTED;
>
> -		residue = d350_get_sg_residue(dch);
> +		residue = d350_get_active_residue(dch);
>  		vd->tx_result.residue = residue;
>  		dch->status = DMA_ERROR;
>  		dch->residue = residue;
>  		dch->desc = NULL;
> -		vchan_cookie_complete(vd);
> +		if (desc->cyclic)
> +			vchan_terminate_vdesc(vd);
> +		else
> +			vchan_cookie_complete(vd);
>  	} else {
> -		dch->status = DMA_COMPLETE;
> -		dch->residue = 0;
> -		dch->desc = NULL;
> -		vchan_cookie_complete(vd);
> -		d350_start_next(dch);
> +		if (desc->cyclic) {
> +			dch->residue = d350_get_cyclic_residue(dch);
> +			vchan_cyclic_callback(vd);
> +		} else {
> +			dch->status = DMA_COMPLETE;
> +			dch->residue = 0;
> +			dch->desc = NULL;
> +			vchan_cookie_complete(vd);
> +			d350_start_next(dch);
> +		}
>  	}
>
>  	return IRQ_HANDLED;
> @@ -1191,6 +1323,7 @@ static int d350_probe(struct platform_device *pdev)
>  	dma_cap_set(DMA_MEMCPY, dmac->dma.cap_mask);
>  	dmac->dma.device_prep_dma_memcpy = d350_prep_memcpy;
>  	dmac->dma.device_prep_slave_sg = d350_prep_slave_sg;
> +	dmac->dma.device_prep_dma_cyclic = d350_prep_dma_cyclic;
>  	dmac->dma.device_pause = d350_pause;
>  	dmac->dma.device_resume = d350_resume;
>  	dmac->dma.device_terminate_all = d350_terminate_all;
> @@ -1245,6 +1378,7 @@ static int d350_probe(struct platform_device *pdev)
>
>  		if (d350_slave_supported(dch)) {
>  			dma_cap_set(DMA_SLAVE, dmac->dma.cap_mask);
> +			dma_cap_set(DMA_CYCLIC, dmac->dma.cap_mask);
>  			dmac->dma.directions |= BIT(DMA_MEM_TO_DEV) |
>  						BIT(DMA_DEV_TO_MEM);
>  		}
> --
> 2.54.0
>
