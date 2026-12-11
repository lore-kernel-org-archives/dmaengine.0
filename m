Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796990194;
	b=XJbMrABuVMnEJS3P9n8blXo/I7A5Ppl+qbRCHi8hooNTUqQlTd0nBslLaWzR+9BJKwKC
	 I95t76liWfJTbmut595B8LjxUNKWUpGQrJGpY9paQ3Y5cUsxxUNaGkC+ICejDmCzsgiYO
	 aKqi9Qzc0qq700KXqU2ljY1DQr/M00ywwETIcNWmaoBW/PlrVP/JFVO/fT5+Zcp/Ln/h9
	 YZbsljmIBL8g3bSYk9SaLa0j39s/W5fnyeK6uzDgLdsidg+mqsSZoFOru+oM5BS6ZyuTg
	 lfwfhl2hEMtxMaPtZD2uA/YPJA/A7JzJ8Z+eOVu4I0onzJQY0AUIBvT+4uzZBjDmvIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990194;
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
	bh=0RhdA3YdC0ObH2eY296BzjLp1wTqP/8ez+dCYj6lnZA=;
	b=xLVUPlu7hFKB/ovvOCvt7izmwNve6bMgea20wpDF9Wf2B/VgTRDXyAiUQe+y+A6GAWIm
	 NsVsbeMy5Pc8WjERyrz6JvSmfxssPa4oa6320r0xOG38o1/FwxmF+/wEHOKYk2mi0BZT0
	 +eys3Kkwrj1GvmJjBiEiKyzdzc0aZp9qY7jxCvZDPgppgM4ieuME26UEATvYxRik+A68P
	 UHidSdGe7hgVDFYKZ++U8SCCXsCXd6TXNekIGsDkm8e4PO9//nwYyFA+UJnuXKlloFyGE
	 9DlOWBsIrHrdzsDi0RmP0jm9/M8LxN10LtTIV9gOK8K3POOh3BlzSE69W+1Ingl/9jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yPCJLtSb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.8
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013008.outbound.protection.outlook.com [40.93.196.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB99606A31A;
	Fri, 11 Dec 2026 11:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB99606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yPCJLtSb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WXnbQiAMlXvRn06FLDirDf7V4S8wOfp/JaGR01/hsVpwed03ZXuDmHM3WUzWcg/hIq3E7z99ZnxMuYVFP9no7LW3Drm/3suf4HXUAqte1GXnYGjVe4WjOFU9yl7F4eww5nm1qX80z4b+GM/OR+5oiQ9RxJ4mY+CilKvjTkc0X7NJ7WRi2HEXFYMoARzy52pREUJhfwrsvOVcB27OUG/iCsAOYZoKWl1v37HfhsH4JjT6ln9HSIwMRFVmWAKcxH8DtQB6JZIaCydG8ME0y7RIkFDyoQqvuCdAxzY94Lsq1ugbR92yXqI4oJRPtaAag78MA5F4LhkMg08xRrh8UVg3jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0RhdA3YdC0ObH2eY296BzjLp1wTqP/8ez+dCYj6lnZA=;
 b=N7PRSXj6WYME6vToRpwKKL7MRt7/H8Gvse5x7BSRdh7FcUVU5Ce4ps7FJmuEJkIsTQ9ygtrvO+7qnVQcSwxEfb8HWX8JMDYu9seXOYsD4TtfmtICytUjBXqCy0Gr+pXjrm+UnhQKZlbkDYAAKsrEf5CiEvbhgi0UvUiRbuDBjec08wx/+qT8oAoRWVmYZdytYq1mqxdEhtRXXidOsK+fzxd2XsLAXqJjKlG1jmRU9DVlQ/q9Ko/m4KN6PT3XFr1oLeBvNIjgIZ88pgoaJrgXfHUgObrPaDhWAODmQvQ4HXD7YO+cJTSXnL/5WM41bW/lAVlaDaXxrTHa4M5X8oxt2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0RhdA3YdC0ObH2eY296BzjLp1wTqP/8ez+dCYj6lnZA=;
 b=yPCJLtSbS3ysIex9FG8Job23ID2R6VW4R7Uo9XmWMGP+1D46e+ANTTTEmlo+wbyje6YvLoV7JtBQHkZxMa59zjyx53z0rJGOOLQfZfU3egrnoR2Yl5vkEUdNmScvN48Njv5COj6bL55eR76tdV7HQTBQVLcObbSwZEmRpI9VPYM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7516.namprd12.prod.outlook.com (2603:10b6:930:94::9)
 by PH6PR12MB366721.namprd12.prod.outlook.com (2603:10b6:510:3de::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 11:56:29 +0000
Received: from CY8PR12MB7516.namprd12.prod.outlook.com
 ([fe80::b6cb:7a8c:fe0f:b9cd]) by CY8PR12MB7516.namprd12.prod.outlook.com
 ([fe80::b6cb:7a8c:fe0f:b9cd%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 11:56:29 +0000
Message-ID: <23b9a326-3b49-4956-b37a-df7237a5e40d@amd.com>
Date: Fri, 11 Dec 2026 17:26:23 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 3/4] dmaengine: zynqmp_dma: avoid duplicate probe error
 logging
To: sashiko-reviews@lists.linux.dev, Frank.Li@kernel.org
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org
References: <20261210-v7_reser_series_adma-v9-0-381e4198ffe3@amd.com>
 <20261210-v7_reser_series_adma-v9-3-381e4198ffe3@amd.com>
 <sashiko-outbox-260715@kernel.org>
Content-Language: en-US
From: "Golla, Nagendra" <Nagendra.Golla@amd.com>
In-Reply-To: <sashiko-outbox-260715@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4P287CA0094.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:268::9) To CY8PR12MB7516.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY8PR12MB7516:EE_|PH6PR12MB366721:EE_
X-MS-Office365-Filtering-Correlation-Id: 040ffde1-d28e-4829-f9f9-08df577dcaa8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261022075727099003|261026140227099003|261022113327099003|261009223027099003|261022105027099003|6133799003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	wASobmdocBYnRtVa+6/heUc0Sk73p20nWASwSN5kqGkDJKDqiLJLssej46dqs5PjDfZWKn/YHW7At9+YotZkjbDja0XEKhogMME6AmJ1gzKCap590s+s9Xt8sy79rmI2TNscAF8UagDqLg7jiSALyc46XqqfIFoENyzN/TIf38fyn9mHmYSawr8K+nPbCaMNljsUSVMLELJrL9oilwiogdD8pfIe9fAdKC8FkTZrYe87bTTPYOgeRFqHF4V7RBGlsEWbk2TwJuBlYlM1WjYWoDO/zhaiSdnBFy57HPGdsj24j2p7RBUWp/18+rMAduOcqQ1Go1i2xkFQCdZkbf4oep+VyZ+t1FcFQxw9sjTbmLbORqZQqGN2yQmBrrnHyXBQ6kfnPMhoNhJHzJqiV6qKJ72PTRGueG5FtPweuypEMTLa52YaGxVKOYhisK8yzk7vQWvKi2ax8cByjyxTNtBLMeMtEV2rcJThe2iJRiAJ3VljA2oH5XQ4hspkJcnoKHgcqbSzWys8rBkFHB5ZCOTyA822DJVxL6ciPa0A52DnY0WSeGLlyQZt0Snoaw/vHISQ+2X7oKN21nE234vgdQ+7JnqmJAFp8PwXYkibMkwwVYaixDuNb0Uil07Z/Y1gEHRTv4854sTPPSpAvmOK5efTDD65hGTg5o910sJWqtlIPbE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR12MB7516.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022113327099003)(261009223027099003)(261022105027099003)(6133799003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cUdmVlVnR1ZIVlM2NDg5N09TWUdtSDdmRExDOTlnOTNrSlNyQ0R5WTVvaXdz?=
 =?utf-8?B?NHRFWjFMZzFKdGlNWXIxRWlWd01ERmZpYks1RUNURktraHZqa3RiOWRDNXoz?=
 =?utf-8?B?WG9Da2QwNE1hYUtyN2N3WFZlbDhsa1dEN2VyZ2VjYUI4NHpSYlBCdnRIS1Yr?=
 =?utf-8?B?WEN0QmVDaGZCT09zWlV2OTNCUjdUcFdKSFVIdGg2ZTBvN0kvdlFneTZ4d3Qv?=
 =?utf-8?B?MktJdk4xU3VGY25neERXZ29aeEZ0MGZ5aGRUdzVhcUNCa1dmdXk1R3Q2U3I2?=
 =?utf-8?B?RmhES2tTUkVMeHhwN3pvR09Kd3FpOUhodjJqSCtQelNLZ2l5NGsrOUtWMzhi?=
 =?utf-8?B?bU12S2YyQ01ML1MyN0g1RXAvR2F1Umpmb1FCazlBUDBDOXhzbXh3RG5VOHVp?=
 =?utf-8?B?M0tqNWh0NEhHdituMm5PQUMxbXdFZ1E4eUVKTVJ2ZEFPZ25JcWVhYU8vWDRT?=
 =?utf-8?B?VUFUVTFUcXpTNURWbitMUGFzamZCZkRjM242bHRtbFpOSmxYUHJ6ZjhwN0Zm?=
 =?utf-8?B?QndCN3cybEFsMHRrVEVta0RvKzBOVVdRRUlhU2hQRHc3SHh0TTZSdnk0Nlg2?=
 =?utf-8?B?WnlnVUt2NjlNSGEremIrOXc2VVZFL21ldER0ckVkaU1pSmU2Zys4a25qSWhp?=
 =?utf-8?B?anNpTE8yQ3p1UmVBRG1BNjN6bU1aLzJsWkRPbDE1S2dhUnl0WWJ4N2FZbTYy?=
 =?utf-8?B?QXNLY21yZ01wZFRVRWZ2bndDdURpVXZQODN1KzdyU2M4M25ucDROVnN4V095?=
 =?utf-8?B?UU50NXJ0emRDdmlFcWxnL1Z6cER4MHRQRDFXYjRobjBqRnpta0s0cWR6Y0l4?=
 =?utf-8?B?K1hqdzRCZldpdHhJeHZtZGRNdnNiUkdBRHVCSmFQR042NGZlVjNEanNWS3Vz?=
 =?utf-8?B?TjU4YVh6Y0J1VGpNbGFZdVNrUW1wVCtPdkY2L1MwUWRhczZ1S3YwR0JueWM3?=
 =?utf-8?B?RGhrN0hiMXBGOHl3QklML0JybjNNU3BseGFQOGFGS1h6dCtnY21ybVhhTTQx?=
 =?utf-8?B?N2dlZVROR3RKY1FPY3NGZWpQelQ0a25CV3JSOEJjMUNJbW90dEt2aVhjZFZD?=
 =?utf-8?B?MEFCOWhWNklZQ3k4b01SNmlML2x1bVI4K0lNZGhFNFJnWHhqOWQxNWxVckpk?=
 =?utf-8?B?RTlsTDlYUU5FODFUbzNtaFRNT2JiOWYzYU0vNjdIWFRSM2MzMG5tZk5NdFAx?=
 =?utf-8?B?VGJKaFpjbWRkUy9DczY1cXI0eXFnVXZCbUlsVlNHY0hRVFRsZWdHRmlzQTBq?=
 =?utf-8?B?ZC9tMjNJUFZ6MWZzZm1yZTNxYzEyT2J1ZWU1bTFXbVRmQ1VkY0xKa2N3K1ZD?=
 =?utf-8?B?MVptb0VSUXlTNVU1bWFhcUliR2pkbjdYQ3lWM2VwbHE5UzRidGJza0FyRW0r?=
 =?utf-8?B?SXlPNWFHK24veEZsSStVREhTamxLK1lZU2Z2RXdRSmFuZlBmYWg1NmIxRDdp?=
 =?utf-8?B?bmRGWXpzQlVpRkg1MHZnbGUrSld6ZmxqK2RML09UWmJKSm0zVkMyU0lBdkJ2?=
 =?utf-8?B?NkxrV2k4YWtoUExRcjlqM1NrNlBRM2tkWEpORDJxcC8wVjZuNEFNTFdQS2FM?=
 =?utf-8?B?NXFIT3RQOEtFQ291V1NNWEFWU2JoSTN3djhCTFJRMmROaHpZRmpvWmFPOW9w?=
 =?utf-8?B?a2lUR2RlaElodnZid21RMzJKaEpuN2xqZXpKUzlReXkrWmFaTHFLdE1OemUv?=
 =?utf-8?B?T1lmVXJZY20rZEFZbVFkYk9DbnNHUXJiK0xmWnVaMW10clJVVzZ0QzhVWjEz?=
 =?utf-8?B?ZFpNdS9wNTROeGdPbDFteURxR3c2Y1czV1BXWHlHWVVYeXRiQUhNSU5oVnkx?=
 =?utf-8?B?cEhVU0tpc3NWYi8vY0dieEx4ak90WmJ0dG1jZXA1ZWEydFQzU0lsU29QNE5W?=
 =?utf-8?B?Qy9CRW9ZYlM4VnFod2JXYWdvT1oxY0hkbWhwd1BhK1JkNnlGbzZ2ZzBmaWxR?=
 =?utf-8?B?TnVrUHBuRHEvNTcvaXBNay9iYVdLM0J3c2JhcjdSTVdUT0ExVitZTEg1N2dy?=
 =?utf-8?B?SFlVM3hjTUNXSnptRUtVSHlDWjJGY2J4Zi9pb01iaWhPZFhvY3ZDRDBPZjh1?=
 =?utf-8?B?V1Y4UnRlaFZlY0hxRlUyZnI0UE5wcjFSSzRoc3I3ZFVaZGxJdGZBaFlzY3NH?=
 =?utf-8?B?bmpWZFIwaXcvMlo1MWlNMDdrN29nVmI1WWRWK3JaZTRGMmt2Y2t5OTBIN2lp?=
 =?utf-8?B?SlVqUGtqSWNBMUlNQW80OWVtR0Zxd0FUdmNZUmcrdGRHQW1rcWsxeThiQ2Nq?=
 =?utf-8?B?c1VBbkYzazF4OS9hbjlNeGMrOFJRdmlrTmtRK3crRTFKRmkxYk9acHFKaUJU?=
 =?utf-8?B?dzlGTmhSeG1naUdaRHpJWHNOSFpiV2hNWHQ1YnkzL1ZQL2k3T1JIQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 040ffde1-d28e-4829-f9f9-08df577dcaa8
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7516.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 11:56:29.6127
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: laqw6jHH18wDeyr741ZXwBy1UXslOkkRzq3SAfPB/PkyQh6xUSHYGqIZTRZ/hk9o9DASTCHdgULZaHXhqIrrCg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH6PR12MB366721

Hi,

On 12/10/2026 3:14 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dmaengine: zynqmp_dma: Fixes tag cites commit predating IRQ
>    error logging
> --
> 
> commit 398d1cdebab01a73aa41beccf7e48fcf84fd99ac
> Author: Golla Nagendra <nagendra.golla@amd.com>
> 
>> dmaengine: zynqmp_dma: avoid duplicate probe error logging
>>
>> Failures from zynqmp_dma_chan_probe() are already reported at the
>> failure site. request_irq failures are covered via devm_request_irq()
>> internal dev_err_probe() reporting. Logging the same failure
>> again in zynqmp_dma_probe() adds a generic duplicate message.
>>
>> For -EPROBE_DEFER, the second dev_err_probe() call can overwrite the
>> previously stored deferred-probe reason with a less specific string.
>> For other non -ENOMEM failures, it produces redundant error output.
>>
>> Drop the generic caller-side dev_err_probe() and keep error reporting
>> at the original failure site.
>>
>> Fixes: b0cc417c1637 ("dmaengine: Add Xilinx zynqmp dma engine driver support")
>> Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
> 
> [Severity: Low]
> Does the Fixes tag point to the right commit?
> 
> Internal dev_err_probe() reporting in devm_request_irq() was added in
> commit 55b48e23f5c4 ("genirq/devres: Add error handling in
> devm_request_*_irq()").  Backporting this patch to older stable trees
> without that commit would make devm_request_irq() failures silent.
> 
> Propagating -EPROBE_DEFER from platform_get_irq() out of
> zynqmp_dma_chan_probe() was introduced later in commit 0266dac57019
> ("dmaengine: zynqmp_dma: Fix chan probe/remove error handling").  Should
> this cite that commit instead, or drop the Fixes tag?
> 
Thanks for the review

The comment references incorrect Fixes tags, and those tags relate to 
the devm_request_irq() implementation.

This patch does not modify or fix devm_request_irq() itself.
devm_request_irq() already reports failures internally via dev_err_probe().

The change is limited to zynqmp_dma_probe(), where the additional
dev_err_probe() call is removed to avoid duplicate reporting when
zynqmp_dma_chan_probe() returns an error after a request_irq failure.

The caller-side reporting path in zynqmp_dma_probe() originates from the 
initial driver support commit:

b0cc417c1637 ("dmaengine: Add Xilinx zynqmp dma engine driver support")

For that reason, I used this commit in the Fixes tag, since this patch
addresses redundant logging in the zynqmp driver path rather than in
the devm_request_irq() implementation.

Thanks,
Nagendra
