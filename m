Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265867;
	b=SxCx846cb9zrpkCb7/dMSPy67qp5jKPjZSpC2w6hMUVZk/zE3Oc79hcx+deKsqbX30Zb
	 eHMpUQnolOqpidThJ3mCtwdwCkgPD9qzTV63QhhxI33bjC1AOzP5wa7NgXE6XT4wv/jff
	 Vu1QyGS4UKDtrtSqOa3PxYGXo8siQHzyenO+LO4v17IdFghKSUmxUISm2M8f1HHX/+te4
	 YPk9AUMIU2k27JS/TWJBv6GyPha5KnuhEKtG7h7Un3VQvMdjMWfteaPG1MIffA/5JxdZC
	 7MoftbJj3Hw8oFzUdW07hqkPK/+urdeF0jn7Ab7B+tpDtvshmkWXs1e19XNwftyaWKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265867;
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
	bh=ZVv/F72NeJTHKY4XKCL7G+S+gM3h/Lpo5jbCxRZe/+k=;
	b=BJvxKy1lHiXAD/RLug4vFtigAnNxCV8QP1jFdaMOkYLKBmAiy5tdX4s+Sj1JNGtUdwEZ
	 sAUldCTFPKUTvADK9Sezwph3BKIm5LgS9PesC1poVW9PVQucy99l3Bd4eUOHG73a5HQ5p
	 xkPXQPqc2ysmHw+bJn3/VaToiQI2OiPbfLeLxtVxfkI18vngpjMpdHCsg5qo/QD0E09RC
	 Ueq18QDyJJAlap4Oq9diON430Zm5bTxEkJMpojeLZIxADFUOH18ABhNNy1Yh8P/kEDXXi
	 dZv8VQchgNHG+fkO90zW5lqCBIuSwvfa3M8FnrRVG0JJoQW15CWxDdvWaCU97rMVlTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=E69OPMqS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.45
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013045.outbound.protection.outlook.com [52.101.83.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B695606A322;
	Thu,  3 Dec 2026 02:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B695606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=E69OPMqS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nQgdjY3PZUUB2UrjG3bLMjv/W0NxT2EO0t3Bm0xVOftld6drZ7eB8cCmLsevwGjsJIyn8QRBr9C94AhM4NOAVdZP5WTmZPb+t9Xbq+IudphNTxndQ6SBIMzPfsCyzwvIMfA1hYWv+cFJM6tsEf3NTfgEWknuvRm8VbzMDLL2yrWt9aKYEvh9Kj9H0Jx5Yhi2xvZ22E0rZ5q2XLNpOJhLT9Up+aVKb7KXtirXSCXq80CSShhSikPCYlR57Y02Z71g/upCmbHsZ/cS11ts8lgZLgUqUwg/cvE4nI9uz17NJed1THtlSyaodyPE3gkpVlUDfUUfXsDEKqtLkAi9VxEaug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZVv/F72NeJTHKY4XKCL7G+S+gM3h/Lpo5jbCxRZe/+k=;
 b=nTXFTut3MYm4Ssp07vSdyy9+tN8KzJsbdV6lHuWB2OgUKsp8xfRRk3IWM8Fx47OLgTrcJiTIpKSomnNJlODCa793EX86DZvFIqjwX2sVHPjf/QaB+XeaKEtc8B6X2GmQV2CejYKkMnKOL3D/tmcicHqjYfzStrpti2yuc7GJ5nW3T7mqqjgVfj+F1J0uYn1gU8juaEWyXXiJaiKaRIluQcB1XkHbtI++Berbe0LtOq9vv/Qntz5PJ15gFHApbYPRpTGf4y0TmdZgk7ZzSHmAZvjCKnbWGEqBry0W8mBfN4HzGCBRdBBniHjsyC22vQShdrpF0m5LY0upcFtFTI9L7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZVv/F72NeJTHKY4XKCL7G+S+gM3h/Lpo5jbCxRZe/+k=;
 b=E69OPMqSflM/QNQN7C2PoDZ4Oi9IORJBqnxpOB1pwRgbRzNEoCi7l0o6h/pMjypmcedycz50luguqQ2wZvIrutYtXP4rfJDi64QaF8y9t4DmlhTF3fLAFbFii+RmdeTN80fmE1yRnBMMzE56HgoGEb3W4MnR6YXTHSrHE00B5S36Ombaf+owBllTnFP9sXtF80d9JS79ymsFvFoZE9E6KktNnNNXPkYayVebgmR2plrB47BmAdDBdURf6a7Q2ElwHzSVokW0MoMTc2HZmbTW7s14jnTUJFmD8rOWXQaOqfL/6jPjycr8HzDnqWFYwbFumieL6QLQhZ+3nKs1fSk0mw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA3PR04MB11203.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 3 Dec
 2026 02:44:22 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:44:22 +0000
Date: Wed, 2 Dec 2026 20:44:08 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 06/28] dt-bindings: dma: brcm,bcm2835-dma: Allow the
 generic dma-channel-mask
