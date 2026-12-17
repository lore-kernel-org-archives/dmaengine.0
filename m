Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797527870;
	b=A/mQl5cq0kJMWcvbN0B5KgxTYFEHb9M6exLZCkGN3TsCUfmxuIx2FC/wvQrTcr85eEzs
	 XeT1Xf+6UPqqlvj2rqgyovcUKvECEBfxGgp8Q/bi1ESUyY52WbAizXN//BrOnTdwkCe5f
	 iDpN8cy6RPhSymq9qJX8ZTsIjuzpqBRqTsq4kiJDvCbPzFW00jjXzsPr03/DRjgHJAtLQ
	 47a+VX6dwaC04ezb/t2DLaa561f214qM0U4ov8jvaOTHHBalS6ZYKA9CQcNfsudWFPGsz
	 h/vm8aPPNQEON5yJ9SOv6dg2PVc+dCTAPxEexRf+BDQnHrS9ka8kq6OEbm2CGW9NXwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527870;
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
	bh=/ptuRDYxEcNnwrHyFJQsfteET5APd34p8RBd2M8bAaY=;
	b=Y9CDuzIXnvhtgm9bhg4DhTLS//6AWe3FC92G8c1lElXJp1h1gcB8v7raa5CAWf+MXTCy
	 S0k7KM+q+Andr4J06y6z7l+KYjieJK0R+Uh6GtjcXGVdzwaITA0NyrxAqdmu42bJt3wVJ
	 soaSI+CcbE7z8osfTQ/j0iG/kUaIHh5nkVb4eMip7c8+4TebacM+X4NBlIIhOja+Ql53V
	 dGf2vXAQfDiqUFLBEPp5jtY847F5kGLrkfp3hHC7gxMAhSl/ZgKCLnhIYeBB/7WCeS5+E
	 PiRng4OKA6pec8Mi3SD3bLrgQrB3SGyogu+S82dtEiwXM1w64ofFqG7hXnHd+/UBaIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qAW2I508;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.16
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013016.outbound.protection.outlook.com [40.107.159.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FD3606A333;
	Thu, 17 Dec 2026 17:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89FD3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qAW2I508
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZsneyZHRMxmrgnUDsjAJL1p7aMWyKNTfGifpD5m2nYuueYeEHp5TOdvh6cXVVPnMighntjfO1nt0VRUYAFy4XHPqDmYfWFZ/f1g8pu50/o0/THqWCwA8dnepqaOxKbViQ1o30skIYX6vWckTUFlMZMAdgbW1IviN6r3O7OwpJFg7qCOfAO4SkIWE/TDo4wEAPHyvpcgV0svw6UkHqzrDCqV3T3oHDwAEW4Nauftq1/KalJ7rbq0SmwoOS3sXKB6xtOZpaDDkA46A+2Rmw/AGo8NIKEoLNyo3JmfUeDl8NfsgLO1ZA+cGfUvKrMDbp7q2zmKMSB5KfrUqyt8TCzHG5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/ptuRDYxEcNnwrHyFJQsfteET5APd34p8RBd2M8bAaY=;
 b=pBute7B7I888dKnhFS1Sg8X3ZNr2SZMfx1vYIIKDfHW2NOmL3TUDc7E1Q0s3vtdlKWxxYsf/itbkOGmlmH6G205h8MsUyMZ3Be5PHqxtzzz+lZHJ1PNzlifyYaZXkQJjF7ec3jTYhWYZQhUrWdRSx0pLp5t/ms4Ko4NT9hrQA4A+ifpwqVQIBkwwMoz4VupqHDV9fJstrQ+GO7iAFLmHOFnQDmr12xHv4hBgGZXzKtuPIjd+gMMAq7BtDipLdL3ejAo4JjDOhxRvmYl/QfU4kB4MpJQkyYmEInl1k4C225JoUhq12d4ZUQ2W2Yqef0jpZHQnXIFBswMbuk8ipD9eAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/ptuRDYxEcNnwrHyFJQsfteET5APd34p8RBd2M8bAaY=;
 b=qAW2I508Hvv38RY1Uo7d6+e+1PtqdhngeIR+tcL4risLSU5cIsLWg3wgoQuvOokZrdbVXOEWydB+Y8aLzFJ70+odnOlpwyrVHcm4z6KKG+APgPzc8SGAafpnnhwcEZi2DJFQkbBSNemUVnEkP3vfInAGmcS9+5tn19kP338wbAwOMp4KEkoAVrkgEaXTtIACj1NXoFbgmcVX6QQSgysTRwBeL21grhc6WxhBFmKWPQqZXAMf/aOfIvfgUrvG0Bq6m5scqjM9m5xytMPbQY4qZF6ZkN55eRIkXClL8zWitJpjgCKVo3YmjpGPTi5bKOygrVPg5S1Uha0vK5WjR9Yo8g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by BR2PR04MB158726.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 17:17:46 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 17:17:45 +0000
Date: Thu, 17 Dec 2026 11:17:39 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Sergey Matsievskiy <matsievskiysv@gmail.com>
Cc: dmaengine@vger.kernel.org, lars@metafoo.de, vkoul@kernel.org,
	Frank.Li@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: axi-dmac: change IRQ to threaded mode
Message-ID: <ayQZM6fF9GuBWCom@SMW015318>
References: <20261117060124.27914-1-matsievskiysv@gmail.com>
 <ayGkQR1243EnKuq-@lizhi-Precision-Tower-5810>
 <ayN23cVHaz-s5TOp@killingmachine>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayN23cVHaz-s5TOp@killingmachine>
X-ClientProxiedBy: PH8PR07CA0012.namprd07.prod.outlook.com
 (2603:10b6:510:2cd::6) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|BR2PR04MB158726:EE_
X-MS-PublicTrafficType: Email
client-request-id: f35f2a30-0acb-451f-a779-ff29fa5a39fc
request-id: 8850115e-e3f8-4fa8-90dc-08df5c61aad9
X-MS-Office365-Filtering-Correlation-Id: 8850115e-e3f8-4fa8-90dc-08df5c61aad9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|366016|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	DkKG267Mbv327Rh+rd5LpaNlU/qsIBc2xNKmyhys9nqiYwyHLTb9vU3mdNpD/vPdNlrfpfqMPcwo49Ha4b9yiuf1R97jvBZe0EuV1yHhWf+NgAWcwS4JjQZGen0IuzDxdaXzlktDWAuh1Vh3Tkwd9Jsei/+sipU9Y/9W7t1M3TeF2/DaHWuZnr6p5TeW5pRZSa+XRbalhEN89W9+YFfYGPPExCMXBqexmT4xdvTa0rDazyr6ne9oqKjYc9AANoY2EuylpYN/rnI5M62o5xQjX6WjlPja4NevwGrxd/aEuXyrGSPD1qu84VD5RGF4ofWv9irj+lL3J9DeJlvUbJ5xGjPifXZd3ghqhSulurrnCte/wtC00095T9qHSbMwtvm2fOuhIeFzdJdlL7T8rQxIRsPy9a8/ZtsRCZgjzRcXmFf2lrWwuZp94EJ0IVRloPlU74WNTgj7pJDoHII0gG5fG6jNJFW3sbE3Y6vIF3zgAkk1JdHvucKy+ZI9UGdgJhZ44iKj3AWbXO6NOa9bJlAZeCfdvBO134lmxnXR4akZkta75ZWrhqrWOzfZ5yiezMl+hamBukPUnJF3B2qGR1xi7OllJcBjfoviSieP7S+k1u912bdBS9Dl/UTVXxIKEQVaw/+eIeTcmmqTgcjUZUQ4UBlLsZx3PuJIMSsFylT8HH8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ul16BsCuquq8DzwK9ZLwoEXGiQP40Vgushi5RKNPL+meZ5szx075/gNI/PEA?=
 =?us-ascii?Q?CcdqtJ+1xP3Q40Rl+ZrZlV4SzW3j5q535JI2xb40kGRg2OuzCXVfAJMK1SBy?=
 =?us-ascii?Q?O3j7NsHvJZaFPzxYaE+JPKGLL+ocxOU/zY0aq1OAnPJCKkNMuNiW7jRt4VJP?=
 =?us-ascii?Q?sKf76U7pqo+n0zJzdzHf9nhM2JC5ltAcauj/Aq7ms5IH01xneC7WT78GBAZ5?=
 =?us-ascii?Q?/NcK7n4clAll0dKjNseaR76Ls+vs/uWQYrLAV3Qm7Q7hD43T7083ODZaZbQe?=
 =?us-ascii?Q?NypjGrtunSp/aAOTgan0VAPzi5HWkfgLclrmlsyXylcKyCznfonfNKFIrQUO?=
 =?us-ascii?Q?XvWw2Y1VuQ0gs686RCXNRLKl8txW0T90XOb1Rd7kiaNkg2O/iVfjwhaQe/ER?=
 =?us-ascii?Q?LrlYaiYzsfvF2GXxWg1mjDQje6yxhujFWHZ0VeD0dvldDOArocJ+Qv2rVp8H?=
 =?us-ascii?Q?coj43tMwmWAhRG6cgRHtoLq/ZNpy7lnA6Iic1KeItybTV3sMz2GPBKuxg9sc?=
 =?us-ascii?Q?N3ciGZJyAX+PD4A7LAmSRMaZw1HclEcjrygXL4zvt3Rq2MAjJ2PxyGMAVVRz?=
 =?us-ascii?Q?av43Iz6JaQvx/EdgLtEqIX3g80t2ZcHyrC9K6dDS1uZ6MKMDL2DWlUuZuokz?=
 =?us-ascii?Q?If7LtwgmBPO/CLmKk2wokWQ3myHRTjeUB9yWhGxMrXagO/AgGvCG+n5H1ysU?=
 =?us-ascii?Q?fHljEw90aqQeP9exDadO8/+F4RPHfxVVZYp0l7APOWZ47BmegwxYV3LV/E8a?=
 =?us-ascii?Q?9uEWBsP1vjdQSq1l7s7TE67WLkAeG/pVwOTCC1ZabpqngxFwQ8mw4OZy17uN?=
 =?us-ascii?Q?7Babq+Y005Wrx2BHQ8LPtIB5oDnSLTJilaDUWFdN3MH1tIyttFohZ/y/EBpI?=
 =?us-ascii?Q?cKCMPzXRiEqmXzDomT3FNk+YERsn2V/IqczFF2mfsWKSSYufsN8lD9cXZrLG?=
 =?us-ascii?Q?A2rRA4+iWgAOn/+3K0yOQJJIJEo39ktfg9eMrPT1sRSvWagqJkFBtr7Dih4h?=
 =?us-ascii?Q?rwqKKgSK1iZalb0N/5AISe+V6anVoISCYpmbz0+PyslhRSJ+5Ve+WUgcXZZ9?=
 =?us-ascii?Q?wyqaN3OJX3ESf8g8uZvGvbMjZUvwKRCI0dulsPLnelui0tfRSime7YFECmYF?=
 =?us-ascii?Q?ON9ka6t92Y8MqRkgKc4T8klfwErdvqFQyH5SmUH+eAahdath8Kiuly0atONy?=
 =?us-ascii?Q?r94Lge84LafIMrrPeURuz+0P50yQA1VkwFSRKEcisZW3PFXq6rwl/qxoVSWo?=
 =?us-ascii?Q?QpUQGS2NCh773ejdcWW/DHt5dsjpXQsu33wqBgQg9nbKofuJHvmSfwa3uMws?=
 =?us-ascii?Q?LEx3pLYREum+Q8+pW5CM+NXDhHy9vBuHnfbVP+82QpVXmedpJcxsRxFNlEa8?=
 =?us-ascii?Q?jmokkoXhStE/jzftu/OgKS1NcrNjAVO27JbQfABIBaKrc/pvwRVqpWjPbPN4?=
 =?us-ascii?Q?BCNMu9FRKNaTm7DFI97f0nmLNKsKs7wTHYYYwyjxPqlAUKWS/EsleRSXqcw9?=
 =?us-ascii?Q?3rGyvPHMibN1R18Gqekqebx40TeCDlyE7raBfpibRWxUCKDoq0YOciCoGx1F?=
 =?us-ascii?Q?7+Ra6IM/jLx3aL4SKiz5uAK54VK9xZQKlKDrtwhedtgwnpHo2CyYZL1Lm9EV?=
 =?us-ascii?Q?X+O3ASwprelRSILgQdys1s/vgv3mbHn5Ikhwz0l+UBajXVHQ2aUYB3XPwiio?=
 =?us-ascii?Q?NwpYYskNR/YqU6kSxYNcJjwHKA0twjvfsAJ11l0j9Aml5NJqk79ZurJL0ZUE?=
 =?us-ascii?Q?DjbvONy6fWw1Y3T9DNv7nkhhGZ0P/GGfiVX68PNlcbuJMOVjH1hC?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8850115e-e3f8-4fa8-90dc-08df5c61aad9
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:17:45.8898
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h7tz1VdpxrN+vGs6/kGbeu27wS4eT1Lw8BKagzkxSClNbvVtUWIBr8NifXGeB7dcaRkDVvkbSBW47RdI/uRPr9Tt/RaOJ5QEl3U+5Esqbg7T9OOGlkocs2r6OjgrHZBz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2PR04MB158726

On Thu, Dec 17, 2026 at 08:45:01AM +0300, Sergey Matsievskiy wrote:
> > > Additionally, regmap-irqchip requires child devices to handle IRQs in
> > > threaded mode.
> >
> > What's means? this driver have not use use regmap
>
> The general problem I'm trying to solve is the incompatibility of this driver
> with some IRQ chip drivers, specifically REGMAP_IRQ-based ones. If a parent IRQ
> controller driver uses threaded IRQs, it simply won't work with this
> non-threaded IRQ driver and throw EINVAL on request_irq() call.
>
> > Some case need queue new request as soon as possible, not sure other user
> > can tolerant, especial work with some peripheral.
>
> Unfortunately, there's no middle ground here. When connected to the threaded IRQ
> controller, only the thread_fn() of devm_request_threaded_irq() is getting
> called. So, it's either fast queue time or compatibility with threaded IRQ
> controller drivers.

I hope other axi-dmac user can comment the impact. Most likely it is fine.

Frank
