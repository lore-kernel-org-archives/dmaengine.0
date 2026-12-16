Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449753;
	b=O/4c7fjv3BVHLJeaB543kTsYiUP9D/caG35aEf1UB2elxInO1ZolOWoqwXoGVRc+OvuW
	 n+97yLYhWtIUYhRjBEoH+RshfQwFJTCRDBl3iU5o558+R/DS/p1xGBR+RrsXCUmBN0o7R
	 QvjOlIzxPjuLKnsdddLjNkRs6OW6d+C/GjW7xqztf69nUl9L/X72x2O9rdLSVyS0nWtIy
	 Q/RmbbRmsT56AjRNnI8V/4U8OMcqQX4lFRneEhikMCWrunFK6/8OyN4R+FWyGvgFERQaZ
	 aQjXcJPG1/GmUPbKu4reJNSvhunxeR7x44rRnt/e1TX3J0kdP/UtHk7XOc8ebyB3JHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449753;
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
	bh=M+GI4O9NCdPzx5wSzR96q5UQSpu09mxlljdG0haFkIo=;
	b=4i020NIn6g4U/DAy0E9m6WqO8/biZOW+//A6a2YN+xqebMTLSB8GAmqbX/uiT2BIdDbf
	 jOD8q5W9Y6IADCgNSG0h47i8YsYtdH7nbp63DujJ5ArWA6n5AJQsPWxiHxsNRVBux5t1p
	 1rsIszLWE/5wd7k61n1Cd3sT9KK5Vr7rTAIi/K8mHAeHxxcx2Me44I4/pC9WzxFFtbX5T
	 4ZF63ys207BtgBnwzdEIaPQ+3/hmswoXeNVGersp6/tEhfAH74itb78++URA4r+OE4h8j
	 LR2vJMR+q1WvsP0cL2y17rYecH0hXJ4MkWfv+rD1pxfv0ZYK2in0svX9u8dneFeKxEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vtzMdauz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.48
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010048.outbound.protection.outlook.com [52.101.69.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF0A606A321;
	Wed, 16 Dec 2026 19:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF0A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vtzMdauz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aEJr0v6lQgJCosat1rHqq3qQQSwyRQlr10DIpQs/g+lRpKhFm7OZ8l51DPQid2njMYj9Htrojl46IGXgXT5zBEF/vmG8jQr7zzUGOGSHU4kvyGooYl2hJy/80oqMrU94nDgYaAD3wuwsFIYDtHEQTDHjU/x7GrUEJmTExj9kkm0r+kKDx1Zc6PcJprNq/Tl5mY2pUIaijAX81K295/uQ374hP10DEd0zAILTR0fPEBufP5EdeGoDhy5uSp+GZRd1MtrtXmojnXTTjagA80tLbJ0nfOBvM4w6TkxThnP1LYTUKpbq00fzECK94yiEJOzxi7rprn4JnNZnAx4EASEspg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M+GI4O9NCdPzx5wSzR96q5UQSpu09mxlljdG0haFkIo=;
 b=EaEnEnWbTnftuYpDc/+I+028ddP0sZP0yiYLXcEjLBmrG6FBbZhc/1vxxdO+dQ0Gpkf3TVNCLFc+TREd/cWaBoYh2YdAL6eyr1aqJURrC7tabOA5klMH9kNyoTjgyo68X59tWLxl5SEoF7JUEzCN9sZOpFqHIG8PN8Kdk/lsswYtE9V9c7ABs28+nWDaxaRRI+9QD9kiXe0kDvWpmtfJECLwTEzqg5/Jzt3qU4OXYHZfTkmqf1bKxo3GuqxGuvbyE+7UbG5SeZa0BqED3BE8anFzkii5UVAYNnK3V1l5ED9ukc4xW4iYa27J+OKFPN3pgNTc2bAoyKnF4vuUWhtqYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M+GI4O9NCdPzx5wSzR96q5UQSpu09mxlljdG0haFkIo=;
 b=vtzMdauzq9piUhSQLk+rB5ku6KsFK2D+DmnLN3qTMmuNXl0ss89CVwqO8X0Pe5e0y0Kevh0iBVhMw+/zuOD6N4msEc25kC1rhwjgNrrE6Qj+iJ/AgsvZFZmdtkRGYfmHkIguY0pYuY8hF6VW2GT3zUyqkC0/cnsR3ZFfpI5Q5YADmykiV/nrBEKbYH5+HmZsgsX1fEHF7oGZgzojU53PMPzVElJdQwR/ZAr+5apaPBEMe+TGyzvg9cg+lMNOL7RSkAZYA+rJ6QtLVIuMyCD+g+ZtVlmVuUijxxi1lZyYrXnfZx4pLRqsHGbr5Rgs5CAM6n/RALYf876A3TuVLCk/Mw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MRWPR04MB11492.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 19:35:45 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 19:35:45 +0000
Date: Wed, 16 Dec 2026 13:35:38 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>,
	Maxime Ripard <mripard@kernel.org>,
	Jens Kuske <jenskuske@gmail.com>,
	Jean-Francois Moine <moinejf@free.fr>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	Hongling Zeng <zenghongling@kylinos.cn>,
	Chengfeng Ye <cyeaa@connect.ust.hk>,
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 15/16] dmaengine: sun6i: report paused transfers and
 fix initial residue
