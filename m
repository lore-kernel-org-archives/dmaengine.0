Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345386;
	b=G4X5cg1NMOqjkXXQbYW8aFUFwO0kbfSM8XpVEb2dRZRIeYTCsBSXIuN4mCeYtH13NuYK
	 qEpuXqHUBD3JstD2CnyJtldaQcgnKeSVUGnU8muW274YoRG4jwgoWBxK56prGI+5jlgIx
	 rYxJFOYhbltrchyn/s4ECsxM+qhiZmOb6ABFEKqPdXY2wA41rBSLzOBoNYk7JZGBO+v8V
	 qpWPzfNoWw939BOI9wjeTcq5sfhkXzvm290kJfs4C1UBxUWtMQu9BKr/C+gwjs7Jgpj10
	 UkRVAyifDQWpRg9Kggh5tD6bgjA6QD3ZPbvaQvq3HgCeLhA2z3cJSpKYGZfLqwYEoXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345386;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=Nf31iyjnKtQSWbD57/RS4zDJcyWEDzwkxWtoAKui5Vs=;
	b=PrbrFJIHjveQBCrKO4OxXw/jc5U9axvdIJ5KjFc6cMdhKEHt/duqwS9qbKyZ6y9s8gtn
	 4e4dunzFcDMspAuS0OwdYF35xKzFo/4MzOsdQe0oqYdEg+1yRiZU5gBvU+Fsj/qbhSLcF
	 K0whbTCpjxRynI3VclqpCP5vXVoFVQLRAs9NdUyVLZk98FZcWqakWYQJHw0MW4NIDU+wi
	 bZl9LXVqXZ8DbmSM5ZPI0vS2e96qishMZsjeSGCHGcquf4Hm3KUG2uMBA6Q8WZE/BDEHl
	 k4Ta8KD2+xUTV6+gRjuV3uEx+XaguFa+BAnY+Oo+u0+DEhmj5lupNvCul6AJD0CtG2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KI5V9XbL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.40
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013040.outbound.protection.outlook.com [52.101.83.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D886606A69A;
	Tue, 15 Dec 2026 14:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D886606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KI5V9XbL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wtMXaE7CcvJ/0nVUqnp2O089a071qi9n1nh7nNnOVO+kkhm2fOUzDhK6PYoYuNVqo1Ux4+i6wExHkGfLcrRes5pAJka3+0nmQ2JGnzesBLA/5A7ULMyqwBB2EI2bhX61zsF5KXqH5dhz55Mr4PJV/c7N35a40D737RAGaOt/RZDNEWTZCZsHM7GWFl88mFT6KkqlBWmrvSV1EpBhMkrLy79NhQBSN3E0PaFGNcGxO8LVIFm7tPCwsU8T/vPKvFVSmB4HL6K9dMCoRhu//Tt8MrPQQSb/g6uIzIZECyZEEaoePGnKktt1gAhDvioU8UT+rk6Mu0/59JxTBYb23X6Kzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nf31iyjnKtQSWbD57/RS4zDJcyWEDzwkxWtoAKui5Vs=;
 b=nZ8G5NMOFGc3jgJYX2FgBZlo6GUZyAJMy3zkoYScC84vtieZ7fBxB0xeMWSPIKNodWkDepjf6sSnwjLmA3v0Zas5QYdjQCi8yJfkMGYBbvmeekdQ5oJeLPXTS0aHX5INccH78LeG75QdCg2Tkz6YVcN8LvMPmPFQS6rhfYTOJoZPFV5j0est/TzTBV3MlkS+1Wq/64GEQIfMVAwZvRCJp16Bun9Th4kyJ0YPpu5zM3t102ovMIYZrtOTyROpKhJ8qdUNQA9TRYnLNjhb3Q0g1dE+rV2Yu3GHusTLMFGiB9mfgrhT5e05ua3qlC8rAArpYKHLpDXiGniBJkuHJ5cFbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nf31iyjnKtQSWbD57/RS4zDJcyWEDzwkxWtoAKui5Vs=;
 b=KI5V9XbLyWob77cA2RYzSN8fnuy38zMU2WXlbqklFsCwrW+bHB0E+o0wCgP3G6HF9lG8Lnzc2c38IAVTC+u1fLH4R1n3rYWJmTywWbTzOBv61BJDljKDLP7mPspmyfWNR8jBjmxly3ydkZm/drnpubbOMggttTxG+wvvAkB8498tn1M2gDfsWROO3RnPT8mIpbV7xNnXrEvdxPjHvu8jT+0xmPxJRsU5wzpQ3fhUCKAdfO5M16wO+Ys7OQL7ApPmjrukRwpnP0ckcBh+QPWnaln14oAnT4YsdFIbxr/Z+kdW1lVIjB/ruk4mwVjSCq6i8PhAgb8u2gbj+aY/vo6VjA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB10746.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 14:36:20 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 14:36:20 +0000
From: Frank.Li@oss.nxp.com
Date: Tue, 15 Dec 2026 09:35:51 -0500
Subject: [PATCH v2 3/3] ASoC: sprd: use dmaengine_prep_slave_sg_context()
 instead of device_prep_slave_sg()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-rio_sg-v2-3-2cc66784028b@nxp.com>
References: <20261215-rio_sg-v2-0-2cc66784028b@nxp.com>
In-Reply-To: <20261215-rio_sg-v2-0-2cc66784028b@nxp.com>
To: Matt Porter <mporter@kernel.crashing.org>, 
 Alexandre Bounine <alex.bou9@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, 
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Michal Simek <michal.simek@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>
Cc: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org, 
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sound@vger.kernel.org, imx@lists.linux.dev, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345356; l=2145;
 i=Frank.Li@nxp.com; s=20240130; h=from:subject:message-id;
 bh=+boweOUJ8W8kWADyvS5tt7PU/N5DF3ryqOg23JXifyU=;
 b=zt1S2cCeOjlHQb5x1U9wuOsIBZttknUjN+fTCx+WwVHnY4rVk6UhkhPuLJ+t02pg9HjP15h91
 yAaqeNkRhRjDabjhKIWJR1ryBYlxHMQUjCvZkw8VboImCyfqoCoF3ji
X-Developer-Key: i=Frank.Li@nxp.com; a=ed25519;
 pk=I0L1sDUfPxpAkRvPKy7MdauTuSENRq+DnA+G4qcS94Q=
X-ClientProxiedBy: PH1PEPF000132E7.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:518:1::27) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB10746:EE_
X-MS-PublicTrafficType: Email
client-request-id: 73541800-21be-448b-8865-2536cc664640
request-id: 4e8586fc-f2bc-4705-2803-08df5ab8c935
X-MS-Office365-Filtering-Correlation-Id: 4e8586fc-f2bc-4705-2803-08df5ab8c935
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|7416014|1800799024|376014|18002099003|22082099003|921020|261022105027099003|261021123027099003|10067099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	uY+ZAS+1sKVjFHz1Qqa3jbAxb0zCa6GEJmMeRrTZQMyZY0FL82FmQFDylmndcrtpH15/L40dfVWvJGF+3il8QUcPB4obxk/nAeMlzhjXttbFiW8kwgBGlLJQIhIEGSCVnwTrQyXGY1kNV43TAR+qqiC/npESb+9JWIg9XCpmpPRDBYWarEcrL3yMcu4Y40Q8hBYmHyrdWaa4YnGSmTcM39DL74T4T1eR0oJQAgHHy67ckdyjjmuK82PSmhslD09hUqdmXllcm3RzdOsoSTOQ7RJD6WHYEr59B4BjVMoC2XFUDL/QwJ2B6mlTGKj4nEK4GIjpcGlqspM6lt1ud1ddv/sgiIA0rs7uR+Q5eK8wSPAJ7NCgNlGo8Ea++Jtg/hrG5l7c16gOrWiw899BTYJrir/Cg4cQWnvQLjvH7VxyYp9BP+tlhbD8ebM7D1M2dE1LQmPnqEAu78OUOTD5kH9E+pGWxVFI+HiEArvi0O+uegA2btPhJTR9nbwc8cfe2sWfZxbL8SHaadmuEgNndqa8+rAZZHz7uDYp9DLoz5BguIxj1ov/OgbNr93UwLRe17TbJBjcnSYxUwMP5OTf2beKn9mr6/4ikVFaVqEf/yPNVtIUrio39ZKEZ8U9HS0ohkFpREw8xIVfrXrLdtTysjW6La7I4yjJ7A/0cvMBIG6xmoGNX7rm2stVSqRRYYUNmL1zuWdt8+7YXbN/W97CdTRFyQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(7416014)(1800799024)(376014)(18002099003)(22082099003)(921020)(261022105027099003)(261021123027099003)(10067099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bTVVdFhFWHgyVjZwK3I2RjZsM0VRS00zT25hUmJWR3NzOGsvMzQyb2tEWmJT?=
 =?utf-8?B?VkhZNHBqQ0hjZDZXNnE3WnpGeGVFalVhKzc3SVpUYjcrV1dETWcwV2lKRDZF?=
 =?utf-8?B?Nnp6R3NvV2g4dTVIV2syYTd3UlE3YTJBUGw0WUhWdUJ5Q3VuSjFQVHFWTlVR?=
 =?utf-8?B?S0l4WTZVdWlBRWdpNjhuRWtjb1lNOXhzTndiNXJ5aVk5TjFseTNPak91YnJy?=
 =?utf-8?B?SmY1NUg0bVZ5OWhqbGlyNVNSbERQOStiT2lnQ3pjVmxvS0IvYi9RU0pUREhW?=
 =?utf-8?B?T291TjhlaW9pM3NMbFpwWVJTNmpJZDVVa3AvQVl1Nmg2bEVOK0FBMnVKS3FW?=
 =?utf-8?B?ek54N1VBcG5YLzgvZHdwN3M2QitZcFJFQk53NUQ4RDFTSzMzMjJrYVZFK090?=
 =?utf-8?B?R2tZU3RUdGxLSFdUU0RRWFY0eGRtUDZUMk5VcXN2TkZpL3g0TjJWbGZ0dndm?=
 =?utf-8?B?eDFLeHAwaTdCdkJXZ3dWQk5wdC9mbGpnNXYxdCs3YjZrTWNBcktjb2FwQ1JG?=
 =?utf-8?B?N0dnYWt0UG00K0s1QnhoR3BSTUIzdlY2TG9IdGRRSDBCWG5VZ2ZsMUZlYTlQ?=
 =?utf-8?B?amYvNzZJSGhFS0RkbnRPNGtIamNUMU9VeGtSOWdDUm83blhoRnVEZGZnd3Nn?=
 =?utf-8?B?bG9kd1RiUTduRTgxelBYNlBIdlZ6Q3dwLzZGQ2xpQW9rLzhWVXRUcVhCdzBB?=
 =?utf-8?B?djd1YW1MK2tERDBHcWhmWU5rYlRaMHdJVTFoQ3J6QkJHelJIYStkT3NUSFds?=
 =?utf-8?B?L3FwMVNzdndmdmhCNjVaQ3hEamYweFFhYURJNkFLckkzdG9lMm5DWE45Y3BB?=
 =?utf-8?B?V0VMQVhuZVRUVHY4L1M2R2VPZjZPUHRScXBhV0N0ajRvbWxndHRXZXRvZHFG?=
 =?utf-8?B?aFg0dnB6ZExnSXR0L1BuT0RHNVN3ZlpnRG9MYStMU3h0dGgvNHpkeTZvMWxo?=
 =?utf-8?B?SHBkd1RSTEFXZmw4TlExTFdFNEVIYWE1V0VGazNYMjVlb0RwNU1lbUs1M0Nv?=
 =?utf-8?B?aGpUL2pjZGtRaWxkUUlhWlJjQm9mUEQ3dkxqS2VLL2YwRE1nbXBXNDhCeTVU?=
 =?utf-8?B?amxGdzgwaU5NdGMyRVZMZmJhWnJUTUt2eldzbGtvblIyRTBGdUNBWGUvY05K?=
 =?utf-8?B?SUVady9YN3RHNC80cjhOb3dyWWlDeFlId21tMkJJQkVFNjYwd25uc2h2TThw?=
 =?utf-8?B?YlcvaHcrWkdpeEIrb2thSWMvZGQ1dGFTcktIRE1LeG9TMlNmSjJ3bk9Nam1E?=
 =?utf-8?B?ai9ISmNMWHlud3d5RTc5NGhsUzdMK1BObGU1cTFnWjVGazJrM1VOZWpEbGFP?=
 =?utf-8?B?MjRhYUc3czlGNWRYOEc4bGpTZTVQUTlVRFo3VGl5VUQxV1ZZbzFQdWkrczRL?=
 =?utf-8?B?dG5odTVZSVhQbFZxajJwQ21KNWF0NXVVS0xUL0JEUjBXR2lXbnlRd2tBUjhQ?=
 =?utf-8?B?LzJDeXFBOTNPUW1FUndXaVM4Z3gvcjBwQlpPUjBHOCtwUnVBSHF3a3ZMK1My?=
 =?utf-8?B?TVRDUjNDc2JVa3FIbjhiMmw4UkFJRnBkNjlaN2xTMElUMGZ2M2RFSGh2MmM2?=
 =?utf-8?B?Ty9UT1NBS3QwSU9BZjlNVUFFVDl6aUNkRWJQVVhOK3RrbWNuTjg0bzdjcGNE?=
 =?utf-8?B?dEtFekF0OVFyWHFJYlNFdWJrTFpyQVlYbTIvWURWN01oT1ZodXAwYnkrc3hR?=
 =?utf-8?B?WWQ5ekhFRHFIVlpGRmJqN0d5RzJrY2NRTFBwZENFbis0eDUzaG45YjVZanJ4?=
 =?utf-8?B?a1hhay9NVmhjRXNPbnhxd1oySkRha1V4ZmVMd2FwUUlweDBCWk9TU01MVTRm?=
 =?utf-8?B?Rm54eGwvT2tHYVVsZ1M1NGdkT2pFS3p2TVRrWEh0VWhsQlNUNE0wM3V1cGhF?=
 =?utf-8?B?c3hRUGpGTWNLMnRBR0M0Z2pkd05TY204b043MVdvVHNRMERJWWl5WjlVMk96?=
 =?utf-8?B?NTdGd3plMjNsdUE4L2tES2RvbGNROHZRNlNUSWcrdlYySlhqZW9VQW1wdEw3?=
 =?utf-8?B?ejVDamlQbkJBellmWWc5K1pDaWU0RnEzSnUrUmxOWjZwS3U3eFZMMUtzc3px?=
 =?utf-8?B?TmM4djlPZkNmUFphUGlQNDJJVW9vTXhYNGFwazMwcmpyWFVNSzZZTmdXZlJB?=
 =?utf-8?B?ZS9rQzZBQmREQkJIVlVBR3JPL3JXTjNmK2lVaU50TVhHQ1NoUnlTcERFOGNi?=
 =?utf-8?B?QXMvbi9yaklaMWdTSzlKQXZ1aWVYY29vUWdBOFhLVFo2MHppS29MMEU5T0dB?=
 =?utf-8?B?OUxvRTBlS1NPaW5MZ2VPUldIUk9IMFJiYjBESGQxUzNhNDFkNUNQL1Z2QUYv?=
 =?utf-8?B?cU1sQmtWR3B6Z1JsNlZBMWFEVkhrMEwrRVhWejBxaElVMDFMSEtpbkphR3dv?=
 =?utf-8?Q?O9baoLADwXX272GlK6+fbaCocMg2f7FFOP3rU?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e8586fc-f2bc-4705-2803-08df5ab8c935
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:36:20.6757
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1EYfasqjbyUF6CK6Ml9oPoSXfA+PV/RjgRRSOvX/EomS7FuWr2HvopESLnto3vNShD8e8ZSS6//dh1pWSSbHbSTywX/sC10kk/CI8kfusJGeEVkqeTQD2YvX7KdqwXVZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10746

From: Frank Li <Frank.Li@nxp.com>

Replace direct calls to chan->device->device_prep_slave_sg() with the
dmaengine_prep_slave_sg_context() helper in both sprd-pcm-dma.c and
sprd-pcm-compress.c.

No functional change. Prepare to make struct dma_device private to the DMA
engine.

Acked-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
Change in v2
- collect Mark's Ack

Last user use prep_sg with context argument. Suggest go through DMA Engine
tree directly.
---
 sound/soc/sprd/sprd-pcm-compress.c | 6 +++---
 sound/soc/sprd/sprd-pcm-dma.c      | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/sound/soc/sprd/sprd-pcm-compress.c b/sound/soc/sprd/sprd-pcm-compress.c
index e9ef50f183375..396bb96dcec75 100644
--- a/sound/soc/sprd/sprd-pcm-compress.c
+++ b/sound/soc/sprd/sprd-pcm-compress.c
@@ -236,9 +236,9 @@ static int sprd_platform_compr_dma_config(struct snd_soc_component *component,
 	 * We configure the DMA request mode, interrupt mode, channel
 	 * mode and channel trigger mode by the flags.
 	 */
-	dma->desc = dma->chan->device->device_prep_slave_sg(dma->chan, sg,
-							    sg_num, dir,
-							    flags, &link);
+	dma->desc = dmaengine_prep_slave_sg_context(dma->chan, sg,
+						    sg_num, dir,
+						    flags, &link);
 	if (!dma->desc) {
 		dev_err(dev, "failed to prepare slave sg\n");
 		ret = -ENOMEM;
diff --git a/sound/soc/sprd/sprd-pcm-dma.c b/sound/soc/sprd/sprd-pcm-dma.c
index ba0784efa9100..4850ff83e6f89 100644
--- a/sound/soc/sprd/sprd-pcm-dma.c
+++ b/sound/soc/sprd/sprd-pcm-dma.c
@@ -277,9 +277,9 @@ static int sprd_pcm_hw_params(struct snd_soc_component *component,
 		 */
 		flags = SPRD_DMA_FLAGS(SPRD_DMA_CHN_MODE_NONE, SPRD_DMA_NO_TRG,
 				       SPRD_DMA_FRAG_REQ, SPRD_DMA_TRANS_INT);
-		data->desc = chan->device->device_prep_slave_sg(chan, sg,
-								sg_num, dir,
-								flags, &link);
+		data->desc = dmaengine_prep_slave_sg_context(chan, sg,
+							     sg_num, dir,
+							     flags, &link);
 		if (!data->desc) {
 			dev_err(component->dev, "failed to prepare slave sg\n");
 			ret = -ENOMEM;

-- 
2.43.0

