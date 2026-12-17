Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797536200;
	b=MP7JUXTZ4E3+4BM6HQO9G7l8GR6RjE5pk4iR/MGHQzudz0qzhzM1uwYeulymQtQ/S9KV
	 UtpI1zK7WdpCN2OFjrqag+EYGiFKQFv64Kou541ZGikEicQN3IeoE3ZUXta3HyE1GbRqs
	 9kCP8WCcCqo/GFohxlRAsOMcunSDoCI09Ll3bO/ihjEMJqKay9In6HrIdUREkthmIt9Yk
	 VypmVhw3XDzTqizr8CIOSvesc5HG7dEgG5zE36i9GJSj9bwtszKL4QnXtZMmEBULKDTHU
	 CLfX/NVWENkAnFiXH/MeYvELpOiNRGKrEXK6LeuRcX4yh3GfN/ne+9HkcgCuW9NFj0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536200;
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
	bh=ySAWhVq/6LwdnRGt09f2PiVThozTs6yI5YsJZwXoPOQ=;
	b=gdRHfruPwUrzLD4nDHLeC3d7Gu9euEmOdehk7HZH0Z/24G7RwTPtnAupQ+nOc2/en/NV
	 b7Z9+nzqONZBWpzZzw3fdbKUj95rAG+FgqbSehDPpy8KdWU280hnKlLYn4IHoCPUb/1dF
	 PuK6W6yHOrR3yYeQn8vg6ETFUQhJiXgN4r6iUR6x1Dn3xfdozX9QFYDIja17Mu8sVRdJl
	 7rJ1JjmXbdnqE6fxOaH5WeWCm3Dc0zXnK5Gwp9NoSaVgmbQaUbk8eKWyxfZ8t4NYIo+AV
	 jnTc1lWXqZa73ONxIgccADbQKi+utQculiq4finmQcOJUOtfa3RRRqpEGhMpy3UPnQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YSdBQH8X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.17
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013017.outbound.protection.outlook.com [40.107.159.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72A1606A31D;
	Thu, 17 Dec 2026 19:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C72A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YSdBQH8X
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lbiAoPpTCD016JZNTyKq22WPjjJ0GWTy8EY/m4E7g5qI0ULZXSZKGIe7DIKCiUy8Brj92On0/AVM31yATAhL7YyLG+9vFeDnMB2KTaBYf964hc9j1VTMG/Ci3/TkEBqXO4A0BouNEceEoMOc3jUlqYbWxDc9TfgAZlRoa0eT373RdtzuxU6T/LsmTNyF0YFMnGvBod1XRW5d3gxi7oixbR+bubstZB9e7jkfbsj6drBXTZxW0dM5RbiMzJpdSBtL/DA8J2I14/jMwkqE1hl9Je1VipzH9vXaPCnCS65uvaI+vRsQugERJVcz4bmO1J0Ba7+Ga00dhEQ8XTdsctGMZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ySAWhVq/6LwdnRGt09f2PiVThozTs6yI5YsJZwXoPOQ=;
 b=GZLlF7PXE/boxhikqsoSgQmwCeYlJ2st+OlDgNdeZCVrVCAd0fNz1l6JaRLETd7ZRL/xqw0SGcybKxPn5+fhg0XPURGryTGfFDXxgARk/DKu5zeIAzTR4yWW4W1aMXYU16vLhzcI/DlqsR//Yv29dwabSvvyp5Ul+S7HXdeb/S0nkFO6reHNmqE9C+qRApqvHGtrRN+xRzCPgD7N6AgcsrLlQ9BOpqU28fG0aZJZ7uh6IOVaYM2Zg1hhjv8vNJR0Ux5tqLrdVgVLqKzPpfzNmAoP4IH5lp5H7uZP5KdkuLIGFve/13MLyLKIt+zF1zY4ruPWHQWTGOgyYUN0HCdnfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ySAWhVq/6LwdnRGt09f2PiVThozTs6yI5YsJZwXoPOQ=;
 b=YSdBQH8XFpeJ8vIeIl/hC54O0O6OwvkJRzsL74zewlKVaVSPCqwGPOD6Bswx4p3GGiECEPhxXgaE3iIwnfyupagQZ2CGOAe0w5Q3h0xd57Z2fYhWmDaC4Grf/N5Gyc7jncveokky3JP5FEx0X65pXMe/04/goz1AXsM8kiVmT3yub6/l3lqDvD4S3OsBw+t56uvroDot1u+sYoL3CmkDTHhxyEHf9AHrXGFBXPL3CH82d1XsBb3zrQKV20DLu3nnXZtE9Loj9wULkr9Wlwu97gnotWri78VTh3mHD8iviFG2g6E2eZIZvqA3G3YBNbPQqcyq2iwsFp0YHoHdQpJ6qQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB12162.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 19:36:37 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 19:36:37 +0000
Date: Thu, 17 Dec 2026 13:36:33 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Sergey Matsievskiy <matsievskiysv@gmail.com>
Cc: dmaengine@vger.kernel.org, lars@metafoo.de, vkoul@kernel.org,
	Frank.Li@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: axi-dmac: change IRQ to threaded mode
Message-ID: <ayQ5wVyOJ2LyKddC@SMW015318>
References: <20261117060124.27914-1-matsievskiysv@gmail.com>
 <ayGkQR1243EnKuq-@lizhi-Precision-Tower-5810>
 <ayN23cVHaz-s5TOp@killingmachine>
 <ayQZM6fF9GuBWCom@SMW015318>
 <ayQtfAWlMMCUogTv@killingmachine>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayQtfAWlMMCUogTv@killingmachine>
X-ClientProxiedBy: CPAP307CA0007.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV2PR04MB12162:EE_
X-MS-PublicTrafficType: Email
client-request-id: 32dd2efb-574f-4140-8ce1-8697e9f5a1f8
request-id: c3e65b41-35ff-4765-4aac-08df5c75108f
X-MS-Office365-Filtering-Correlation-Id: c3e65b41-35ff-4765-4aac-08df5c75108f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|22082099003|18002099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	CecQx4L8IjEkcWKUbLxeyymlGjHhde+a4SGZp+bPK0jW8KaXnVr1feiam8tya+txduujGjPiWZpqwxlSUroJoYBhz41RrHP28A40pXyestr8TWgRfpQDDI3R79PuKclZkytxpWojByMGQ9uV/2QdKR63I1rB9FqUaS2wov3dapgTxIHSTLK7ai80tAWq1ayDY7J7T4LDp39oJZYEx/MDUjjkT8fHDfk+Km53BPEBTkHw9d7s1TzRseGKK+dvelE3NrpvU0PPlNVTLJxlYSobkBXWR0zzJn7MWSGLfXqT/bbyNbG0YZvvNv+XlrVjIGk4WA6rK7+L097sZYKv+/yjvu3GQGXND7AWsOIwaS4BguUE855ZeUnZlbXdisy6JayLxCIOCpi/1HSuy8002ZUAj5IK8clW1wbhOmSVf/6NPF8VfO6QFRo+7299mmb50wbc/H9+X92NHXzzfYxhY4GIyx3TJRpB7PNVe/VuHGlgu3XaE3ek0CDQAh15DaGSkSYgSP66pL/lsYEfYtJXNT+L69a8wKAnYI0G/iFfMHOxKLy1uw6bwEK00tS/IhDepsBFq+ECDwv3+GTJqkTUFya7QTTWRlGe6WXxNBUCBum4e7SL3BcsHAuGgARW+YO5OBC0mNujIPEhuVtdp7IY6V6Lro+3T2WyoFHWaZ71TkJ1uhw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(22082099003)(18002099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8wrffzELPIy2OYc6fnMn2dxYyehtSjezVMgBttKLjlFbBuM/6yPk0AUmEgyN?=
 =?us-ascii?Q?1dtvT/OsxcFXMrU9rDx+jp95Awf5qGZZ/P52fRcxPQoAYOfXU2wiS+rWvEKn?=
 =?us-ascii?Q?reChSYL6vqWDjcyRUr3okfjiz/BYCvDbRew70+aPyFEnEAJPfTAO51vouK7a?=
 =?us-ascii?Q?XTz2oAAu7zHaVXfMgaGfn2HGcC9qSopB8zq+eU9M9cgkbs0DrYZ3QVBuZ2R/?=
 =?us-ascii?Q?ccJ0Bs+uEAdRrrXYp0+Ff/lcIhoTTdiHs5bXCD4YjWMLB/x80FOn0uKxGhYC?=
 =?us-ascii?Q?zIPnZ60ek4B/ayemyYGH8y2jHjcQxMEEj/Mtqoq0bda95WPfL3XDGrq97fPd?=
 =?us-ascii?Q?1XoCpEQUshNvr41c24JfGLVK4KVx0IQWYe1n5pY7+7IxVRvzVoBY/1M089Fq?=
 =?us-ascii?Q?DHYUt71flpjHb28iVqCcgbqFq6i2DfvwkXckk7cipdbS6XLcPJh2EjIFwejj?=
 =?us-ascii?Q?Aku51PcpkG1LFqKU/FpiaS9D7OijRvzU+d7uYY77TrMT7gDzfeNAcwYBwyn8?=
 =?us-ascii?Q?O1LcqI2/dpa+n38iDqaqm54Wl4QQuHGvjVNlMQ7o//f29CtLNP4OeEDhh0N9?=
 =?us-ascii?Q?OFzFjIzW+4VH9nEh10iVLihnUs8rtl3s3jxUvBy8QURqo8kiJ0mrEozNkHPW?=
 =?us-ascii?Q?3nBrr2c0vqiboOnTCf3hynzH7QXkgikpW6q3YiB8I0+VEgEBZroLtJ+qsiQp?=
 =?us-ascii?Q?WKqcJDhiZ7PmCrfgqYShLt6c847WsdzUJa9R3g9zNPA2B5Awjy3gr2/Nu/h1?=
 =?us-ascii?Q?NrKuaW87umQ4Q3Lx0aIQPuW/NrgXtXSLxX8Rl2uf1X7EJlt37soaVaJBd1OJ?=
 =?us-ascii?Q?cL1Mz8CRFcK3zXlRTDk323IHeOos1gpgx6CAYbECWJpJv786U47TqoIEa5Zh?=
 =?us-ascii?Q?VZ1uec8KpqeWNDGFJbKj3k0GBPeLUUUpoBe5W4Ac8YU2uqg9G1+6/d3UJraw?=
 =?us-ascii?Q?EPp5KUxqcdSy+mb83Q0uWDV0Wiz9SW+1RPK5Wcp9daRkqHdxG3kI3VzLfT2F?=
 =?us-ascii?Q?9ejLhxZkkV3IEC49H3PmLu1WnIKe5W3UbbzcuyTKAlzmMDbmc7Sgo33CGo/D?=
 =?us-ascii?Q?9yZ+bbzz7RSaJCsDrHAnh8cwarZ/vlxVDze99RM5huJjPQhthnzu8GLGv+04?=
 =?us-ascii?Q?XuLyEc+GMqnYR/kUyg5UlUHH+pi9cTfq5Dn+xQoAhLY82sD4/mk36zqX+2yM?=
 =?us-ascii?Q?6ASAsVMiVmnFDv/rL9DAF/LOShp9pl6xn5t1xrcHGg9mGtEGXwTtZr9HVryT?=
 =?us-ascii?Q?SQl1ctNRfWfSNkDXw2KlcKrq6gLiGSn+zLJQlukj0i14Td8q3CtwMl6aR408?=
 =?us-ascii?Q?GO11exgGuYBYI2LyisXV3tPyLFZna4frRKuLtzvAhRyST8Lp6aeJNcKkYawp?=
 =?us-ascii?Q?JA1dTwtMObr3jq8q3+3frcVltFQZ0NFXSfe19+ZCDmq31xZnj5EYywjL1Hnc?=
 =?us-ascii?Q?I/+NcqGlMDS84V1BPn/dPHA3+KK2JKmg8O3T0OmkMsw13/+X/5ZTX+/9X8qv?=
 =?us-ascii?Q?MZbYrX9zbTeoPT+bm5onLaBvIcMp56nHshw1rtrogRRG6Y8yPBvZ53hlzUiU?=
 =?us-ascii?Q?il/JbVCJ7sJ78Luu+obnNNq/kXu/ZE27olVAYKeDE1t/+UEO6DgHiau3bWVg?=
 =?us-ascii?Q?XiLK3i8tsiahKjhbXV5tQbozVo2SPwA9CwYHXEERqoAT1OqJ/ka3IbnZ2Z1y?=
 =?us-ascii?Q?6qeAAADTAqqol2Gxle1uZ1zVDP4/IdU+abDj0QgkK6z6rrRxPcXTYSvlHHzW?=
 =?us-ascii?Q?TEuxrMbLHitfLVdVN4zHyUTLc4dV2PID8YL+i+mfWSExlhqxJeUS?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c3e65b41-35ff-4765-4aac-08df5c75108f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:36:37.0824
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1wVvIZvIk1/VUKQx82/y04rHggxCzrnGTjEVhLGRD+sYffOuO8S4v3zt1+RelUSsXMXLmZ34TKCW028tD3ab+vFvRiL4eqynhTIcHnEQXXLQyXk7uEVXHvnXY5r3IsCY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB12162

On Thu, Dec 17, 2026 at 09:44:12PM +0300, Sergey Matsievskiy wrote:
> > > > Some case need queue new request as soon as possible, not sure other user
> > > > can tolerant, especial work with some peripheral.
>
> Additionally, for time critical applications, IP would most probably be
> configured with HW SG support, eliminating the need for fast queue times.

HW SG can't resolve this problem, need dynmatic append new request during
dma runnings. Not all engine support that yet. And not all consumer support
queue new request advance.

Frank
