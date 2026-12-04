Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796411505;
	b=cmVQhcthDHOUVsmvbTNm1+YMMqVW2zdCaJtUTXKJgz2Eni3Ana5JQasJVHaHe2VcE7uH
	 negH98YBwboJYB9ZeAwuuy8uQngZLaP/LlBJ/7sHb7hTRlxOwN+q/4H/+9+i27NNqZkH4
	 /ALOVZQPPPNN6Ftu04RZ7n0LLT7oQdy8/LPlt7BlTvHSNh1r+lqkzWB9/U1SYIXEvouUK
	 CUQfN56ZYd4U+3uX086f1mZ4gyBNTp8eqWUBjUBmlbcf9RRiEQEvwn8DzYFWSuiHCQNdo
	 BkJ1jzjioJeIhpZLvW5b7jBYdTv+JC6o6vDbeTCz5rExdIbTTNrgTABbNdUa4Xa7Oeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411505;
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
	bh=Lh/hwCvyDKqbisQJdtqF7BuL8c6twoCsZPJelyls3qM=;
	b=q7/v6ZbUAbFLz8vixkC+Enyo9J/NS1YKTJYV7UmkcwSrIPdhExRE5cjoA7AqTqZBh/li
	 8AcvpkK8VGgnhKaJIBG3nltTPjn7bSFQ9s9t/uGd3haxS2BcUMV+kNkFHMIgxPkxPhX5P
	 FtlD5Ff/6roiJUST5e8E1j8PQ3zsT05K2iipj7lBVsFUNZ/nFRU5xForDetlQoP5B8spN
	 L0ijVVfRAuIgBQBu8W0UgalIiLJM5/fKuVE3Femh7MBZ66hPwwRalXune1MU/ohwV8beO
	 +bJYasCFZHpuF6UvwF2gChQgyEOLSJhW5/HAlPCt2bq7qTCX/bdyP9N5i5a5vaFj0aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oLVUg4C5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.39
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012039.outbound.protection.outlook.com [52.101.66.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B3B606A32D;
	Fri,  4 Dec 2026 19:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B3B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oLVUg4C5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IOpUW+SEuiYg0uatw1IQm+xmh1RHcf5MMNwzrG8OX4gIC+0oW79v5/ro6da7zSbFje2nrurxd/Qp8R4jxyDIQQlpOmPrvx+ErZzfd2AAItcYdHnYTjF77+C9wrY3mzxLqRvwgImyXwYjeaeC+GIC6dGSvDvboZuEZ7+a5rr0wJsbMW/iBAIV8B+Z5DJ3nBiF+027cwnooV5wbfN7DgyO6Z/9LH0oVyPG5Zz6xUkGeLSfxoE4uVngVFHd+y51V9e2oOJO8znUKCHx7g1r2FFYZ4NEwIaTUWKA7GsnHrxn0vEXWXyMbSa0BMBDLXigLzzxtuFA/5CBgfYxEw4sv7FLDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lh/hwCvyDKqbisQJdtqF7BuL8c6twoCsZPJelyls3qM=;
 b=SDHtmNXEOoE1oiX+jGU8z0Moz2o2AK+I9AYi61PNBbZo2VHGznPdMoNWSjPDXpIz81Cy6KgNVvKw2/9IJLdNCNezIsazmdjmfzNopzQ9rzv9OMCiGzDtssUhFgccCf7vjtCbnXXCo1LbHfqiNPyum7DcttZtAGLDBMtE9fgHJBQw+Y9B4xyV9L606DPvMgTpqvOL27RjAnEfHB47sIIjhsCA2mGwAKJfGfRnDaG0zpZaPckaZk9ZiW8r6eucCZcmYypLyulzIj8L+Q+S35TgFLozmOgC/aTyKBqGAt40/UgI3qGxNzRtuolKh2+NERZvHuYV8grew/trYGorv3RD1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lh/hwCvyDKqbisQJdtqF7BuL8c6twoCsZPJelyls3qM=;
 b=oLVUg4C5Cb40TT5bqmR+YEYtozh7UsrEzSG2nwO3LfFsfQFp9ZDwnXftQUmjxWQjxwh/gBraDbkPAZE8Yh1/Lj/WKHS9RHYgi8lD7SvOUPOL8L1cS2+rnTX/yC4htFEHBi/s2/V8so+GW6g/qfzjNhkdI8zJUC4Kr0E0xByloCg/zj9vbXMw8cekj5BuImAZhxI71Zs39K3D7GwzDEAZ7HieKCFRpWySQsFrdj1fYnlLzv/23OYqec81bo1LQIO6wOD0h3MQrocOMgN4jrk5RmVePEf7AvPvw23M80aoKrlf3N1O4xycUUPtSsXY2mZtVoPBwsBQFNP7l+xo17rBzA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI1PR04MB9739.eurprd04.prod.outlook.com (2603:10a6:800:1df::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 19:11:39 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 19:11:39 +0000
Date: Fri, 4 Dec 2026 13:11:28 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jelly Jia <Jelly.Jia@cixtech.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
	devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 03/10] dmaengine: arm-dma350: Initialize channel
 coherency
Message-ID: <axMQYJLkD9DvfQ9a@SMW015318>
References: <20261117094335.1393735-1-Jelly.Jia@cixtech.com>
 <20261117094335.1393735-4-Jelly.Jia@cixtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117094335.1393735-4-Jelly.Jia@cixtech.com>
X-ClientProxiedBy: PH8P221CA0034.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:346::27) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI1PR04MB9739:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f5cc9f5-9c52-4b52-88c1-08df523a6cb5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|366016|23010399003|1800799024|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	39Gxcpfn1H7iCMGzZS9/VS5hmd6PDTINnQIyoFxEhw1EIAAOTFDlw2FX06C/26+zWvkWOP1Xn1BQgFvlqXDlzd4RU3ss+8FWU/2qNLhaD4uROK/bK6RKfMqGMGELZtK0RmpdkI5b82UkMpSdzIFIb5AYWQlUnkzuhZc5XITHyQ69FIBuBj+0n2F2edmUxet4NhUAbabYIqJKN4JWjY1poNYyf1hbpMTsUOR3qk39wlPKnmGDlUDyoFMHdr7pEYDa+LdsV1LPHjYsY1BHuwvqDA4Ako1tw9C++vkmJXI3DIBSniBy13P754Bar1YYBwhF0Mtah7RB2Xh8dhIblTK46PR3laBNLjoeTQHAGARLak8j+UDjdI/JfPCXJbDsmS5qCBkcu7tljJZU7etGJkL/52hx7h3A6R9b43/hZx2IZ++7MQCk0iDCC+LqmzoFkfHJFE+ABoIVNPsiKVJE1a2bOeukScjARwR4RiEMjT0lmkU7LU9WiPS5FOYRIYV+Q7G4awAXzdP3Z/rJmqZV3Sm02Wa4AGE9mCW2WKAMudaroAirjaXFzHV+ypMlhf+DWuL5OEeoJcX/YSiC8WxxXZQVHVRqWk7Tpep7Vg4kGo5BVgUGc0VoxD/q/AUbTi0Gia5FWr0Y3d+Jgmy15vUn2V8UYAfJ1iac4DCYKVST0+kDIls=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?h12WmU0h5MqdnABl/YUBj51UdpZYyI7gJr5TqApj7DHk/F5cmwGJlMTJQi9d?=
 =?us-ascii?Q?faMI/QT5uAaGUzOckHaJKMSO7pt3GW3o4DftVaJf2+8F965a0kdR6uDML0XS?=
 =?us-ascii?Q?dz5GRM2HDSUxsM3xkqkCGxtQ7kb5BvVZunOxadWlxLrcARaIZ5RvkT/XCKOJ?=
 =?us-ascii?Q?nZm6eDEy3pImzaI9vpn7vlPxsLawTMpcZif5ynjMoOr9WyxKFDAnbzmGewz/?=
 =?us-ascii?Q?coKCRO2MoxDikUsArhrpuSJcGYLbcOq3bykPe9DqQtAt7uZG8kK7k9Et8e/P?=
 =?us-ascii?Q?nk9o2U90oJkXByGd1WiJEQiF+FDAk9oijaXoHvSKyZFpO+hAMVfByKu700A8?=
 =?us-ascii?Q?KIksj9KOFtqjH1ldKH/AMIKUbl9Wg+9omsX0W1Q2873wlamhZYx3IaQdH403?=
 =?us-ascii?Q?Y6jFEwC6kp/SyA9MbW72hkwnE2hbKkv6K52OKGpIVo1LRzbsF+0nOtUxh594?=
 =?us-ascii?Q?+tFUp5YNsIfXFyLVJpQ94aD6PLBSEMFxvVjgWf9j8fd6DFsFAYqZngXiG8RD?=
 =?us-ascii?Q?lhvKn+a8h3BfBXcxjrUdAvAd3EWoBEdGXBN32SIgyrLUZahYru0Ns38IsBhA?=
 =?us-ascii?Q?0RG20NFJbODD0WjwPCxv+lSzwkVBrwmeW5UR0XqHbCdhBXQQ40AAiB9RHMiU?=
 =?us-ascii?Q?hRMOeZOliFtfpyn9gH2Qg2RjGAnsBIFgcZegvHeVxQvwaSnmZHJ/jFm0Gtm7?=
 =?us-ascii?Q?3V9K+jc5YZTnZd9w2tKtKNfBUkNbFFqEn+5VTehUsn6fbd/zLcpo0Mnciwsy?=
 =?us-ascii?Q?QJbKVu2wt5/FBLtvs9/DRTxXfgiPYim3AJC/p03MG6GvuwKZHO57//qVqJSn?=
 =?us-ascii?Q?jQpLqc98j1AJqFESzV1TEsJy/YlOwgqdj41l6H/8Bq7tg9Fd6Y9cJXXY9VEj?=
 =?us-ascii?Q?La6q7JNbS4ShOC0ColHwnwGUUTZ3oZgA1fiwfK/vsdjC2/wtyc2xD+pIpCkR?=
 =?us-ascii?Q?339XGq32cH2dYTL+Ruie0Xy0uJGNDwlMrddidVo7ubbMPhTsXBe7uoUw/nbJ?=
 =?us-ascii?Q?CcJi9AXd76VqG3arb79bQI8Ey71fRrPqhfLL/qVryGDSNIEZ7IKwDuLBuw6m?=
 =?us-ascii?Q?htMCKvTLmK4o14XgBITQQB/t3egdLirZksnXp4Ynu6FVtLL4Bsv4of+W6AwQ?=
 =?us-ascii?Q?qk8qWTYu57x7xxJ7CywvzDLR+Ta479VZdUUWd8j1i75EChDU3jjuGB5au8Vc?=
 =?us-ascii?Q?QChUx8hNbMEdGBrZm2+cYtb0oU2fk5/iWbE5FZZsgVRfR6LUvKI1muYJ7ASE?=
 =?us-ascii?Q?8eBomXsxEBQjht8hkZY1gXCYmZgH7vjOz617zaEAyXNg58ov6chMNeE/UFNv?=
 =?us-ascii?Q?yWIMrEPaUR1xPEA0pnjSw6lOyf+KyJpzbcdTZu08JFy+XxCIWqDbsZj4AQPt?=
 =?us-ascii?Q?t10n0zdR7ilYWlqxGvXM3L2jmELjGUAcBKSwpsBhNuSWQGQ2sy68aPLzYK63?=
 =?us-ascii?Q?x07USFUsjZb5rhC/t85kE7V/nbyIuQ1luh7IJLu4HQ4XoXLknon+40Z3pP7V?=
 =?us-ascii?Q?X17nER/uH68MkLdqhWR7RL6n01lQXgupEgcORwatgKZC0X3I+h/2TkJxWoZG?=
 =?us-ascii?Q?Je9FNBYKoKURKT7HESUjI2FqNlUhzmzgzwM1JUJKAgHcVE2fUze5zCOHWhzQ?=
 =?us-ascii?Q?IrpudRJrb927on+zJcCCP9OKFvuwO5J2dgRgGPU/MD/pzzjoFYmMliCxMx9X?=
 =?us-ascii?Q?WZZqLLohjrburUC8D01TaENol5y+20q9rcVm88eW/RjEfdHsyhtF8gttHAX8?=
 =?us-ascii?Q?hEP4tqOfYObYXXJP9XkRhEFoyA4aXNivB2Hd94jT+hQc6YlLT2Tl?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f5cc9f5-9c52-4b52-88c1-08df523a6cb5
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:11:39.7731
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9GUhQdAhni3fu4xrCqXchWdEcAeufZuOHhE2O0iP7037AyPfIXC9S78zLOzcETtVpynhNdgZCxGnGl0VC44aDBxPx859/tGgxAKbqnBobpkqIHZPIthkkkW/9pd783Wv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB9739

On Tue, Nov 17, 2026 at 05:43:28PM +0800, Jelly Jia wrote:
> Command preparation chooses memory attributes from dch->coherent, but probe
> only uses the device's coherency for the command-link attributes. The zero-
> initialized channel field therefore selects noncoherent memory attributes
> even for a coherent controller.
>
> Initialize each usable channel's coherency from the DMA device attribute.
>
> Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
> Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/arm-dma350.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index d9f1d2976034..266df7923d7f 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -625,6 +625,7 @@ static int d350_probe(struct platform_device *pdev)
>  		reg |= FIELD_PREP(CH_LINK_MEMATTR, coherent ? MEMATTR_WB : MEMATTR_NC);
>  		writel_relaxed(reg, dch->base + CH_LINKATTR);
>
> +		dch->coherent = coherent;
>  		dch->vc.desc_free = d350_desc_free;
>  		vchan_init(&dch->vc, &dmac->dma);
>  	}
> --
> 2.54.0
>