Message-ID: <axDXeNzYi_cmdHNU@SMW015318>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-7-andrea.porta@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-7-andrea.porta@suse.com>
X-ClientProxiedBy: PH8PR15CA0012.namprd15.prod.outlook.com
 (2603:10b6:510:2d2::18) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA3PR04MB11203:EE_
X-MS-PublicTrafficType: Email
client-request-id: 84380464-2030-4d82-a95f-912a10152132
request-id: 3aac32b0-bf88-4c21-6491-08df50e75624
X-MS-Office365-Filtering-Correlation-Id: 3aac32b0-bf88-4c21-6491-08df50e75624
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|19092799006|10067099003|56012099006|11063799006|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|18002099003|22082099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	qJgTcg1c3QBvdnTwB27h57AxTFPhMhA8oim361On453LedP74cOs/3R60CwG3+3179X/TIrw2GwonqwPGSnYDIlfGzN7Ig8ETusNKR7ZRD8mzNaxhmmxvrJSE0a2JticMEDNWfeDGHp2GgrQsHIpcybosng9HrrXQjEQ0R3tYGDxlx94SW06+muco3YYSJaFNdTvRNSXXtdzQDrVwycgIVdxosolo3CvOWsS+0t9420A6ElWi9heEfcH10TO3aQsozZaid9FAGnMZ6HdTQZXodWwFtRHGdJr8Yq5REaL2kMOh0Sasa8yaTFdFMim4BKImRN6LOhioteX/ec4ZgDJJZs5NJtJbCMbrUqX/r1PoPX3O+W6YamOiG+UTj3I0QS2GUNrtlE16PxpX/XYfA1ibpugNCsUCBlTBnVQs8x0kIaqmwMc/0xQHBdgFlmnwQnMHR8jy0T3492N3qTwiuobOIbZ3keOYncygy7hFwESRXVdWrdKme4SE30Bo093krXI/NQkPvibWXRlCpWrxiglqfIdjD/hQNTJr+2/eXBo+7PBSZuCglJpjUIOSsho8H+WEZAUX1Ashf42/ALfT+tWqnyoqecz0A0kaax6K5hO/bspiXXxyYguc7vuYXFKwEYJHoEn9q5DWWP9YBtjTB4XMtfSB2VCanW0zxCaffOSc6M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(19092799006)(10067099003)(56012099006)(11063799006)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bIHycv/EtTBOuBuxXip0GjAcWNKp7c7E6WGa+iNi8Ywm5hdPPxfYyV2dN/F4?=
 =?us-ascii?Q?4hFZm/J9RSDapNtVVIbzt0azCaxpqJ9VxX4aWgVLVV3z+l+YNfmtN1W/BsAz?=
 =?us-ascii?Q?KcNhEFgjibfJlROqRzR6EX5jKQa5tVegdA/Km7dNeRnGzaTYPs4Mrh+C30Ag?=
 =?us-ascii?Q?vRL72ic2ppvOaQLdhkyATXPv4+4o7niQbnJ1s88aNulE1mLpUXxO2ptrqvOp?=
 =?us-ascii?Q?UKWcA/X3Z5ePCfnSS8mTTSZSaaSjGbfav8xdDclJa+KxFPFxUlIbz+O8GD0Z?=
 =?us-ascii?Q?kHeAdU75xKTV/oNhtTHJuT1EGGJAZiZ/gNzkqnIWaFytp93na7P8sULLNXrM?=
 =?us-ascii?Q?dbvCOVv8Lqe30bmeRP8MsyalnU2Gs1yPqBbwIW/9qQHDYhHU+Bp+pfejMcBU?=
 =?us-ascii?Q?cJWWmG25FiNbXt7jaA2V8i+HpBKm/04eAGIqp5YxI3oe8CCFizrcpC/u2NYp?=
 =?us-ascii?Q?tGQ3DLhGgXGoYEUkCPDOe1ftgrOAxMUUIke5Nbp7EnkWS7fqJEOxCqGneQi4?=
 =?us-ascii?Q?w2Fmpv02J/A/vdiWw8Mlr5T/6S9gg81tksyAzvfPIWLv5Q7Jh/YepDwktd+m?=
 =?us-ascii?Q?koBFeA7JxoLYn+vhgN9eVPaICkPGk1i53v948YAJETmhKlAi/GOoPL5zMB+V?=
 =?us-ascii?Q?VfcRrp4vC1pqvtwRwzYUxpDuQ7olcRN6x1zRPLHJhjs1kO8l/uCT8aqNNq6F?=
 =?us-ascii?Q?khZEWONx66lF62N+1MvHfazGZwdz4MQbz4JsY4X/wNMoN9a6V1QQHSs5qn0r?=
 =?us-ascii?Q?iDF0R0tuSTNRCS0qI7odBl/1kZ1J9WSOWpi6CwGiuSK9pkTylyNcGMumaVST?=
 =?us-ascii?Q?NTMSz7ZgMUhnUJE1kYd1v3Tpj2pKe09KqiKCfyYzyz4Z6DbqUFAg/Z61oiCa?=
 =?us-ascii?Q?6obJ8/pvcumw7WqgcE4QGIch8kT0Gr01IwMOgrwfqOiRhCQ88DNLHDapAnvJ?=
 =?us-ascii?Q?jou6w89GivQEV6QZ/SZ9ycCdKpsOs0H9eS4J54c6KbuhTsFYbpzvgx78VwMe?=
 =?us-ascii?Q?IXMkzs9QObbXdcoez0pDjS6xewK21805KSA4qvtXZuihcbvJYIkgwFO9F1MO?=
 =?us-ascii?Q?FuzzHS5RooNGBIa1vqolfrcKs1z3Mkm5ctTYAB9LZPBCPc99CgLC5Br2rqtu?=
 =?us-ascii?Q?ZpE3EW8gz6JYilosgKXcRyaWi1U0oAqpfScMHvOh+/dGk6edyDkKboNS15nl?=
 =?us-ascii?Q?TIZ2K5jqhLB3iQlwptv/Esn+b2hGDD8J3smTgr91wa37w866rGQJtWeKPOqC?=
 =?us-ascii?Q?JA0KMtiq62s9KMpltj6BQrePjT7p4CP3apP+JafnVDyizM5YdnU7gu/ljmIy?=
 =?us-ascii?Q?KhcEoj7YkRhFCaWawIaocoej2nHu0DIShKPGU3X2sBJYB4nSfOL8RhH2arfj?=
 =?us-ascii?Q?brgWA8Lfgqy6nnACOgt73VKHFyjaDUbML3abjN+MjOe9N2dfJm8aFH1MBwll?=
 =?us-ascii?Q?G/jZ1a1MdN3Nr/rNxv13gA5mfvHjw0vMvPQaUDv7EMEtTPCflht4c159AlrR?=
 =?us-ascii?Q?RcDozpCB7KHnsbNXuTNGsLMKQUD8g44sWLdEy6dx2WMYnAZneFPcG0lhQ3Sr?=
 =?us-ascii?Q?qIyL2m282EwoDh/Ey8WDGhM4jBOKW2Plic0sx0Jvkas6YGfU/h5dM1eve4fJ?=
 =?us-ascii?Q?XK2Xzxsufq5Qg1zT53RACo4OCs0mwsGrXpOewLK1x7aF5jO92PCpzWRyKCWQ?=
 =?us-ascii?Q?du5eq27EgvipX576fEC8SinYOaytZSt6734Eg1tvBVWBdJJYinIs8I5bqp8P?=
 =?us-ascii?Q?LdTvM1VypGDRhxCAdqtYst2aJJwUAucyqhBa/BZFAOzIuZQ0epfX?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3aac32b0-bf88-4c21-6491-08df50e75624
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:44:22.4935
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5F540xXaRqVf6huRmv5gkUpnV61p+jxuere65F6b/jjR8Zwowjr8g3GTMTAJUiWvxXvvPBG8ChVRn21k3ixUQqXpZwLhg9TRjY0Ulrc1pExKZmm+J0aVLqdBc8gX85rP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA3PR04MB11203

