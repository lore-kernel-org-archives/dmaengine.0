Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000746;
	b=2YMLxvkPD4NSOccdSzuM8ekXg6d2tccOiAXDhiQIOpDIaDbgeI5b4RcrQOhROdB+Z7sa
	 cgwBDkOEz+gTl3MalmGbYr91TCPYxJwOvLhwtZJWVtlaGQpYIx/yIbmgzqYCWGJVMd1cl
	 4Kg5Ko9WJKdFC/9LkuNoxcLfGCkYKWlwAauJXqpzQtPqnleKuF9YfdeN7KoS8IA08gfKV
	 Mg9cLCk0xHpHRJurU2RDLgWhm7yP6xnntYgRS/71StEQVw4LibkszsyrQqD/T+IjMy8F0
	 AxNRqNagl4l/9U0iQ/ecaFg19zJLkIatwDrN5CdvJjAU+n8YEpHQ0+ZpR6jvL7DqWSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000746;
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
	bh=sEwdDLSk2RuxkttYK0fybrksGES0PIiRqMB9rvGkVtk=;
	b=Zw/Og4x6P7SOPg7I9gK0najl2TVQSr2dHY4OvmHl9Gx60OoroIvmXi0rPPQWkLfv8ClF
	 9FHO/AJ8d66iO7KW0ff4QK4lWHpEKeuVubN32E/ec0zz5gtk3RBdBeOfhmZyqaEXC+g79
	 wqSXX1YtKffySO1uzq3w+3ThOvFI0omRwqhR3+8WJWxBmUdKqdvkB+d/p3SyNPHm9y1SS
	 mtdmLjjQHisA0QWoUX1bGzFSiA447/GbFcvYiNyoXsatK2AIr6vxv7AgRkT1DbCpSGVU0
	 yyMo41G0dQE0qawsAcwFMo5+LkLtMXO3PzkdEZ3syGzZnN/gsgZRWW+z+L0bvuvd2vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jjACX1rs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.7
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013007.outbound.protection.outlook.com [52.101.83.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5C7606A31A;
	Fri, 11 Dec 2026 14:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD5C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jjACX1rs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AInLhFApNc3GnLa/IHwYC+vCfCZC1L16KjdBrLuesSv1Up4yT12VrM4pttBYPFEtsxZxH+7eg9KSGrFY+vdUehiCXhj55IDon2gl4gr55RyGN1By9fQgbIY/Wuc3bhD+4wAN0Z+5fu/6+sDT4+XF+hciJd9Ekqr/fLTyvrHO07peT5IHg/OkypVcWBpT5JLW4jZkd3xKvAcPwzAc7J8HX+y1DdC/Mq1CLahip+q3rStsNuygOfoIuAliz6ruT4TaoL5+3X94cUGmLbjMILyNKnY62VtAGGIEASilEIlAllrwmgpmt2IaE2X9ZvXNSz1mu67SEwmfrqWJW1U3U4um9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sEwdDLSk2RuxkttYK0fybrksGES0PIiRqMB9rvGkVtk=;
 b=UwM3Q4cEEidXZ9iOJG0KHygbqBxjZ2kdb6bZbu1kxwldrQfEhi17vpS1fIvfuITAZ4x5SQYLwzlH/DfGvKL5fjTloPU9hWFZ/jfUfhLQF176b9K4uVTajAeRwtjOVcDcgYDiutoABvxk4OxFjyV2aQDJEHhDkNjhOaEX5O8rtX/M1a9L/IPtgJ/Ig5GoXfhTW3h8JGI0kxgW3KW3y1VOgJIJ+UMG6Cmh3j2f0OOIAAN2d3GTi8vn35dYOQbKdnVijvox7e0sHc4s2KOvGAdY8sRBJ/J2r6Cz0oYIIdVSWZF7qAJhTHgdgRA2O1O6z1Qmh3J/Qd0Wuw/DCRJ9LQI3DQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sEwdDLSk2RuxkttYK0fybrksGES0PIiRqMB9rvGkVtk=;
 b=jjACX1rs+iEFC8BlSWxjaoXfXgH8FVH5HdFSqfozIOF2B0MoZ3TOUap+KihJpQWjSuqcJ1qpb3gkWymqUC2W7V5oT+p8cRquq78c1SDuwVAtWb7DYl1Ax9xNKePl0/nt+6FeeC8uOQvpqjlQQ8oLtwZ2Njm8+8wQDmpEBeQdKigYdll4F+ms9Reg/NjQ2W8GIOnwGRN6BcvrOZnO7EdbhK9ooeow0FHl86vV7BH74bgslj/Y946eFg3y/TAOXO6SOqURi10AU2y1TdUDzvaN0ooLHKMeYPNpQH3O/Fy6HEU4mEdArYa+1qIS/50tUq7Wmm/EtNb2l/AyFgtkamgeog==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB785580.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 14:52:21 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 14:52:21 +0000
Date: Fri, 11 Dec 2026 08:52:12 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: ae4dma: initialize queue state before
 requesting IRQs
Message-ID: <axwOHK0-TYLEPr03@SMW015318>
References: <20261211091722.553790-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211091722.553790-1-yuanfuxie@stu.pku.edu.cn>
X-ClientProxiedBy: PH8P220CA0057.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:2d9::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB785580:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3d775136-3b0d-4270-9736-64dc403598a2
request-id: 46c1e246-6599-4a23-b769-08df57965c6b
X-MS-Office365-Filtering-Correlation-Id: 46c1e246-6599-4a23-b769-08df57965c6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|376014|23010399003|366016|11063799006|261009223027099003|3023799007|22082099003|18002099003|261022075727099003|261102123227099003|56012099006|261026121527099003|261021121427099003|261021123027099003|261028144727099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	s4xXNjp6D7g8svpsvLbDz74oXoymTUadHCm/NEIaq6f5gBk5Hdcyutuk2is44XVm2ys/w65dE/oDybxb4t+qNinCwwvv1vMKdovAzJlY/OrSfPbSQMKNIeK0noJuuabSCJkKyS3XsoGJxpmvZlxSiTea0plQDyWM9hbnZkRfmgO3MncWsS+WpNmDxkBYPoX1U4vai5XBrm9ewML2LL14MEFbkxbkaH77VcSnGH2ebr50CWfhXFTtn9lYYiGxZC2awY5x0BDq1A2akQqYAO0Q0ScSgY7kk+495Z/QQVlpSAw4/bqa2Sl2iE7s7vGPz/TOw3tD7a8oOGq8cvXLPnZeM+R0vlyZRxZ90e9E0u+GM0tApIwDHYc703opnCapWLmOP0TVFQlr7kv9FuHGHqGgxC6ZVDdXxUvMvwvd8rjWOTuRVEp+tVjh6mCOk7ThXLeaTBjG1PrjauXqZcV4sgiuCsdEf675ZlTWqGGRgQocHDh8EwzKwcRxlCTKYRObyVeEma2ZmTUfQwU9zEPuj1hONeUsPbBlp7z52NFRm4Q29Al986s0ceAjfNx6bK3ESrm3UrtRc/1XaEBSvR7I6w7EwW3Trtl5b604rkgQVVRFWqeuiQEu/wfQL2bmlN+akl/fXT8Icv0F1zFmZGgo7DEOleTzFNyigbEM0ER/3vV9Cbc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(376014)(23010399003)(366016)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(261022075727099003)(261102123227099003)(56012099006)(261026121527099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vpc02BQnasQhcAnc7ilDoiF3CIDNMRA4pNIahpJfsaRW6q38jZv9kLsev0NT?=
 =?us-ascii?Q?cKWpLoay0HKaCCSWV9dmy4vJK+df7DWEb1CL92MJsrbTIGY6yxvuvKwhmdsT?=
 =?us-ascii?Q?J6hmiX3tzYxmFvAxhT6NKMEog6hDZ2rwFSp0ct+U9zgICv6BksXKOV6nKcqP?=
 =?us-ascii?Q?dnOK3/DmmFij83U+2rnvVVaYeGLtweIevcFrKryuMTu7bUZY1hq0PS5baA4T?=
 =?us-ascii?Q?cxsp0UqImVKbXl/PbeRZd1/8xPiqV+85ycrWkb5cPcgeeKB6L4G8R1RWMUd0?=
 =?us-ascii?Q?HA3f9aGdCM6pZAcfWN1cV2wfIiqA2szaWpE3ch5xTy44XssPTAVygxG/B2e6?=
 =?us-ascii?Q?zltQilBZDboG6N4oySt0SUZruZb7uGDppIXhSYMMwGqVq9uzZB9f9Gh61vtN?=
 =?us-ascii?Q?YpgwMm+B+retFVuAM71X2o9fZkmk/nLqjOics0o3sFEZriwBw2MpnUA/6K2B?=
 =?us-ascii?Q?yAtRQWpml0fElF9uUg/u+VG3Dx/koJti2ZvTJgX+lOqks0Uh22EEWPl2CIph?=
 =?us-ascii?Q?0MErjhOjl/x6VR5cvh//l1okkrGcDoDcrf3jV5Y9f6dT+i6BAnlQloGjf/o6?=
 =?us-ascii?Q?uSwq+ebDSw/bxEH6sLfrOPc5j2WSJnhWSxhX5/gWL/9YSZk49XNmsS0nKQbZ?=
 =?us-ascii?Q?ypWOlYW3AUl+ZpQJCnMLvkmsES0CsuPGqM9lAYpCtzY6KuH3UJ9e5PFQn95h?=
 =?us-ascii?Q?/CQ79f9RsaSn+ATnxUAvesnhazDCAfuhaqohWvHs+qFysf5zUQhGXfLj2YYr?=
 =?us-ascii?Q?A31xS80TrdG9fE0tFRsg4sqwT2/66khpidJhoefqU8OMqqJSKvuaX8iQv3/l?=
 =?us-ascii?Q?nhJyn2v8oVbBTqOXFZ5alwjUpPysIHiwuGvFyRiSSmSePZXnRKDN8jngifSa?=
 =?us-ascii?Q?A7s6+vHuw/nyO0y4fZMk7lz9QpkHHo5Yb5YkScniSWKeV9QJZ8qph8vyJD/i?=
 =?us-ascii?Q?quwn9iJIn/KcVwRRrj+iCORc+mwf9q7rnK+LU7dNYUI60ofPMZagJ1T7Mr16?=
 =?us-ascii?Q?jrG9KmtWibuEOwbn+CmbiH3JR3PfkK/dG/PsyAUg1urZnr21ujo9FXPyIm4N?=
 =?us-ascii?Q?oD+4yNZXehAgpirFMbd4ZWUwXko6k3Sv6YaYcOshC+9YneFNAzlJDAdo66bl?=
 =?us-ascii?Q?8MfhCdGp4q9vxCxAGHHGWOPEOQbRHeoz4USoDh3YgCJn194Ua/hY9EeyEKyz?=
 =?us-ascii?Q?+z7hXXU40yKcCCOgvD7140YLH0VSRUbaeqq61pWEs0IgOuC+xvgYc5nknNTm?=
 =?us-ascii?Q?uisWxRneMG0inZ0fHekou1796ISspcUp76vtAwe5z/ETDBKlpTNwoNr34YsX?=
 =?us-ascii?Q?ZnSw2a/5JB3Qx3xPl0U6ercnl6YA+7wz35tRv0n4K1dHo0i7N8PJ6ECM52Wl?=
 =?us-ascii?Q?Pl+AdGRRSF1kB726XD4/5x+neQwOpFwsBN4gdX9tOLHfIo+jXPKo7K2koWGl?=
 =?us-ascii?Q?zZntruh5dv3nYdLcdi92kSwhQ7jkls89xoeVS3N9q4luwAMj6LjDrcBsZdfq?=
 =?us-ascii?Q?yva5PxN7GI28NMAaSJFttXeZT8q8if/Yiis+FvJH8tXgDco05ugo976HN/bx?=
 =?us-ascii?Q?CXwLo74ejMCAIp1UvEwMlVQualiPjgvOJCu9SxNcrOMI/s+nipzBeE/Jh/qF?=
 =?us-ascii?Q?kXXblbMVc8Ay8QR7jw34j6pemL9sf0s/jtjZ5m3s4XWEnif4rncbz121HNr7?=
 =?us-ascii?Q?HYuVkxJI2O3nYshGLOhtzLDrPPslCw+6RpNW+nIgik7h2/4X4X4Cgubrqai5?=
 =?us-ascii?Q?B3+5Xg1kBp3fx2tNjMdYCEJ9bA9a/8EmTX4RR8Ii8/kcmbcuv9/O?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 46c1e246-6599-4a23-b769-08df57965c6b
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:52:21.9345
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8EYbyRJB/gFq1lM4Utbf0VDQi8xi+jfMjpYZr5hVBgGkFNMQYujwx8fb2NUMEIVQJTi1cy0TPtbJ7CYVXEACY57NppB0fLsS1m6IoOyf6QRjXLGvxRbBxPck+Y3DJeRZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB785580

On Fri, Dec 11, 2026 at 05:17:21PM +0800, Yuanfu Xie wrote:
> [You don't often get email from yuanfuxie@stu.pku.edu.cn. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> ae4_core_init() requests each queue interrupt before the per-queue wait
> queue, command list and completion are initialized. request_irq() starts
> the line, and ae4_core_irq_handler() unconditionally calls
> wake_up(&ae4cmd_q->q_w), so an interrupt delivered in that window walks a
> zero-initialized wait queue head and dereferences a NULL entry in hardirq
> context.
>
> The controller is not reset and its interrupts are not masked before the
> requests either, so stale status left by kexec or by a previous user of
> the engine reaches the handler immediately.
>
> Initialize the queue state before the interrupt is published.
>
> The crash seen when the injected interrupt arrives during the window:
>
>  BUG: KASAN: null-ptr-deref in __wake_up_common+0x62/0x110
>  Read of size 8 at addr 0000000000000000 by task sh/304
>  Call Trace:
>   <IRQ>
>   __wake_up_common+0x62/0x110
>   __wake_up+0x36/0x60
>   ae4_core_irq_handler+0x99/0xb0 [ae4dma]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_edge_irq+0x1a1/0x360
>   </IRQ>
>
> Fixes: 90a30e268d9bd29dac63fece0509f9f8d4835d57 ("dmaengine: ae4dma: Add AMD ae4dma controller driver")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/amd/ae4dma/ae4dma-dev.c | 9 ++++-----
>  1 file changed, 4 insertions(+), 5 deletions(-)
>
> Tested on v7.3 (KASAN + LOCKDEP) in QEMU. The unmodified driver was built
> out-of-tree and bound to a QEMU edu PCI device through driver_override;
> the MSI vector was injected in the window after devm_request_irq().
> Before the patch the guest reports "BUG: KASAN: null-ptr-deref in
> __wake_up_common+0x62/0x110" with ae4_core_irq_handler() on the stack
> (3/3 runs); with the patch the same injection produces no splat. Builds
> with W=1 and default options are warning-free.
>
>
> diff --git a/drivers/dma/amd/ae4dma/ae4dma-dev.c b/drivers/dma/amd/ae4dma/ae4dma-dev.c
> index 8de3bef41b58..6cf266280805 100644
> --- a/drivers/dma/amd/ae4dma/ae4dma-dev.c
> +++ b/drivers/dma/amd/ae4dma/ae4dma-dev.c
> @@ -106,6 +106,10 @@ int ae4_core_init(struct ae4_device *ae4)
>
>                 cmd_q->reg_control = pt->io_regs + ((i + 1) * AE4_Q_SZ);
>
> +               INIT_LIST_HEAD(&ae4cmd_q->cmd);
> +               init_waitqueue_head(&ae4cmd_q->q_w);
> +               init_completion(&ae4cmd_q->cmp);
> +
>                 ret = devm_request_irq(dev, ae4->ae4_irq[i], ae4_core_irq_handler, 0,
>                                        dev_name(pt->dev), ae4cmd_q);
>                 if (ret)
> @@ -133,9 +137,6 @@ int ae4_core_init(struct ae4_device *ae4)
>                 writel(lower_32_bits(cmd_q->qdma_tail), cmd_q->reg_control + AE4_Q_BASE_L_OFF);
>                 writel(upper_32_bits(cmd_q->qdma_tail), cmd_q->reg_control + AE4_Q_BASE_H_OFF);
>
> -               INIT_LIST_HEAD(&ae4cmd_q->cmd);
> -               init_waitqueue_head(&ae4cmd_q->q_w);
> -
>                 ae4cmd_q->pws = alloc_ordered_workqueue("ae4dma_%d", WQ_MEM_RECLAIM, ae4cmd_q->id);
>                 if (!ae4cmd_q->pws) {
>                         ae4_destroy_work(ae4);
> @@ -143,8 +144,6 @@ int ae4_core_init(struct ae4_device *ae4)
>                 }
>                 INIT_DELAYED_WORK(&ae4cmd_q->p_work, ae4_pending_work);
>                 queue_delayed_work(ae4cmd_q->pws, &ae4cmd_q->p_work,  usecs_to_jiffies(100));
> -
> -               init_completion(&ae4cmd_q->cmp);
>         }
>
>         ret = pt_dmaengine_register(pt);
> --
> 2.43.0
>
