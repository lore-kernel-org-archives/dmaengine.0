Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797356160;
	b=kLnBSxYWPpmc9S2C5iNi8z7cT6/RsGOCb6/BEu87S9lGm3prXr/53I//3ZZfnO8dAemI
	 cleAKr1V0vUw+tcSeNibQx1xRxxh+jg3k1IqGoVE2tUodnlqU8RZvNn8qniFMgcVApLFG
	 3M42N7XfO6WRgdljSDlmJYFqdUmJTC1+oLQjEFpfZ2jVWrE/iqE990Lp+Pi/LmgReQsVE
	 O50Cq24YE7hHIim+NZXGTubPngAR2iFFyjY2f2DCh7+0bQt/wxtAhKmmpSJ7Sx97iT3LG
	 YxrD3dtDu3uPU1dnYZttynif2ZQ+vqsbdASVavzz3wrJm/lcooBJ7+IscCbAk3vmjqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356160;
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
	bh=s9pzqPIMOObBd0KPeru/7UxveqL3zloycO01h1VDW9k=;
	b=AzxxhBMO44nz/Ba0os1ZzUty3+KK654f0JKf1C0zUTJn6VjZlMKBhZmUEu3Kv5oddnzN
	 +zFWvqSJZ1aiRU1UVavWM3FedlfQk/2z3hyvW4owRLB8oPc04HkpOfqcfcVbUcxFtHCpf
	 tmWhj8jrocHcBmS/bslBxzMVbbtAbFrfGo9fzk3tNG+GP6eRrUsFq63V85/64YFsLlMMH
	 OgEPaQixv83Fgib5smCFdaMdVfLhc2gFPdY24E1g7Mu6vQlFDATsRzm3ZXx53owb2WWO2
	 ePdGUrpcQTAaMg1Wzip6JB7CD8ciUvmfJIyr0NYNKgicX9e1LgMAocyVUCVqA2n8EDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qpQgYtP6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.41
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010041.outbound.protection.outlook.com [52.101.69.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA20606A31D;
	Tue, 15 Dec 2026 17:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBA20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qpQgYtP6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a2GL4aQx9w3A6eFa3b+C+8DFeRAS+NjbjG9KBmI44qrdzCK5/lnDaMF4p42IrRV2xVccbubSzyZhaR/y20TnlgaE+NHcbY9VGZABeXP2WS5EPtCohSKAawLR/lY6H/NjFZIHsKgVAyOna5I1xNHKIrAKEpX6KnerCKDecBVkUbOmZTQJrtn8+XCLb6LYWlX5wRXqQhm0kDOC0irIWdrHnblBFSGx+92LDDNKWTj2hhD+H96f2aUQn+Tgdh9HFw9kTFo4aXrI3x11X0nZiJesB1r8Zr3L1m+WvDOwnqUBNSJVc0iZcI/XG6UxAS6QmouQBaxdWC/qepNQHLmZzE08Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s9pzqPIMOObBd0KPeru/7UxveqL3zloycO01h1VDW9k=;
 b=DeO49dXC3wWxREo50346GQWCRTtwUUHNPF/YExsUhWqaCbIu9fbaOeysW+LeLLj5s6LUlEQf9omkjvhV8sAEoRul5j0aVPP+LpLl83fnhOrFEtVdyWTWFV0IMOSd3khO6skV2okBiEP+zsIOk1mdcu/ykKf2VJAqy80eONvKQj6di6PdCWweCKUADozviUI28P+51stOQRfv+bPO/Q6ABvdybr0F9Jdg07nFRIz+ZQixz9Rt1eNEYsU1v3VY6k91pOfhoM4Y/IrTa8C6Pv5Krdqa1gwxX7WL9Hp57pFtx9FvQiGdmqYIV6ylKYnAgBddF1Cb6JexZXKbxm++KEHTIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s9pzqPIMOObBd0KPeru/7UxveqL3zloycO01h1VDW9k=;
 b=qpQgYtP6LxDxAPr3pvsoFMb7m/PfKpw8m8fFdvB1hwKatWOEzNHJV+xA1MgAkDBupfH9H0u3PdmEO5H65g+LHLeaibWb5K+hZG/wHPVrPBr9X5dSd4RT0sMDf6Rt0o49QZliWGhMbprbBRLC7JE4qvmag3kuHiCb8+xzrjuy+JBLSw+dlaqZcrI7M4tQI2t7+X1kCSNpIYqTjlSXKY1EckNxOhmcO/LXYI/nEWRQaMV1jB3rGoLjVITezik/Lxc+Z2nUpPB6VprYFyrTR76/YupduOwVrsrSB82HullkPEq8dYtY4EkUiwc0tpUE5inyzLWGRgWREo/1vtNcYmDADA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB11834.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 17:35:55 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 17:35:55 +0000
Date: Tue, 15 Dec 2026 12:35:46 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Hans de Goede <hansg@kernel.org>,
	Emilio =?iso-8859-1?Q?L=F3pez?= <emilio@elopez.com.ar>,
	Maxime Ripard <mripard@kernel.org>, dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dmaengine: virt-dma: share deferred descriptor
 retirement
Message-ID: <ayF6clDXsaH5YOlT@lizhi-Precision-Tower-5810>
References: <20261119-submit-sun4i-dma-callback-lifetime-v1-v3-0-3935aef58db9@gmail.com>
 <20261119-submit-sun4i-dma-callback-lifetime-v1-v3-1-3935aef58db9@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119-submit-sun4i-dma-callback-lifetime-v1-v3-1-3935aef58db9@gmail.com>
X-ClientProxiedBy: PH8PR02CA0040.namprd02.prod.outlook.com
 (2603:10b6:510:2da::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV2PR04MB11834:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7b5e4772-610a-49d3-9c4f-e9f85bb0df9d
request-id: aedec192-d258-4dba-56cd-08df5ad1df69
X-MS-Office365-Filtering-Correlation-Id: aedec192-d258-4dba-56cd-08df5ad1df69
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|7416014|19092799006|10067099003|261022105027099003|261102123227099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|261026140227099003|261026121527099003|4143699003|11063799006|5023799004|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	Y5xUUTGdJ/ARcLG1Tc282xX+f6LcdrRPmLNjxHVZ/amji9tJHf0u6/WyKCom+Q3hTaJZps0v9KVxnZi6CgG5srJqetjJqxm+Bmag4C/YVKCiEvymxlW/VltRCG/rKwLzyG13O33SbF3gGpUibUZxNEWAvf1WibMs8tqUO5lQsjvUtzQtEsXKJErMd/Ggqa3OGBehVyVAfThnkMXuvd05FnUOTQkYvzYSBUwV4ijRFoOvS5sviHsClZUoEQG2u6xkGn4I07DD3e9RrgiUSqp4ayhlnShw7HMeWF7oBVMbPdLGykOiGyMaQBy0b1Jr9oVGSoa8NS18n+czv5o3YpZgExvfIWTu+NcERZd71uWHcjFlWMTNZ0rkD2mNSycEW6ecUxfnu05aOTNs1hWYiOzFB2b8ZEYWkKlOnBmLollfn1MrRAprOmMY5JawE1XJQehrC4ujJ0pf2X0a05IuOqYZFGmcJzlnoH0A2KADNbGV9EWOPzT8tGmGAWCTNvxky53KebQkaDST3rDoY/tbwlDK7EckDDsrkGgASNHfKyktfLneT1n3GRBPUljJ7o34t00jNiV6E572BQb1L0lti4FkD5M2UZSmWpCNnsdJJblMBuil5GO5MmtuwzoIOA28kT16
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(7416014)(19092799006)(10067099003)(261022105027099003)(261102123227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261026140227099003)(261026121527099003)(4143699003)(11063799006)(5023799004)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ncw5cx7zW3rVn3v2JSfyOUHkKcHfBLm30ggAwdGX9x6NRaWs5u4vF84ToIT3?=
 =?us-ascii?Q?57irX3dH7YFCt4U/qI2ntdnX5pMyw7u04eAgpRjiU/uz5kL0P7Z2CaoINHVK?=
 =?us-ascii?Q?P9Cwfhw++auoa5G7E3nRZS/AyP/af70/8xLe7hZyk0yPN3sD7entlLXDeO4S?=
 =?us-ascii?Q?FVWk2t1IoqSt529faxPHpJbnkoMsuAcbtYZoy06dX3ngcPHmilMFMUYEPxm7?=
 =?us-ascii?Q?tvVyTKrHGS31q/9s6JqAyx5DoUGMan/zlRAJGxu2TF6Hs5CQhzj1gEQa5bgb?=
 =?us-ascii?Q?zvzUlIaTp8k94RGNJh2ATjkzHg000LaKa+/+XQF/4x/udKQciVpobKIFXOkK?=
 =?us-ascii?Q?pZbPM1yw1jcag1gyyEb9hIpZNgRF67XrlHF+xdh74nFPlawbyhJysfFKAzjc?=
 =?us-ascii?Q?+Hu9XznFqib1h0ZpQ401RyYZBl3Qz9p1dK6IhwzmF8/IG1ZzT+dmBjUymKUT?=
 =?us-ascii?Q?zCHtnMOk6IQhPuwDSUt57YL02ub4gu+GXZk2NwQqYBGdiS41FIKWcl4kp04l?=
 =?us-ascii?Q?t3BwoC6wMqmKcOycGjgwKASpfxOfRcEvdpT7g7vk9QwKxkSjh+G+zoq+wCcv?=
 =?us-ascii?Q?Deg72t5HFYn5dRsxMGajDo+nQs3jXGOIRDOjhtgD+KjH7UbFAkXUqTWZr9SQ?=
 =?us-ascii?Q?6RyDewqYPkShxnOR4sU1tbgOhmyhO6YTpyxZVfabXkhaHiZQAl/Yf1D3riUv?=
 =?us-ascii?Q?HzyNSVuUywl9cg/oh8r/RXBC9Bj8v1D1TX0is3oPq75U4QZP8oJyi8X1n1yt?=
 =?us-ascii?Q?98FKVhqER0W2R1u6zRtxRy23V5vwfQYk45ckGr+aWM6gSCu2AXc32ZAJV7Am?=
 =?us-ascii?Q?mJr1m2RRjP/xkFDI9s+iAmGycsFqGc01WDz/z1Ov0uBBFbTkRB8GG59PefmW?=
 =?us-ascii?Q?z4wMCQRc2UHOTlRH2GP8Ci5v2T06AvGAhxGSvKpzeKxzTtU5780QXLO1tH+P?=
 =?us-ascii?Q?ZcGIEmFx4sRRnmdva3SvxXDFNLGZpX6kc6Aznaz4py+ZO2d511OtLFE9EgOg?=
 =?us-ascii?Q?u7NkRIgNz08ktGIJegwIhs1zpig29XKXxwCMy1VVqxMs8pg22WqDxG1qPNag?=
 =?us-ascii?Q?8HrnWEGZXbtxUL0fB4HoA/kl9UIja87Uu5W8/FxUMMWPahgza61K7lgWk3Gr?=
 =?us-ascii?Q?aM35WHHh7EbEbqYg7k9BHvzDmlAYcvm/JQAL/cNG5gYE1JhtFBOaCpvfAWWF?=
 =?us-ascii?Q?prWYIvNeQJo/AZ88xplBXo+6vxH6v3UGapBcib6z+O5kRbC9F0SOfC02v+6d?=
 =?us-ascii?Q?t48G40IAJQAyLbmWlvMcL6fe7pYGjwicQF5TJ3u1yqwfbVCO+ceL8UawGxg5?=
 =?us-ascii?Q?8B+euERcHm3hDMXu9YiDJd71K76PVR3XuSjlJEMLA17SsxUxe8E3V/0Ye70H?=
 =?us-ascii?Q?oVeh/CPhqWGQ54qBtPPqXEqsR148MzDMXQ5O4ZQOj270ubOR+xSQGN+ivdWv?=
 =?us-ascii?Q?JPfHa+ZSSsqM+jAt51XCXQDiawpQN+BZZrosLj2jeRzMaceevpo7FBLlS6SD?=
 =?us-ascii?Q?kg58qyhWJYfyfuT8dcXCx4Hhll64XbLBwKRBkjz8HDesuVasZ/15tCwSHG0r?=
 =?us-ascii?Q?yX5VWgTiv5NbCYtH08S6dXZ9kDeiPvDIxCoRvyIrBcsEtnCrytWuqU8M08qs?=
 =?us-ascii?Q?bAaE+iZ0AW6WCuWgGQnhXEj/0OyHW76tCn3lYpfzfXjFhDnHepO6gU85GA9r?=
 =?us-ascii?Q?cpoBLtCN8VN8bvwODCszaLnYXT9cRA+7klNucfV2Ol1eULAn6Xln8RQ6mhl3?=
 =?us-ascii?Q?0ZhtOBWRnmJ9GaU9XIx3gydcHZvHQP9TbxM3YtFdiwfaorypU6nb?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aedec192-d258-4dba-56cd-08df5ad1df69
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:35:55.3607
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xMVB91sWrK3oWwCg1AGQ9T/6nqz7CVL740kl7R5ldLDLZKpyHpzovdb6U4tBM58YhC0R65RZTZd7WfhqsOuEW7EfJCSCiu/vK8oN76LtshwUdffMKFfYKJlOx3OmqJxB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11834

On Thu, Nov 19, 2026 at 11:02:21AM -0700, James Hilliard wrote:
> A cyclic callback can retain its descriptor after the tasklet drops the
> virtual-channel lock. Collecting and freeing descriptors during atomic
> termination does not wait for that callback, and clearing vc->cyclic alone
> only cancels a callback which has not started.
>
> Provide vchan_terminate_all() to clear the pending cyclic callback and
> move submitted, issued and completed descriptors to desc_terminated. A
> cyclic descriptor moved to the completed list by an error path is still
> retained; completed descriptors already detached by the tasklet remain
> its responsibility.
>
> Leave prepared descriptors on desc_allocated: the client still owns them
> and may submit them after terminating earlier work. Freeing channel
> resources, unlike termination, still releases these descriptors.
>
> vchan_synchronize() drains callbacks before freeing or recycling retired
> descriptors. Repeated termination leaves them on the terminated list.
>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  drivers/dma/virt-dma.h | 21 ++++++++++++++++++++-
>  1 file changed, 20 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
> index abf2ae737c30..f753c6b62d6b 100644
> --- a/drivers/dma/virt-dma.h
> +++ b/drivers/dma/virt-dma.h
> @@ -199,6 +199,25 @@ static inline void vchan_get_all_descriptors(struct virt_dma_chan *vc,
>  	list_splice_tail_init(&vc->desc_terminated, head);
>  }
>
> +/**
> + * vchan_terminate_all - retire descriptors until callbacks have drained
> + * @vc: virtual channel to terminate
> + *
> + * The caller must hold vc.lock and prevent further callback publication.
> + * Submitted, issued and completed descriptors stay on desc_terminated until
> + * vchan_synchronize() drains callbacks. Prepared descriptors remain available
> + * for submission. The completion tasklet owns descriptors it already detached.
> + */
> +static inline void vchan_terminate_all(struct virt_dma_chan *vc)

In https://lore.kernel.org/imx/ayFXtdajMvLgbm6t@SMW015318/T/#u

"all" version, which may need for free_chan().

vchan_terminiate_engine_owned_descriptors()

Frank

> +{
> +	lockdep_assert_held(&vc->lock);
> +
> +	vc->cyclic = NULL;
> +	list_splice_tail_init(&vc->desc_submitted, &vc->desc_terminated);
> +	list_splice_tail_init(&vc->desc_issued, &vc->desc_terminated);
> +	list_splice_tail_init(&vc->desc_completed, &vc->desc_terminated);
> +}
> +
>  static inline void vchan_free_chan_resources(struct virt_dma_chan *vc)
>  {
>  	struct virt_dma_desc *vd;
> @@ -232,7 +251,7 @@ static inline const char *vchan_chan_name(struct virt_dma_chan *vc)
>   * Makes sure that all scheduled or active callbacks have finished running. For
>   * proper operation the caller has to ensure that no new callbacks are scheduled
>   * after the invocation of this function started.
> - * Free up the terminated cyclic descriptor to prevent memory leakage.
> + * Free or recycle terminated descriptors after their callbacks have drained.
>   */
>  static inline void vchan_synchronize(struct virt_dma_chan *vc)
>  {
>
> --
> 2.53.0
>
