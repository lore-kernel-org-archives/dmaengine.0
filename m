Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230366;
	b=oE6UxZnAyKEIpDrftNWmbiKvM/wQl8jr1qf/1lZyt2D5v3F5liob9HhjAvzMZ7kU0lMw
	 lUiMfmuSiFdlZzqa58XTLEYrIMQPWyrho7waFvmJgq89/8Kpo4Ga5kRONK3Z4LnvfqI8M
	 iXy6lUs2XoYjRTCNtLmbsVno+QaYj1fqjl8L+aGgoaNsBQDa4bqo2uTNysS0wK7gNIuzo
	 9/gq/onUmj3taYmw2zCn/3UKgHLqSQW7qfFOMV2TIRx68eIXIkXqJ5e+FUGFm6ZVMbdDB
	 GuXwAfAj44KEjRU6g1Jyrtzpe4TnJcx7fL0a8QUIUAVfnow/SYT3LTlfV34VcRg6Ijg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230366;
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
	bh=c7fu2L8sSMyqi66RySZHN/TEaVmdKk8oY+FdX8Zr6Ls=;
	b=hOcbeLMebvFvixH4kvzyJoccqMSIgmjz1108yKbklL5E5DYIWbBNHqMZslEH6v0WtEvJ
	 ODUxyfW/3jS0gyW17ljN1TCPMOr0PaO7WpHGMfPZCQAwcYIo7EPuvZmW29zMhtfr373hh
	 c7SHjCTkGH++TBJOC77kF6A/D+RSeJcht1qh/e1BXsh8getJ+7Om09d5zCEUG/luVtwHt
	 GesNGyMmYZTsfxtHLXPUfn+Bcz9RNFCDdJKieZ04k+zBhrM0BSXnEUX0LacCLdNIu+CR4
	 GFi1gLXoD/gI1UvXSRuyVSvopy5i0TtTuOJGwAKeriInVpjARiBL6vmN4fbtNJYpLeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t9LG5tvO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.60
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013060.outbound.protection.outlook.com [40.93.196.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D430606A31A;
	Wed,  2 Dec 2026 16:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D430606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t9LG5tvO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DoTaO07Jq1VKtUJLifdKa5uqYiTd+vPBk9XqOQ7KOBxBZIdErugVGs16Rtf8Tw316lMp1nAWbfiZKhvONrqpITpHiipu0QIDShX1zPlzCZ6PkPEsD68WQJCZtz//1pchFR6DJ8urmQyQKITiMrjzyXNXhpUEuWeEyAj3/8k0d5U6L7DFTq4PJaPxFDQ0+zYOdmFtbZZ+2uzXmCV1we7LOIKljAVUe+hcMnK0wSFqSgRfNMNo8FLMq5d14fA3jWwQsCMR6EzovkGmFUlSDfuYUG65DhP1y/lv3oOhwn+WWmLYFSetdnLalTyVISP/tzQ62o3ybw56TpWtsRBIjXxVTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c7fu2L8sSMyqi66RySZHN/TEaVmdKk8oY+FdX8Zr6Ls=;
 b=eIIcur+xmbnMbpMterr4lxPM52u3ac+kNY433wZCTBADHIOCXxqbOoH+ZHRnw8S1LwEoTOX4uLKhWrIeQM+4y9lAgfKci1DrspJy3BFPZ9MbrPrk3K0rYf7qClOSlSFJK9dhgZiB4uF7pPStcFGir2Lvzo/AplJjkA0RqCsQzmHPPKM517WrYMvvhqhWLlRVl6Twy1ba/kHuSI+T/Yf4o4JbKP9C975x4fhaYwQBVyT+3fUAWHE4kLtznSWO4p6X8frI6cANxPEKmYGIskpTuZBQYV8rJT3SGriQQ7Z1L0garAhzkrR8X4DrYVsXzFE6OX+cBREuQoDj5RvkVOxxLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c7fu2L8sSMyqi66RySZHN/TEaVmdKk8oY+FdX8Zr6Ls=;
 b=t9LG5tvOK7ReHZfQSOMff8L/0W0qRCS57Yd2vqcAZnEFTCAmYAwT1TikMKJ5xvXGO17yX/fVGCxVPr1o0zacnfkeYNpUMNbtxHVc1wThsrYUR8MJd3tZvZM0nOoZCmzTECHdQmtRHIuQsFQvgpjUXcQjjHrVw3NX9FqXu8qZVG4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by CY8PR12MB7098.namprd12.prod.outlook.com (2603:10b6:930:62::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 16:52:36 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:52:36 +0000
Message-ID: <d82f4926-f7b1-4f05-8db8-008678e908a3@amd.com>
Date: Wed, 2 Dec 2026 22:22:27 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 3/4] dmaengine: zynqmp_dma: Add new compatible string
 for Versal Net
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
References: <20261202-v_6_reset_series-v6-0-935f9338ea1e@amd.com>
 <20261202-v_6_reset_series-v6-3-935f9338ea1e@amd.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261202-v_6_reset_series-v6-3-935f9338ea1e@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN5P287CA0041.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:25f::14) To CY1PR12MB9697.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|CY8PR12MB7098:EE_
