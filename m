Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797026125;
	b=yXyo/HjKM6h/8sO7i6PkdqZmXEq4vSIYoIVHkxQ8EsoKRIyoRuIt0U9Ohc0iJSlAjgkZ
	 RjHwb56aqOSrlHPSfLApq5x8AYQGZoEpR27cZd4GxKHOx/e3YFSP0E5nU8lrDH2xOSbY3
	 09YrJMhmKpmrguiltacs6YDD2QIm7mRoe8kI1yB6P1XOnEcwfkPKvcTCttAz6qfKIVb9H
	 rR7eP/z4i1Q/KInCrvplNZO/+22AuGz2NoqxSDFW6J0fHIwhmlstAOLqQ45roxQI7z+6O
	 cONdJZyDF21yiqr5XoPFeHVks8QTBVpfjQteTpVotdMvR9t0kNrQ+fcNeE6yUCF4O1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026125;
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
	bh=uLGlwE2lHKksOEVYhlMeXni0GmGrhG2bBDGAqvtM+so=;
	b=TAClqrCn7/DCMbp3zZdw2xxZld53scPqCnj4valmMYxnxpfQ8CEVfaDxFDPHHdv3y3a9
	 6pvW8BP+p0fDHZdGSdNLgpMVVVZxk4rjlYKt5PF2igHDdkfN7nSBzXuU88FFW38nprN8z
	 eNN0elMW7Fv5JiQnwxNjRiqsALp22OHy5I+MQaLIj+SUxngjKCjG9c8NSeyD3jsYnqi/d
	 Z/NuCjJ2ELtPss8rzw7HacEWB2bhalA3G139Ipj0sL6WTntfSiGm8QBjFS6nkkff9iVYe
	 W9aNBW90ccd4g7v1gp/LkR8CD9rUAAIFxVLHtDOtCnQbwD94Bmk5Co+XGGEl9Cf6Kcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qET0diOA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.60
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013060.outbound.protection.outlook.com [40.107.159.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF7F606A31A;
	Fri, 11 Dec 2026 21:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qET0diOA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J2Oid729PIaanTQkU0+2gu972p/WrW4P6fMUmTlAX77LvS8SLt8RpG+1JFBP/T66MIMro1GAK3BF6yWeD0RM0Ope5ufEiDKApeV5BFV5nM/DS//edBa/94gnUATWzToaNpTtKL9Ex9ySPGE5ekRSNvHX1ZKVI03flfnuB231yp1aIe0ep8Jo6cctdc8RiDeVSvHhbOIwTsaz2QaMwx24QmPZvePL9IH5X1nd3shx5ZokRdh3e1RKUvtYRTdxRHeEO40pnbmglvhHK0BfsE0PHl8338ffq1/eIBTLvD4vZGzBzsoOZAIpT2gF4ZHvJh5j2p60wNjUU6EMcAQoeuCiZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uLGlwE2lHKksOEVYhlMeXni0GmGrhG2bBDGAqvtM+so=;
 b=oKbE58wee+PfJusKVHVx6c924fvgAQ27ATArR06CcNMtCFEy4qapNM12/I4MmcdGSI0yAH26ROrG7Fl+3nQ3Bt3Q9wt1QjQrD6X7DzqcobWWf+AbmwgXNUT++2dn4/B1akWP64cYhoQgJ7p3Wc6l6fWdhJD9o6dhleRYEq7tvY5QUo5OLSE8IReoBxw9cKFHQJgeGjrGbnuBtIUQXVNGULAbaSt2q5QXkL9u3xJnc/pnF5fttPxuJCaSDwn5pt3bkf3H6twq9w6ptM3uemb7wvvZ2t/OPF3Ghiw7Nreyh2IjffYCEo2blmtzky6BLIpVMfohTCD3h8tBsNxOU9xqgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uLGlwE2lHKksOEVYhlMeXni0GmGrhG2bBDGAqvtM+so=;
 b=qET0diOA0lZJccJo09vqxLmRiYNzjGOx2rYkKLBt0cD2iqkjfzOPNMEKgYF5TsCL9mkZLFXbXv7Ypzv1H04f6YTO7rX5GxLXKL+lVj4MGUHuZZ8oZr+0JQI39vL1OhLQ9K8zuPDm4Nv8R/wOC2xe7xLMiMXqjmLPvCn9EQes1zxM2n7s41efA8GEndGPO/gjcy/MDZQ980hkGxikh9QRWIOO2u/woDW6CMSYU3pgCwhOCYPyF2Z2ev5KLtMnjO2fAorJgDM5BDJ2HYDIlKe0KCTgwuZIn7De14evwC3j6odvvrSpXgq6isSsJWtMXkvqNxAO6wfS7wPT/U7apE/+jQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB456242.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 21:55:21 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 21:55:21 +0000
Date: Fri, 11 Dec 2026 15:55:11 -0600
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
Subject: Re: [PATCH v4 04/28] dmaengine: bcm2835: Add NO_WAIT_RESP,
 DMA_WIDE_SOURCE and DMA_WIDE_DEST flag
Message-ID: <axxxP6H1wmOuK6mN@SMW015318>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-5-andrea.porta@suse.com>
 <axChhqXuweWTVyNN@SMW015318>
 <axliy_W_3n4D_MB-@apocalypse>
 <axlqLPbuTvcK6c_t@apocalypse>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axlqLPbuTvcK6c_t@apocalypse>
X-ClientProxiedBy: CPH1EPF0000054E.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::654) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB456242:EE_
X-MS-PublicTrafficType: Email
client-request-id: a7a9229f-33a6-4880-ad4a-7ae2109c73a3
request-id: 6827a917-05be-4e35-4c6a-08df57d173dc
X-MS-Office365-Filtering-Correlation-Id: 6827a917-05be-4e35-4c6a-08df57d173dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|19092799006|7416014|366016|376014|18002099003|22082099003|261026121527099003|56012099006|261021123027099003|261026140227099003|261022075727099003|261026135527099003|261021121427099003|10067099003|261026130827099003|261022115727099003|261022105027099003|261021130227099003|261021135927099003|261022113327099003|261028144727099003|261021133027099003|261102123227099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	Zn/2Zdcm0atCHV4Fh4kDMuNTMPvYLvWMeEGO6fusQC1cPM51iwGgSm6iif+RC7LiNdoVdXJkcByNILnVA/QfNu453K6hB5La81lFUAjOG9I8wIBOyDpnH4jPUhtlPLhjy8z4U1GP4a7b8kumaZYyZ901V4Q6vhw/TlKnpGC/zwtbkfLcarCYZ6tFcXhQj7ZyJKRl8UD9dY6X8fNn82QuI2ooPYdNI5LAdsS+GcgwvH6jOi97ZjG6P+rNkkN9NaKDSjvcFv1C3Zg+6zuRnFyVxr+2RdFx1PPUtv2YU9tgPeFVLl6N5iVr19G60TaXDwOWYrsFqQ0leBGULpDiEhYUSzHruxQLi0tI6mSSOnxDAsImgqqL346Rtq850nbMCYHxrUgVu1cem6fhSYz3aiUhNT+248APJJiGBXCVPeCyn68DwxQlTV9T2HbZJ3oXeeJvIGWlzrO4647BdjfQDQuojCEFvbITDW9iuz+NXif6VY6o5k6LVac1wUBrel87ORqxj8C+G4XgQEtuKvBsrPkMk0R946O0tr7KgJDtqS3E4LbBrcC2hHMzoiUXGkxL6sWnnK+hM6auXJj3G88EByOz7AyMGC1p/Bwp8FjgnkHaDAvopA+k5JEzu5e2rTqcoobBjARB+Un2xUlUwrULrbSg9lytfQavRSwBovqW5Dglxwk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(19092799006)(7416014)(366016)(376014)(18002099003)(22082099003)(261026121527099003)(56012099006)(261021123027099003)(261026140227099003)(261022075727099003)(261026135527099003)(261021121427099003)(10067099003)(261026130827099003)(261022115727099003)(261022105027099003)(261021130227099003)(261021135927099003)(261022113327099003)(261028144727099003)(261021133027099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?l53fY9qloSZhHgiaZY+18+2be8/OZwa32v9HaVw8gqlY+s9Pii8nxUJHNMwj?=
 =?us-ascii?Q?LE0MlWE7ifXDMpMHHMXVCHrRzOsWgXcxCOj0+pFYdSCc1rBeeUF3ZakoBjdm?=
 =?us-ascii?Q?V+0LAtLfCAnw34s+1bHGrwqFQ7M9noepylCE3DJ1qFkw0/pEGZTSzKkgKHtY?=
 =?us-ascii?Q?RIT5G2TowfCNeKikFeCPBv5jabzu9/Dp/QGxi4tuj1OCK1YHJqmB9Fkg6TQd?=
 =?us-ascii?Q?DJaiyihmY5kUIhcJXuX8bSV5yYfPmKe6vEjolfsC4yx5KSFK9yg7FacayRZy?=
 =?us-ascii?Q?793q84KzMeRskif3xM6NL76wABhwyOyrF2h+7sVlbYuLFwLnsbiz7Xt88Rsb?=
 =?us-ascii?Q?VQuzgtwOi4Az8DPo/oyUDN5GdyUNaCnIQClI4Mr+70O0mH/JIjErk0VYqT5y?=
 =?us-ascii?Q?wJvvozFxQrpOly+HNSUltXK/ZPcMqEwEHSLwRQKJteQ/dqgaFZ9OJGPjk3K1?=
 =?us-ascii?Q?LUA7OwU8pd6Ln08XrCux1rXmxgzmbGI6/AmoPL4mbLOGkRnUPHTrzvtr9fXr?=
 =?us-ascii?Q?zWgXMoZTv8YWkWtZchxRdL2ASWakNbHMsvtG00Yy4U3stOKLARhV3VLQUsA5?=
 =?us-ascii?Q?6oaZia0n/224Rz7AyxUcog+YhrlPAOFrXkzrjhqOFDLhMph0bh8s92ubllGp?=
 =?us-ascii?Q?c7xjMNh17wavV7OA6OQUUPV5yCVa9Ap7k8zx6CwLen7O3k/1/TrL2YWCE0xi?=
 =?us-ascii?Q?2kOwlc3+FupW+jFmQADc9qr+y83L6M17ym0I12vG52r4ifFcV4oMDdudqxxI?=
 =?us-ascii?Q?25HcjSTvB51HgxzJ4q5smeejO8X00S7Fk1cxFdcbv+l6NwS0Q3C14RrpuJ/k?=
 =?us-ascii?Q?HpRgvpnapsLIZplPCvsiwebRvtTbv9sKCQOoyzlr6oEOI5uIy5SF3E2WLG6Q?=
 =?us-ascii?Q?2ldAcYIY+M8JlL6YFfdAIQSHOn+6J6+xRR4ZUPrib5v0ahg8HixSvkVHgKUo?=
 =?us-ascii?Q?HcC/UyQ2OIterI4mgN+4g0gpkjbzXmG4yV00gu27rXfKWZOIGw3WMsHFTZp/?=
 =?us-ascii?Q?1X91Y6kwHLRsqEwNYegn2V9hkg0Yu4ZJp9V52qtjTE/qDtIuGfa6nFJLRvOW?=
 =?us-ascii?Q?jOQJxbLr48IEoCuqQ7BUWFLfEqMKT6sPzSMlgE+0QMVwY9YApjXC3kWhWlTH?=
 =?us-ascii?Q?3z0HBA5Toas7E4Dxd6+fZ94BdJX+G/tjQD8KcGEaC7bjALoVZbcxB3e4qaPx?=
 =?us-ascii?Q?uSZUbOL6YGgj0uAZpj8vpT3N6PX+vGc6jZX/bNuP41AkAy7F4g++exnHvnJd?=
 =?us-ascii?Q?vk9BgPddhJYXDMHX8N8Fy++PSAWA/Mz4u0KWmAf1OKa/9rab8POKTmTkUxlV?=
 =?us-ascii?Q?nV4xagsgFPFx7hJvQwBEHEE8M32xf7Evlunrtj2J4KX05eEkkiWMpMdBRptX?=
 =?us-ascii?Q?rg5rjLBWKwXVZdzIRcxPxHWex+VZah2fG+F7vEL9/wThubO0tODb8DdeafwB?=
 =?us-ascii?Q?pZwOQAJ0HObiC/xc73/oq1PM1h8NI1A0krbd0SLEA3rGMdZ0yxOkkyvaqz6D?=
 =?us-ascii?Q?D/9ni6xfeD3aY/cFEVZBiCdl3NE3HCfSSujSnfEdM/rdmqMjysgY7OAjEGEu?=
 =?us-ascii?Q?cagIXgYrzUEhTgfQsTmesVLXNX1NS1e4psq34HmgKTnOpS+Nh9p8g21ulL1M?=
 =?us-ascii?Q?g1H6IxtynQaJwX8waRoC61Kn7FrXvtTPUceK+i6O3zRIKArjqbCe9+VT3KRL?=
 =?us-ascii?Q?Xt0Mm1lNMhsD8tMh6VSiLAY9zpc9m127cbBPlPbHHbO1u4qUUaRk7psZ1VTs?=
 =?us-ascii?Q?kHc66LdFl1pIgj9s520Bpz6yPOlqattgxVVQvTZyqf1x7Cf4BmDG?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6827a917-05be-4e35-4c6a-08df57d173dc
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:55:21.5882
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qCkxSiY9SH9v9waEkcL5LfauzYGKywMBAUWHT/Dz0kwfScbh/2TC9lZIMMpq8IEEWvpaalfN/SqRL1Kgxzb5wc5PAMxeK7Xwmj0VcDD9j19sPcNILaecPvCmU1+RAul1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB456242

On Wed, Dec 09, 2026 at 03:48:12PM +0100, Andrea della Porta wrote:
> Hi again,
>
> On 15:16 Wed 09 Dec     , Andrea della Porta wrote:
> > Hi Frank,
> >
> > On 16:53 Wed 02 Dec     , Frank Li wrote:
> > > On Fri, Nov 27, 2026 at 01:21:54PM +0100, Andrea della Porta wrote:
> > > > From: Phil Elwell <phil@raspberrypi.com>
> > > >
> > > > Use bit 27 of the dreq value (the DREQ cell of the DT DMA specifier) to
> > > > request that the WAIT_RESP bit is not set.
> > > >
> > > > Use bits 24 and 25 of the dreq value to request that wide source reads
> > > > or wide dest writes are required.
> > > >
> > > > These bits are only interpreted by the driver, which translates them
> > > > into the corresponding bits of the TI register (or of the info field of
> > > > the control blocks): they are never written to the hardware as they
> > > > are.
> > > >
> > > > Signed-off-by: Dom Cobley <popcornmix@gmail.com>
> > > > Signed-off-by: Phil Elwell <phil@raspberrypi.com>
> > > > Co-developed-by: Andrea della Porta <andrea.porta@suse.com>
> > > > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > > > ---
> > > >  drivers/dma/bcm2835-dma.c | 22 ++++++++++++++++++----
> > > >  1 file changed, 18 insertions(+), 4 deletions(-)
> > > >
> > > > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > > > index 5a9854a3c08e..7bd1fbb2c36d 100644
> > > > --- a/drivers/dma/bcm2835-dma.c
> > > > +++ b/drivers/dma/bcm2835-dma.c
> > > > @@ -154,6 +154,18 @@ struct bcm2835_desc {
> > > >  				      BCM2835_DMA_FLAG_WAIT_FOR_WRITES | \
> > > >  				      BCM2835_DMA_FLAG_DIS_DEBUG))
> > > >
> > > > +/*
> > > > + * Flags of the DMA specifier to be translated into TI register bits. They
> > > > + * are never written to the TI register as they are, as they occupy bits
> > > > + * which are either reserved or have a different meaning there.
> > > > + */
> > > > +#define WAIT_RESP(x) (((x) & BCM2835_DMA_FLAG_NO_WAIT_RESP) ? \
> > > > +		      0 : BCM2835_DMA_WAIT_RESP)
> > > > +#define WIDE_SOURCE(x) (((x) & BCM2835_DMA_FLAG_WIDE_SOURCE) ? \
> > > > +			BCM2835_DMA_S_WIDTH : 0)
> > > > +#define WIDE_DEST(x) (((x) & BCM2835_DMA_FLAG_WIDE_DEST) ? \
> > > > +		      BCM2835_DMA_D_WIDTH : 0)
> > > > +
> > > >  /* debug register bits */
> > > >  #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
> > > >  #define BCM2835_DMA_DEBUG_FIFO_ERR		BIT(1)
> > > > @@ -617,8 +629,9 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
> > > >  {
> > > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > > >  	struct bcm2835_desc *d;
> > > > -	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC;
> > > > -	u32 extra = BCM2835_DMA_INT_EN | BCM2835_DMA_WAIT_RESP;
> > > > +	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> > > > +		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > > > +	u32 extra = BCM2835_DMA_INT_EN;
> > >
> > > why remove BCM2835_DMA_WAIT_RESP?  or previous is wrong for extra?
> >
> > You're right, there's no point in moving WAIT_RESP in info. Even though
> > it should only result in a performance issue (waiting for the response
> > on all frames instead of only on the last one), there's no point in doing
> > that.
>
> ... or so I thought. Checking downstream though, I've found that
> there is one specific commit that fixes exactly this (moving the WAIT_RESP
> flag from extra to info), for no spcified reason.
> I guess that not waiting for the response from every frame on a multi
> frames mem2mem transaction could led to instability (or maybe saturation)
> on the bus. After all, waiting for the response is already done in slave_sg
> and cyclica as well.
>
> This fix is needed though, maybe it's better to split this patch into a
> separate one dealing with only this bug.

Yes, don't mix change, otherwise we don't know the reason why need such
change.

Frank
