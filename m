Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797472502;
	b=q6C+le+miAVOn1VqpU5WJv6tsp9nG2xSUr7gsM8LG5UFUG/DxXS36DwdlcMPC+Ei5BGj
	 /5h3sHKXVwgJIATiqhV/c+kbgzBqdynCledblmT8C0LP8ZajPdHZ9aUSev+5irqg0wY6i
	 2SRLb/hIF56Vn3zWVjh7vLrgY3v7L+JvBr44/XmBbyaZVXC78X4OjOXGg1fZizy9ir7+m
	 iEeXywm/pPs4bKivAnO2pvLtYWQ2qxDO3a0WYd1vib2zp3lv3esI6a3VuNzy0JUyvgHXD
	 W+wNpWcXZhCbwhCVzNCjCiFlYxR4dIHJZ7gZ0fWDZIdxSjGVSSBGYaRUSBQR7zDUEnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472502;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=LgYdxK5AwiUrX7LvBirrLugc3LP80x3AcaZJDRNsfCI=;
	b=oAVQhrk7BEbGRo6tsL+Gvpl8luDDHKXadHbWeWob/4u9O1xTkZPWfBaUPhy80y/snYZ7
	 T0553YnKLZY2q1ZMwCbrHFVkHj1dISFktzcY9iX0nuJ/OEQ/NRqJC5HngePLtCyMX060f
	 8Z3OQ5nX2dAB6JJeYY67I7RT614Qn6ROgPcauObxexwloHzBg0qaySdR72eOwP51Uh/Iy
	 AkBO21V8AeGtUASWyM7gVjJIbld4S0GpclNr1w5hwuTLV//E49vL6uZzaadtSdS+l5VaL
	 Gf4GEwx40UzfEhwutDBvMWBGHVLjV8X/Ni+pSz0i7tpYs9quKfapdGQjeF8X35k4gkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sCW7v5sJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.50
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010050.outbound.protection.outlook.com [52.101.84.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D086C606A31D;
	Thu, 17 Dec 2026 01:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D086C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sCW7v5sJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dcmGeu6G7AzB4HqWPupzpppOqntP6/K1/6PWw6iOIfPvluYrVdCKR70aKtYN6M/Ptqxb8NNuc10R6cOMaNyHwtTU+nGciXmpPwBNhQa9qki5XvpGyoPE9+haEIBZ5hnFgl13eAWq1i7e/Jk1+inrbTpRjYCC5mFV8rImCmPGsYLOsG8aY65vVZ0CGORhNa/fr3Hz5vodcV/Zbe6oLBpGDeM0kQvLrckAoRGXFLMCZHgyaWfvbnT5GYB6LWWMywLw4zSJsLCToxyvhHyH0g6hIAquNvaHc/Ip1MoI3hl4eWdMCJF2j3622rBRVr6LOg97MDtrPqgfCAtW3by4dZYb1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LgYdxK5AwiUrX7LvBirrLugc3LP80x3AcaZJDRNsfCI=;
 b=etppN6CHXd6ALnzO8HazsJZ/Vjt6aVU3GCqCU4VaI/k1RBfS529chZpaV4MlTIPjbbb2GRN5G7W0P7LS5+3WloYPVivqQKaDU+xIKetHUp6TWcbp8NxFObR+4glLxUO27WTcjt7sQxnrbxExU16OpPjeKTTYFTmc19o94KZISXozH6dzV+UM2ZUFgsxoxeArNsN5pJ8rYx90NxRfA4Kg1sifsVzhUIgnWqYoETiuuB3A+dClevtfyYnuEBhP4yS4EzXEICXOIZHl8uKjcJfJ30dlBr3nW8jW5V8SVtFhvAcVvoe4TR+CIMoXY6z5vW/W/HlDOd9HqHDUpWErOmx1Yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LgYdxK5AwiUrX7LvBirrLugc3LP80x3AcaZJDRNsfCI=;
 b=sCW7v5sJmgOqFfUJ6RRHsQYImf8VP6hvhF1HPgKJ3RXXBmWuNBTzZkXDlt06lqYtC8nwdrT0OJVhxxQ4HULKnQ5faQOrsDp+9QhiHMl256USgXuW98bGGOtYt0RWjSdbNUacOIFXov6tCgGtuAZSLeYN0mf7dVjPsK9FI2A0+cxbxb0JHLbw0y8+7nyM4QROeF4j2xErYg+kFWVGW7CWsrW2GNQXpV8fzyguI3/QMCBWG3yeE5dtSAemPF4hWMACkwJHaIlcrdUYsn2K2NqwyCjjfK7TA5kxnQirsxtPR4b0DxJzWz/J25h8r23vPzT2iRNdMB3xOn9u3mcMU0usfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB11919.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 01:54:58 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 01:54:58 +0000
Date: Wed, 16 Dec 2026 19:54:50 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>, Peng Fan <peng.fan@nxp.com>,
	"open list:DMA GENERIC OFFLOAD ENGINE SUBSYSTEM" <dmaengine@vger.kernel.org>,
	open list <linux-kernel@vger.kernel.org>, imx@lists.linux.dev,
	Frank Li <Frank.Li@nxp.com>, kernel test robot <lkp@intel.com>
Subject: Re: [PATCH 1/1] dmaengine: ppc4xx: fix build error by moving
 ../dmaengine.h include into adma.h
Message-ID: <ayNA6nubTqJTq9zs@SMW015318>
References: <20261216160022.1947312-1-Frank.Li@oss.nxp.com>
 <CAKxU2N9XvuXpxd=-jhyos5cWMhFYY+SZXBKZO3-Aoy9TeYdu9A@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAKxU2N9XvuXpxd=-jhyos5cWMhFYY+SZXBKZO3-Aoy9TeYdu9A@mail.gmail.com>
X-ClientProxiedBy: CPH1EPF00000540.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::64e) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB11919:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2089a675-0305-415a-b509-cf9c36b90a5b
request-id: 88ffa79d-e1c9-4cb2-17ea-08df5be0c11f
X-MS-Office365-Filtering-Correlation-Id: 88ffa79d-e1c9-4cb2-17ea-08df5be0c11f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|19092799006|22082099003|18002099003|10067099003|261028144727099003|261009223027099003|261102123227099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	TTygFzPqTBo/T4WkRy/Z3RfYqDlm1FWnsII0lc6T7P60jtBsRo73bEHrl39AWfyy4rzWyTmcoaj7ZArmsOOF2u8JO56FRUS9xIdNXClOo/CgYYmuVZuBd6DL6FDrLqtbYr5B904gmJ5XdUOx6/k/oPL2NDDZeQy3mv392vzPbmLjBGhTBo/hBntHGORXMLaLC4PW4gp5XKJDV6VVsj9h29jEBxub4XhHb6GkNQdJpjNFz2Zw3EMEISjzWRC1aZGdxBZ+KFWAzh1YX+VcEyXVOfC1XDJSVnlOZF1gV93eblCJT4XNHX8h6oUU4X7i1GsXTx5CnFlgK/jOe8HzCUn8Hbdl9g7UVEJI3Vyy5ERy2PTXZ+bku5i0p4UIxdCODCa1wXOJWpyGRlTWbZ4jaaPyguWaXo1jI1zSFTZLFKRTbToJCKR69u6T5Wz9VOA487sSNSGHkdI5AVwChbN6k2nklQfYD5nf1a4VOIGvXOjOlQprGhDRbrgep1cLUuRkN71D7/Ypk0DAeIHRa5xbfecYDjiXtkLR5N/IFhG8G0V3Tj/GuAiNnKeO18ppK7ksE26DYEYGF5aPHKO/66tCnKvJPGpIvo0BVdSQbM7Kgv9wxkCa08OfJ8mStoW2g8jPEtR+
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(19092799006)(22082099003)(18002099003)(10067099003)(261028144727099003)(261009223027099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZWZYcjZXYjBZREs5cmVycFg2VlpYMlBxVXdZYklVU1BOMDhEalh0Um0xcnhG?=
 =?utf-8?B?MEQ1Y2JoMDhZN3k3Zms3ajFKYXowRE5Sc1RRcnBiVUQyN2d2WmpUVmorRnZB?=
 =?utf-8?B?MlZSbTM4U21CTTBPUnBhbmR1TExvRE51d1M1RlRzcythVFFxZ09nK1FwdWJU?=
 =?utf-8?B?TG1lWTh0bE5tM2Jqb0IxSmpPanl6K3RKV0Rpa3VMWnRXdVZ6S0UxWDlBVis4?=
 =?utf-8?B?aUJwTWVVbkg3eFR1MlFVQ1NHMldES1lpMUJMRjMvdllpZUlaME1KSHUrYmo2?=
 =?utf-8?B?TjZjUlNtVlQwQ2ZOTE1lUmU5eFVDQTRXbkNGejNITWFxZUlUWkdGTDcwS1Ex?=
 =?utf-8?B?cS9TU04xZGNiNU5kV28raWlobzlnUE5YaGdBa0FwYlFBUHVNbkF6NThRc1kv?=
 =?utf-8?B?SXJnUUxpZzJkR0JMQ1ArczVaQi9TeTBYcVgzQVZ4b2JreG5BSEllOWdRaWhy?=
 =?utf-8?B?RkZTRXBwcFFrdlFWeUZKYktDKzd5M0FKRTZQTDkyU2VOME0zbEhQcTNldGd1?=
 =?utf-8?B?UGFRR2RmaUVzVmZHRVpGYlpmNkpObjJ2SDZZR1pkUFhXNFZPVENWNFF2SGVs?=
 =?utf-8?B?Q2lLYlhSQUVuajMzMUFYMUhXK1NBMWRRVUhjVzlIZE8zVkZySDlhdDlsMk4v?=
 =?utf-8?B?NjNTaDc5bENrb2wxWmZjT1NpTG9VcUdkWGhMWFRWMGk0dkNqbmpGVEpHVWhF?=
 =?utf-8?B?WTgxMzFiZkxJaFRGOWVqaXhQTyt5VnZ4L3h6cWszbnExWVhKa1Y0R0xmMU1O?=
 =?utf-8?B?UDg4eG14V1Zpckl5QmtnLzdkWHJWNUpoWkFpTUxnT2RRMEhEeWZSckd5S3Iy?=
 =?utf-8?B?Zlg2bkZWTm9QelRPZkVIZ0Nab2FpVnlxY3dFN2tVRkt4TkVGODNBNnRodWxY?=
 =?utf-8?B?cm83Zm1sSFJBMmpPSDA4K1NtaEtDaWFVK1hWdml1WnVjZmJGRmxUcDlEc2dr?=
 =?utf-8?B?YnJRK3NRaVI4YjdWbEFocVpueWdtVGY0NU9jUHYwVXJUUnB1MzZFZ2M4WjFR?=
 =?utf-8?B?dmc0akJaRFU3d3JXQ09vVjE2NFhaM3dQcUQraitleGgzeWYxSGdmN2l1TGpU?=
 =?utf-8?B?T1pwMkpEZlRlTmxDblB2RjdDV3RPaERzZWtMbjNUc2pYZC9LdjlWWWRjU0s5?=
 =?utf-8?B?eTlld2lJbGlIa2lydlQ2c1JpNVB1M1g5WVJZRTg2L1ZyYlFXOVQzQVU2QlZ3?=
 =?utf-8?B?Z3UwcitUK1doaXloaUF2VG5EZ1ZsNVZCYlFFeXBiUVlUUk96MHZBRVNHcm81?=
 =?utf-8?B?V290Vll6akg5SklvZ0QxeUZvY3pxWmlKanBZcVdEeTdxSTY5TzFNbnE3K0Zn?=
 =?utf-8?B?amVoUzlpVGxWSnQvTVRSSzNkOWxIT1ZhOU4ydVpMZllDdG5mbHpSUU9CZ0Fh?=
 =?utf-8?B?QVJrWUM1aXljQ05qa3NpdkR1NlFyeHlGOEJ5andRMkpkeG91N0trOUlHY1NN?=
 =?utf-8?B?U3REQlZ5bzJqRDlaU2lJbDJxZDYwTWlGR2V1a3YxSUhza3RrTk51clQ1MldJ?=
 =?utf-8?B?UFFkeVZkNXBoRko3MEk5L1I4c015NzBvZGk0WDlJZXdCZG9RcWtDWlZ2NG1z?=
 =?utf-8?B?L0VILzEzN2lRQWF2OGJmK3V3OE9ZYTE3ODBHeUpxcXFZY2RkS1dsZ0xvZVdl?=
 =?utf-8?B?cFhGTXAzZVdjdmxhckpEZkZoMGFiOERDZzFPQzRTVXZwSlNRNURGdC9wTUFm?=
 =?utf-8?B?T0k4WGlzMnhsbDRXUWV6MFR3b2JJaXJaU0c2eVVlQS9mdExTQmhIWDVkZ3M3?=
 =?utf-8?B?M0JqeWIwUkZ6VWY5TFI4aVZvRmxWRnJkdmoxTTBGY2owL3NFckNHVHkvMmsy?=
 =?utf-8?B?djVEUDM1RlNhcEJaU29VT1dOM1N4dWpJV3hpYTZCc1MrZ1VVeHEzVWhBNitI?=
 =?utf-8?B?T3JhWEtKc3ZtSkJNbUZVVlJKSlBDbllzeUFhbktTMVdYNmtoOFhvWTV3NEZi?=
 =?utf-8?B?YlRqMy9CMDllVFp2bUcwSFRsdWVYaHZqSlRFSUc5OHlmd256QVVnMW4zZG0r?=
 =?utf-8?B?T3F0c1ZNa0UzdEc1Nk8wSkp2dUVkWUtGTjgwb250VjNoZXU5MklwSlZLakZR?=
 =?utf-8?B?RFI3cFFPUU9KZDBaaGZiOXoydEJLQW9PdktxS1MvQm91QVRZWE9RaEVJdVVD?=
 =?utf-8?B?dWMzMVAzZU5TZTc2ZThhZStlNjVhdWZEQVdJaW1ORW4wMTRqb01YMzRWemhF?=
 =?utf-8?B?MWUzQkdGaWpjNEVVRUVHR1puSVMzY2tzNEdJZk5Fem5SRjA1bGdIRjBLTzhm?=
 =?utf-8?B?WS9hdUZWK2lVc0lkSG02MzdYMTFnZXJpamJuOFZOMXR4Y1llUjB4c2g5ODhl?=
 =?utf-8?B?bGcxOGNVYkh1aGJNa01aa1B2bXUrc3plSFhScmJxenJYeHNiNHVRYmU2NXg0?=
 =?utf-8?Q?MUJ8a5xZvaI0epHPltiwkODIPlThGayMPG9W8?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 88ffa79d-e1c9-4cb2-17ea-08df5be0c11f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 01:54:58.4465
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p67iieNFiCdLp7c2oRNbV9TGcWgUOb8JLABNawU8qJseA/cojnWFaKlzITnjXls6Rpq6HWz1B5+IKLybXxTeH86gZn5zrOdQ2u+ZFShe2M6LXeQbaRbM0eH3OaZmqM9+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11919

On Wed, Dec 16, 2026 at 02:37:26PM -0800, Rosen Penev wrote:
> On Wed, Dec 16, 2026 at 8:00 AM <Frank.Li@oss.nxp.com> wrote:
> >
> > From: Frank Li <Frank.Li@nxp.com>
> >
> > The local header adma.h uses internal dmaengine data structures, so it
> > needs to include ../dmaengine.h itself.
> >
> > Reported-by: kernel test robot <lkp@intel.com>
> > Closes: https://lore.kernel.org/oe-kbuild-all/20261216060804.13VrDEkO-lkp@intel.com/
> > Signed-off-by: Frank Li <Frank.Li@nxp.com>
> > ---
> > Sorry, I missed this problem. It was probably caused by a missing local
> > patch on my side.
> >
> > Vinod:
> >         please move this patch before or squash into the below patches
> >
> > commit e41543a4c5c7f3bd7877c46890f3677a3ae6ded8
> > Author: Frank Li <Frank.Li@nxp.com>
> > Date:   Thu Oct 15 11:56:14 2026 -0400
> >
> >     dmaengine: ppc4xx: adma: remove unused async_tx.h include
> > ---
> >  drivers/dma/ppc4xx/adma.c | 2 +-
> >  drivers/dma/ppc4xx/adma.h | 1 +
> >  2 files changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/dma/ppc4xx/adma.c b/drivers/dma/ppc4xx/adma.c
> > index 3a7350bed1f1d..87252c887c087 100644
> > --- a/drivers/dma/ppc4xx/adma.c
> > +++ b/drivers/dma/ppc4xx/adma.c
> > @@ -30,8 +30,8 @@
> >  #include <linux/platform_device.h>
> >  #include <asm/dcr.h>
> >  #include <asm/dcr-regs.h>
> > +
> >  #include "adma.h"
> > -#include "../dmaengine.h"
> >
> >  enum ppc_adma_init_code {
> >         PPC_ADMA_INIT_OK = 0,
> > diff --git a/drivers/dma/ppc4xx/adma.h b/drivers/dma/ppc4xx/adma.h
> > index f8a5d7c1fb400..c21b3d138ea0d 100644
> > --- a/drivers/dma/ppc4xx/adma.h
> > +++ b/drivers/dma/ppc4xx/adma.h
> > @@ -11,6 +11,7 @@
> >  #include <linux/types.h>
> >  #include "dma.h"
> >  #include "xor.h"
> > +#include "../dmaengine.h"
> #include <linux/dmaengine.h> is enough it seems.

No, we plan to split provider and consumer header. linux/dmaengine.h will
be used for consumer only.

All dmaengine driver should include drivers/dma/dmaengine.h.

Frank

> >
> >  #define to_ppc440spe_adma_chan(chan) \
> >                 container_of(chan, struct ppc440spe_adma_chan, common)
> > --
> > 2.43.0
> >