X-MS-Office365-Filtering-Correlation-Id: 139ceae6-363a-4835-186d-08df5094aa90
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|7416014|376014|23010399003|18002099003|22082099003|921020|4143699003|56012099006|11063799006|261026140227099003|5023799004|261028144727099003|261022105027099003|261009223027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	sFQSP2KqBpiekrftJqXIx5tPStFd+kogt/vY8XFgx0Rvxtylh9hGm2H/1i6p4AeWi6tTpM+WnEAhJ3gKb7hRd2R0hVMI0rmmSzpc89yj9zLTP7iQ5Mh7cDu0Mji27rA/rQ2ziwY31PB8cNCw1lqS1lAjIpbcNaNWR5D8RyiuQJKxGrGGRr4NzW0waf253CLHR/naSlu0DLJdn6RgEQy19R5sP5B4j1TO2NvsGY3Qvs1vBck1rKSXAzLsJJSPWq1T7XyAZ1KSlOq76Lto3Q/ZYHfRpx/slxzAhOSzeORbJmFLJSnJv+XLBH9f8rG+0XJmaesi29fvEzeXzp3GtHRrKWMmWeg6SBLBJRzAIqpGh/vmS7NquZWoaMoIqAI/FxsGyGU1p5C+m1Qqd6aF9Yjc0JWEQdCdAoh+uQpKOuo4KtPpJpelwGPsCeLFMLTCiFHw/1FAap+9KjRxBPlezbqmu7a8bOEhdJ+Kfhwmhyft0vEuwbvYO2odWQFwrhR57eboEy9FuTOTexecMxYxMVmZpQn440Uw8eAW0vFMY1MC4g3Q4jRpPGh8UDrNx5T6PMpLKMbhqP+9gSnyuW4kEB82sJrbETAMgVb6sg0mSNwPXz7tp6mzNepfQf8nJDk9PaMCuAvMxNKJbHiUQHSBsvN4OFxiEP7DcMXsolbZLuSJff+fnvKEeTlI/LyMHHXpUOD/sfybJqXXaeNILZNEh5KZag==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(376014)(23010399003)(18002099003)(22082099003)(921020)(4143699003)(56012099006)(11063799006)(261026140227099003)(5023799004)(261028144727099003)(261022105027099003)(261009223027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UFA5TW4wd3puSkVpdloyOHJhbVo3aW5ScDVOaWxxSzh6YkZ0ckl3S3RCQXZi?=
 =?utf-8?B?djZhOVZVY3VHVS8vVmI5SEtkK2tGSzQxWkd3ZkQzbStPNDRUNjVudXl0bGdR?=
 =?utf-8?B?eFdIaExBOEpnazZMRkgvY1FRWlo4M2dFb1FnVjNOYy9vWHVqOXk0MEZaODhX?=
 =?utf-8?B?MytocVVYNUZMa0dQVWVYdWZlekZ2dUllSmpva0VUZUxzYlhUUGpZQWNhWXBC?=
 =?utf-8?B?OFJidDE1aVNZUXAveXd1Ry90cDJMTHBvRGpyWi9rOHdqSTk4UE1uNVd1RVFq?=
 =?utf-8?B?dlFWVzUzbnJYOEF1RE9GVUo1WUtSK3BOQ1RWa2g1T1VlM1VDNjJ4UlF3QVBB?=
 =?utf-8?B?OS9ISXVPa1lWbXdrRlNIZ2NTSlp1ekVTdjQwbXFKQnFYeTRpWm5JbU9NU0dm?=
 =?utf-8?B?bDZVSmoxcFhvZTF1UXhTcy9xNWl5Mkg3QlIrSzBwYzlRblI4alhLQUZMVXFF?=
 =?utf-8?B?OEQ1cEFBMzlIcWFEZ2xBQkVHTGF3bG9aZ2RXMHh5cUNRVkRQcnRIZXZnZVdu?=
 =?utf-8?B?Wm1ITlAvYStjOUIrWFJDYUUxT2V1cDJEbERGV1l5dktTMjMrRkp1Qlo1c2M3?=
 =?utf-8?B?NklnMXJLMm0wQlF5czl6R1JLUXJKVXhva0wwMk9uVHpyNEdydkRWVHYrRXJX?=
 =?utf-8?B?ZFovWmtjOVdoOXpLU2ZpQ0ozajZkMTB0Y0xvdmkrajNNamYweWJKa3creVVv?=
 =?utf-8?B?Y01pcDZQdGt4REoyQ0xvb0dpbGJnUzVKWjM1Q0hSbHdRUXdKaStNdGV2SkpW?=
 =?utf-8?B?eEZGVndJeFJ5NmhRL0ZzSnp6NnJnZVZLd1dWZWVaTWV0eDNCYnNwTFNVS1Ax?=
 =?utf-8?B?Mm9jNzdadVhUdThpc20rNHZVM0lMTjZJY2QwUVpva0FLaldDdGhWcHA1NFE2?=
 =?utf-8?B?Q3FJSVhLemp3U09WUzhqVW9vVDB4Q2c0S1VscXMzbVYxSlVVc1haQjdtaTdW?=
 =?utf-8?B?YjNpWGNLRUNxS0hzOUFzc3E4N3pKK3NYL3NrenFLYjdVQm5zSHFtcmFNbkhH?=
 =?utf-8?B?SS96cUpOU2ZFK0pNaHFKMXIvZGJia0tvV3NmRXl0MnpJd1RINXRERlh6UUI3?=
 =?utf-8?B?Yzh4QTd6ZGJjYTRJNVVxdnMxckJ1U2lYeXlVb2x6b3NNcTI4eG16U0g5TTZT?=
 =?utf-8?B?SkNJSm5zWGlnSTVqdzd3ZGlqWDgwKzRQWkZKM1pBbm1mWSt1N1RQYXFsa0h3?=
 =?utf-8?B?YVZsKzVmbHd3SlVsK2QzdlNyYXdPa2hoSk0ydldLQUh1NVJ3ZWdEK1lYaGty?=
 =?utf-8?B?MW5wTXQ4czAyZDlScGtmdTNCTUVBSFREbS9Rc0tTNlgwQlVpSGs1dEtyd0dh?=
 =?utf-8?B?TjY1VnFBNU9FVHVkNDg3ZGs5WVpGZ003dTdCK2Y1WXhnczR5TkRtRTNYQm1l?=
 =?utf-8?B?LzNKTUo5V0xjZE0vSkpWbGRPcGVQVm9YRThudjBLMWoyYmE5QURpR3NkZGt6?=
 =?utf-8?B?azhQMTBBakpqaU9udm5JOTBsN0s1bWFaVGJSM0NxRjgzTzNnQTRINEUrajhl?=
 =?utf-8?B?SUQxdlZrdFVmZlp1eTJ2bWEyNVhXWEpIdHVNSzBMSWRPUkY4OEdwRWxRUjc1?=
 =?utf-8?B?c1lPYkR3eUhVVEg1UHpTLzlFdlVIN2tUUmR6cmZhVUpWNTl3Q0RCaTVDT2xu?=
 =?utf-8?B?QUJiVW0yeVpIM0UyelZXWmdYTmpkNTYzZFordHpENWtpV09hSExPeDRTSFBH?=
 =?utf-8?B?dFdocTc5bmVuZUM4blZpMEJUczRWd1pySXFuUkhHY0hpelkvWFBheGFkeWxl?=
 =?utf-8?B?RHNWTGx0NElPbVFneVBGcFpkeEdnNnc2YzQwTU5HZ3NrRlNrMzRtUjhPMmhJ?=
 =?utf-8?B?SWZSY1FBN2x0RyswVkk4ekR4Q2s5RVU2U0lXRWllWnQzcW0xSzdmcTVMOEp2?=
 =?utf-8?B?VzVFR1ptYkFFWlZzaFhmRW8yYVpYZlNvaTU3SlMrbE0ybitacENFYm9FR1VQ?=
 =?utf-8?B?VFU1UTRvd3ZTblNXSDZINldUWU5zQno0dzdYZG9XdXo1b3RSTDRDU1N4Mk4r?=
 =?utf-8?B?Vkc4SFR3NXE0aHhKMzFaUVpHZlRROHRJREprcTloWS9ybWQvNnNicVdUbndH?=
 =?utf-8?B?QTdxTkxIL2FLWmV3cmR6TEJrOW9LYzlybG1IMFl0d1NzcEc3UHlseS9nWDF2?=
 =?utf-8?B?a1VHWVdMR0w1dllSeXlGZlRiV3l6ajFOZlRBVnRRemp2azlzdFU1Q3AwdnRa?=
 =?utf-8?B?aVgyWjZCQ21GeWJ5bE4wOXY3YXh3U005YlUrS1R5SHpPeElzYWVxTWhaTzg5?=
 =?utf-8?B?SHZJSXRBYkh1OGNSQ1F1czdPRklreGZpbHJiL1VuQndhL2d4WlBCVko3UnlF?=
 =?utf-8?Q?m0YDpCrNDKYTUXYtll?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 139ceae6-363a-4835-186d-08df5094aa90
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:52:36.3024
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K65kVdACeh+48PTiB0f54oNo/LnktlbbT42JGhxpxS6MQRXG3Bimnq6NjlNr3jda
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7098

On 12/2/2026 5:35 PM, Golla Nagendra wrote:
> Versal Net previously used the legacy xlnx,zynqmp-dma-1.0 compatible
> string. Add amd,versal-net-dma-1.0 to the of_device_id match table
> without match data; the driver uses the base IRQ register offset by
> default.
> 
> Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
> ---

The binding declares amd,versal-net-dma-1.0 with xlnx,zynqmp-dma-1.0 as
its fallback, so OF matching already binds this through the existing
xlnx,zynqmp-dma-1.0 entry. Neither entry carries match data, so adding
it changes nothing. I think we can skip this patch but let's wait
for other reviewers.

>   drivers/dma/xilinx/zynqmp_dma.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
> index 3b7dfa53f972..dd6679266d3e 100644
> --- a/drivers/dma/xilinx/zynqmp_dma.c
> +++ b/drivers/dma/xilinx/zynqmp_dma.c
> @@ -1193,6 +1193,7 @@ static void zynqmp_dma_remove(struct platform_device *pdev)
>   
>   static const struct of_device_id zynqmp_dma_of_match[] = {
>   	{ .compatible = "amd,versal2-dma-1.0", .data = &versal2_dma_config },
> +	{ .compatible = "amd,versal-net-dma-1.0", },
>   	{ .compatible = "xlnx,zynqmp-dma-1.0", },
>   	{}
>   };
> 

