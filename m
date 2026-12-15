Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345375;
	b=M/sGo9dTr4ZfM4YlNgBXfmDrK1qXPTGg+6tkITwsHDzLMLRo544bqfUgi1ROqy/1Rqq8
	 SXLtaW1ZU5ktlWDVgpTOdMtfpzwCt2VYnBpvmO2blmUrWbaULfk3k9xSrxUm7pai6pWQT
	 WjU8KjGTTxZXdJSeVIdxO45/3e4NHXvMIJmiVVbpp4Ab00ABBG1tgZLewhEtZwKJICTFi
	 RooJivptWzT9PYVQkIuCi2HSjSKmZqCrXMQVc+6A3cO8krfMzv2fK0R8oDWS/GYgE6hvP
	 Svb1TsJTbKVnnPBl2YNWus5AOrba7hgc6818bsbxxW7pJoHujJeAPyhqdQYokEnyPig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345375;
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
	bh=RicYBLUAmPBi0jtUa1Ifk1PfabtpZVX3fry5mnnjsQQ=;
	b=Bne2lpbUf8N5NBfx0ww2/rf32NwGCKIc5B6jNVP26/qyyDE8/ZUMnefVKoR67r3sWkQE
	 +ovSmTyz49OjpNqGJPQHraObsvbGNdV+0HhE3u163aC0i9qtadl/kH2Xld3ygeZUTqaZ2
	 RzhnPwjlSOBkzz724Z8lGkeN3YHJVVBl65cotcYtAnePCa5kSy6BCqGdJnR0WAFdmOKTU
	 id75kLdLbpaJ6W92rJUHx8eDyx23SMHR/G4i47Exa/PsX+ZFkqhOEDzAUgo1/V2U+sSQk
	 GLW2d0Pg82nNzvRB5u75TPio5+9CxnmyYQ3mLQx+cken8l66ZkDnfoFOwEOR8yUbmcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=H17nTcnI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.7
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011007.outbound.protection.outlook.com [52.101.65.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D38606A32C;
	Tue, 15 Dec 2026 14:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D38606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=H17nTcnI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vsRSj6QEo62kzSw4ncIwRTA76Sy970J3jWiYNsZVjzLc/XoVzw+qlQR2uVRyvpcHtUU6guskmDjtr22MgvbHN/4ZiCs2he7Hia3hWJ1JscORjr3Ygv24ECFQD0YX3t+FbFYR1jE/4sjusEgI0IrfmlUJ2ttmE6eb/FUO8pqF/n0fwFw3FzRlG1Q13FWskgtoOXDLrpSGToCbEWmRxTs8T6M/x6Y91b6sR1IYKoAGrqYXb/yJ1Xzj72JH8PWhX2gjLDBGRkWQcO2DK64wQw4mExHWjv4YVXH0ekp/lbssmPqNma74cUH/29HllK+LAxVjKyWKVTFPnBE3IBklYycHTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RicYBLUAmPBi0jtUa1Ifk1PfabtpZVX3fry5mnnjsQQ=;
 b=qlBdc8fR+I5bf6156vzT6zEBy4BaoL3jp6zpagIgJWJCrNk8g1S2B/5dFK0S8KtKSaCVeLciftSuSHwaOfBl2X7AIbbbT7tvkxHG7cCANvSgHIe2q/cZj0NA1lQiTlD0vf+e2iq8nMIBpohyRZ5vn0E3yDn9PAVA1RIn46hBLegCHlq1kkdKJ8WBVmuq2LQ96O742TSKFoP9siVoazui7ADoTRRXZMGfuFGQlAKEJ2nx1wRYyt5kyMs+u5yxpQOXPi/ki8c6qjz2/bPV8+4UljUluboEa+4vELo1OSqb8z6RfpFqJeSzePUtsM+XLfWqkmiD5XfkiQNbTEMACG7bNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RicYBLUAmPBi0jtUa1Ifk1PfabtpZVX3fry5mnnjsQQ=;
 b=H17nTcnIF229TzyVkJdZnrDDygn1L7LLY1pkOhDCC/QNmFBk7GwSLzqQ7IjElMeLFyC3RWdqUL0goftr0VNN+74mggHv5YGO2/iSnLYUFDBKa1bhyzsPv+50fNcN2m4JJOkGGvy7z8zVfM+9BSAvd9JgO9rJU5a1TM6Z7RTJMBKPZVrrRx30Zfjm3QgX2C6o1qpJfHOFJhf0PwNHqWoPWwYnGYTE+NcxSadhhpk/KdjvC7Dmegv097i4zRi2xKKHbGVVI92WznN7R+E+ZDGEFVoUE9sIOrFSYuzJRmVx1jxxEsUaCGWTtY4lfdpqXAaGmOT1pJS+5A0cupb0YFoVrg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU2PR04MB8695.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 14:36:11 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 14:36:11 +0000
From: Frank.Li@oss.nxp.com
Date: Tue, 15 Dec 2026 09:35:50 -0500
Subject: [PATCH v2 2/3] net: xilinx: axienet: use
 dmaengine_prep_slave_sg_context()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-rio_sg-v2-2-2cc66784028b@nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345356; l=2001;
 i=Frank.Li@nxp.com; s=20240130; h=from:subject:message-id;
 bh=IMKPSzPwODgz8Szv3MEruV6IZHTzpR/4gGSwWwrQK9o=;
 b=22zt2In4US6cPRzPL5mF+9BYeR9yZPjSduPJIP4RbL6SPvH98hGzhmQpeK2yl8SrAIJ9pTfRH
 vPrS64cjGS1A+cZGpCdELdoSaTGL2neM3WRi8YpcLTQYfKZg3420IoF
X-Developer-Key: i=Frank.Li@nxp.com; a=ed25519;
 pk=I0L1sDUfPxpAkRvPKy7MdauTuSENRq+DnA+G4qcS94Q=
X-ClientProxiedBy: PH1PEPF000132F5.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:518:1::3a) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU2PR04MB8695:EE_
X-MS-PublicTrafficType: Email
client-request-id: dda0aa3a-049d-4ca5-92c3-93f541b0c2b9
request-id: f3dd3239-1e58-4bab-3599-08df5ab8c3e2
X-MS-Office365-Filtering-Correlation-Id: f3dd3239-1e58-4bab-3599-08df5ab8c3e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|376014|7416014|1800799024|56012099006|11063799006|261009223027099003|921020|22082099003|18002099003|261022105027099003|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	lIVlsD/ctxs9Ld2fpVayP+WCV0O5J7FumLbJSRSHoRvDuPy81MOiPCPBNObHAhNPupPvM3WrbzdNsYD3tsCOHiHNoNQYdqNdNNzgyuoGfdg7CqwAfShTwGG+v4PDm8g8yIB8ZmciyEn+oYKU6jfeFAsHhcFN3q6Y4IIJi+b9sbCPu3FWFN7JvTvMVfhBHj9Va804McwFteOHBj3S63oM+bTTLMpGLaCWzTCIyIRHxc87Hwka89dugBvnwvoTP/k4B2F8qic/c9iqRwjB8XveUpA1F40a3Rb+yrs+dEi3tdgSyKlNKB+Ui02yNFSYhIFTDVc8+8+7DHN7otmgD7IM5FEunm9YfMKYZs/2xyIhuTjOTipah6NSUSDRHB1HFjrjyGNjg/eEKf2kH8gilyYKzJKDVnuLr8KqZIA2eW/5NSntXnbzjAsTuKy7bTpav8ag9feS86rOEiSyCcjHE0BHvbfVV4WUl+HWUwAEuiqtzTxvgJjd0RlT/zfTZ2zy66SjfXz+ED/fWwe5PgP4yZuQetp/E6smAwopros2jYpw8Z98C5jODkK8MsKl6lBr1xUGTe/wDgHjBJj78KjR+p000UCViNFztvUYdSXsWf60VPHjJIHAuj0VcChSKsRmR9iPKpEoppiHONhlZl1JtotWmmDI+C+JBWtf5a952OCyzs6Pf8S4WMv7QmEXy3kbklbkbdr07uKulsmMTuNZSiIxRQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(7416014)(1800799024)(56012099006)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?amt1dUpZUVpZaHNWalF4ZzdxYmhMakR0bmttcklqazdVaEZMNG9RUFZDL2J3?=
 =?utf-8?B?alVIZEdZbkFvRWJMcU5Tek10aEZhclBlazVJbEhQTkxMRDdyT1ZDaGNHWCth?=
 =?utf-8?B?QlN3Y3RNTDIzOW5oNGhqcHBoNXNYTmE2dFY0V25BUW5KblFUVFFSQUdEcmVs?=
 =?utf-8?B?c0xqMFordjZ4RXRIeG1nWnV0RzlwcEEzZjBBbTk3eTBLZDd4RmRtRVU2SlF4?=
 =?utf-8?B?Q2hVNk52VTVjLzhwaTB0UzEvTU1udTNVUWtCbUczaVBkVlhxVWJSYnZlM0pa?=
 =?utf-8?B?cGxEenBCUTJnNFFycGZhN3p3TFVjS2g3ZTNRZ2ZFYnVmWW9KSFU2azZ0UUFP?=
 =?utf-8?B?OUNGK01oTms5MEhsbWE5Qm1MalhJM2U1U3VKWDZDK0xyMDZlSmsxOFpNcFZI?=
 =?utf-8?B?NzBNdkVVdG11d3V5b0xua3pGYUxOQk1uR2NoZ0FReUkyUDdKUXFIWVhYV3Ux?=
 =?utf-8?B?eGJSNExINFZ3RmNZNXpDVllpRnhJQ1BhQmtXVzh4VkgrK0pZcFFkZVhYRVlX?=
 =?utf-8?B?ZVZndEQ1aVhlVGRHTTNEdVhBd1ZQd2ZKZG0yenY5TkVsVGVtSEgwYjBNalVV?=
 =?utf-8?B?dTR5UDJ2dWt6V3hSaktpMk81WWEydy9HZ082b1FLK1FaVjhBTHYySXg2M0Yy?=
 =?utf-8?B?enQxSGVOZzJDRkNmd2xIZ2xmMEg2M1dxNnd4c3B0cGJqYnB1WGZJRGp0WmZO?=
 =?utf-8?B?UFM0WHpReHZOZTloUFl6TjB2K09FbXRsVkNlZTVSN21tdExiQTlhVTdvdy9X?=
 =?utf-8?B?dzNiOVZMNVcvQVdDdFhndGp3RG83OU1BL25aOUJhTVdMVFdkNWlKeVJ4ZFlO?=
 =?utf-8?B?SFN5cFJ3eHlmQjRtd3phdWxNWmtjOEdCRlQ5eUJhVzZWdmxKRGpBd0NoeVdI?=
 =?utf-8?B?K1ZWM2gzdXJUOEE3bkhwdEFkUysrcWZnNkdkcUlkaHhMYm1VbWgrNm1UbmRa?=
 =?utf-8?B?Q0dSN0cwcDZZOFlWb0lKQUhta0RmMzZCQXhIL0x1bzNjZUkrMUIrNkNEUWdN?=
 =?utf-8?B?bTVTWXZqY3Z2NUZSQURpYlFFNFZxSFZjanlzWmtUVjhIc2ZFM2EybmNuTndz?=
 =?utf-8?B?K1RIRThqMmwya1N5UndZTFZvckVoL0FQVTVlVVBhVGFmWmlLOEV5bkd3aEJs?=
 =?utf-8?B?SzV0STZWbzVaMHNTRnNqbHVodTZKYm5HeGZwS1NkL25hK2ZoR0hQbkpnc01H?=
 =?utf-8?B?OUhvQURINFM5UTVmYW0rMU52VkZpcG0zbUxpcUhodUVOU2ZmR1dGaGVORHdI?=
 =?utf-8?B?bVlBMlRaNW8zb2hCbmpLMmFTQmgxMWxWS2MvL2QvcXh4MllFV0sxMnM1bzFm?=
 =?utf-8?B?NHVkVlYyVCtCZEFBSVMzRUNKbmo5WVhZWGUvNktvVnErSzBKVjRyb1FOWG93?=
 =?utf-8?B?SnBCdnpSU3NOaUZadzhsdGlHNGR4T3JjTkFqUEF1V0pEcUpzYkVXNlV2NzlY?=
 =?utf-8?B?M29KL1ZiT0M5TkNkdk54Mk9GcjZSL1lpMkZNWnBiRm03Z1RGQk5VNk9EWFV4?=
 =?utf-8?B?MGZVMDdSb08rdEl0NmNJbUtSZ1ArS0N1S1BNVFJRR3B0YlNpRnJtcG9JelFs?=
 =?utf-8?B?UEhaR1Job0dxWFlYNG8xbHcyVUYvM3ViekswUVY0a0RlNDVmRUpiNy9Tb2x4?=
 =?utf-8?B?ckQvUkFaVnQ4aTdpNTBqMUNVR0JDL1UzYy9OclVta2Rsa1o4QjRZK2d0UnJS?=
 =?utf-8?B?Z0Jjb05qeFlpTU9lMy9xTk53eVNZeVZHU3l1Nnp3cktIRi9jQWFIcHpEM2xP?=
 =?utf-8?B?M2ZFQWVVa3BOYmFmTmFZdEI4TitsM1hYUDhOUUwxZGtnSVoyS0hiNDh1YUly?=
 =?utf-8?B?QVo3R3VZcTd0OGEzRG1iVXFRT29reUowYWErWDk5VXcyRmcwMjdnMENYUGgr?=
 =?utf-8?B?eU1XeGtOaFZ2Sm9ETjFhNjhESklhWHdxZW1SVitNWkhYbXZaOFpBVCtkZTZq?=
 =?utf-8?B?bW5iL2NuV2N1bGMrVGNoQUYySmdqbDJ3b3JJVDZIU2lPbDdxejJmc3BsbW5n?=
 =?utf-8?B?Zm9SN3orQ053SVVYeFVzc0VjbFdKcTVKalg5WXNwcmZOT0pmcGdyb01tNENY?=
 =?utf-8?B?K3l1VjNrT1BOOUVHR3pDMHQwT1cyRHFaeHpkemwwS3J3Y1lhbUFpbk8rU2Zv?=
 =?utf-8?B?dVhkQVhNMXlzNk5YOEk0dm1zeG9rZmpYalpZSi9zVDEzOHlDV3NpYUlVdm9t?=
 =?utf-8?B?c0tqbmtHZEFGYVQxU2pxa09OcjkwZStaK2EvNkV6eXBrT0lxbVNKendnbFBG?=
 =?utf-8?B?dSt4S3A4ZlcrR2QwS3Q2NmFxb0wvdm1CcncvOGxFejZSK1VYM09TZXhXZ3FD?=
 =?utf-8?B?eUZNZnhxbGYwcmJ2OFh0WFBMT29qV3hQbnBiSTM3Uks5T3QyQ0ZvWlFEampP?=
 =?utf-8?Q?XMCYVkTzOzlBNLDt10OA0fPVv+GUUu7PjWPt4?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3dd3239-1e58-4bab-3599-08df5ab8c3e2
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:36:11.7493
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kQdyRtJjkS72oA0Mj4+rd9Db+lPYK4PYsI39fvag+BzxMNvXSCEOa64TYkPgXutGnUsiJ0kK4/LjLkMQes3DhoBBhuFoX2HecsDL5c+BrNMEbKyafsRXO0o3nOHkYiFO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8695

