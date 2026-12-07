Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796642801;
	b=XH/He/UcxuS1UYrpeLiMaTRWQYf9AyPOzcq50IUjHQRG9DtNO8ermXhm1EcnL+Q7i0h9
	 d8ypsFgGCzbcZmFUMfd+j/L0ZwdFUEiCzrZDcq44NavduqqYV0A21QrPv0LIV0CML1jxh
	 MwH9a5PFJ9003nBm0G0MObsQLyur/HDp+oTjwRhnA3LpEfI3u04xB1QrP3XRcy2Ev8eu0
	 dOFWuu53BO/Akto81Oyv3q0T8Osw5LPLOD76drzw0mzfjcvN8+dDC10hVbgW1ZicvX8TJ
	 GVpG/ty6e4MSKXaLrqHJUTV0eKLXIMkynQIQsZVoRYo0nsDknw/gmu2BCZi3HzvxXyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642801;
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
	bh=R6jPe6k15MttNSFMV/fFirbS6qJfPd27bF2XJuZRi+U=;
	b=Ra2/1O8Xm4fhV/vjkA+IxLYDJ7M6DaSihIDM1FXV4w6uZk1394Qy7Ecm55kVbymLFFDu
	 S8MpcJqSMJWOHQ+V3fFR81QN28skaI/xzRWoY1W3lj8F/vKhpZOG0zPabWfb5DOfCYF9a
	 iVy9fiVkVbcoxjVUtCulOliVd2+aL2ZusI6KJELFC2zIY9opAoYXRNXfXHBlYNOITTS3W
	 pecUrpL4nR+IWfL8KnkxbmSzDFcJNoZhxFKcO76kGfYObNQzYQQZtUdgDEPctQKb1ZNjs
	 BwZrIq51mFgpHUv1LPeUgGQkfU0ogiJIDfFlCfp6wROOMPXiFs7aV6/T4E66yGEmXcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nCia7mIC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.31
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010031.outbound.protection.outlook.com [52.101.193.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896FE606A31D;
	Mon,  7 Dec 2026 11:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 896FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nCia7mIC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e5dPqIQ1zz/XS0nHqn8OKn1LlyuvvsIh9hccVsuoiOY5XWYz8mxzUS4cS83sHvAw2n68Yzkf0KKUWOwUzyNmwRozKNLH2t8MbY9RH16q3OBIuNOkYjEwza8+nrcPtDUuqBLragIDzWc9oF4bfQ5xtC/gOk6DJyMjHbbLZOIWT3xz8Kho0XotSoJGPojSfuqi2vW4FJGBSwjjDeegRWPRLQZ7x5q1Bc0KOVHp/7gLqMR1KHpfjt9gXdg8L3ndbbNXr7ypLEJugPV/am2ThS/1A/NDEbfEqC8kqGfHBml087DBwstKlFS+xpXOTzlY1Yk0EY6IKO3LrpYs54kIOTJalQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R6jPe6k15MttNSFMV/fFirbS6qJfPd27bF2XJuZRi+U=;
 b=adGbeX8FeHAOnDKYZyQt2JvlpfT90IftazQxB0+JkRuqx/dzx11LieHO+n08mwxATSNiP3nLongh7xC2JxYmk75AlStmi8HRW156kWAb4X3jOOxo8qm9kK96sfcTtjBfyy5ZRrCIx+D88P+jZFh22T6fD7u5URJRmHjLjf6t4NpfJ1hTAx1Q+lxVx/AG4C5j+w1EXyWwFiwvVvabLPnjYWwWaRo3q5XUr3ek31QNgpHtKU275xi82omWZ9y1b+VW/ifafW90nWn9Q58sxax5YTHicxHuBu0alSN3kjwfglJlZEoe83q+Wq3NsAvibxIE+HDVslhSCgK2RnD4WuTi9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R6jPe6k15MttNSFMV/fFirbS6qJfPd27bF2XJuZRi+U=;
 b=nCia7mICVgrxj8+QLW8sciAtSilQvGNCJFZcGQQF5Ml0AsP1DWhA4HyLvISFkgQuwIqx0x5TniZW6KdJiNUBvDi3S26O1ayPB3bJ6lP7LFv4TrckdNBiJBsiacSXu3iiwgs55+YEtnOjYk5m6DYnLogR9hvUD+fO++rLKGz6h8E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7516.namprd12.prod.outlook.com (2603:10b6:930:94::9)
 by SN7PR12MB7811.namprd12.prod.outlook.com (2603:10b6:806:34f::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:26:33 +0000
Received: from CY8PR12MB7516.namprd12.prod.outlook.com
 ([fe80::b6cb:7a8c:fe0f:b9cd]) by CY8PR12MB7516.namprd12.prod.outlook.com
 ([fe80::b6cb:7a8c:fe0f:b9cd%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 11:26:32 +0000
Message-ID: <63ce4624-811e-4dee-a405-68c19f0220e1@amd.com>
Date: Mon, 7 Dec 2026 16:56:23 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 3/3] dmaengine: zynqmp_dma: Add per-channel reset
 support
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Michal Simek <michal.simek@amd.com>,
 Michael Tretter <m.tretter@pengutronix.de>,
 Harini Katakam <harini.katakam@amd.com>,
 Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Krzysztof Kozlowski <krzk@kernel.org>, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, git@amd.com
References: <20261204-v7_reser_series_adma-v8-0-f160586a3b9c@amd.com>
 <20261204-v7_reser_series_adma-v8-3-f160586a3b9c@amd.com>
 <axL3gATGwRqWBBHJ@SMW015318>
Content-Language: en-US
From: "Golla, Nagendra" <Nagendra.Golla@amd.com>
In-Reply-To: <axL3gATGwRqWBBHJ@SMW015318>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4P287CA0026.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:26f::10) To CY8PR12MB7516.namprd12.prod.outlook.com
 (2603:10b6:930:94::9)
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
X-MS-TrafficTypeDiagnostic: CY8PR12MB7516:EE_|SN7PR12MB7811:EE_
X-MS-Office365-Filtering-Correlation-Id: b13b36c7-d782-4ced-d09c-08df5454f21c
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261021123027099003|261022075727099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	UCPMhYoAHLYIYMV7A6jJ630R5PpcVQM3J6CaOv15BCw1t9mXIDfDdFfcOBJAFfF6c8mheXQvs4tw5ATEIq0T3jq0hX7oLmc7n2cd51hjk9Iya0A7JXjo3Dx4zXXUlVCGB8RZCibvTDXFunLnyOF1M0VjQXZNkJDWRz35uKhtmC4AIQ37a9iMwqiXbPlqpMwmoc85CEDCrn7yr1X6cyqAdwtBdYgwi/PnhA8n9HrZqICjASRjGsCLz5kaLjOBlWAD7szVeJ4YBrcLj/ARF6/T2phTcSKkKLQha2meZdHzonbdJs3GyfAMslWqh8v+dcMAe7HzUQUw4rAP5AxuRRVPa64dj1FnlbO4Q8Hnb6UldQ+BHBmUeGMot7iY8oO5IEvShDwssWoh6JjlfANzWM4VEe1K4xIN1Oa0bl9Fp5IQ2OQsF+dmLuSFx5F4DhYzJ612Aa2eD/GxJGCntTShz+eppEybKB0Ko59uwhS++iWKKHN+OEwXeKI5IQyqVjl6iNAb3nejLuD3XBeN6gb696023zEG8tLIcPcnPKfHqqGpfiDHOlQW2l+2NLjRshzzuqBp78HAMpuiIzrIkBr8dzO9tVlLm1k9o5r6ndpTOn8f0/VL3WBLKVL4IeW5ouSf+sdaS78FZJMaeDzuws2nOIO8WYc6iYqkndMb2TiSym70WZA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR12MB7516.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S3B6eVZyd3UwOWNrNU9GaHlYMDNxRS9Ramk5TnlVd3dyZHZWTkhZUTZGbnVK?=
 =?utf-8?B?S3REWUc5ZUYxdGswREh3YWFKL1RVT3IyT2lRRGNTRHpJYUY1aXJMenBYZVN2?=
 =?utf-8?B?bnRDdU9tNjdOYWRXQkpscG92cTJzcUxyWWZVaHZjWFpoRzkwQnl3Unh3TU1u?=
 =?utf-8?B?cEdHWW1kQlZJY3dvcURXNkJFU3RHZmxuUURmb0Z0MUc1SU42RkVRZnAwNlV0?=
 =?utf-8?B?aHpPU1NxSXhyanpjMmlaYjR6Njk2eitZRWZyNFFEenZCcWtUQU5TYi9IRGI5?=
 =?utf-8?B?eVg3WndnT0padmwwRE1rYWJVWWlST1Nnamw4ekZkMmJIK0lEVnY3V0xneDE1?=
 =?utf-8?B?bE8wd0JhWi8yQW10NXcwRWx3cFVaczVoWFJVYTh5cWN3Z1E3RUZ0ay9hQmxw?=
 =?utf-8?B?Z250Zk82enZ0S2h3Vng4cHVQU3hOQTZOUGNOK1FvRUxCUHdVdFRNbVVnbHc4?=
 =?utf-8?B?enI0MEk1VXVMYkJIMXh2ZVh0T1F6clBrWGxQY3JHSXl4WWVSeHFERS8rdkxw?=
 =?utf-8?B?RlQ2dWdFR2w3Umo3TmZoUEdpNFZZdXJZenZCZTZDUEs0NjdIV0Jiemd0S2Fq?=
 =?utf-8?B?RjVudmNyRWdJZXhhTW1xa2JieXBYcktlY05EK3NhY0h0YkFVcEF1YU0rUGh1?=
 =?utf-8?B?MU92UDF2Z0RSMWFNUGtiNVpycGhRQnM4bGk0d3l6VXdZbEdrc2ZKRzhmeUt0?=
 =?utf-8?B?WVR2YUxrTzNzcDlwZS90RDV6Uk8rdUZJUHFVczhYTnYxKzFQd1kwMDZ1MlB4?=
 =?utf-8?B?RFFYRnhNTXVCNFpRWVBhbXZkNmpqajJIQ3g1TWl0eGY2aUxzakFhZDIzZDFU?=
 =?utf-8?B?QU5FY0xTb3RrbVFZM2N2Z2cxMjFiU0lSY2Y4QWR3eHg1M3Y4SXlzaDlGc0RR?=
 =?utf-8?B?OW8yREhaNnBwYWhBNmxpZ25DKy9zTjVKN3B2S0NhOHo5dnFUcXVCZjQyaXA4?=
 =?utf-8?B?Q0tHajlBQ0JuQ1N5enBzYUgvR1ZYSXIrY2Rtc0xhc2RMeVcvajRuMTkxVUJr?=
 =?utf-8?B?Z2h4M1hrd2lJMlFwYVMwY09Wb1ZkQVhQRXR6TTdmd0g1NTR4WUFCNFlzR1Jh?=
 =?utf-8?B?N0dsanJkSE5hUTFuY21XNnordEQyaU9NYWF4enZSVE82b3d0M1pxbnUreFRk?=
 =?utf-8?B?c0xab05kaW5zSzliMWFxWFhXOHZwdG5XSEpxWnB3M1hSSDVUSWYvUlcxRzhK?=
 =?utf-8?B?bkxDblh6V056SWpzMGh3WnM2dWV2RGZabk1GWVVoREVNK1N3TE15dGs2UWRj?=
 =?utf-8?B?S1d0ZkIxUDB6bk9DYVl4RDVaNmtGVVlXQ1JmSjFianlNbjVQc1psNytUajRi?=
 =?utf-8?B?SEQzTW1LL0xYQVBDenJsczZSYUw4cUdyckJQOEpGYlluaGhRbzNLd3NUTTFQ?=
 =?utf-8?B?WEJONWNpa3JhMU11ejNmQmUxVXNYMmpIUnJTZzI5cmR4dTJKODZmOENEdjJq?=
 =?utf-8?B?NHZIMWZGWGNYWEdhaXZFL2hoWS9Fb2NWajBLWG5LcU9DVzU3L2U5bTMvT3Fl?=
 =?utf-8?B?SGFISCtkTEs2bDc4NjhRQ0Y0Q1NHUWYrVURjLzd5YlVPaG13dTZiSElhVjdo?=
 =?utf-8?B?VUw5eTJzZG9TRFRqNEJOZWg0VjZDNmkyaWNQaytnK1dHOGRxNUlvSnJMS3U2?=
 =?utf-8?B?WFpNaHFuTUFTcloyRGlNaW9odi9mSXB3K0ZZY20yNytRaGg5VXVxME1tRUZy?=
 =?utf-8?B?ajlINno4eFRFY1ZXMXhSQ3lmeHpzTG9BdzJpMXUxQ0JYS3RENlFyenR4R2lG?=
 =?utf-8?B?cWNSVm4zSGFCYXdVSk83VjJFTkExOFViSkNOSHFTdXBsKy9nZHJmdEQxZVJP?=
 =?utf-8?B?RHVJbzRpMmp6OVBpTXpDbVlYa1QwVWZlWXhuczROYVM0MDZCUHE4ZWx4UUJj?=
 =?utf-8?B?c21oai9UZWdZbGdBZnJkRzBFc1VMMzIzRi9ZWXFZbTAwZklzY1JhYXNtZlNO?=
 =?utf-8?B?RlJNSGpkNUV5c05yMTk1bVdSQUN4RWFvbEozeTFpQS9jVVFoOFZvUWo2TmR6?=
 =?utf-8?B?b0c3VDg5alhMQ1NLelVHNmRtaXBMR0dlRXdhVVprVWFVanhPTWVWRjg4Zk5k?=
 =?utf-8?B?OCt1QkFnWEN0QStNQWhVaStFUjllOEpEK0Znc21wZFF4UVdsTkxwN01uMis4?=
 =?utf-8?B?VTBvYktLdGVsMjdWWVU3RE92Y3p4R1dSekpvTkVQTU0xV29xTFJ4eWpFQkZa?=
 =?utf-8?B?MmRNcms3QVZnTlBvck5GbDhwbTE2ZmJKeFhHVE5EZmd1bWl4cU5zcTRicSt1?=
 =?utf-8?B?QVExT3dSZVZCc296TUZaUW94YTJjSmZTVThwVDU4amZxOFVmYldVY0xBYXZl?=
 =?utf-8?B?d1BqOEFtN28wd3RvNGtqVmlhZm1ZTXd3aVpqdXZkakFnZC8waEtSUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b13b36c7-d782-4ced-d09c-08df5454f21c
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7516.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:26:32.7150
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ru4orKo7VE/g8NCVdNaP8TKYIGy7G2Mj2W60jO9xoAjTQ2xVswPlAgFPFNgx2snjz2UKjS08D0WUeIK4XzZZ+Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7811

Hi Frank,

On 12/4/2026 10:55 PM, Frank Li wrote:
> On Fri, Dec 04, 2026 at 02:28:20PM +0530, Golla Nagendra wrote:
>> Versal Gen2 and Versal Net expose a dedicated reset line per ZDMA
>> channel. Trigger a reset pulse during probe using
>> device_reset_optional().
>>
>> The binding requires resets for Versal Gen2 and Versal Net and forbids
>> them for the legacy xlnx,zynqmp-dma-1.0 compatible. Since the same probe
>> path serves all three, use device_reset_optional() to reset the channel
>> when a reset is described while allowing legacy devices to continue
>> probing.
>>
>> Remove the generic dev_err_probe() from the zynqmp_dma_probe()
>> channel-probe failure path to avoid duplicate error reporting and to
>> preserve the original deferred-probe reason set at the actual failure
>> site in zynqmp_dma_chan_probe().

Thanks for the review
> 
> Use new patch to fix this problem, which is not related with reset.

Sure, I will split this logging fix from the reset patch and send it as
a separate patch.

This is a pre-existing issue in this tree. The failure path in
zynqmp_dma_probe() has had a generic dev_err_probe() call for channel
probe errors, while devm_request_irq() failure is already reported
internally through devm_request_result() -> dev_err_probe(). Because of
that existing combination, deferred-probe reason text can be overwritten.

I will update the v9 series in this order:
   1. dt-binding patches
   2. pre-existing issue fix
   3. reset-support patch

could you please let me know if you have any concern with this approach.

Thanks,
Nagendra

> 
>>
>> Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
>> ---
>>   drivers/dma/xilinx/zynqmp_dma.c | 10 +++++++---
>>   1 file changed, 7 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
>> index 3b7dfa53f972..044e853f7724 100644
>> --- a/drivers/dma/xilinx/zynqmp_dma.c
>> +++ b/drivers/dma/xilinx/zynqmp_dma.c
>> @@ -19,6 +19,7 @@
>>   #include <linux/clk.h>
>>   #include <linux/io-64-nonatomic-lo-hi.h>
>>   #include <linux/pm_runtime.h>
>> +#include <linux/reset.h>
>>
>>   #include "../dmaengine.h"
>>
>> @@ -930,6 +931,11 @@ static int zynqmp_dma_chan_probe(struct zynqmp_dma_device *zdev,
>>   	if (IS_ERR(chan->regs))
>>   		return PTR_ERR(chan->regs);
>>
>> +	err = device_reset_optional(&pdev->dev);
>> +	if (err)
>> +		return dev_err_probe(&pdev->dev, err,
>> +					     "failed to reset channel\n");
> 
> 
> 				     align to previous line &
> 
> Frank
> 
> 
>> +
>>   	chan->bus_width = ZYNQMP_DMA_BUS_WIDTH_64;
>>   	chan->dst_burst_len = ZYNQMP_DMA_MAX_DST_BURST_LEN;
>>   	chan->src_burst_len = ZYNQMP_DMA_MAX_SRC_BURST_LEN;
>> @@ -1140,10 +1146,8 @@ static int zynqmp_dma_probe(struct platform_device *pdev)
>>   	}
>>
>>   	ret = zynqmp_dma_chan_probe(zdev, pdev);
>> -	if (ret) {
>> -		dev_err_probe(&pdev->dev, ret, "Probing channel failed\n");
>> +	if (ret)
>>   		goto free_chan_resources;
>> -	}
>>
>>   	p->dst_addr_widths = BIT(zdev->chan->bus_width / 8);
>>   	p->src_addr_widths = BIT(zdev->chan->bus_width / 8);
>>
>> --
>> 2.43.7
>>

