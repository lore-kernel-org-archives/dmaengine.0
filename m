Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024918;
	b=17MIJPJ8daqPjf/7wRAu6Cxi0k7WDFxKuTfinBesEanm+7W8HtDxV7OQKd2hgmz4s0Fc
	 +DZ+jAJ8bMKM+BNfqYUwXFEFpfpL+ac/WXqTQxX1j7UV4uYzhpKJ3LM3/+oDBrnkHJOka
	 Sc3/6p2A7I77vzftIQzEe48iM9OAzzffjpePv3uotUPpVVUiLEEOqdofoHEYjRL6Ip7UB
	 ektUjlGAkHL4XajCSyQCD0jb4AtyvtTt5/X53kX8T2CwbdquAjnkiVb5Ryvb9u90BbvB4
	 wR+eIpZoLJY8F+MU5d0ONlQqD7sxaT9d0ZaaVbyIosEXYXV8LwbBBYEURV+z4pZzqEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024918;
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
	bh=7YLj17Gf4+rpqmon/hPB/8EB2evyU3TCO+1XdVgRkDM=;
	b=zkhkV4jfc05fVFiMWd7qXWFGKwLCNE4K9whJGk3Njuc7Gzh+unJrTAyykhd74PioMJDe
	 91l0K4P646Ri0r6sGra/sWbTTpP+tUiGCcooQhsPgXA0fNvdS0lrv0bUPDvFVZ8Z1iUcw
	 p/rRSkYLlho18HMghg+RlPmj0OV4ay22tZ/PrL0TBGW9QGKL4I4Z4O8l9pyKepZGWN98M
	 PVMWmpd/bU08g5zqPKbThg6plz5qscI+QAKCLFbAW1g3w9XYXSINMySqHyyuv3do3M37W
	 1F6mfG/ojnmPaceB8HBZyxP4+iB04RMsKxiGw/h0IYgVkLQ55grMbFMwfZ+UVERb/Gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="VxKPlAc/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.38
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010038.outbound.protection.outlook.com [52.101.84.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F7E606A31D;
	Fri, 11 Dec 2026 21:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77F7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VxKPlAc/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ouRv3s9WonRvwXPtopXoHh4JHQvx1yUKjFyAQDVL0GcHIbsa9U9fAsg/p0B8DMXpcW/Sp4z+S41vJ8xe5b/mOr31m92pgn+rf9Aca0XnZ9VPHmTNtgb0sCJ1CSFRBxeyrSeYD2WizvEW5Ti/zCK/fyP+zQemBIb+N3e2OcZNca1rGYjyxWt3JHrEL6zeqhw5XuepzA51jzmr4aMhPUt0d45mBCYD5M3PGud/cxBRsY1cUHVSK2OZqsfBhleVLhZY0JouPdtDkP9KtoAkFaYdT+M9JH75pd4C2604O/Cly3No2DfrQhnO9x8cM9jgn6ffu6VQEe0yrEVlH9vWrE8YpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7YLj17Gf4+rpqmon/hPB/8EB2evyU3TCO+1XdVgRkDM=;
 b=XktlBdmRawV/12PfxftTC5c6dnz/a3ou3A6Cz52qlIl7TgW8T3yIO1hjoLG1e8jj9GXb4Qg3xT/pjGEp5HFuMaXVwcwC+hMmCVeWlxTIBkfOSTbCAVZhhzN4q46LP1W9OShHtSPky9cLeffSj0L99IGzxpeIdAKJLz2SMQC1aigbx2gqRu1CLzSRsUI6+yFaQuIhpS74R/oU75vGeAXHAlXpdZEIJqBKC/6yUjIH5mA4Pia/avm5oFmRFZwzzUVGnCHFUZzPv1lWFYSekQRzQeZ2OScoxtC9AHzRD2hXWsrVAnHTD/c9niorrpISqsJa/hq52VS2jNwFMX1ns7GcQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7YLj17Gf4+rpqmon/hPB/8EB2evyU3TCO+1XdVgRkDM=;
 b=VxKPlAc/itjrl2uUWjvvl3daDUIp+WaNBBthDQAnQ9Z49HcVpLivzmdJLFO4FIed48tSO+rj0xkkOtXLj4yNkhrIdpCrJqTM2wu0bLFiwPQ/jT/Cd2bXLCH1EwXNSlS+NvMQT0xTeeR61ECemfE6Bbb31N/foFbmP3SxCLK7uFGEhZKCZWl+BaOan+eI6nzgV8bGArSPVzTLgOA8q9eKY3WOb8uHdi6jpgVXkd5wgzUATQ+Wep5aLYGgrTqqHneYzizmhMB3jfoTTmBixx4q1P4AyFiKr3XhV0IpDgz+FVwoZqJJwgfxxvmhZA+CexDyhZTkwDdHE1x/7/ikPpgOqA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU2PR04MB8615.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 21:35:13 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 21:35:13 +0000
Date: Fri, 11 Dec 2026 15:35:00 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Nickolay Goppen <setotau@mainlining.org>
Cc: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	dmaengine@vger.kernel.org, devicetree@vger.kernel.org,
	Sireesh Kodali <sireeshkodali1@gmail.com>
Subject: Re: [PATCH v2 04/14] dmaengine: qcom: bam_dma: add a runtime
 configuration API
Message-ID: <axxshKQcylwmavWI@SMW015318>
References: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
 <20261211-qcom-ipa2-support-v2-4-262afa3b27bc@mainlining.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-qcom-ipa2-support-v2-4-262afa3b27bc@mainlining.org>
X-ClientProxiedBy: PH0PR07CA0086.namprd07.prod.outlook.com
 (2603:10b6:510:f::31) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU2PR04MB8615:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5b40c2b2-120c-43d0-b642-e67dab127609
request-id: f38d1803-2517-48b7-ee38-08df57cea3ac
X-MS-Office365-Filtering-Correlation-Id: f38d1803-2517-48b7-ee38-08df57cea3ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261021135927099003|261022075727099003|261022105027099003|261102123227099003|261102130727099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	fH8VogVKIgAC9qREmbudJlg8+tX4Ro0ECGBr8i0LAsTnM6EqQAhhpkmzjzTiIqzta4qwwyz/dhS1/pmLnSQyql7mmN/vlsKsNtykL+T3BacfQobapAw8Ld9MXE9FZWYYk4GX6xdEJrdFGVvzTyIeJhStoPw6J/KPLE7HWPrH6rXXgSIKEqhPq7kORCx3s2bByxAOdqZpAQ358W7ZZa25kJwT20D3GvuGpMLeBQHKbfRLsm95NvQidEhzzJPuO8UJFrVvLHWL4t8ExTvLLwMjzL1SnLCfHB6FYXogI+/PVVvrOSif2l2NiEK6whUqvcv3qCc3fnOhPHIcFfdL6PV6PD2DiO23d6RYuYC9UjjNJe0ZSQQ1s4Fm/m+fW8AVvUTvKEwvIB8t+zJOgSSFTyJRxbVSH6+VFbkwYO5wJgPDYmsY4i/XsebRQpOGCVWdXpCbAFFUP4SL/sUfeRdtt7FW2DIF8lckmi8RkVl3A6JwNLjtjH8iRbPQa359RSvXFnfwMUR3xNoo6oBdp6Url3SKIw0iagZRtNzlSoM9VyPh7myDKcepGW2xZvP521ybzdBFdoW+ZcKHB95gNC4zEPljFkuIUnnPkntz+6vdr4xzU7VBlX38owZ8G4F57g0g708jfnm4grdHYeoMEA8IMFeUWG05EFcd0VfbR4Nc4vdjhMg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021135927099003)(261022075727099003)(261022105027099003)(261102123227099003)(261102130727099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QNvpS6ITDOMalJ0CyhQ0YvfE2CTBlpI1J3dlik3SaG+YgpMdzGcjTGoVp601?=
 =?us-ascii?Q?2VLKS+ecyUo0uQ7MgO237Nx4/RzhASbigoIGXkg9hV7LQqRvQhYyhILB9+0x?=
 =?us-ascii?Q?//rR8lo15hnG1kmIeNs566GzHcGnqsjDv9Yw37V/x4/CXazyQiySGI24yHVh?=
 =?us-ascii?Q?wLBiTyHKJQbToDYZUDNheYcQi2GzZtMg2W3FwkrYkJF7kn3CIs6pKxeZrEV7?=
 =?us-ascii?Q?/7E0YI8qTfr+zCDLfKrNIF9wTa8SgbE6WyKh0bv1ViuI072hhlo7rBXZE0c6?=
 =?us-ascii?Q?clS/8Bux+mDikIqt/OIJREngygAIuemfUiUzxtKvY0wbtI8iy3pqWqR52sQJ?=
 =?us-ascii?Q?+72evZlDjAGI6kOVRSXtTiBkWpYYmb1fKSWBf6/9sBz8baMY9IlauIXQqrKl?=
 =?us-ascii?Q?9Nq19JfAS48c+07apnsJCdyYN3b9lSNOMdzdvX16fR5y111LcZpT/cDqDQjU?=
 =?us-ascii?Q?fZ8S9boLX0s5ftkqwDh0wX94oTQoEB0UT7ZhInZbF3NjBzn1TGohCUNvJRpz?=
 =?us-ascii?Q?qHMy1GbwaAtKloHnGrdVZhGjBZUAT1pqI+JiyFNu3T2pKvf8TjA+XwwNvr72?=
 =?us-ascii?Q?1jpkhJ/Qv2EB1ZK5A1jFr8IhjUo70v7c6opS1/EUDqWF848mjdybFC7O58oK?=
 =?us-ascii?Q?mNvKJizs1Ckoy77ZFP+fCfKFuRgv055dpTi9N70NaaCbd67h7jc2Ff/zFCif?=
 =?us-ascii?Q?1R5jLFlh6eklTi09CT+CoxS3CA9h1HEBDm3Ulk/zPYsUbtSVOLLjJMlApIPl?=
 =?us-ascii?Q?gge9v5aMhjmNh276+o9PPyzehEiCNfSwYksZQnCYFXNtnI6+uTCuDAh5DaMS?=
 =?us-ascii?Q?1TgEwguigv4j6t5pGpaGa9KHwgWAQj1Ch3Aziwku2VBI7m1NR9An8OMsH4cD?=
 =?us-ascii?Q?QNKnrijvAoPPn/+CPmCapxdxyNNwFkYxt0vx9y9u9bUHbLRfm7psqQTNJJJ2?=
 =?us-ascii?Q?DTmKnkcvW+dXkgTjVAHk8sv1WOwb27FHDOnqu6SlQDTp2C/pPiy+3eNjTO/L?=
 =?us-ascii?Q?5IeLGr8LjM5c/CiEClHJyUylo6ZuG2+QUu+JTAsekmMoRBeb8gh5HCzHlzt0?=
 =?us-ascii?Q?Rq3XGGAoeYutU0J4tuuqCg69fWDrAuVzewvVpULb6qUmpBVOJ3IqDfWS7PU5?=
 =?us-ascii?Q?9tTmWgcsbrgm1+nAJjz7H1t5WMXOiMcjrUpBK77w+9dMtLKq5rqVyc3VqsFZ?=
 =?us-ascii?Q?oGjpFIah2DHl4d/zmdxMsSn3XtcQKQBlqsKWvM1MPr9wZSEKTcUHHhJBTcUk?=
 =?us-ascii?Q?G4tyfnJWab23KJiwGZbIbwEe18uVPibaBTEEleZnKm7vvwpXdCEjUpq/obvd?=
 =?us-ascii?Q?EaRdZdVJZ1Jv53JlorpI3PLGTXsjytunHoqoeWh616aKpWGr9GqEPIuTBCL+?=
 =?us-ascii?Q?Xm0ha50Y2v5YOqygOK3/sL6M0rvWyGW1z3DqTMdwq6EntXv2W+eYNCjG2sAb?=
 =?us-ascii?Q?DKdnSz9aQdmp/68nvkfsIguWcfNEl3QR8NxRoDADb0rMczip+1N/BWj1bIEr?=
 =?us-ascii?Q?A/Ruku0my/PBliyydBq1ULa6bnOk5mCsXHyYnQ/nwV3OBR+A9wmln3WPtoHQ?=
 =?us-ascii?Q?L8W9E336ZMw1e7K2WmDcrOPiLpiZemobfSMstdsq55UQX1/03qKb9hafRbwx?=
 =?us-ascii?Q?X3v34XGCiqyXppBE6n1Zdr9GlPJZbbvXLanvam9BJNykxogyX85sGDeLQW5O?=
 =?us-ascii?Q?fK9qAbn8ooNvs0UfENKr7mZT6Muxj7FHsr5bvxbrrHm7/QxpHv5Lmd9ad1Lm?=
 =?us-ascii?Q?GaRRYLLlI4m9wLKTysIcOmWn6sRrTHt6fSrUudFoqwA8r6feiWSq?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f38d1803-2517-48b7-ee38-08df57cea3ac
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:35:13.3206
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x2acvLAxGmx3+dPPjNORxSSjRjF2S/VviLog1IW2ujGgGCgObXDkZ0agGxxJ2vm6HjIdQ87Nz728Q2KahxnVeKWg/PabHrtCJph7MpR9cr5buKekasF5i1DOgo0Tfn43
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8615

On Fri, Dec 11, 2026 at 12:25:58AM +0300, Nickolay Goppen wrote:
> IPA v2.x uses BAM as its DMA transport, and its BAM instance needs a
> configuration that differs from the BAM instances used by other DMA
> clients: a reduced set of global workaround bits (no cache-miss error
> responses, no local clock gating, no cancelled-writeback messages),
> fixed per-pipe event and global descriptor-count thresholds, and
> interrupt descriptors rather than end-of-transfer descriptors on RX.
>
> Let the DMA client provide that configuration at runtime instead of
> describing it in device tree: add bam_dma_set_config(), which a client
> calls with the BAM_CTRL workaround bits to clear, the BAM_CNFG_BITS
> value, the event and descriptor-count thresholds, and whether RX pipes
> use interrupt descriptors.  The engine programs the registers as given
> and stays agnostic of which client it serves; an instance that is never
> configured keeps the previous defaults.  The descriptor-count threshold
> is global, so once a client has fixed it the per-channel slave maxburst
> no longer overwrites it.
>
> Refactor the interrupt handling into bam_chan_process_done(), which
> retires the descriptors a channel's hardware has finished with, and
> export it to clients as bam_dma_poll(): some BAM instances never raise
> their completion interrupt (the IPA BAM on some Qualcomm SoCs is one),
> so clients can poll periodically to process finished descriptors and
> complete their cookies.

Please use difference patch to do it.  One patch only one things

Frank