On Fri, Nov 27, 2026 at 01:21:56PM +0100, Andrea della Porta wrote:
> The available channels are currently described by the vendor specific
> brcm,dma-channel-mask property, while the generic dma-channel-mask
> property from dma-common.yaml carries exactly the same information.
> Allow the generic property and mark the vendor one as deprecated,
> requiring at least one of them, so that device trees can provide both
> for compatibility with older kernels.
>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  .../devicetree/bindings/dma/brcm,bcm2835-dma.yaml  | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
>
> diff --git a/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml b/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> index f81740e49301..51ad8bc33d5b 100644
> --- a/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> +++ b/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> @@ -51,12 +51,17 @@ properties:
>          bit 30: use multi-beat bursts
>      const: 1
>
> +  dma-channel-mask:
> +    maxItems: 1
> +
>    brcm,dma-channel-mask:
>      $ref: /schemas/types.yaml#/definitions/uint32
> +    deprecated: true
>      description:
>        Bitmask of available DMA channels in ascending order that are
>        not reserved by firmware and are available to the
>        kernel. i.e. first channel corresponds to LSB.
> +      Use the generic dma-channel-mask property instead.
>
>  unevaluatedProperties: false
>
> @@ -65,7 +70,12 @@ required:
>    - reg
>    - interrupts
>    - "#dma-cells"
> -  - brcm,dma-channel-mask
> +
> +anyOf:
> +  - required:
> +      - dma-channel-mask
> +  - required:
> +      - brcm,dma-channel-mask
>
>  examples:
>    - |
> @@ -107,7 +117,7 @@ examples:
>                          "dma14",
>                          "dma-shared-all";
>          #dma-cells = <1>;
> -        brcm,dma-channel-mask = <0x7f35>;
> +        dma-channel-mask = <0x7f35>;
>      };
>
>  ...
> --
> 2.51.0
>
