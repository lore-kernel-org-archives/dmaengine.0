Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796395965;
	b=F+rsn+F+jxEG8+5vcrNnzQgvVZU/qZBtHWP/WA3VbUG5b6kiY7PTLS7O96rv/ggxh8Fr
	 6Y2RC9GvWh4uGQBHwRJZiBwFzSbnLZkmZ4CW3q5IAGTg/8IJ4suAzQzm960DTleAeuvIe
	 KYHH/xisdu8jSyMmkcS611LdosKLTV1gGUgRtmuT8EiC4C7I5ogfZoEbHiFGEu8tUVV/h
	 8mNJ5d57Jti+Shu7cZNEBoNy3jH6iAfxMF9rwT02DezAqed0KSwoEv6khnMmp9cu5tX9J
	 v+qYnGvBwEy9mFcK/o/f3CJE5Wx+HZZ3IFRUsdGhuVMwrC7eLJj9tuWvIiMBppFAtmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395965;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=n02nToTPA8EQnJHQ6TpDG9/7vgpSC4tnECZOb4crFjM=;
	b=h424gOgg122XG0fP/zDSeLwxhJh5b9O9+VLIM5b2QXHqcOirRP5Xcyr/kEIbBRJik03+
	 jQVZy5Rw8AO5apqfdXNdMGKxhjyC9VU4HTJwWWfdOkt5jiw51leMQa/ySqZBhrjYA5AlU
	 NCzlHoM5GSBHm2s0yDYf/SH6iDq8m6Q/HU4uC/HXvxRoq4RmNs0a+pptaK7BUpB53C2CG
	 u2Bw4MS5+stUtzDxvjahhQmoOX21J1PdzvWl+Kzuq+gDJSe5wGr1DCtI8XWssyxxyPGGc
	 nCibjiOd7+sMcx+H0oOn9GO75Ru+sTnzAz+B5PK0LkSbld/TIs1MbLYiosHHv5D63lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=B2jw3Twb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.52
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010052.outbound.protection.outlook.com [52.101.61.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E06606A32C;
	Fri,  4 Dec 2026 14:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E06606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=B2jw3Twb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZRAG9oUJwOa53A5xkKKDmJVoJJUFNkdqn/V9t874OXL4n3uqv7d1vC14CPr1laG4e9ttvMApXPX4+h/Q0LV60HCv2+7knY5K+G1Td7B0a5X9XA7V8PreM3ndM9cyF3RcqqJXFzg+RMi0yHYTYx5P7g7vjhWUev29uxsoHjEEKQh9WIwkRwyH+eeWIna6OUzUO7rFuchcipdN1E3nV8R4VHFotewVo50enxos2amtp9L7x+eay7J36mCinCeTSYIxYku95xhbPzUyoJre7oQsaKSH5pnOUME5+0ZeeQGfQ6EzE8IOAik2GZmwgRhBoR1vcvtBXFT9nZKdNfCTqpNnwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n02nToTPA8EQnJHQ6TpDG9/7vgpSC4tnECZOb4crFjM=;
 b=T93YAH4wDBsikkmfngiTseJb1lJxtGpNA/zXN80hLJv6o4939k1Koyqg/yTpVq6q81+xClRNDPh+0+oCttJHAgC50Ialvh8YZ5SA/NubNsXwwHB8ok6us48wR2UUJYJjRjM6OfJ44jkTWbxX7wJD9RhCCTibMI6GZ9mt2CVbWO7VzLVrs1vs6aXZjMjQYnOtf01+1iWMzrhkVQeIuSNODxFt6Vy6r2vNbW37fHVBe7Ya8id5k1Fx0vDMFHC2Ove2Np8x22wNI+iJUJaNQmQ6lIJY2Jcp0xIwZsVw+aZXSkeo6ocivvWTIWrPtk90MoCSdXD8lfDmFF/m2QrVfOQSZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n02nToTPA8EQnJHQ6TpDG9/7vgpSC4tnECZOb4crFjM=;
 b=B2jw3Twbvof1td35pX7Cv637TyIiEOUqBJpKmSIwcPmvq9HXHWqMreKyVfJB2PaMzb+buaRbOFYbmkZ4bHYb/2oZUundJLHyKFVCbYBimZweixafA0nTHt+snOqqFhO/178kFCv4vihTSx/67AY3ApihHYA8GvgOjsI4udAZeHY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by SJ2PR12MB9192.namprd12.prod.outlook.com (2603:10b6:a03:55d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:52:36 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 14:52:36 +0000
Message-ID: <42d09dee-f960-4739-84f2-245aba4de7d3@amd.com>
Date: Fri, 4 Dec 2026 20:21:49 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 3/3] dmaengine: zynqmp_dma: Add per-channel reset
 support
To: Golla Nagendra <nagendra.golla@amd.com>, Vinod Koul <vkoul@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Michal Simek <michal.simek@amd.com>,
 Michael Tretter <m.tretter@pengutronix.de>,
 Harini Katakam <harini.katakam@amd.com>,
 Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, git@amd.com
References: <20261204-v7_reser_series_adma-v8-0-f160586a3b9c@amd.com>
 <20261204-v7_reser_series_adma-v8-3-f160586a3b9c@amd.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261204-v7_reser_series_adma-v8-3-f160586a3b9c@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4P287CA0065.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:267::14) To CY1PR12MB9697.namprd12.prod.outlook.com
 (2603:10b6:930:107::6)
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|SJ2PR12MB9192:EE_
X-MS-Office365-Filtering-Correlation-Id: d7444310-5dc4-4cb9-d795-08df521625d0
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|1800799024|23010399003|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|921020|10067099003|56012099006|261022075727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	dsZ1ZgP6OaCVt2uK9hCyhP98wWzv6zfMLvK2n4bAru9piw++IUg7pR0tQbNu3ykmtgUR3eIJBdww6CrUGdtU9tGTVcKBsngPwI+pUCg0LkBEqdgZrUMd0sAt4Q5j5Fo3dLixjDmvAS8QLrSmDNuyeA/lJHtiSzHRYlJlYHz5jBxNvYEdu0FAdjg6PxwbiD8ICVFkOE9lEbe608X6tOGPBPWDodpgKeFQAs7DJiRzpG7QbwdS3qoKrOOZF4N7EMQW8TpVe/pupZ8+ioDIo0oAwgmwPUuiNrQhP8mRIYd8Mozi7Hll/fyUgeyjEv6p264WmO2qarn4hpOkYPa2eZ+ZDY+QMHwStvXSy8w3uk9vT0Ei2WaUTtESZfhZCbYbln9R1iUNmOTYXejFm6k5Cq+QALGlzW+OxowoeEfI2Wv4I46PpMCrELJSUCOtRuW2VGJB2gOc7aqSzKh9T0060PVjYBxk6w22RZg9afYjmu0QUWgPgUFUI9fFmv4YZ3sxQ1St6drRUhF44jQhbVV5nYy/B2W+XZErg78oS+Bpa+8QNjOlKrbfh5KQhxFcxcAQFxOFEz1+Ox6BYC9VM6aSo1Y254GHs6asQGJWZqApsuemRY48E9tHvIYg3fEWepH7PfcyCGxrdp/N26l9WCxJI+uE9f6DiLSIHKSmnbitn1Wv92PD8/9WljcfLflFI6+AmtuA0egZEVur9S6NWd16WuduBg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?REYvc09JbXkvNXdXamU2UWpwWDY1dUFKdmQxZ0krNUxyZnlBc1Y5NzRkcktO?=
 =?utf-8?B?UUZBUEh4c1NPVnZlM3NKeCs1Q1QzOGF1YjBGSEFkMWs3cXpoemZPMHVzZnhq?=
 =?utf-8?B?UG5WdUNkWDNNQkk1eUFxOGdGYlVEdEoxajlTVWtXMWsvc2htd0t5ZndnV3lt?=
 =?utf-8?B?K3Q2bWpyNEJuOWRVNERKbUdpMXdGNm1iUm9yb1loYUlUaVF2TTh6Y1RnUVht?=
 =?utf-8?B?Z3BrQ1orNGRYMFpzK0pQeEltNHpMdWZ1NkZOUTF5WHl3ZnJIcDlaaUhMNlRP?=
 =?utf-8?B?eXdFOEQ1aVFzVmw1d0ZHWTZ2RGhLQ09qVUhMYUdYOTRRN1doRzlpUW1rOFhU?=
 =?utf-8?B?ME4vQUc2SXBWYngvMURpL0FKL2FESDhTZi9oTWJDdXJmYXhETFNqWHREaXZS?=
 =?utf-8?B?bWE1Q2g2cFdHUE8yNkdVZEErTTZIQ0F5aSswT1NsNnFjSmRWaGM5aVFrK0w1?=
 =?utf-8?B?Z0dmWmwwRld5UmRHbDVxc0tQTlhlSHp4WGRYSTduU1hBdGVBN3lvc2RFYWlG?=
 =?utf-8?B?WVpVMSs2THBJOXlPNlBSMUR5R1VISTdmZU5PSmNTb0lyMzFYZXRrV0xTa0lz?=
 =?utf-8?B?S29kNkJTQ01hWVBESXpOZm1IK2loajFWYllzV1QwSGxYRmNTU0tBZ1hjanI2?=
 =?utf-8?B?NktSbzZ6TFNycEkyaEpxcnQrNVZ5MjdzR0dzS3haODBhd21WUTVqL2wwTDZx?=
 =?utf-8?B?UDY1eGx3cEhwUUFWeldYZnFlTGdXbHdzRXNENWVjaWdoczVmeHBtdGNYdTl3?=
 =?utf-8?B?THBPRXUxekxNR0ZOZUdqMVNuMWxRN3hraHkvVm9KVkxCWmMrWEg5MXBldVlY?=
 =?utf-8?B?UDlReEFZbXpFaVhSeXJMMkM0MWpoWkoraW0yVUgrbmVIeVBUWVp5cEZ3d0Uv?=
 =?utf-8?B?UEhqZm9jbEN3RnRwcUhsQXlRcC9sUHlzKzNxcVlCWUlPUDloN1lJQWZYWm1z?=
 =?utf-8?B?QXcyZlBPWCtKVE4wYXhleHBKelhneDB4QlRFUnhZL0lMa0RoRjRzQmxRcEZZ?=
 =?utf-8?B?aEZrcnBITnVueW52WDl4V3pyQy9aZWQzWnRhdk45NXFoS1RPcnJMaDI1NVA2?=
 =?utf-8?B?dHhUZHg2UklCaGdLczRFTmhzVnpQNVJQZ2twNHR2cUowcUxCMHR6V0RLYTN5?=
 =?utf-8?B?VzR0MWVxVmpBdHNJNGhqTUtORGxsOWw2MU1rVzg4Um50cklkUm5IdVREcWNK?=
 =?utf-8?B?RXBOU2NzOTZlM1pzM1dubGNYdVpzZXFwK3FqandMVk5SK0dFZGVJb0FLOUFv?=
 =?utf-8?B?WWdQWm54RUJUQzVudnI3M1JVeExkTGwwNTB2RGY3NU9tUmRFWGxFbzg4Y09C?=
 =?utf-8?B?UThXejFsTGlaNzRILzNVRi8xeUw2VGNZdFlOOE42SFE5NnJ6bm90cjVzZlA1?=
 =?utf-8?B?ZVZkNFBQZyttQmV3U1lnMnVqQzVrMTM4NEZZdXkwQmNsdytOcDM3UWlEZ083?=
 =?utf-8?B?Z1RpU2hLVmVTZHpBMnRJcHdOVVQrODd0aFN4dmVVN3FjUG5CSGFQVkVXVEJ3?=
 =?utf-8?B?MHZBMkxwTEo3WEUvSmxPUEM2NXh2VmxiUFpCbkp6QmNPTktmY2pvUUVZN3Nz?=
 =?utf-8?B?N1FQNlk0aENqcEpKaStEYlZjNXpVaHplVG5kQjVQaThRRlN5TjlhZTVHTWFp?=
 =?utf-8?B?SGNvUjVmd1ZqQTVOUlZrTDdPOElOejdqek0rQmhEVVNoUVh2WHlPZFM3Ukhy?=
 =?utf-8?B?MU9JTDNKMENmVGVLYm9sdGJ3TE9HdENIbFdNWVFHR1ZheGhZUWRJaU14cHRO?=
 =?utf-8?B?dnZkell0d1dqdEpGUFIrK0hUZWI2V2lDdzRqbldKdkNvamw1a2hZaUlGWGxh?=
 =?utf-8?B?MnpheWE1SC93czN2T29BbUs1UnRMZ3BVWUFDQmRIckU5MEdEWHJ6NUhoSTdv?=
 =?utf-8?B?SFZybzVGcy9MWklDV1F5T0ZOQURsaGpCQUNVaENSRUJicHR5MkdaUm5KVWxD?=
 =?utf-8?B?aWlSanhhTmNMWDdqanNvWkpSY3Y0R3Z4Nm1FL3V1bjE4dU8ybTl4NFp6NXo5?=
 =?utf-8?B?dWtJLzRDOWg2MHRwUHpLY0dJQnRlbUVTRVUrOVo2TkVaTkZsa1lSZWlkcmNa?=
 =?utf-8?B?S1FBL0w0Zm8yK3ZHUHFiSGV6SVdCdmxYa2tkOEZBamh0SkFVZGN5NVdGd2ZX?=
 =?utf-8?B?VHBPRG9Qbm4xaHd1eDBqbU12Y2hiazFnZDFZUzczdDdodnNEVGx5R3ZRWVF0?=
 =?utf-8?B?SFd6UDErUk8yS2t6d1QwaFhDRXRDYWF3TkpjU01Ta0l6NjNpMG9Ob2hIcFlL?=
 =?utf-8?B?QmZYOVYrczRQVkZSbFFWOVp6dW0wYVNhNFc4ajRtdnZ1S3FzQzdZN0x0VkpF?=
 =?utf-8?Q?Awti+0Ma8rWcAss3Y6?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7444310-5dc4-4cb9-d795-08df521625d0
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:52:36.3637
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xLI1jkNXVLM9LdlDYqaMHt0C0Lw8hnSw0iqznccIoE7eh6pV/5bQrYAJi2X+7AI/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9192

