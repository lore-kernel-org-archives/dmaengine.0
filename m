Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796332247;
	b=xhXpBSamCKh+sGZU1bPkKlD5qZKjZIBvUXmp/SNMnipfK+v8mA6ooWxK55JYXqgdECSR
	 S3aPZf0cU/Pf1p9q/uUjWJEsjmpn6BL43ErbiA4mU5xBu1FWrZTaZ7djM23iRxNLmWm57
	 sjdX9kA3GKNR5hs+j6iiCbSoFrDf27ILxr5IBVB/qQkf/XZlHn9S6iqCC1BvyL/4FH4TV
	 dhryR8FQxF3n8lWR3QoLlL648rFlaQDIHGu9gBTZ8R8kF+rNuTec0W+16nZ2W/s/n4EuJ
	 OOyCWozq74OXVlD5t5Tk/5ArMp40fxVGkDIDYOX+lAmJjqtq/bq4/go04ynL2F9bPLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332247;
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
	bh=4TznY1V4X3Cp9sIwsf5fOsoESJ8ogflxH8Z8haR7SvA=;
	b=T4CigPSufpyvSTfE6wU5JnSARDQRdbPu0+gzo+SubIyQTKlMHaWXNs9TFJ4E8ylXteq0
	 ZKRWoVAbEn+bhu+s9rg/5eElpylNc2dlkY30oYSjb2A0BBFt1Yvj6orioIhXuk2bxKYAs
	 CC7cTW5oEmKPDTT14OqEe4rQvsPlA6AGA7j15MPgQPQKa786hqNn7xbM/f3lFd7PRgCgb
	 HdwpxKOhQPSINelDrSap6hyfBYugKr4WKG4PKGfwqxdaZKxL+h6asX1l7byI9t6x6Eiv7
	 AKdzggSnlQEmL2YhJqFw5xv79zLQY6xjwM23Phd4sucSFnneGygGm1DB1k0KED1NkzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=j3eV7rw8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.35
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013035.outbound.protection.outlook.com [52.101.83.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B16606A322;
	Thu,  3 Dec 2026 21:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B16606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=j3eV7rw8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oYiP/xWZ+Xf1dIMUL3aH2it0c+pUL5rQFX40OkwvfpM00YMQ/VH64agaCr4qpkOpFLiDvHNt+fuaAaMANYqWWJOmJnYvFGiwyRRQGTb68QvGCJ0YcfIh7MJXDLxge8lXYNCfjXFHcBmz7N0l2oTXQM2hgyAbSCB820lF/gdDv4Ekgtg8+VhrQeLxa7UwpCv1BN4T4nLgIfKe+FIZauQMnos7RR61Iyb8Bnd6RSCIbOMmyhQdXRFbQjYxEsRl+T5zG/vjSIpu4WckIP5BZ+CMZxBMXEhGcb/YDiT8I2HXXgi+DtHnnlkvarJcDhfLGb86vlO01Vkjz/n3r4bG0EVcAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4TznY1V4X3Cp9sIwsf5fOsoESJ8ogflxH8Z8haR7SvA=;
 b=kGURbB1kP2l+I7/ZQDmp0amlb1lDhE5r9OeKrrkRyDnNziyAh6Fg2fNBQ52DC/O/D+BZObqwKQ+sS1m444Oksgq4qMuO2Y50vVS/27x+f8XT2vfsUjBsJnXssrSorLnQTk5Ruw+sQ4XRNV+KRQcTac41ILsAX3Kcnh/KMKvTmyp5pbSDBR9j992XcgMfcUhmgz2DKAupfmUG2rOoKurgsNHClTfuTT6DTprQW9xtnoC1jLHSLRlr38sezjhpGS4T54mWnq+/UeLtJOOIwKIElaGpZVUHr5EAEK6HLS9SHKu4f+D+jSPOESOXCjp7ltztt9kvLJZd4iuYbPz+zk6/Qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4TznY1V4X3Cp9sIwsf5fOsoESJ8ogflxH8Z8haR7SvA=;
 b=j3eV7rw8EIGM6cIB65OUGnYYeV781z1ew+I2BhlC9l56suGAtB/EXA0Ru4Amu/owke1P7wpSk6FaQ7xZ8+eOnmUq2CMZLDb6JNRNe107fT35DFI8by9xywdd+gX0++eCxssFXposVToGkQE7jSxw7qEjjjp/iigID6S5qdY4cZJEks4XYe0klin6DPAaBil0P7Xy3WXToalyNjXJVrMFhePQJsajMsPXyjFwtOipVseoTLDoamtRpy5WrE4+vnRfeAQap2kXZv53GDfF2ttW2Tq2vSX+VkXlXjjjKUiKixBF04uItbRjaBADOTTPuccp6Utgzm7wMy3WFPyYpNhRNQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MIYPR04MB12574.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 3 Dec
 2026 21:10:43 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 21:10:43 +0000
Date: Thu, 3 Dec 2026 15:10:33 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Nickolay Goppen <setotau@mainlining.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, dmaengine@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Sireesh Kodali <sireeshkodali1@gmail.com>
Subject: Re: [PATCH 2/3] dmaengine: Add support for immediate commands in the
 client API
Message-ID: <axHayZXTVC3t1yxr@SMW015318>
References: <20261115-qcom-bam-dma-immediate-v1-0-9a0df4ca3be1@mainlining.org>
 <20261115-qcom-bam-dma-immediate-v1-2-9a0df4ca3be1@mainlining.org>
 <av4Eis87C7QBxkd4@SMW015318>
 <1f72ee6d-a525-4df3-a37c-a4f0c3b7b6cb@mainlining.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1f72ee6d-a525-4df3-a37c-a4f0c3b7b6cb@mainlining.org>
X-ClientProxiedBy: PH8P221CA0028.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:2d8::28) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MIYPR04MB12574:EE_
X-MS-PublicTrafficType: Email
client-request-id: c89fb245-8db2-4807-bff4-3b696fb4296b
request-id: a259e6c3-0995-4034-9bfa-08df5181e404
X-MS-Office365-Filtering-Correlation-Id: a259e6c3-0995-4034-9bfa-08df5181e404
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|376014|7416014|23010399003|4143699003|18002099003|22082099003|3023799007|261009223027099003|261021135927099003|56012099006|261022105027099003|11063799006|10067099003|261026121527099003|261022113327099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	yK+hB4zitsBlQTZY5giDsjJ1gvS9h7JjdTtkwfbXQskq1f02lQmsKeinB/sNI1C4DjyieFV4OSc86gr1/sBzZwY+a87dETDv+G9TW0hDG+usU0hKLqQD9WjQDrUXR8fy8OjJQdZFfSsQwkWycZvrl/9licbRWnu3bmw+RNr1V9Heu4+1jkSIqN5sERcqBKphxMDhFtd8LnhIn2yG36v8DoKtVnywxtZmspwwwbwkVFGL9DO9/43+aO0EWvOKMHZfPUaUQQ38LF7uZ/+9KXla3rzWllNBvLEZhP8vP9IEJjNi6orIpNKhAcjQWIYVqaMgTwu8tYn1WcN7fp9JEFucZxFZbP6s1A2Sv/KqpAri4MvaARbGDr3pRzILAwGIK5Bsoj9pYsZmrL+2SDtrJV8OLKS397Z1GthtQ8ggkMf+c7O0Dtis/GeZcj3RWhf//UKQz6sqBhKM9wFeWUPxv5kRgNUQ+TASw2Ii4lI/9H2WcxE4WBRRacF+4iuCwHM+6gv1PFKWq5OqJhmQZt1dV0kYDsu0Anz8Kg9J+9VLDcfxOBGVSr34wx3x4jj2VxyAVSSm8pAcG4qm108YVgQmuCH/EnTVFQl5qVjh7mdqrQAmaqN4lcJvR/1olktJAk09YRR1ZnkwUdMbEtku3SFdjj9J3pBvQ6bEnLCOqdaEaK7fgyI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(376014)(7416014)(23010399003)(4143699003)(18002099003)(22082099003)(3023799007)(261009223027099003)(261021135927099003)(56012099006)(261022105027099003)(11063799006)(10067099003)(261026121527099003)(261022113327099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a1NSS2k2TmswTE8rRXF5NlRZRGIvb2xjaTVZVG1QZlRQS0RFbGhXa3M4R3FC?=
 =?utf-8?B?eDUzTjUwRC9WTFFwRDVwRG91TWZ0dTZGVjYwc0JIN2VteTFaOTFxcmh5Q2xU?=
 =?utf-8?B?dzFlVGozN2dua0FCY2JpUkY4ZUhIa0pWa2Ywc1NPZkFFNk1LaEVkRkc2c2xw?=
 =?utf-8?B?dGk2bmVLajZPSC9CU25YNmZSbmJtQ3gyZmhBbjhxdlNPY05IdzY2cGtjZ1Na?=
 =?utf-8?B?WW1lQzZBU0xickliQ1M4UHR1b1pPanBSa3hwRmdlWDRqcjV0a2c4MWM2SDVi?=
 =?utf-8?B?QnMvWkUySWNJZWpBRHcvZUJzVHhnK3lUY3J5WUExaW9FTE1vdGdFaDBkUWN6?=
 =?utf-8?B?RUlWRHc5dHk4VzJsYmhJMHE0eXE3NXVhZ29wcnNTaVlvbnNUT0ErV1EwNFlz?=
 =?utf-8?B?OE9uU3EwdlZGV0JzclBYVTRiNGx1SFBwc0lCZFlGTjlyL05VVXphNWErZFlD?=
 =?utf-8?B?TllGVnFyQ3VDYzN2Q1JUejlrU1FycEVxRndITFVXbG5SR2FJRU0wV3U4cnlL?=
 =?utf-8?B?UHBLeTVKS2pBR1NyMndLZFdWSGdRbXdEK3FSZzUxNFNMOERtVUZVMUtVRUJ4?=
 =?utf-8?B?VERHR1JNVXZmWkRMT3U1Vk1CS1NXenpZZlR5WFVybHF2bHdWQVVrZ2RRNi9i?=
 =?utf-8?B?cmREOEdFbUhDa3BwZXpHWFpybVN5Wml2NDk0R3VKYVhYdGJoUmpRL096dlBq?=
 =?utf-8?B?eUNRdEIvWVJpOGhWUXpnVkdTWkIwS1diTnQxOXFDRkNjMjhPVU9WM202TXN6?=
 =?utf-8?B?a25SUUdlSEZ0Tmp4OXpKWGJvaTN3UmQwU25MSEZCeVlSOHgyT2JjZit1dUhR?=
 =?utf-8?B?ekZPODZyLy84VjlqVmloSDhXV2JrRktEak1LaDlrT1hMWWxEQkxDZGV2UEY3?=
 =?utf-8?B?ZTVJSElGTjBQeEJrd0dNdkwwMFp1SWZIamd2eWZNVVloeVdTZkFQOXVMUzdY?=
 =?utf-8?B?Sis1VC9LQ2gxMTl2VkVBMXA4VzJVMTg4YnU0aTR0YkFUTDF3TE1DbGNMV1Ry?=
 =?utf-8?B?dUZ6OGpLU3NFaytlaWtXYkFGMkdSeXZQWEMrOWdUTE02TVFVdXJDOS96bkdY?=
 =?utf-8?B?MXRSUFJCTmRwNGVOekxYRWFHWG16WHNZeDdKWTBpdngwY1J1Q1FlSWVCaWZS?=
 =?utf-8?B?L2NkczRKczJhMnNFWitVWGg3dnk0MVdpVG50RmNQa3FzOFpvWHAxdlRVMFA3?=
 =?utf-8?B?N2NLQ2xLeitSOFdQVXdYZERYb1dOMFlXNi9DVW83c25Yb1c0U09WTHUxSVpY?=
 =?utf-8?B?bldISUk5bXJWUWg2NEFjSUxPeVNOVWNqVHhWb0ZZTkVweDhiU0luZXo4aHBn?=
 =?utf-8?B?RDlUb1NUYU1ESnR2SncvKzJxa09NRWVhU0Y3SW5ZTW5oY3FOWlMxOC9kbUR2?=
 =?utf-8?B?YWJLamdFTDkvUU5kbCtVWUNITWZhSldWWFIvS090TkFVYUlDU1EvWmZCSmdv?=
 =?utf-8?B?TmtsekMwNGx5eE5QRTE1TlljMzQ5TFZQbjdRdnV3STJZdXlGcEhzZzIxaGlu?=
 =?utf-8?B?MWJDZVd5VFBadzJNSm50bmZYV1dNckJObVFyRmpXK3h1eUFPR29FckxEdzh5?=
 =?utf-8?B?QzBHbzVBK2ErV2ZZOWRXZ3dwaGphVzFnVXBObDRaZmRNQjdLbTFEdVFGQ0sv?=
 =?utf-8?B?M3pmckxTcVpaZHBGL1hsRjRLb2dXT0p3ZFd6YlJ3MzhXMVlKZFNLcXZZT1Z1?=
 =?utf-8?B?MWFwa2ZPYUxkSmZHVUlQQU1ENDA2T2JyUkNSeHUzS0RhbjNjZFljVlkyS2pK?=
 =?utf-8?B?RkxsQmdUb1VkUFBKa01qUXcyYVhoRnRnejFZWFIvTjN3N2FqZ3FoQUV0UlhS?=
 =?utf-8?B?dnptZG55WlpDMG04dXhCWHlsSlNTbS8wNEY1VFJtd2ZZaXljckRVazZpQ2d0?=
 =?utf-8?B?dVQzWkJadFVDTFFOd0R3L0hlOVBnMkM1Ky9JeElDZ2p1azB1aUxmMVNOaDhx?=
 =?utf-8?B?MGFUa2xhUW5ROFg4SmVLVUhuS2d4a1pLNVdNSG9wTDdyVExiSFB6YUR6UUNW?=
 =?utf-8?B?V3U3eVlKSDlhN2N0REtncXVrSi9zVmJVZy9ZVWhnbzE4R25HUFJDRXNBbkxK?=
 =?utf-8?B?VDNPUTlTTnZtd25NV1dzeUtYRU1wQjk1QU1peVBvMXNyd01MSFFma1A5QW0z?=
 =?utf-8?B?bmVvZCtCUnB1ZnVieFVPeHh1M1VlbncxbWJRazBEcWZuYlhFd1lqUXNLRllF?=
 =?utf-8?B?VTBYd2tRVTByeFYxS2ovSnhyYmg4aDc0NmtBTmsvL3h2eDcwZVVCMTZNdi9B?=
 =?utf-8?B?QndPYXpSOFhXb2dGdHlOQTVzOTI1Q09xZmVyOXFZelIyV1hHcWFhUmZPbkli?=
 =?utf-8?B?UExJNnh0amhUdlNoenJMblZEeWlWZEJWWmp5dTRiRTRTMjdiRDQ4ZXNrSlRV?=
 =?utf-8?Q?/Z2jaJwwBXICr/cX6AsdlchHT5pMbYPG/+kNg?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a259e6c3-0995-4034-9bfa-08df5181e404
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:10:43.0225
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Wd7R5AMHmeGaFkmDs2i1sJpv6XSptFph/nX1dBUfuQ5QI3yLZTN79rc0heAJX9BDvbnXPBeB9Io7C9TPSn4VrqkrYLh0SEgMzIaoFYDR+oagpmvByAX/KFtFBHFXg0my
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MIYPR04MB12574