From: Frank Li <Frank.Li@nxp.com>

Replace the direct call to dma_dev->device_prep_slave_sg() with the
dmaengine_prep_slave_sg_context() helper, which handles NULL checks and
passes the context pointer cleanly.

No functional change. Prepare to make struct dma_device private to the DMA
engine.

Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
Change in v2
---
 - remove unused variable dma_dev;

Suggest go through DMA engine tree. this is only one of 3 user, which
use context at prep sg.
---
 drivers/net/ethernet/xilinx/xilinx_axienet_main.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index 7e83c4b5f1931..5a051f7fb8592 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -961,14 +961,12 @@ axienet_start_xmit_dmaengine(struct sk_buff *skb, struct net_device *ndev)
 	struct axienet_local *lp = netdev_priv(ndev);
 	u32 app_metadata[DMA_NUM_APP_WORDS] = {0};
 	struct skbuf_dma_descriptor *skbuf_dma;
-	struct dma_device *dma_dev;
 	struct netdev_queue *txq;
 	u32 csum_start_off;
 	u32 csum_index_off;
 	int sg_len;
 	int ret;
 
-	dma_dev = lp->tx_chan->device;
 	sg_len = skb_shinfo(skb)->nr_frags + 1;
 	if (CIRC_SPACE(lp->tx_ring_head, lp->tx_ring_tail, TX_BD_NUM_MAX) <= 1) {
 		netif_stop_queue(ndev);
@@ -1006,9 +1004,10 @@ axienet_start_xmit_dmaengine(struct sk_buff *skb, struct net_device *ndev)
 		app_metadata[0] |= 2; /* Tx Full Checksum Offload Enabled */
 	}
 
-	dma_tx_desc = dma_dev->device_prep_slave_sg(lp->tx_chan, skbuf_dma->sgl,
-			sg_len, DMA_MEM_TO_DEV,
-			DMA_PREP_INTERRUPT, (void *)app_metadata);
+	dma_tx_desc = dmaengine_prep_slave_sg_context(lp->tx_chan, skbuf_dma->sgl,
+						      sg_len, DMA_MEM_TO_DEV,
+						      DMA_PREP_INTERRUPT,
+						      (void *)app_metadata);
 	if (!dma_tx_desc)
 		goto xmit_error_unmap_sg;
 

-- 
2.43.0

