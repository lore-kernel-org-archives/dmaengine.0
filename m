Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797355985;
	b=4FNKRwV+PWwfWe+dxinhycwQoXbBWwnayF9vEBzuHvcSIynP/A8kULWOWSz4o72nWZD9
	 meTZFzRE24z4+JZyOLOuu+CRqsnGpHNe36UqdVXDPDMzpEOk2y8aHG2pI1mQ3hpKYUBKL
	 Hoy0Mv8pU9iRnZ559v97A+J/cp2ssYMdcLgDdO/g78YjJO1Qm2QDzERmnRr/ow/kS2w9O
	 qDqPAlPzHv1dtc3B0tcTzILGQKd4U9vp0znPhNN/bM2xs43Zh8rusMelOekOu/8LpMYQq
	 74X4ZpKpH5M05kRNLgt8K6mTgo/M5qjg5oDRf5Y4VJ3QnlRak1wAWSVN5D7i6hBZSgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355985;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=fWFRiBnqP5OIep0sucpoFIKStipFpNw/xSUlhpjCbaQ=;
	b=BDFQiGVShEq2lOOkcwpl6GIv6GGJAyLTZr3AXLLkMJb3RgOgYXAesBc+NT+pS/1kREK0
	 TD4/ONfX2iVBV16VITFkFo5eC60kXkMhVntnMqn4SKr79kVKQDxEMNzDIcTqGqFDmhJj4
	 b5Hh02cZIUk2+ySW2DRLBPXN4no+/ItBC2M1vAvRTa2h1jBKVkK2Q1FSrm7zj7nuS57TK
	 Vi2i/XIWlbJhWR49K0jPuho9Y1SW3AzcTmoFBY0kPTDO0NyhBvwAJ9iZOp5odHlfdLMV+
	 EA7eBM6tlt4fBTXA3EcwZGlGoWxikJPLm2QAMkttCJPyNpcvEYycALDLR2RH/0iz3kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XDYzRxMv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.68
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012068.outbound.protection.outlook.com [40.107.209.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFA3606A31D;
	Tue, 15 Dec 2026 17:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FFA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XDYzRxMv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U4bwL3FCRSkvMjPHASM+aBfudXjLx5VNlbmbAN2zYbnVQH9Su99PQ1BvWtyHDtL/oXQTmKaqYW3H03J4Catqc46COckPTCGVbMg9OoESqpFytwhYiglls9Ds28nooA/VA3QyGfcVNUKqtrxsIbWscWXUxI/CiN66dtnzP7UfJtJFNpLeSK+D/UEt0SBukgDsj+8pbc8WKbmA85sZOoDuBG7t+5vWxCuuiMQetbJNR0EOh5h2lOF7S4U6Z6y83O2e2hpdmAxd4Aue5uNjaDd87PsD6lL/dmYV23WFMyW6BaIqzmxRpx0huCxZ5qhcJprca4Ez5iWi6BbS1qhCVm77vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fWFRiBnqP5OIep0sucpoFIKStipFpNw/xSUlhpjCbaQ=;
 b=irlqlg51BGHFsYKz/0LeIujfJC/RWMPAUBMXD6FgnGFxJb4j0UeR9uQrgWivBbgyHj/Lv4g9PeHuwqqCNQNBE9HxAb1Qx46iSXW7j6CUkOo6EDsB7vmVocPmvLQ+cS5bH0GCQjUYuomYYzXkJ17mosgiW2JneA+kmIkQBbtKlNutioWTIdfF1vae6ui1JkSi0hc2tgmYl5emVnlkwy3MbFB5NWn2DjR0YJg98eu8mYUzcKD7XHgKdlauzs3VQA5egeMn0FMURH2BAqqIyNhW0iYVsGEBlzfQ0l8FKJjicrQJp8FkyUPuioJ13OEMfozmspU4UWzrZ5dfNkVv8z46HA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fWFRiBnqP5OIep0sucpoFIKStipFpNw/xSUlhpjCbaQ=;
 b=XDYzRxMvDWN8Uobx0Gy9Z7qlHQLuYvR10fPSvzjz7B0ZRSD+cxJx9+AfNluGryUbbqhpSRVqoQASANa7wdy5FOLjn0TW17i39ZPswkOwOu9xF6fe0V9bZadIq/O14Z5wDZiPTid7+IFWizMalT6bD0lFtVEBMQjvqETa4ak5zp0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB6798.namprd12.prod.outlook.com (2603:10b6:806:25a::22)
 by SA3PR12MB9158.namprd12.prod.outlook.com (2603:10b6:806:380::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 17:32:59 +0000
Received: from SA1PR12MB6798.namprd12.prod.outlook.com
 ([fe80::e317:e4a3:6ae9:8c54]) by SA1PR12MB6798.namprd12.prod.outlook.com
 ([fe80::e317:e4a3:6ae9:8c54%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 17:32:58 +0000
Message-ID: <780c0763-941a-4ff2-9adb-9df31795d121@amd.com>
Date: Tue, 15 Dec 2026 23:02:46 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] net: xilinx: axienet: use
 dmaengine_prep_slave_sg_context()
To: Frank.Li@oss.nxp.com, Matt Porter <mporter@kernel.crashing.org>,
 Alexandre Bounine <alex.bou9@gmail.com>, Vinod Koul <vkoul@kernel.org>,
 Frank Li <Frank.Li@kernel.org>,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Michal Simek <michal.simek@amd.com>, Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Orson Zhai <orsonzhai@gmail.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>
Cc: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sound@vger.kernel.org, imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
References: <20261215-rio_sg-v2-0-2cc66784028b@nxp.com>
 <20261215-rio_sg-v2-2-2cc66784028b@nxp.com>
Content-Language: en-US
From: "Gupta, Suraj" <suraj.gupta2@amd.com>
In-Reply-To: <20261215-rio_sg-v2-2-2cc66784028b@nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0006.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:174::10) To SA1PR12MB6798.namprd12.prod.outlook.com
 (2603:10b6:806:25a::22)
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB6798:EE_|SA3PR12MB9158:EE_
X-MS-Office365-Filtering-Correlation-Id: 63532362-977a-49f7-bafb-08df5ad175e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|376014|1800799024|22082099003|18002099003|921020|261022105027099003|10067099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|4143699003|11063799006|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	Y42nI0VxeKAUzg9XXJ7OjsGAnT73q3VgUuuGmXvCV1JuX7EnHb90/Ez9kiI3jZOsK+6fDDyu40Muq/f9sQKhzOL1frjys+6WKJMLH6Cm4Z3WEMHecBeGDP0qXAPXoJ8sqnP3cWv6fQumRbv4jE9qKyoGQcUcqHt0hUT4u4OlzT9iaTPlNhAqe/9CbxbneaX7HPxg0SKXk9CglhDUG1uUU0Z5NqXwpye+yluTNne9CM8xc5EBBOXMzaMfkfG1OWlgyGNwB8VPcSGFwHVfUcgZIHw2Uw0ToTxl/Yu6WLapbJYdbCrrRFTOsPraHPox+iQLhfSX77ZbBB3Z/vxMj77a1di5GdoVcdxuwM7MqdAizSY6JSQSypjNVpBo9/k0HH2azozhmHidu9zZQrbptiuOC/dDb3tpmJxO9YPhq9yUygcKvUKPWA6Xe6lMM5SCzUmh2vZ7NDp/4113sUkQF6bwfq7/6AdMqQskWOncPkFvAbJlO1cYcxmS98NNbGIHqawSMHb5n3iJLtT5Vh8BfI6KOBT9YcMY1K5Cp9YEFN09yCKYaFHbubzYzWvj67xXqebLN1oKUocNeIgL/PHv+un+SuodXANj00IyFM6uKD5Vku2B2WMGHm2HecW/91RqAiHnCloUXDCaHiPCRCFqMxhu3DWpsesEFJcu//ClKyQ9lILZCTIK2fumIw2SFqhk1NMFNXUrwRkJEtUWMsyFcMK5kQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB6798.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(22082099003)(18002099003)(921020)(261022105027099003)(10067099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(4143699003)(11063799006)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QzkyeHdYVFdIQXVpbS9rNEZtL2JaSUt4Q29JUy9FR0IwMUQ1Y0hKV1NOVDZ6?=
 =?utf-8?B?Z2NMMHRiZ2RiSXZlYXNuOVJNbzhiZkNrQmtNY3V3TDBEdEJqMnlOWXkzS3ZH?=
 =?utf-8?B?V1h0VXRINlpnc1NESld2aFN5Zkttbk03dzIzV2MrNSs5c3oyNVhKS1kvVDBz?=
 =?utf-8?B?UG5NQWdPaWY1b2I4c1I4UktscWFUbDFub1JYMkRZQ1U3WEl0Y1czTllSMWEw?=
 =?utf-8?B?SHVsRitKVmZQenlDSEZEQ29PanNNWkFSK3lTWjZKMXVyaXVwNGtCRjFlZTMx?=
 =?utf-8?B?SzVXV1RVeGRYaUgwUVpxZFNKNkppTWd3NE5Fa2IzTVVRVU5UY2tPZ0VOM3Q2?=
 =?utf-8?B?S01YYVJaVDdlR2l0ajU4Z1EvMVFvM3FIY0lPS2RhZEJHalBjeFF1ZkpQNjA5?=
 =?utf-8?B?WEEwdUlFQldiRkdaaVgrNkZ5V3pwRUhaVmpGdjVxeG5lSlNaZHRGQVVDYVA2?=
 =?utf-8?B?bHNNWkdnaStQUWp3dmRoY1QxQ1AwbFdtWk5uNXM5SnZONERIdGplbjYvVDJT?=
 =?utf-8?B?VG16dGhBcDhKdDIwNEhpUUNTV0c3WkJlT1Q1Vm5nYXBQWkQ1YWlBRlNZaTBD?=
 =?utf-8?B?T3pzRjRRZmMvRkNLSFJxZnc2VkFXYnloNXM0YklHbjNjb1QwWSsrd2J2TCtG?=
 =?utf-8?B?VVIyeFRtR1VUUkdMMU9pYlJxRmd3d3gwNjdMWCtRQjMwNThnSUF3SEdWdlJT?=
 =?utf-8?B?RWwxMnJWNlJoOWxTcGN3SmlaTnlRd1dmNy90NkhNNWRoT2Q5NXRaWTNQeEQx?=
 =?utf-8?B?S1JTdWtLV0J5OGpWRkhSTGI2dXNzRXArb3pLdWFnMTI3OWduQmhsVGFic3hB?=
 =?utf-8?B?dVZnSU1vWTJqTEQyNUZyZVpDR1Rld1AxbHc3ak5pbnAyQUVKQ0dKd2h6enoy?=
 =?utf-8?B?VDRVQWJnUCtDTWpVUGNYUUorYThXdFphSWN2N01FTSsybVZXVUJkVS9zTkxV?=
 =?utf-8?B?RzBtS1NZZmxpM2Y1VldTRlMvN1E2RkdUQUU4bHkvbW9HQmd1Mk9lcm1rQXBV?=
 =?utf-8?B?cjhnT0NnbEJ2YXd5OG9raGs5N3AxTTF1THpGbzlCeFNJT2ZDV1VUN2xYaHJH?=
 =?utf-8?B?dTV1UVE0Qk5rVFYzMW1LMnBSMzhxeXh0TGtkRmpPc1VWNm05RjVUSlJWMTIx?=
 =?utf-8?B?eHhUKy92MjhFbWNrOHMzbGpCTEFIZTdtb0gwbldmN0RRTGQ5bHlHQkF0OFFp?=
 =?utf-8?B?Nmp4c0MzUWJRYUEvSzZoUkFJZVBKanhDU0kwSHU2Zk9HSC9reFpkaG9Zdkxw?=
 =?utf-8?B?bk5vaUdsUXVwVFBKNGthbXRsdk5aYjFXNGNGVlplT3Fpcm5QL04wTklDQlhC?=
 =?utf-8?B?a1gvQ3d4SklLc2JRSDlXU3pBQjBOR3EyS0oxWXB0ZDAvM21WRXZYTWREOUlx?=
 =?utf-8?B?cjlLSmxmUCtXZ3Y5R3o4TllnQWxjMHZKa01SREVVYzgwTFBNRzhkT2RCQjlG?=
 =?utf-8?B?Z3V1ZEg1WXFXTTJiUlM3VWw2M1NCcjFhK3pPUkpwaXA3aW1hKzZMdUNpRk4y?=
 =?utf-8?B?dUpjZE5jWG5vZElvOW54cG0xaDRodHJ1aU1OcmFsa3lkd3pEUXRMbXcwMEZN?=
 =?utf-8?B?WXJ4U295amN2NVRRVkJoeEYzMjg5Umd1Vk5zR1ROZVE3VXJhQkhLSkdmamZW?=
 =?utf-8?B?aFhSeVdpVWlVME14SHlKL0F3bWZIb1I5VjdkZ2ZYMUFvRlVrL0lCQUFnbFc4?=
 =?utf-8?B?TXB0bTRLTytiUkhFaW1vdmd3SHc5M0lNbUpic3RrNmpUUEczb0Y4Z3RyaTQ5?=
 =?utf-8?B?Mm9IZVkvbkhBTElhT2p0K3BnZlUrd2NBTWVnY2lPdUluT0U5OVJEeldRSXdE?=
 =?utf-8?B?TUJkZDliNjVmQ3NSd0FvenVrN1RHd2JZaExWdTBGamF2T3IySlVVc3p6WXow?=
 =?utf-8?B?QjhBSXJTL0NVOGdZNzZoYVo3M0ZTakRiT0s2V3d2V29ROHlCSnJsRlk3YnFn?=
 =?utf-8?B?U3pZTGlBZmltaVpyVHZjMHVBYXBoVU1CNkVwWUMzQmppT2M0NUZNdExUdXVl?=
 =?utf-8?B?WHpxbGszaHNhV1lsZSs0K0NZQXJ4QlhOekdjVUFaMkxJZ0l3eC9GbG56aFFV?=
 =?utf-8?B?bVpBdmJNZjBDUWpaTDNNNE1Ed1hsQ3lLM1BUOHkzL053aFJCbkY2NGR5dzZZ?=
 =?utf-8?B?N0t0VFB2OEVta0I1VG9oYm9tL3FtQXZUZzdUYithcDQ0Tjl4cGFsVzZhbFF4?=
 =?utf-8?B?Q0lvMGZsQWttTkRJL3BjeTlmLzlndnpJbGZzV3BLTmlacTRrZm1LTXVDUkFw?=
 =?utf-8?B?UngvZmk4NGV4VGRlWHM1NWxmYVJyeU1mYytqUU1BRnoxM1dKZTVWRWtzcmxX?=
 =?utf-8?Q?K5Skqo47O7lYjMPW9t?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63532362-977a-49f7-bafb-08df5ad175e9
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB6798.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:32:58.4076
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /NUQR/DktWra9/Zbl1TlyqEKvLKgLL6bS/DRfE3mMb9J03r0Y63TqoK9wROaUwyTd4p/3inq52okNOgtDyIEtg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9158



On 12/15/2026 8:05 PM, Frank.Li@oss.nxp.com wrote:
> From: Frank Li <Frank.Li@nxp.com>
> 
> Replace the direct call to dma_dev->device_prep_slave_sg() with the
> dmaengine_prep_slave_sg_context() helper, which handles NULL checks and
> passes the context pointer cleanly.
> 
> No functional change. Prepare to make struct dma_device private to the DMA
> engine.
> 
> Signed-off-by: Frank Li <Frank.Li@nxp.com>
> ---

Reviewed-by: Suraj Gupta <suraj.gupta2@amd.com>

Thanks,
Suraj

> Change in v2
> ---
>   - remove unused variable dma_dev;
> 
> Suggest go through DMA engine tree. this is only one of 3 user, which
> use context at prep sg.
> ---
>   drivers/net/ethernet/xilinx/xilinx_axienet_main.c | 9 ++++-----
>   1 file changed, 4 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> index 7e83c4b5f1931..5a051f7fb8592 100644
> --- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> +++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> @@ -961,14 +961,12 @@ axienet_start_xmit_dmaengine(struct sk_buff *skb, struct net_device *ndev)
>   	struct axienet_local *lp = netdev_priv(ndev);
>   	u32 app_metadata[DMA_NUM_APP_WORDS] = {0};
>   	struct skbuf_dma_descriptor *skbuf_dma;
> -	struct dma_device *dma_dev;
>   	struct netdev_queue *txq;
>   	u32 csum_start_off;
>   	u32 csum_index_off;
>   	int sg_len;
>   	int ret;
>   
> -	dma_dev = lp->tx_chan->device;
>   	sg_len = skb_shinfo(skb)->nr_frags + 1;
>   	if (CIRC_SPACE(lp->tx_ring_head, lp->tx_ring_tail, TX_BD_NUM_MAX) <= 1) {
>   		netif_stop_queue(ndev);
> @@ -1006,9 +1004,10 @@ axienet_start_xmit_dmaengine(struct sk_buff *skb, struct net_device *ndev)
>   		app_metadata[0] |= 2; /* Tx Full Checksum Offload Enabled */
>   	}
>   
> -	dma_tx_desc = dma_dev->device_prep_slave_sg(lp->tx_chan, skbuf_dma->sgl,
> -			sg_len, DMA_MEM_TO_DEV,
> -			DMA_PREP_INTERRUPT, (void *)app_metadata);
> +	dma_tx_desc = dmaengine_prep_slave_sg_context(lp->tx_chan, skbuf_dma->sgl,
> +						      sg_len, DMA_MEM_TO_DEV,
> +						      DMA_PREP_INTERRUPT,
> +						      (void *)app_metadata);
>   	if (!dma_tx_desc)
>   		goto xmit_error_unmap_sg;
>   
> 

