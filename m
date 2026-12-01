Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796155695;
	b=ox6hUtA9NJdfWtG91pYShZSp7356Gkwy3DPkI2+SadlPz4ufugkMLiA3B1YOmY2ye+Y4
	 MtvAchzFqBWeSm95Vpgk/fKpXFjIU/s76qjsJ2kqUBaqnh2JaQsiU0o/vfWj3xjo5L93W
	 Oy3dq98G3erMXvBsk/qQrH35PVxloIf8xc40f9PwULsAZk7VZdqd6Tgbs58OQRy1DLSSj
	 IQ5ZBetCTDA0bWHHyz6z96M4QwXYZtxGHMnEwrEYnfqInlGJruEUI66RZjutwa9ee3doK
	 M7sGoVloOmsRZ3vYXb3tbJv+b8UTmQAvzFja6Y+RR6sQhgPtDbLAClejAvBQ1/eC+gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155695;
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
	bh=gGmfBSWkTzz8sepTOZ0aTaVYWduZ+wgIxWBZwM0PUnA=;
	b=yBLxGn1AqTaQVhsCuBCIlxlVb1362ugbjQlNtj8gwTHq9DPiFWYkI0oX3zqR4Nk8XPFT
	 aaifKFkPPaq4IuYpAC7FLF9hTkvcXwotO7eZ1UWC2tTPaK+vKqBGKTr81nR5myyxDO9Vd
	 0yQ+5biEfGcn9MxoIprItj2hzw+Fo03TdhzhH9CLIHK0dm72d5Ai7KeF6txr8JyZdaIjM
	 w0dAO5IeGzdHV71ZJzx6a5MKXXr97+CD+hDOWc4m+dLU5AnmvU999u0nz7cGtqKOhr57F
	 Fyisa+7JjLqGmCfUqnWDM6nJAusql0q+x0guDiXzO6ao8cy6gsHdQkeuNzrMvqVFDMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JbPxqFgW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.16
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011016.outbound.protection.outlook.com [52.101.65.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74056606A32F;
	Tue,  1 Dec 2026 20:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74056606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JbPxqFgW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JbtzPQOcMajrrsB3pxYYaCsuAYo2rZ+5aRnwY2NVPiCbSMCApLa30WUEMtzgW61gJvXImllaWTdNNNUn1r9dIUlSOBd9CAB0EAy6QIxaQ8TZ5CJbQ4Ucdzzso+YEWDhTPJLzztrBZAsn/zi681yRRTURiA3uG88RyOPmBL9Bo6O9v9a1SFpYJmDrftHGqRRkqbxwV3MsSWhIwDMAHrzLZGAG7wA1UwOueQcQyI9/FOBXGb9tULib8kQhyw/IFSUfDO7r15Am5hfYJN3p0z5QeUFTCuATqFjI6oXcmRa6Kti42YzeyR+Pnp1KcFlSFUOdrLPXUVYGyJ6uorc5MpbDpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gGmfBSWkTzz8sepTOZ0aTaVYWduZ+wgIxWBZwM0PUnA=;
 b=uSXqfPjCvznf0Ew9+lXZdtFdIJJ2ZEUEd06t5DOx46ezq6eI5MvbgnoYKZdVD5sZCitwFgEF3vvOihJzp975hOu4CLLBhwEg9KtUuo5vdmt7MWwHJdY7fcrL6Isjz5Xt7RikNJw6dVGNbhMPcEbRiZJKxgaFvkUzktWuBBUeop27ODjXV2gYgbvUlHDWklcTDTs9bAgkO0SJt8+NnjVEzPIKDOchxbU2FhFxOBTMkfUdZc8mRfYg2xBGr0ri9UoZnhIgybV8Rhx/iHD8a2gUL+2txscHn6Hbz8GW1rt6L/rPTRS1D1PryUm9qTBjalbctQIQ1HbXA/GLcC2VixaOxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gGmfBSWkTzz8sepTOZ0aTaVYWduZ+wgIxWBZwM0PUnA=;
 b=JbPxqFgWB0T5dgE8TSHDhfy9qR1mziVbS5d3SgyAWEUmvkTG3g/biwZ3L4y6UBjRY6TpQANjszfWucoIoqtdYQ5w6Jutuw9YBX7wukFVMTh0qWRP6SEN3fYDRMESZfeGzK05laYyHyUqxK0y6CjUubdGUfqVcztZmiNLdK4GQlbtmTlsvMNfNiXpkfdi5EwjkpbO3AF6m04C7VsH1XMo2//0HaOLs87kn9FrXvpTOdI1fxFWUUsZUICpgE1B6fF6cJhDmenu8RoAXyzyAJg7d+e5hRmcVbQzlQv2EZQaiXhnKQtRDQnjy2dTALDxx5kYguRiuCgRDJGP1lYgYxFnXg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS4PR04MB9483.eurprd04.prod.outlook.com (2603:10a6:20b:4ec::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:08:11 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 20:08:10 +0000
Date: Tue, 1 Dec 2026 14:08:03 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Baineng Shou <shoubaineng@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
Subject: Re: [PATCH] dmaengine: dmatest: Add optional per-stage latency
 profiling
Message-ID: <aw8pI7JXeXWoqHIx@SMW015318>
References: <20261201025813.2994236-1-shoubaineng@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201025813.2994236-1-shoubaineng@gmail.com>
X-ClientProxiedBy: CPAP307CA0008.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::16) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS4PR04MB9483:EE_
X-MS-Office365-Filtering-Correlation-Id: 798633c1-9804-48e9-1cc1-08df4fe6d231
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|366016|1800799024|23010399003|11063799006|6133799003|261009223027099003|18002099003|3023799007|10067099003|56012099006|261021121427099003|261028144727099003|261102123227099003|261021130227099003|261021135927099003|261021123027099003|261021133027099003|261026140227099003|261026135527099003|261026130827099003|261022115727099003|261022105027099003|261026121527099003|261022075727099003|261022113327099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	ppLPyzia2Yxbp3WsS6EEN92p/eZwQrUW6DhskCs/FQScwQBX4EGNkC70O1PQr3vFnaxV+nsPYIHJI9aza/rIPlwpqIHFC47LM2yfT0m2GVOgVAepCMRPNeEs4bxfAN7Z6YYMkVedODuAYV6FumR34P078/iOw7NlXUh7B/h/ZQt+9H+U2JKitOrKcLdVi/LTLqayVsjcgNbwlFrlhxDUmRVTLr4WImKHuGfwOcn/OIA5JyTQkU1tNxgNKEL2ldgssq7YMuPX9InoaOBrjkJnB2G2W4AokFIp4RKYgDkBBvORjXjwJbumR8u1qP9JbWJu4M0EL1MCwTXRAu0xXW96Cvq4KvGsPQeDONMd/zrvTLcqOKxZkgI2RjEKDiJkSo5gwkaHRiME60x7P3oJj98RiwEcCm4wi+OwdlbZuROLAO5Pa0uTQdBTtVUtM10ZhIlwdJngk48y6Vvk08poG398nj14TYV1Svq82jHkyUtqhN+s1mIAiVWw0F0KP6IF/xRZ9c5jZovpydMs6fc0cgGWghnR1mRpi7gGYGIEBqetn96w8Ggv2zaOYlPYrL27EtCysj0SFuE7r8758hHYxWlUbNzOMLIDMxD+Vdu2JN1CRqVbnV4bd0MMAvElqq5PVcQ3J69rtWQmRpwGuBDH4CzaYtF6RA0HXB6pIRHWRuaopNI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(366016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(3023799007)(10067099003)(56012099006)(261021121427099003)(261028144727099003)(261102123227099003)(261021130227099003)(261021135927099003)(261021123027099003)(261021133027099003)(261026140227099003)(261026135527099003)(261026130827099003)(261022115727099003)(261022105027099003)(261026121527099003)(261022075727099003)(261022113327099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HUYX1sbvChzC9us5hKJEX+bTIEoLiNHh78GG4kaxki6dr/lhFJ3DhJh67zA9?=
 =?us-ascii?Q?QqDIhgZ1D1RV+tmsrd9yxsJZxG6wHhd5gNnIhuDj0/U06QadpkGxvLfbd3R+?=
 =?us-ascii?Q?AUIC4XbCX8oR8rpOOPM26+YRazSJWJZ5Mtdqfgm1XY+NVy5QxYPfWqhtYHr5?=
 =?us-ascii?Q?sJ+R2dF3SsvPU5vR58U4xVlwTR1qWhVgyE7jSozeZGCKf6wGw5tKTAhfnhVG?=
 =?us-ascii?Q?tF6REyAQN9uFIl0UY9FCXZDebrDIGz9o21hv96ocPO48cduKSDekI7h0Y8Ad?=
 =?us-ascii?Q?DBdGEqqcaXrroCiku7vX0WM0WQNuLjjBB0AU5b8DR+vTr4MkMnZ7obNBAE8n?=
 =?us-ascii?Q?Ff0JegYADoZRX4avU6n5YtTb6Xkw+aRIyi5gWiyPkh/IPSO7/g6c7GFzKrt8?=
 =?us-ascii?Q?zQ8XD8Rz0WyZ30Clbb20ZrdAK213zISKgP773gUIO7waUx9NJCH96OWuI4yu?=
 =?us-ascii?Q?QXJBRX40K3kW8KjTaiNFF/wahTUYcahMQ38S9SIqlM1D2/hosDmlDZrGpGwC?=
 =?us-ascii?Q?IUqPwcJNvuVxnAaMZQTjjscVpm8vVXZzZGKcuB86zUFR0rQEUbs9fUdsh43o?=
 =?us-ascii?Q?65NdRRccScpGXxEO0IMmjQHP9vvRd9toqlQ4kNJFy6oXGmSmMWtS46IDBS35?=
 =?us-ascii?Q?snWfv5oMn7ZswUzioQBt1tNzt6P9ZcnYy2Q7BN2aC9aQKobRi5B0WjLUk50x?=
 =?us-ascii?Q?y2+DEbQWWSEtvw02W+qP7+3av4SBKSXVCUeLZHfkxvCuVwSQrPZJq1ELjMTQ?=
 =?us-ascii?Q?h5KPMWb62H0ZEY1jVOL30L0H9cfGUKAsGKzjYPyyzcJ8xBf995jocLyP25X9?=
 =?us-ascii?Q?5//lGSr/iFp96C3nl3J9oVZb9nnNcZkOS9+nCY+4fhRB7UAK3xM03on2TKAG?=
 =?us-ascii?Q?bz3TaEWcnX022R5xfC1YtEhtkFsH52mmXYvi5EhpSJRQYAJx8GkAli/8H5dq?=
 =?us-ascii?Q?/QQ+RfM5cyHaR0sEiVC3dRkku2KHOEeta5zQzfwt6IUdAFB7iIjAmC3uDOfW?=
 =?us-ascii?Q?AuuNUjYWyg2ImYLDwN+1Skwwu/juVXC0YBJ6Eek6bkI2bA/zqyMjh+KwiTbp?=
 =?us-ascii?Q?vGFFqVe9xV7PpcmdQNT8+pB59vImK+0IzEvVDqoHbWJm3cZzUpJCn1PrgZBl?=
 =?us-ascii?Q?VI9v3/g1oWmwtsTcogiuoRjy8L3HBYsEW8rCI5cMk29So8OVIXP7ewHf5idV?=
 =?us-ascii?Q?i3kcrLFP96/dBOM7pYyG3IscQbEuWQkgZVApwrfCiXM2jLdTUMhfGC8uXc0s?=
 =?us-ascii?Q?t3nuzxXPzXNQB+H5wmGuOfRcGT+x1gPEF21fJycMI7RNxtaTP36L+Ah8B/TN?=
 =?us-ascii?Q?+Jhb8cT1urtWIVuLNchV7vHbkNcEHbn3GAV8bDcmVKJI7ySTbua61OY9r7x6?=
 =?us-ascii?Q?a+eTc8TTP4b1mudjCzh9OIjK20UalrmegPhU35snLeLoOtGNtJBeBpTnyIWS?=
 =?us-ascii?Q?LK+vKSnJhTcKKBFtvQcteV6ri+wQDO4DC4TIfJL0NxmO8yBMz+yy7RAOoKQI?=
 =?us-ascii?Q?hsmusTcKiMwMxDHXO6bMDcdwDdsaK58omtkFINEkh7QDJC1oAY64Acyf2vb4?=
 =?us-ascii?Q?qY5QdzsQ7P+on/mzpcGXLoOLt3mcKVe6CjsA6z+EU/QxZ3vd8ZNRXo8oQ3Me?=
 =?us-ascii?Q?A0M+pGLRzbSrN87xjhpHZJY66fKoiNOR9XmfRicevgar0s2EBFrnV/l7ms/s?=
 =?us-ascii?Q?xx1+tp0cVmeMcSTkZB4hkEgmBc5lYlx2n+fWmZtxCQZKi5/iMRx4lkzc3C/L?=
 =?us-ascii?Q?GrMAcdkjIel0AX+2Ww3dytGvUGi6uX8lDwoOmoRL9m3WbuPqCWfN?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 798633c1-9804-48e9-1cc1-08df4fe6d231
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:08:09.9885
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eXjClYGN6jvbO+ZRgAxfMhBh2K8Fx8b6Zucrlm+Fc1v2k2UFLl9jpvBAwR0Uuin5KXgmUq7A6dH8++OQnejTC33XT0I1TXV9nCsQTEQ9ZFy9jp3LMFNUYBGyDYmcx4m+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9483

On Tue, Dec 01, 2026 at 10:58:13AM +0800, Baineng Shou wrote:
> The aggregate dmatest throughput does not show whether time is spent in
> DMA mapping, descriptor preparation, execution or completion delivery.
> This makes it difficult to investigate a low copy rate without adding
> ad-hoc instrumentation to a test client or a controller driver.
>
> Add a profile parameter to accumulate six consecutive latency intervals
> per test thread: map, prep, submit, issue-to-callback, callback-to-wait-
> return, and status-check/unmap. Report the average latency, elapsed time
> and percentage for each interval after the existing summary, together
> with the minimum, average and maximum map-to-unmap latency. Derive the
> effective and execution rates from aggregate bytes and aggregate time.

use example output replace this paragraph

>
> Publish the callback timestamp before the completion flag using release
> and acquire ordering. Include issue_pending() in the issue-to-callback
> interval so that a callback running before the issue call returns does
> not create overlapping intervals. Stop accumulating samples after the
> first transfer error, verification failure or invalid timestamp sequence
> to avoid attributing late callbacks to subsequent samples. Leave the
> existing test flow and error handling in place.
>
> Keep profiling disabled by default and print only per-thread totals at
> test completion. Preserve the existing summary and verbose output, and
> report profiling as unavailable in polled mode. Document the boundaries,
> the accounting rules and the added measurement overhead. In particular,
> execution latency includes queueing, interrupt and driver completion
> processing; neither rate represents hardware-only or whole-run bandwidth.

Missed your signed-of-by tags.

> ---
> Validation:
> - x86-64, GCC 12: minimal vmlinux and modules build, DMATEST=m, W=1.
> - i386, GCC 12: dmatest.o build, DMATEST=y, W=1.
> - arm64, Clang 19: dmatest.o cross-build, DMATEST=y, W=1.
> - Host tests exercise the accounting helpers extracted from this source,
>   with UBSan, including invalid timestamps and early-callback ordering.
>   These tests do not exercise kernel callback concurrency.
> - Complete dmatest.rst parsed by Docutils; no full Sphinx build.
> - checkpatch --strict --no-signoff and git diff --check.
>
> A downstream port ran on ASR8861 with 1, 2, 4, 8 and 10 channels and
> 1 MiB copies. It completed 60 verified transfers and 30,000 transfers
> with verification disabled without reported failures. That port has
> different error handling and is not a runtime test of this exact patch.
> This mainline version has not been run on DMA hardware; controlled
> profile-on/off overhead and late-callback fault injection remain untested.
>
> AI assistance: OpenAI Codex assisted with the implementation,
> documentation, commit message and validation. The request was to retain
> the existing summary and DMA controller drivers, add optional per-stage
> latency accounting in dmatest, and report per-thread totals only when
> testing finishes. The human submitter must review and certify the DCO.
>
>  .../driver-api/dmaengine/dmatest.rst          |  82 +++++++++
>  drivers/dma/dmatest.c                         | 167 +++++++++++++++++-
>  2 files changed, 247 insertions(+), 2 deletions(-)
>
> diff --git a/Documentation/driver-api/dmaengine/dmatest.rst b/Documentation/driver-api/dmaengine/dmatest.rst
> index e2a63cefd783..677101bf74b1 100644
> --- a/Documentation/driver-api/dmaengine/dmatest.rst
> +++ b/Documentation/driver-api/dmaengine/dmatest.rst
> @@ -230,3 +230,85 @@ Example::
>
>  Channels allocated by previous test runs are automatically freed when a new
>  channel is requested after completing a successful test run.
> +
> +Part 6 - Optional latency profiling
> +=====================================
> +
> +Set ``profile=1`` before selecting channels to collect per-thread latency
> +statistics. Profiling is disabled by default and does not require changes to
> +the DMA controller driver. For example::
> +
> +    % modprobe dmatest
> +    % echo 1 > /sys/module/dmatest/parameters/profile
> +    % echo 100 > /sys/module/dmatest/parameters/iterations
> +    % echo 0 > /sys/module/dmatest/parameters/verbose
> +    % echo dma0chan0 > /sys/module/dmatest/parameters/channel
> +    % echo 1 > /sys/module/dmatest/parameters/run
> +    % cat /sys/module/dmatest/parameters/wait
> +
> +Choose an available channel on the system under test. The existing summary,
> +verification, error handling and verbose output are unchanged. Profiling adds
> +an aggregate report when each thread finishes; it does not log individual
> +samples. Leave verbose logging and dynamic debug disabled when measuring
> +latency. Polled tests run normally but report profiling as unavailable, since
> +they do not use a completion callback.
> +
> +Seven monotonic timestamps delimit six consecutive stages:
> +
> +.. list-table:: Profiling boundaries
> +   :header-rows: 1
> +   :widths: 15 85
> +
> +   * - Stage
> +     - Interval
> +   * - Map
> +     - Before allocating unmap metadata through completion of source and
> +       destination DMA mappings.
> +   * - Prep
> +     - After mapping through descriptor preparation and callback setup, ending
> +       immediately before submitting the descriptor.
> +   * - Submit
> +     - Before submission through the cookie check, ending immediately before
> +       calling ``dma_async_issue_pending()``.
> +   * - Execute
> +     - Before ``dma_async_issue_pending()`` through timestamp capture in the
> +       completion callback.
> +   * - Wakeup
> +     - Callback timestamp capture through return from the completion wait.
> +   * - Unmap
> +     - Return from the wait through completion-status checking and DMA unmap.
> +
> +Execute includes the issue call, possible queueing, hardware execution,
> +interrupt latency and driver completion processing. It is not a measurement
> +of hardware-only transfer time. A callback can run before the issue call
> +returns; in that case Wakeup also includes the remainder of the issue call
> +and must not be interpreted as scheduler latency alone.
> +
> +Each stage reports its average in microseconds, its percentage of the summed
> +stage times and its total in nanoseconds. The sum covers the contiguous
> +map-to-unmap interval, including bookkeeping between its boundaries. It
> +excludes buffer filling, verification, random parameter generation, initial
> +resource allocation and final cleanup. Minimum, average and maximum latency
> +refer to this interval. Displayed percentages may not sum to exactly 100 due
> +to rounding.
> +
> +Only successful transfers with ordered timestamps are included. With
> +``noverify=0``, a sample must also pass data verification. After the first
> +transfer error, verification failure or invalid timestamp sequence, the
> +thread stops collecting samples and marks its report ``aborted=1``. This
> +prevents a late callback following a timeout from being attributed to a later
> +sample. The original test and its error handling continue unchanged.
> +
> +The report includes the number of samples and their actual transferred byte
> +count. For an error-free run with valid samples, Effective BW divides that
> +byte count by the summed map-to-unmap time; Execution BW divides it by the
> +summed Execute time. Both use MiB/s and count each transfer's data length
> +once, without multiplying by the number of source buffers or counting the
> +read and write traffic separately. They are ratios of sums, rather than
> +averages of individual transfer rates.
> +
> +These rates have different timing windows from the original summary. Rates
> +from different threads must not be added to infer system-wide throughput:
> +their measurement windows can overlap and differ in duration. Timestamp
> +capture and accumulation add overhead when profiling is enabled, so compare
> +with profiling disabled, particularly for small transfers.
> diff --git a/drivers/dma/dmatest.c b/drivers/dma/dmatest.c
> index 2ae3469397f3..e692b41759d6 100644
> --- a/drivers/dma/dmatest.c
> +++ b/drivers/dma/dmatest.c
> @@ -16,6 +16,8 @@
>  #include <linux/kthread.h>
>  #include <linux/sched/task.h>
>  #include <linux/module.h>
> +#include <linux/math64.h>
> +#include <linux/timekeeping.h>
>  #include <linux/moduleparam.h>
>  #include <linux/random.h>
>  #include <linux/slab.h>
> @@ -88,6 +90,10 @@ static unsigned int transfer_size;
>  module_param(transfer_size, uint, 0644);
>  MODULE_PARM_DESC(transfer_size, "Optional custom transfer size in bytes (default: not used (0))");
>
> +static bool profile;
> +module_param(profile, bool, 0644);
> +MODULE_PARM_DESC(profile, "Report per-stage latency statistics at test completion (default: off)");
> +
>  static bool polled;
>  module_param(polled, bool, 0644);
>  MODULE_PARM_DESC(polled, "Use polling for completion instead of interrupts");
> @@ -108,6 +114,7 @@ MODULE_PARM_DESC(polled, "Use polling for completion instead of interrupts");
>   * @norandom:		disable random offset setup
>   * @alignment:		custom data address alignment taken as 2^alignment
>   * @transfer_size:	custom transfer size in bytes
> + * @profile:		collect per-stage latency statistics
>   * @polled:		use polling for completion instead of interrupts
>   */
>  struct dmatest_params {
> @@ -126,6 +133,7 @@ struct dmatest_params {
>  	int		alignment;
>  	unsigned int	transfer_size;
>  	bool		polled;
> +	bool		profile;
>  };
>
>  /**
> @@ -217,6 +225,8 @@ MODULE_PARM_DESC(test_list, "Print current test list");
>  /* poor man's completion - we want to use wait_event_freezable() on it */
>  struct dmatest_done {
>  	bool			done;
> +	bool			profile;
> +	u64			callback_ns;
>  	wait_queue_head_t	*wait;
>  };
>
> @@ -439,7 +449,10 @@ static void dmatest_callback(void *arg)
>  	struct dmatest_thread *thread =
>  		container_of(done, struct dmatest_thread, test_done);
>  	if (!thread->done) {
> -		done->done = true;
> +		if (done->profile)
> +			done->callback_ns = ktime_get_ns();
> +		/* Publish callback_ns before the waiting thread observes done. */
> +		smp_store_release(&done->done, true);
>  		wake_up_all(done->wait);
>  	} else {
>  		/*
> @@ -512,6 +525,110 @@ static unsigned long long dmatest_KBs(s64 runtime, unsigned long long len)
>  	return FIXPT_TO_INT(dmatest_persec(runtime, len >> 10));
>  }
>
> +/* Consecutive boundaries: map, prep, submit, issue, callback, wake, unmap. */
> +enum dmatest_profile_stage {
> +	PROFILE_MAP, PROFILE_PREP, PROFILE_SUBMIT, PROFILE_EXECUTE,
> +	PROFILE_WAKEUP, PROFILE_UNMAP, PROFILE_STAGES,
> +};
> +
> +struct dmatest_profile_sample {
> +	u64 ts[PROFILE_STAGES + 1];
> +};
> +
> +struct dmatest_profile_stats {
> +	u64 ns[PROFILE_STAGES];
> +	u64 total_ns;
> +	u64 min_ns;
> +	u64 max_ns;
> +	u64 bytes;
> +	u64 samples;
> +	u64 invalid;
> +	bool aborted;
> +};
> +
> +static bool dmatest_profile_add(struct dmatest_profile_stats *stats,
> +				const struct dmatest_profile_sample *sample,
> +				unsigned int len)
> +{
> +	const u64 *ts = sample->ts;
> +	u64 ns;
> +	int i;
> +
> +	for (i = 0; i < PROFILE_STAGES; i++) {
> +		if (ts[i + 1] < ts[i])
> +			goto invalid;
> +	}
> +	ns = ts[PROFILE_STAGES] - ts[0];
> +	if (!ns || ts[PROFILE_WAKEUP] == ts[PROFILE_EXECUTE])
> +		goto invalid;
> +	for (i = 0; i < PROFILE_STAGES; i++)
> +		stats->ns[i] += ts[i + 1] - ts[i];
> +	stats->total_ns += ns;
> +	if (!stats->samples || ns < stats->min_ns)
> +		stats->min_ns = ns;
> +	stats->max_ns = max(stats->max_ns, ns);
> +	stats->bytes += len;
> +	stats->samples++;
> +	return true;
> +invalid:
> +	stats->invalid++;
> +	stats->aborted = true;
> +	return false;
> +}
> +
> +static void dmatest_profile_rate(const char *name, u64 bytes, u64 ns)
> +{
> +	u64 bytes_per_sec, rate;
> +	u32 fraction;
> +
> +	if (!ns)
> +		return;
> +	/* Aggregate bytes / aggregate time, not the mean of per-copy rates. */
> +	bytes_per_sec = mul_u64_u64_div_u64(bytes, NSEC_PER_SEC, ns);
> +	rate = mul_u64_u64_div_u64(bytes_per_sec, 1000, 1ULL << 20);
> +	rate = div_u64_rem(rate, 1000, &fraction);
> +	pr_info("%s: profiling %s BW: %llu.%03u MiB/s\n",
> +		current->comm, name, rate, fraction);
> +}
> +
> +static void dmatest_profile_report(const struct dmatest_profile_stats *stats,
> +				   unsigned int attempted, unsigned int failures,
> +				   int error, bool verified)
> +{
> +	static const char * const names[] = {
> +		"Map", "Prep", "Submit", "Execute", "Wakeup", "Unmap",
> +	};
> +	u64 avg, percent;
> +	u32 avg_fraction, percent_fraction;
> +	int i;
> +
> +	pr_info("%s: profiling samples=%llu attempted=%u failures=%u invalid=%llu bytes=%llu verified=%u aborted=%u error=%d\n",
> +		current->comm, stats->samples, attempted, failures, stats->invalid,
> +		stats->bytes, verified, stats->aborted, error);
> +	pr_info("%s: profiling Stage       Avg(us)   Percent       Total(ns)\n",
> +		current->comm);
> +	for (i = 0; i < PROFILE_STAGES; i++) {
> +		/* Fixed point: 0.01 us and 0.01 percent. */
> +		avg = stats->samples ? div_u64(div64_u64(stats->ns[i], stats->samples), 10) : 0;
> +		percent = stats->total_ns ?
> +			mul_u64_u64_div_u64(stats->ns[i], 10000, stats->total_ns) : 0;
> +		avg = div_u64_rem(avg, 100, &avg_fraction);
> +		percent = div_u64_rem(percent, 100, &percent_fraction);
> +		pr_info("%s: profiling %-8s %8llu.%02u %6llu.%02u%% %15llu\n",
> +			current->comm, names[i], avg, avg_fraction,
> +			percent, percent_fraction, stats->ns[i]);
> +	}
> +	avg = stats->samples ? div64_u64(stats->total_ns, stats->samples) : 0;
> +	pr_info("%s: profiling total_ns=%llu min_ns=%llu avg_ns=%llu max_ns=%llu\n",
> +		current->comm, stats->total_ns, stats->min_ns, avg, stats->max_ns);
> +	if (!error && !failures && !stats->aborted && stats->samples) {
> +		dmatest_profile_rate("Effective", stats->bytes, stats->total_ns);
> +		dmatest_profile_rate("Execution", stats->bytes, stats->ns[PROFILE_EXECUTE]);
> +	}
> +	pr_info("%s: profiling Execute=issue-to-callback (includes IRQ/tasklet); Total excludes fill/verify/initialization\n",
> +		current->comm);

Can you provide exmaple output at commit message?

> +}
> +
>  static void __dmatest_free_test_data(struct dmatest_data *d, unsigned int cnt)
>  {
>  	unsigned int i;
> @@ -604,6 +721,8 @@ static int dmatest_func(void *data)
>  	bool			is_memset = false;
>  	dma_addr_t		*srcs;
>  	dma_addr_t		*dma_pq;
> +	struct dmatest_profile_stats profile_stats = {};
> +	bool profile_requested, profile_polled, do_profile;
>
>  	set_freezable();
>
> @@ -613,6 +732,10 @@ static int dmatest_func(void *data)
>  	thread->pending = false;
>  	info = thread->info;
>  	params = &info->params;
> +	profile_requested = params->profile;
> +	profile_polled = params->polled;
> +	do_profile = profile_requested && !profile_polled;
> +	done->profile = do_profile;
>  	chan = thread->chan;
>  	dev = chan->device;
>  	dma_dev = dmaengine_get_dma_device(chan);
> @@ -702,8 +825,13 @@ static int dmatest_func(void *data)
>  		struct dmaengine_unmap_data *um;
>  		dma_addr_t *dsts;
>  		unsigned int len;
> +		struct dmatest_profile_sample ps;
>
>  		total_tests++;
> +		if (do_profile) {

You needn't check these, do_profile only control print output should be
enough.

And check other sashiko report problems.

Frank

> +			memset(&ps, 0, sizeof(ps));
> +			done->callback_ns = 0;
> +		}
>
>  		if (params->transfer_size) {
>  			if (params->transfer_size >= buf_size) {
> @@ -748,9 +876,13 @@ static int dmatest_func(void *data)
>  			filltime = ktime_add(filltime, diff);
>  		}
>
> +		if (do_profile)
> +			ps.ts[PROFILE_MAP] = ktime_get_ns();
>  		um = dmaengine_get_unmap_data(dma_dev, src->cnt + dst->cnt,
>  					      GFP_KERNEL);
>  		if (!um) {
> +			profile_stats.aborted = true;
> +			do_profile = false;
>  			failed_tests++;
>  			result("unmap data NULL", total_tests,
>  			       src->off, dst->off, len, ret);
> @@ -792,6 +924,8 @@ static int dmatest_func(void *data)
>  			um->bidi_cnt++;
>  		}
>
> +		if (do_profile)
> +			ps.ts[PROFILE_PREP] = ktime_get_ns();
>  		if (thread->type == DMA_MEMCPY)
>  			tx = dev->device_prep_dma_memcpy(chan,
>  							 dsts[0] + dst->off,
> @@ -826,6 +960,8 @@ static int dmatest_func(void *data)
>  			tx->callback = dmatest_callback;
>  			tx->callback_param = done;
>  		}
> +		if (do_profile)
> +			ps.ts[PROFILE_SUBMIT] = ktime_get_ns();
>  		cookie = tx->tx_submit(tx);
>
>  		if (dma_submit_error(cookie)) {
> @@ -841,12 +977,17 @@ static int dmatest_func(void *data)
>  			if (status == DMA_COMPLETE)
>  				done->done = true;
>  		} else {
> +			if (do_profile)
> +				ps.ts[PROFILE_EXECUTE] = ktime_get_ns();
>  			dma_async_issue_pending(chan);
>
>  			wait_event_freezable_timeout(thread->done_wait,
> -					done->done,
> +					/* Pairs with callback's store-release. */
> +					smp_load_acquire(&done->done),
>  					msecs_to_jiffies(params->timeout));
>
> +			if (do_profile)
> +				ps.ts[PROFILE_UNMAP] = ktime_get_ns();
>  			status = dma_async_is_tx_complete(chan, cookie, NULL,
>  							  NULL);
>  		}
> @@ -867,8 +1008,14 @@ static int dmatest_func(void *data)
>  		}
>
>  		dmaengine_unmap_put(um);
> +		if (do_profile) {
> +			ps.ts[PROFILE_STAGES] = ktime_get_ns();
> +			ps.ts[PROFILE_WAKEUP] = done->callback_ns;
> +		}
>
>  		if (params->noverify) {
> +			if (do_profile)
> +				do_profile = dmatest_profile_add(&profile_stats, &ps, len);
>  			verbose_result("test passed", total_tests, src->off,
>  				       dst->off, len, 0);
>  			continue;
> @@ -901,10 +1048,14 @@ static int dmatest_func(void *data)
>  		comparetime = ktime_add(comparetime, diff);
>
>  		if (error_count) {
> +			profile_stats.aborted = true;
> +			do_profile = false;
>  			result("data error", total_tests, src->off, dst->off,
>  			       len, error_count);
>  			failed_tests++;
>  		} else {
> +			if (do_profile)
> +				do_profile = dmatest_profile_add(&profile_stats, &ps, len);
>  			verbose_result("test passed", total_tests, src->off,
>  				       dst->off, len, 0);
>  		}
> @@ -912,6 +1063,9 @@ static int dmatest_func(void *data)
>  		continue;
>
>  error_unmap_continue:
> +		/* A late callback must not be attributed to a later sample. */
> +		profile_stats.aborted = true;
> +		do_profile = false;
>  		dmaengine_unmap_put(um);
>  		failed_tests++;
>  	}
> @@ -937,6 +1091,14 @@ static int dmatest_func(void *data)
>  		FIXPT_TO_INT(iops), FIXPT_GET_FRAC(iops),
>  		dmatest_KBs(runtime, total_len), ret);
>
> +	if (profile_requested) {
> +		if (profile_polled)
> +			pr_info("%s: profiling unavailable in polled mode\n", current->comm);
> +		else
> +			dmatest_profile_report(&profile_stats, total_tests, failed_tests,
> +					       ret, !params->noverify);
> +	}
> +
>  	/* terminate all transfers on specified channels */
>  	if (ret || failed_tests)
>  		dmaengine_terminate_sync(chan);
> @@ -1124,6 +1286,7 @@ static void add_threaded_test(struct dmatest_info *info)
>  	params->alignment = alignment;
>  	params->transfer_size = transfer_size;
>  	params->polled = polled;
> +	params->profile = profile;
>
>  	request_channels(info, DMA_MEMCPY);
>  	request_channels(info, DMA_MEMSET);
>
> base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
> --
> 2.34.1
>
