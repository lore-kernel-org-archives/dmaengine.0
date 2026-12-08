Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743572;
	b=5inrFUG4EzQFXsZL5a0p74RR/gXGhiaspySbLHdPJybK8K1DE9DEKHPYgIPlcGeanBZm
	 RMnwpvN7lheYw3K3Vkwr0Vf+sODvMK5vLLU0/6LR/QKPsAM5WC1s+cO1Lar8LOkcOMd+d
	 al+is247zw7Lc+yABp8JaJ109CJbnUx2F3uzjKdvivu8JlRqRZhlwy8M/9srlTOFhQmiR
	 4BYDtTFFotlyuQDcySThjgsGOfASeOT3VndpuDVyHThQoGklJXPinoim1hLvjHJim5QBr
	 VmDPBoHW51ZG0U2Vr9q4iUQipluZh4BnUEcfawkvZLMel6xyCudScUbfbiM1CzI8DJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743572;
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
	bh=7cpVz/F2W2LjPVu/4sKmALcqxhM2wLgGQp+zzyn4KYg=;
	b=xziZxZ0hGKT2MohQoo0wqYu8KHYVQu+J1E/yjYQSXTUTaAGci5k6zMLzIy/AWFQP4iaj
	 LWGe1lUfxMS2CYRrj3V77YXOGPACRBzThE5hHIC6P4cK4Lpd6r8eUvQYViPDJjoCBWWAu
	 l7b+K0hnrkHp3GeZhjAAXCDs0xltbSenQfR5rJs5RVkiFxo3aZAHy7v04JQBUfQVZN4jj
	 1hUy2tOXSg+IvyGcii5qcem1sArw4YrZWkN6CCJYolz9EIKyeR2ZwGAArOlH7n0wrLeMd
	 i6QXyTTFeKdxqVNtRTu3uKCcViQJMUbX+J5zGc7GMGl/igRruDo9oAeLIeo/7bdupNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AMkFQbMR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.38
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013038.outbound.protection.outlook.com [40.107.159.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F5D606A32D;
	Tue,  8 Dec 2026 15:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F5D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AMkFQbMR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iw/X8X2yJKu9x92TBjx1uGLrUBGgfEcLDp62ZyX7mEj3uJRq7MlamZ6syKkBN/5sI7PfBypwqPxe4V+da5aldHoRzitRLM7fSfUR5o3JPXaYPhmnynCfzcUktAFYsd0mQYhIHggC2REsCd9EFBf7+n8iJ2rKcBgNoF/mJIAG7GCdPybzKwz11buH+2KyK9MNIpmEwrPOb1T8jCxQGxYcfnUgBkhR6C/cH9GllvvJCDiKu5B7+iPVQdEpIkc/I6VTidLAEm1qjKXtpsWJmp6L7zKTNhdMJ4K3Rdv9iBKG0tQeriY31GIclgYR9UUxxGn6RLg9A6ojZx6nOtyn9qRosA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7cpVz/F2W2LjPVu/4sKmALcqxhM2wLgGQp+zzyn4KYg=;
 b=ApQxT7KkWgPVdLSlx9G/lIhEzDxbOfXguFPc56OmlkEmOLv3lJwByBl49CkLMLlF9MEtVXgi9Qp+lnlXMs/0soC4VG0KW3I2SSQpjQel69IAVisGB0BJMN6owCIWltRks0VSrJ+9r2MM2LkXMj3h8VpPnkYY2XL0kUiKC5hQriQX93ygmjLBK/3UiaVE0er0hzRDUaFb54xFJUek1svmpohU6npFmPB2Tnve8VsBvDZLz2YwTQph74IZjgPWdhfY0VS+hpcNOlEoCBeAasbuIPMVFWveoQISbRDm9wge1OJqE2xDxmoRtKJfT1aXGVg/hqWNM6HmFU91h1OFw3QrkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7cpVz/F2W2LjPVu/4sKmALcqxhM2wLgGQp+zzyn4KYg=;
 b=AMkFQbMR42x9AAR7An36qWPWLI40UzlhnBVb/HkAdtWds/3WOrvmxwbFprmQIfqRw5K2SoTCan1LQ2RF7qalk1UOjQ0LvKXOCThsxa6Tos++lncXPTaHjdS1Q/ETSYDDN/jHnCjwthCFiBRtHQt4aBZnYgrtQ8I1HmKJarWXiFMzfOJHyTDQtjpz7jd97Xka7foP4pjrw3SjfSUOqyHM+/37zq7p1gfQAYxzvXGlgYKYWJGhuHBe7azpJmHMFu5XAAl5Mx9xP+FeQ4qMsF6UC04TrOK83PLCDedylGcG5i8ED17iOocKrA8x8aP7O3f7TDvyutx5RC1oeGQTBVFiyA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS4PR04MB9549.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 15:26:06 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:26:06 +0000
Date: Tue, 8 Dec 2026 09:25:57 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Baineng Shou <shoubaineng@gmail.com>
Cc: vkoul@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, Eugeniy.Paltsev@synopsys.com,
	Frank.Li@kernel.org, dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: dw-axi-dmac: configure memcpy outstanding
 requests via DT
Message-ID: <axghhcAXWHp69YkC@SMW015318>
References: <20261208035416.771349-1-shoubaineng@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208035416.771349-1-shoubaineng@gmail.com>
X-ClientProxiedBy: CPCP307CA0005.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS4PR04MB9549:EE_
X-MS-PublicTrafficType: Email
client-request-id: f256a213-993a-40fb-8f22-cd59120ef4ae
request-id: 62e70481-c6c4-494d-724a-08df553f93ae
X-MS-Office365-Filtering-Correlation-Id: 62e70481-c6c4-494d-724a-08df553f93ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|7416014|19092799006|366016|23010399003|10067099003|261028144727099003|261026135527099003|261102123227099003|261026140227099003|261021133027099003|261021123027099003|261021130227099003|261009223027099003|261022115727099003|261022075727099003|261021121427099003|261021135927099003|261022113327099003|261026121527099003|261022105027099003|261026130827099003|56012099006|22082099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	sk20cd7cdfN2ol6SokB3ZNWobUm9CgNVEpSrfl9Wlqu9Jdq01Sr+HXJq2NSiUi4mZMS/BOXja6vS+JTjxSosgnMas5m1tP2hyhCa5sHxS6yDa+1g06MlHxaBp1X1+h11g9TpDgWhEdO6MbVhMnqUTozR5LYk3EY/OfBG0SXkZK1qxo3B68oLGM2bPfkCkMYHUktaacUh6Eu7WETJbTGkU7vF9rYdDFkXdngYBnmMTvR3DOhfh/sWShJvfIDlZ+ty9CisMkx4k8ghsWSjXX6AuqsejTUbnna35iH13hY9DgFaS8VHEbeZ00bbgC+Irx/QtDdH33Jw5R0+x7VfKGns4l0VosBiS4cAcG5d76f0iesHNJAC5TOjmuezWp4VTwep1Qa2Pa3Cmpl+2bVbxmgoOtNEUcGbR9DfU6pm5ENZhdQh3BBRWCFarhjkRRax+hgqh57+i4sXPilNet2NaLfpGpesj0qb/6sCJE8r0LBfXro+y+GoEBbzF+zFtFKzpjLyki6RJ32Wa8jsLU9O9mjqLdzTV3l537ynubBHAqx8E3YvIe4aPG8fpkUVqSjOLjZ6l8VXWXoTlQC67XahK/tFPMf3CsgHtFOB6P+SgplTDaqh4fxLPlLZku1C+F6ySzlLUhEZWD733K1SoIT9ZG+dJ3HBKZTclIenoh1SQGW9xUs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(19092799006)(366016)(23010399003)(10067099003)(261028144727099003)(261026135527099003)(261102123227099003)(261026140227099003)(261021133027099003)(261021123027099003)(261021130227099003)(261009223027099003)(261022115727099003)(261022075727099003)(261021121427099003)(261021135927099003)(261022113327099003)(261026121527099003)(261022105027099003)(261026130827099003)(56012099006)(22082099003)(18002099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RsmHix6DB6HuUc7IoxG1cX4tKfx3fAUwaeh0vpP/Q+N5fS+MbJRQjFNU0qHb?=
 =?us-ascii?Q?14y0Br24ect4yAHX5SQNLX4Dz2NDACnuKBHJALWDZ2l7hkZiBdPsPRuYGPMx?=
 =?us-ascii?Q?FQVGkAeMqb/EKyoWtdGTbfLuUkQME+BBKwhcnfPQEqfFRgb8fyOnM5WUgsPd?=
 =?us-ascii?Q?zf9KQ6Z8aDmPlCPZJ0zSL4LJvjZ88pP/00Rx8ufJ+dnV3wKjDqsPadlgtEJP?=
 =?us-ascii?Q?2d7ySrTzeve7RyKtLxEemHvSVoW2Gds6DEjDAFjhNKVpyvFovPi89kmAfRYs?=
 =?us-ascii?Q?0L0Gitfj9U6Zx4tLDXgS4UuRA8EGlId3bCcXfYgJ/qr5h8Ay2ibGNU76bdk+?=
 =?us-ascii?Q?PzULNIpBrRZqQp1Emxvkj6YF4qOPImokIstE4Gbp7JhvbA0pOdgVXWyjeeUq?=
 =?us-ascii?Q?q9Z4TLOU7TboVTgQlrgQk4TvdPujeAtks4Cyg+XsolPDN4JMsRG1R7HzhQ5P?=
 =?us-ascii?Q?rGOV8ukolptMqcH+jUPBFZqXyYVtnvAMrHX8uulMd0/NE8XY/XUWFTkamD4W?=
 =?us-ascii?Q?05PvRa6GARRf6UJLXRJmbRQraYYKnV0ZaCEc/HLWslYHIugGGCuTyL3B4yAV?=
 =?us-ascii?Q?9xkLzU9R9x4cPo8sOvEjRJBPLT47xDOlW8uWh3FKh6BdfoHPyo0tVFmoU4Su?=
 =?us-ascii?Q?H+Nr8YFlQeHjBRM4PtPFUQl1D0doI3C3Z0ghSby3F5jV8C62uZdpMUi0nUm8?=
 =?us-ascii?Q?ZJpQnhWrppUqQ9QOBDbKrwaJNAkTsVUjqNdM4SrLKhKWvuYCWLi26tElyLi0?=
 =?us-ascii?Q?UMNbnICe5H/1IKDsPfFTDqHBb9r2b2UfE2ZIorULjXLT4KoqHuk14qmc8lYs?=
 =?us-ascii?Q?NSeXSKoAnGRC93Ql7uIzXaT7cEDDLe/ns4LDEMgMUoMO8/1UQG2eJpVZk2vg?=
 =?us-ascii?Q?JlEKI2JH/ho2N4nUEcNp54xhH+SoGZ5lqsQwiMExpKELHGgap7XOxiKyrKz7?=
 =?us-ascii?Q?03feQGbApo1lPUWbjLTaratwmWchPvl4HYKvrEDOEEBKn5E5dW0rznK6ZIq4?=
 =?us-ascii?Q?vfCQDO5RlRVx68GKAkm34Ms4saugJqZzvVi2lCbGApY8qYzXic4wkW36Sjk9?=
 =?us-ascii?Q?T4hKKLPNEHkOL5WVrb4vOsAUGV/FIJyXCmbLy58lWNjf79Ikj6l3pTSOwrK1?=
 =?us-ascii?Q?41Xmwwli4zD2Jc0XWpF7Pzl/lZB9ViGQFtZ2C7EAU9f5CvFN3pz8aJJGSuK1?=
 =?us-ascii?Q?p0uq46KvULVaXHOPYKD22xgZrSJIXTtiStu/teBL4wDKuAj13uBISc0zxD77?=
 =?us-ascii?Q?5nbL2+C82yxYu5M8fpPa6hqR+71bpHKq8Alw2RSf6YoTRGMSuDdWE2bWOzqL?=
 =?us-ascii?Q?d4ag+EyHUt+sBpud7zXuE2vF0xyQoI/cddPOWDNWvhqcc0vOLpnBxROixl0Y?=
 =?us-ascii?Q?uEvFL2x1O0pILimOAzPrGoLHjGYCWs2A2lW9xYekpE5kKqH1zOJ42xpPw9BZ?=
 =?us-ascii?Q?nz3KRLipnBJBuXZCuEKuRoZnSELE4z6xiejAQAtkIfh+wlJ/kUEU4FtKWrbr?=
 =?us-ascii?Q?3+SQiDyzm4B+8LR/rIGFJswWBDHz0s/OjBQYkqCM829Tyuql1nXMeHhsMLrO?=
 =?us-ascii?Q?mhdmyvet0gbFQ2T49se4Zi/dCj0r/6QIMmuCNAPudTHCzxSeusbKs2vOE8nd?=
 =?us-ascii?Q?qERz5/zZCoLytQkm51UZgU/sJjIyjsGyqKtii4BXwfVKx+y9pgpU7YHrQFR7?=
 =?us-ascii?Q?7Kd+tmabC7DHdlOcaYr0MGXSkv7OqMgKGQI2umL6gbI2DhLltmIF4LSYrrCx?=
 =?us-ascii?Q?RPCW8nk/ltcEFnxWuFf0w9lL+amoMmUk5fY92dtK6rDgfEpxvtEr?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 62e70481-c6c4-494d-724a-08df553f93ae
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:26:06.1051
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7KX9kgzShLS4lZDMt5IXU+K9291q/NFQM3cXWs0O0K2M62SFgty9ngXUDGSR1wETD9y/W4p6+Oa2czeLM1NuiR4mvaAyZVXjrCW9WhzLqviv52Gy3Zxy0mlhNPrzQrZv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9549

On Tue, Dec 08, 2026 at 11:54:16AM +0800, Baineng Shou wrote:
> Add snps,axi-max-outstanding-requests (1..16, default 1) to set both
> read and write limits for memcpy. Leave peripheral transfers unchanged.
>
> X5 DSP DMA (405 MHz, 128-bit), 4,096,000-byte copies on channel 1:
>   Outstanding 1: 1175.693 MB/s
>   Outstanding 8: 2960.436 MB/s (+151.8%, 2.52x)
> These are X5 BSP measurements with equivalent OSR settings.
>
> Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
> ---
>  .../bindings/dma/snps,dw-axi-dmac.yaml           | 11 +++++++++++


binding need seprate path.

>  drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c   | 16 ++++++++++++++++
>  drivers/dma/dw-axi-dmac/dw-axi-dmac.h            |  5 +++++
>  3 files changed, 32 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
> index bfd6d67a98e6..2bfe7f3041d3 100644
> --- a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
> +++ b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
> @@ -134,6 +134,16 @@ properties:
>      minimum: 1
>      maximum: 256
>
> +  snps,axi-max-outstanding-requests:

Does it adjust for difference instances of the same SoC? Most likely it
should fix value for difference compatible string.

Frank

> +    description:
> +      Maximum number of outstanding AXI read requests and write requests per
> +      channel for memory-to-memory transfers. The same limit applies to both
> +      directions and all channels. Peripheral transfers retain a limit of one.
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    minimum: 1
> +    maximum: 16
> +    default: 1
> +
>  required:
>    - compatible
>    - reg
> @@ -187,4 +197,5 @@ examples:
>          snps,block-size = <4096 4096 4096 4096>;
>          snps,priority = <0 1 2 3>;
>          snps,axi-max-burst-len = <16>;
> +        snps,axi-max-outstanding-requests = <8>;
>      };
> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> index 940b196b69d1..04d50ebf2203 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> @@ -122,6 +122,12 @@ static inline void axi_chan_config_write(struct axi_dma_chan *chan,
>  			 FIELD_PREP(CH_CFG2_H_HS_SEL_DST, config->hs_sel_dst) |
>  			 FIELD_PREP(CH_CFG2_H_PRIORITY, config->prior);
>  	}
> +	if (chan->direction == DMA_MEM_TO_MEM) {
> +		u32 osr = chan->chip->dw->hdata->axi_rw_osr_lmt;
> +
> +		cfg_hi |= FIELD_PREP(CH_CFG_H_SRC_OSR_LMT, osr) |
> +			  FIELD_PREP(CH_CFG_H_DST_OSR_LMT, osr);
> +	}
>  	axi_chan_iowrite32(chan, CH_CFG_L, cfg_lo);
>  	axi_chan_iowrite32(chan, CH_CFG_H, cfg_hi);
>  }
> @@ -1446,6 +1452,16 @@ static int parse_device_properties(struct axi_dma_chip *chip)
>  		chip->dw->hdata->axi_rw_burst_len = tmp;
>  	}
>
> +	if (device_property_present(dev, "snps,axi-max-outstanding-requests")) {
> +		ret = device_property_read_u32(dev, "snps,axi-max-outstanding-requests", &tmp);
> +		if (ret)
> +			return ret;
> +		if (!tmp || tmp > FIELD_MAX(CH_CFG_H_SRC_OSR_LMT) + 1)
> +			return -EINVAL;
> +
> +		chip->dw->hdata->axi_rw_osr_lmt = tmp - 1;
> +	}
> +
>  	return 0;
>  }
>
> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
> index d8dd07efe60f..518016f96e86 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
> @@ -30,6 +30,8 @@ struct dw_axi_dma_hcfg {
>  	u32	priority[DMAC_MAX_CHANNELS];
>  	/* maximum supported axi burst length */
>  	u32	axi_rw_burst_len;
> +	/* Memcpy outstanding request limit, encoded as count minus one. */
> +	u32	axi_rw_osr_lmt;
>  	/* Register map for DMAX_NUM_CHANNELS <= 8 */
>  	bool	reg_map_8_channels;
>  	bool	restrict_axi_burst_len;
> @@ -287,6 +289,9 @@ enum {
>  	DWAXIDMAC_HS_SEL_SW
>  };
>
> +/* Outstanding limit fields are shared by CH_CFG and CH_CFG2. */
> +#define CH_CFG_H_SRC_OSR_LMT		GENMASK(26, 23)
> +#define CH_CFG_H_DST_OSR_LMT		GENMASK(30, 27)
>  #define CH_CFG_H_TT_FC			GENMASK(2, 0)
>  enum {
>  	DWAXIDMAC_TT_FC_MEM_TO_MEM_DMAC	= 0,
> --
> 2.34.1
>