On 12/4/2026 2:28 PM, Golla Nagendra wrote:
> Versal Gen2 and Versal Net expose a dedicated reset line per ZDMA
> channel. Trigger a reset pulse during probe using
> device_reset_optional().
> 
> The binding requires resets for Versal Gen2 and Versal Net and forbids
> them for the legacy xlnx,zynqmp-dma-1.0 compatible. Since the same probe
> path serves all three, use device_reset_optional() to reset the channel
> when a reset is described while allowing legacy devices to continue
> probing.
> 
> Remove the generic dev_err_probe() from the zynqmp_dma_probe()
> channel-probe failure path to avoid duplicate error reporting and to
> preserve the original deferred-probe reason set at the actual failure
> site in zynqmp_dma_chan_probe().
> 
> Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>

Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Thanks!
> ---
>   drivers/dma/xilinx/zynqmp_dma.c | 10 +++++++---
>   1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
> index 3b7dfa53f972..044e853f7724 100644
> --- a/drivers/dma/xilinx/zynqmp_dma.c
> +++ b/drivers/dma/xilinx/zynqmp_dma.c
> @@ -19,6 +19,7 @@
>   #include <linux/clk.h>
>   #include <linux/io-64-nonatomic-lo-hi.h>
>   #include <linux/pm_runtime.h>
> +#include <linux/reset.h>
>   
>   #include "../dmaengine.h"
>   
> @@ -930,6 +931,11 @@ static int zynqmp_dma_chan_probe(struct zynqmp_dma_device *zdev,
>   	if (IS_ERR(chan->regs))
>   		return PTR_ERR(chan->regs);
>   
> +	err = device_reset_optional(&pdev->dev);
> +	if (err)
> +		return dev_err_probe(&pdev->dev, err,
> +					     "failed to reset channel\n");
> +
>   	chan->bus_width = ZYNQMP_DMA_BUS_WIDTH_64;
>   	chan->dst_burst_len = ZYNQMP_DMA_MAX_DST_BURST_LEN;
>   	chan->src_burst_len = ZYNQMP_DMA_MAX_SRC_BURST_LEN;
> @@ -1140,10 +1146,8 @@ static int zynqmp_dma_probe(struct platform_device *pdev)
>   	}
>   
>   	ret = zynqmp_dma_chan_probe(zdev, pdev);
> -	if (ret) {
> -		dev_err_probe(&pdev->dev, ret, "Probing channel failed\n");
> +	if (ret)
>   		goto free_chan_resources;
> -	}
>   
>   	p->dst_addr_widths = BIT(zdev->chan->bus_width / 8);
>   	p->src_addr_widths = BIT(zdev->chan->bus_width / 8);
> 