Message-ID: <ayLoCgOIbRyxXFC5@SMW015318>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
 <20261215-submit-sun6i-dma-lifetime-next-v1-v5-15-71b695390a7b@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-15-71b695390a7b@gmail.com>
X-ClientProxiedBy: CPH1EPF0000053F.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::648) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MRWPR04MB11492:EE_
X-MS-PublicTrafficType: Email
client-request-id: 58808d4c-a67f-44c7-b967-97cfbbea5a80
request-id: 2d83b418-1405-4b6f-4989-08df5babc724
X-MS-Office365-Filtering-Correlation-Id: 2d83b418-1405-4b6f-4989-08df5babc724
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|1800799024|23010399003|366016|11063799006|4143699003|261021123027099003|261021121427099003|261009223027099003|261022075727099003|261022105027099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261026121527099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info:
	j8KItSktJmVNKhrB4vVK3EoUrnRpZ5D/5oURTdfkdSdpU8+49WY2BbVy6y9S+oWdEas4P9tchP5ZmL1xdlmEune8oj2Nlx8HnPTjERidnQNLuwBldemXGxw2oYa6odpi+VfAOgCKxjHetbYTbKufF6thfRSbksG/CWygeXKbWg4gQ8Icb5khrdoGpCGVDWpI23P0pyxmZt9uW6xRzDwu3NLgyznfaj2iiF99i9axRdP87JzRKJ7P7MRmemRyzBarsrvZsvV/8TbbdFIvaTEzBZqiO1+4eaCn0JI8Y/c1+CD+pYE1ydl8/THMUDHOJlF4rQ+nlwrfvbBCYEv2znUvyMvyUpoZCIEf2GkRj4uKqu5Z62s+FYF/yJaymMF+uLvgAKuNH5oAW6cemZ+Poz1Ds2rVFYQsCEiHm2vs2uzHsw4IoQZc5+bkVttxAIMqh+7UHJm+uvncHvDPqYBIK0MCKfXffjV6ZnPkvLs5M/1C8qaENzb9xrhzNYTeZDwlVYeHdN3GmqzWkcVjKCx1WE5QiD7HaAOqyEfejWAh00vsj2yl5S6mGV11bU5645ZqSTQf9FO7SGrXjDhfs/hpYU8gapSCL5ztaim8lYNeA1eXtKD2xu8sfn4Su6FA+gu7dcHb+YcZW89DTQsAXMD40OmWBGjfeXv4w/u+sVWmdFmKKKhWZpGabugbL636riemviiHWBqrk7ARQF5+sF3hYt/YctLYx7q7RIAQqVxEgQeuGSA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(261021123027099003)(261021121427099003)(261009223027099003)(261022075727099003)(261022105027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(10067099003)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BrmGV6H6eam39hVfg0d338imwFdvYt5Ee3A5O5kUF9E9SSKRCbk7P8xYpEJi?=
 =?us-ascii?Q?2WmvuZv5jJGpZ9JoT7FNEjs7IZtp70I7Ui6wG/6r4pfY0PuMvJr4VRz5kGN7?=
 =?us-ascii?Q?rru+NgN8KqB2YMpI615W6v17tGQxp/P4vsIMvRmy/sLRzsF2FmUTwUG5kRqN?=
 =?us-ascii?Q?oqAvDlc/uhhVU4skMwN3ztspMbMsaZUqqqkWBTJ/voDurRPFJVEF71TjnI12?=
 =?us-ascii?Q?gA+DTCzAH1qJAPDmUwMfZbZnHJt8X258YLrgP/6mM3ioRxmm/1kuDecFYlnA?=
 =?us-ascii?Q?AvA/GsJxekqc3w3hYOCpFkNRntJ8T+wVE6o7YSG+SFgDs2i/9GscSk0DttZW?=
 =?us-ascii?Q?06Uxao/RJMy/8ZnHEB3tktJoiezUGyfRigOP2uwd5bLYFSRh8br48xuYRXRO?=
 =?us-ascii?Q?zphqKkJAlwlAxp752EgbGrlx162H7+pmRzOx8cKQtspFALgLvoOF0ldcuT5P?=
 =?us-ascii?Q?SGxyTHam+RubUvqRXsbLv17xPCFVVoAAOE6Nzumd+4s9Y1hAbrch28odBTp3?=
 =?us-ascii?Q?lP6pNje+H/d3EBvKpwEoVyR4ZvgAb6ShJQtd0iac8WRltpW9d1SwbfC+aWnY?=
 =?us-ascii?Q?F+Zbypcw5L7ZSivxvr59OUyl5VoL9FZWZ88GTVk+MRwV1NIzaiDlGheqKd/G?=
 =?us-ascii?Q?6XHs2iwPHs3pzv3RqunP7XirYbHrz6ZGFMIplShoZg8Qrlj8JLOrGyqChKUp?=
 =?us-ascii?Q?nDRUB3B/cnTuJKehRuz1jyvMAHdjEMTAzhi33TE/bbNhRYWgi83FXUPk3Jt9?=
 =?us-ascii?Q?y0jIDvKX1weQncHB6iptv3Wc0nELQCFgXyjFbwNAX5/VZv7wt35a2g9T/4/p?=
 =?us-ascii?Q?oUEM+OKs/2+Pqf2RmO7Wy1eZ/nF64KiqT4P+SOlV5aFXMyHSZdemJAiDeaBR?=
 =?us-ascii?Q?HcafzPMMv3ZJLg2JijsZnfG6of4slg/fF8MkvCvMyEYlrpHX3A2JeaII1cM+?=
 =?us-ascii?Q?Xy1Co47vM23k+u00hTK6iJTJj6y4Tu4c6hytuyHmMmCGGpkb/Xi+QxDD6jKp?=
 =?us-ascii?Q?SPipAlGU5ZSs2EO8YjeGmgfVlF0lo4z9Syopu2zYdV7jhCYpOYsa14G+bzz2?=
 =?us-ascii?Q?yMFK1giAduFW86pwORElgBOgJ/wKKLCSVoKiw/vR/8nd3KER5mSEVUzqJxGA?=
 =?us-ascii?Q?xK82AomAwLvCsAbia+F/Cer5CG6zUqsvfkd1HxitBkC4i1Zz2+iH54FhLDIh?=
 =?us-ascii?Q?FqWJmXMUdDegP5cJoXqPCCV7nOfXEmBiowu6TyM+hTvUUqpdDzRfwob33jMh?=
 =?us-ascii?Q?8pHIyAf07viVGHYg36WvBz6+7Qvqb6RhML1XkNol+UKh80NWAXh6dzZ5mP6z?=
 =?us-ascii?Q?EvRg7uFDEGwuRnax2GL570aOGriWomlm8vrigyet/pBGu6/cxZu0o0wAwnsV?=
 =?us-ascii?Q?/8xeg9GEG3nNY5fRZEOnmpJXgvSG02GK8kOQPGIpjFRrooQbLXzMt89b+nRY?=
 =?us-ascii?Q?i8FkCSDCPYXVi408vvsCsK7x4vlNV6Gr4DVHN04+cW8DsmLu0Eg4EUH7HKvK?=
 =?us-ascii?Q?DDAPIhCNYobDtEw84MwA0+4Wf/t7oosRaQHk/XN6q0F4xaWX8hYmaPQKnEXd?=
 =?us-ascii?Q?OH2w4/4t5Djhuj0fPpYWzN0Dua2OWw9HNSUL/SFW0jWu5SxcryYAeNYhBC+e?=
 =?us-ascii?Q?A9hNTW+jIHVhEITqx92pxzg/ejFq4AJ6EcZx/x3t1/g6XmKkR82A6ziY0KTZ?=
 =?us-ascii?Q?PLmF6Z+q1UalI1RPx7eUy8zXS/BENLoy4C4tIczcmN1p00JQofwDyVQ+vfWx?=
 =?us-ascii?Q?eTsfuz8ClYQSQ1KquhRZIcp+jstCe2ikKSV0npKJ88APUScCmogY?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d83b418-1405-4b6f-4989-08df5babc724
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:35:45.0656
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2aj7Ctl7JBwr390YTC5SH3PeMUPCVaxZV5K3WGtNumobWiyTkWtWV7EH2QrJUJC5CjYNgrkZJO09s88oCI+eu5lm/no2x/9IKbLqQW15UMQ7ANSQnd9O+g3YhVcCq9zD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR04MB11492

On Tue, Dec 15, 2026 at 05:03:14PM -0700, James Hilliard wrote:
> When the 8250 driver flushes RX DMA, it pauses the channel and checks
> the transfer status before terminating it. Reporting DMA_IN_PROGRESS
> causes the completion helper to ignore the partial buffer and leave
> rx_running set, preventing the next receive from being submitted.
>
> Report DMA_PAUSED for incomplete cookies on a paused virtual channel,
> even if the caller does not request residue. Keep returning DMA_COMPLETE
> for completed cookies.
>
> The same helper subtracts the residue from the buffer length to decide
> how many bytes to pass to the tty layer. Reporting DMA_PAUSED with zero
> residue before the first link is fetched would therefore make an empty
> buffer look full.
>
> The current byte counter belongs to the fetched link. On an H616
> channel enabled while paused, the link address still pointed to the
> first link and the counter read zero. Use the full transfer length
> while the first fetch is outstanding. A cyclic chain also points back
> to its first link during the last period, so keep using the counter
> there.
>
> A submitted cookie can also be waiting for issue_pending(). In that
> case vchan_find_desc() misses it because it only scans issued work.
> Only read the hardware for the active cookie and check both queues
> for the others. Accumulate the length when building the chain so
> neither case needs a walk over all its links under the lock.
>
> Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/sun6i-dma.c | 44 +++++++++++++++++++++++++++++---------------
>  1 file changed, 29 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
> index 97697f9e613d..0f71bba0cc4a 100644
> --- a/drivers/dma/sun6i-dma.c
> +++ b/drivers/dma/sun6i-dma.c
> @@ -191,6 +191,7 @@ struct sun6i_desc {
>  	struct virt_dma_desc	vd;
>  	dma_addr_t		p_lli;
>  	struct sun6i_dma_lli	*v_lli;
> +	size_t			len;
>  	bool			cyclic;
>  };
>
> @@ -400,6 +401,10 @@ static size_t sun6i_get_chan_size(struct sun6i_pchan *pchan)
>  		bytes = readl(pchan->base + DMA_CHAN_CUR_CNT);
>  	} while (pos != readl(pchan->base + DMA_CHAN_LLI_ADDR));
>
> +	/* Only a cyclic chain can point back to the first LLI after fetch. */
> +	if (!txd->cyclic && pos == txd->p_lli)
> +		return txd->len;
> +
>  	if (pos == LLI_LAST_ITEM)
>  		return bytes;
>
> @@ -419,9 +424,10 @@ static void *sun6i_dma_lli_add(struct sun6i_dma_lli *prev,
>  			       dma_addr_t next_phy,
>  			       struct sun6i_desc *txd)
>  {
> -	if ((!prev && !txd) || !next)
> +	if (!txd || !next)
>  		return NULL;
>
> +	txd->len += next->len;
>  	if (!prev) {
>  		txd->p_lli = next_phy;
>  		txd->v_lli = next;
> @@ -1053,6 +1059,21 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
>  	return 0;
>  }
>
> +static size_t sun6i_dma_queued_bytes(struct virt_dma_chan *vc, dma_cookie_t cookie)
> +{
> +	struct virt_dma_desc *vd;
> +
> +	vd = vchan_find_desc(vc, cookie);
> +	if (vd)
> +		return to_sun6i_desc(&vd->tx)->len;
> +
> +	list_for_each_entry(vd, &vc->desc_submitted, node)
> +		if (vd->tx.cookie == cookie)
> +			return to_sun6i_desc(&vd->tx)->len;
> +
> +	return 0;
> +}
> +
>  static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
>  					   dma_cookie_t cookie,
>  					   struct dma_tx_state *state)
> @@ -1060,30 +1081,23 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
>  	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
>  	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
>  	struct sun6i_pchan *pchan;
> -	struct sun6i_dma_lli *lli;
> -	struct virt_dma_desc *vd;
>  	enum dma_status ret;
>  	unsigned long flags;
> -	size_t bytes = 0;
> +	size_t bytes;
>
>  	spin_lock_irqsave(&sdev->lock, flags);
>  	spin_lock(&vchan->vc.lock);
>  	ret = dma_cookie_status(chan, cookie, state);
> +	if (ret == DMA_IN_PROGRESS && vchan->paused)
> +		ret = DMA_PAUSED;
>  	if (ret == DMA_COMPLETE || !state)
>  		goto out;
> -	pchan = vchan->phy;
>
> -	vd = vchan_find_desc(&vchan->vc, cookie);
> -
> -	if (vd) {
> -		struct sun6i_desc *txd = to_sun6i_desc(&vd->tx);
> -		for (lli = txd->v_lli; lli != NULL; lli = lli->v_lli_next)
> -			bytes += lli->len;
> -	} else if (!pchan || !pchan->desc) {
> -		bytes = 0;
> -	} else {
> +	pchan = vchan->phy;
> +	if (pchan && pchan->desc && pchan->desc->vd.tx.cookie == cookie)
>  		bytes = sun6i_get_chan_size(pchan);
> -	}
> +	else
> +		bytes = sun6i_dma_queued_bytes(&vchan->vc, cookie);
>
>  	dma_set_residue(state, bytes);
>  out:
>
> --
> 2.53.0
>