On Wed, Nov 18, 2026 at 11:20:32PM +0300, Nickolay Goppen wrote:
>
> 18.11.2026 23:03, Frank Li пишет:
> > On Sun, Nov 15, 2026 at 05:02:44PM +0300, Nickolay Goppen wrote:
> > > [You don't often get email from setotau@mainlining.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> > >
> > > From: Sireesh Kodali <sireeshkodali1@gmail.com>
> > >
> > > Immediate commands are needed by the IPA network driver, so that it can
> > > send commands via BAM to the IPA microcontroller.
> > >
> > > Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> > > Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> > > ---
> > >   include/linux/dmaengine.h | 4 ++++
> > >   1 file changed, 4 insertions(+)
> > >
> > > diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
> > > index 805668fbe437..56c49254ed04 100644
> > > --- a/include/linux/dmaengine.h
> > > +++ b/include/linux/dmaengine.h
> > > @@ -200,6 +200,9 @@ struct dma_vec {
> > >    *  transaction is marked with DMA_PREP_REPEAT will cause the new transaction
> > >    *  to never be processed and stay in the issued queue forever. The flag is
> > >    *  ignored if the previous transaction is not a repeated transaction.
> > > + *  @DMA_PREP_IMM_CMD: tell the driver that the data passed to the DMA API is
> > > + *  immediate command data and the descriptor should be in a different format
> > > + *  from the normal data and descriptor
> > does dmaengine_desc_attach_metadata() work for your case?
> Sorry, I don't get your question. Can you explain?
> > Frank
> >
> > >    */
> > >   enum dma_ctrl_flags {
> > >          DMA_PREP_INTERRUPT = (1 << 0),
> > > @@ -212,6 +215,7 @@ enum dma_ctrl_flags {
> > >          DMA_PREP_CMD = (1 << 7),
> > >          DMA_PREP_REPEAT = (1 << 8),
> > >          DMA_PREP_LOAD_EOT = (1 << 9),
> > > +       DMA_PREP_IMM_CMD = (1 << 10),

I don't like DMA_PREP_CMD and DMA_PREP_IMM_CMD, which only one qcom user

Need more generic method to do these control words, like cover mxs-dma.c, or
other.

Frank

> > >   };
> > >
> > >   /**
> > >
> > > --
> > > 2.56.1
>
> --
> Best regards,
> Nickolay
