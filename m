Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797327407;
	b=EYPZo1ouDBJ1WVJ+yNV8/psz4uBSMjfj9pgja4rxmYFbXiw8YFzKD+5LwkUVVH5A+xVU
	 l8RUaBcmWgw1nLGOG9U+P+C+U9PVxlzxh4xKn1OQdDXsqz97TFOgD8aA4CvulRHA2eEUx
	 O6cQDCTwK+qbH44M64/YJRh8xVPVtDj0kPiyy6y/QPAoHuV2aaUTFU/Bgy26bqa0Jj3LR
	 Q9iYEW3t7tX0+M80JRYVxy5aXTyfnwoA9UBvzbw1+3qBzvsVER639K/foF8GYcT/YV1mT
	 X6vZNPtZvw34gSAQw/2fYPjLPegAs7+htvSU21B68ZsL6uF9Zy4b388AunPAv99kHsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327407;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=WNH+On2QSOOFuoQ5W6mMbLFwXuDb05kyqyqWMqL8sII=;
	b=Vy+ylWOeZ0mf3C2lI1IrjRgJyIn13Gp78vnh1gjZoWmrJNLqdaZjFLv+++Mtg0iZtQTG
	 lhuZMC9UIraVoMGVkBWrinwrUkVZgQkQH/DzclWA4TkEK3rbQe17i3m9ltNmeTOReYnMS
	 ThaeaSaqQet4IroeYGeoRRzU/BqzvT3H9o2LFKd7v85we2qjI7tvsbcOMNWaCmHQQTkmE
	 p1x116wVcPuv3xfV5RNzWQrhZM+wZo1LS4iEYaCC0z42VReQj33V7mZVX0QtuBKNsNFtU
	 sLFiJr0bwTeJsN2UGrL/EeVc4haD7Pe6Cuq94RtB0Lne3FTeIwNRja3CAu8P0FL/+tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=iVRvuE4W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.32
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010032.outbound.protection.outlook.com [52.101.84.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE8C606A322
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 09:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDE8C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=iVRvuE4W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f9B3E8pBJXIn1HgvsEBnDe3x9l5L4KViARAb/OlwJdJlNmwG5eb/T0/Wp3lxnHSkTmFXWoCO1yM38YhZR1B7MhREAfOVTaru2KLUE2HgJu+m3+q+n7CDvNXsVPV/7CdCZUV3igMNgUEwfE3C1lNkioVfCFpYAYQli473F4iaO7hr63bbCLe6B4mcBckZBUGfUhuYwGrysm5OoQnpkYVxPST4zmaPeWZuX4nrgaO/zciYQpI7fY2rpIWbzc9eWziV98wwoZyHqK8P342bfBJGf2tRIcZJx0G9uZ6TZmrzoKF64aWQtr7D2eBQgnOZzgPzWyEJiUm0XszcxrKc73uynA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WNH+On2QSOOFuoQ5W6mMbLFwXuDb05kyqyqWMqL8sII=;
 b=hFOThQr2OGHhUVlCfEIz/xTq+MHx0R3ycNqQDXC+ta5xxhFLFdc5BKfiWuG0yk3BxGDrqGj01U3W/7i2ECdg39VAn0S5Xc7tBiIs0MMc0TmDsHFgsyXOpUUWBygDS41jNZcTKEdNcf2GKBrbYmKhu/PFTv7Xgw+cUOAwx5CnJA1EGEjIKfddggqmFmnu36epDiTjyVxD/++IXE4RVfkNFocTPGoA/5OyvpbEguswjA83hvV+XaaGu8HwSwmvz6OgU4Fjy4UIdlvK+SyJt1ePTXzTsYOugPwizmimEIqg4sG4QTRDuVT9T+tzXoiHjxEnFikiK93zQqiIcddP1cV+LA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=oss.nxp.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WNH+On2QSOOFuoQ5W6mMbLFwXuDb05kyqyqWMqL8sII=;
 b=iVRvuE4WjYI2CKqzQWELxzM0JiQfwSmJBzTiK8e2cmXe2Z4JwuCbTX/xZQ46RoUgmxn2rriqNQLPzFNkfC4rSxDhNDfIzJ+B16U1GHobmwC4Ho5056uexAI987f2Jr3mbtluaFZB+XzcCA5LCQxXcV2/fd9e2zcSDZ8impyVnfJiBEDU8nF/XCKf9N5C2KEMnb7q37ztsHW5FC3ymq8pKmXX9I7dcS1pyIG2dJHplTT03fijIp+2MB3QfUwN+VimDnGE/BvDoOcAT+add/Nn5UGZ7ECEKoICUtB4p2qB8zCGX0smQfQJTC6MKOlneUdaEUAvNsp7pwt485dIHH5ZWA==
Received: from AS9PR04CA0120.eurprd04.prod.outlook.com (2603:10a6:20b:531::7)
 by DU4PR10MB8640.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:56d::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Tue, 15 Dec
 2026 09:36:38 +0000
Received: from AMS1EPF00000094.eurprd05.prod.outlook.com
 (2603:10a6:20b:531:cafe::15) by AS9PR04CA0120.outlook.office365.com
 (2603:10a6:20b:531::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 09:36:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS1EPF00000094.mail.protection.outlook.com (10.167.242.91) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:36:38 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:38:11 +0100
Received: from [10.48.87.222] (10.48.87.222) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:36:37 +0100
Message-ID: <b1b5831d-1eef-45b4-bb40-41c20899e1ca@foss.st.com>
Date: Tue, 15 Dec 2026 10:36:37 +0100
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/4] dmaengine: stm32-dma3: validate LLI pool
 allocations and fix cleanup
To: Frank Li <Frank.li@oss.nxp.com>, <sashiko-reviews@lists.linux.dev>, "Vinod
 Koul" <vkoul@kernel.org>
CC: <dmaengine@vger.kernel.org>, "moderated list:ARM/STM32 ARCHITECTURE"
	<linux-stm32@st-md-mailman.stormreply.com>
References: <20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com>
 <20261208-dma3-fixes-v3-3-72c3911f23a4@foss.st.com>
 <sashiko-outbox-257037@kernel.org>
 <ayBynQQvlOVY5lu5@lizhi-Precision-Tower-5810>
Content-Language: en-US
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
In-Reply-To: <ayBynQQvlOVY5lu5@lizhi-Precision-Tower-5810>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF00000094:EE_|DU4PR10MB8640:EE_
X-MS-Office365-Filtering-Correlation-Id: 1971599b-39c0-426c-2c8e-08df5a8eeb29
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261022113327099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	viJOUsyt5aQXi54TlMoqnW2/RvplmowHGxBu0YKYMAM3pcIFwQhDEOwUE/iBAAyWWIIFPZf1eaY4NdEc2Br5pI2uGDALhSAbutmb211fyyN0nnSXl9Rmkvz+gKg3Q3LtN9y7kPQRs+M0Q6HHBHqEh8FvlMmx62fm5D2rtrBFl/IWBuwYalNE6ott8rUngXdUaXxTJJfDRU69MZMxgNlEkqofhFbJO7dwDP4vMQsxptmauSqFwMicMrXORrU0d/z1C7H3d8zpd9Yi/1V9zZJGS5EwcHe2/dA9kKKBJklxlmP18Q7eVOB8N0vD8nKmPoe692y3znkoHIR6sOZWqKLkaYApzMFXphjnVo9RymoE76f7D3te9cjNZIKMJ1PUEAsCKP46JRP2i6CZjnLa5EWgVibMslJl67BnuGsGYcExgVmHLaZch8Um91FL+JPIF8+F8c+wwaVzqCAi0Jbdb4Y2es02ohNKl5VIKsXJ8c5tMy8/MycBVXw8fwINAcka9MGUc+0lm+pz/idTm+DobUuNOfZwORge8nS0IdAQ1XHiaf+WoQwmAv+fQJfhpNjlc5taU4QkWg03PokGjoTzHPzYvnnYgkFP2o0vnljUWYKZIP+mbbQ0jxAscghCWltATNsVnjLDs1Gi3HMOmUylStx8Zw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261022113327099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fBuPYyf5Q++ktagxWTXJLqvvrj/logtMH9DeAOSWb0Fe+en9Ynp9ix6sBeIdmS+ac0c0z3dfqCiXeLgFWo2vqnDuIRFEU2D/mfgLTYT/CHmcrly1BXgWCA8FDdDJQ8dadCc1q2mhXUwIq1ps3qkkY5+aN2Hq3rnMVrbES5fQEEcgUq/kUEajW/+b4iIflGsgq27vEZMlD9sNAGFZaBOtB7JjSPDs4uzugArGUv4jb14+gktwDQAUGmGKCJfSVUbu6QfTBpZ3bV1uVobRyGstJXBTRzvS5BHBR5ZgQK434Ayrydw1WO0NEy7YnQx4Ca+m+a/JXUgwc+Te4rMh91jcq8lM9/WYtnqW+j2n2wvPjxrZgzTrKwydCZ1OXhmymOaG/cT8G3S/kFfwdMYjUUkk1n1F84D/fmO+7sfUAUVsxRnm1qDp7WrcL0UaAG3CK3xl
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:36:38.6173
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1971599b-39c0-426c-2c8e-08df5a8eeb29
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000094.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR10MB8640

On 12/14/26 23:50, Frank Li wrote:
> On Tue, Dec 08, 2026 at 04:33:56PM +0000, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [High] dmaengine: stm32-dma3: window check wedges LIFO lli_pool and
>>    breaks >128 LLIs
>> --
>>
>> commit 4de97994c69cec1a46af746dcbb5e9a3cb3d9232
>> Author: Amelie Delaunay <amelie.delaunay@foss.st.com>
>>
>> dmaengine: stm32-dma3: validate LLI pool allocations and fix cleanup
>>
>> This patch checks that all hardware descriptors allocated for a linked
>> list in stm32_dma3_chan_desc_alloc() fall in the same 64 KiB CLBAR_LBA
>> window, updates the error path to free the descriptor that failed the
>> check, and simplifies swdesc->ccr initialization.
>>
>>> diff --git a/drivers/dma/stm32/stm32-dma3.c b/drivers/dma/stm32/stm32-dma3.c
>>> index f7e3ad61c8237..afd6b61cbecdc 100644
>>> --- a/drivers/dma/stm32/stm32-dma3.c
>>> +++ b/drivers/dma/stm32/stm32-dma3.c
>>
>> [ ... ]
>>
>>> @@ -419,18 +420,38 @@ static struct stm32_dma3_swdesc *stm32_dma3_chan_desc_alloc(struct stm32_dma3_ch
>>>   							&swdesc->lli[i].hwdesc_addr);
>>>   		if (!swdesc->lli[i].hwdesc)
>>>   			goto err_pool_free;
>>> +
>>> +		last_alloc_idx = i;
>>> +
>>> +		if (i == 0) {
>>> +			base_addr = swdesc->lli[0].hwdesc_addr & CLBAR_LBA;
>>> +			continue;
>>> +		}
>>> +
>>> +		/*
>>> +		 * dma_pool boundary=SZ_64K only guarantees that one allocation does not span a 64KB
>>> +		 * boundary. It does not guarantee that all allocations of a given linked-list land
>>> +		 * in the same 64KB address window required by CLBAR/CLLR addressing.
>>> +		 */
>>> +		if (base_addr != (swdesc->lli[i].hwdesc_addr & CLBAR_LBA)) {
>>> +			dev_err(vchan_chan_dev(&chan->vchan), "LLI crosses a 64KB window (%pad)\n",
>>> +				&swdesc->lli[i].hwdesc_addr);
>>> +			goto err_pool_free;
>>> +		}
>>>   	}
>>> -	swdesc->ccr = 0;
>>>
>>>   	/* Set LL allocated port */
>>> -	swdesc->ccr &= ~CCR_LAP;
>>> +	swdesc->ccr = FIELD_PREP(CCR_LAP, 0);
>>>
>>>   	return swdesc;
>>>
>>>   err_pool_free:
>>>   	dev_err(vchan_chan_dev(&chan->vchan), "Failed to alloc descriptors\n");
>>> -	while (--i >= 0)
>>> -		dma_pool_free(chan->lli_pool, swdesc->lli[i].hwdesc, swdesc->lli[i].hwdesc_addr);
>>> +	while (last_alloc_idx >= 0) {
>>> +		dma_pool_free(chan->lli_pool, swdesc->lli[last_alloc_idx].hwdesc,
>>> +			      swdesc->lli[last_alloc_idx].hwdesc_addr);
>>> +		last_alloc_idx--;
>>> +	}
>>>   	kfree(swdesc);
>>>
>>>   	return NULL;
>>
>> [Severity: High]
>> Can this window check and reverse-order rollback wedge chan->lli_pool on
>> 4 KiB page kernels and break valid transfers with more than 128
>> descriptors?
>>
>> chan->lli_pool uses 32-byte blocks, which dma_pool_create_node() backs
>> with PAGE_SIZE pages (128 descriptors per page on 4 KiB kernels).  All
>> free blocks across pages share a single LIFO freelist (pool->next_block),
>> and backing pages stay in the pool until dma_pool_destroy().
>>
>> If k free blocks (1 <= k < count) from a page in window A sit at the head
>> of pool->next_block while an active or reused descriptor holds the rest
>> of that page, index k gets a block from window B and jumps to
>> err_pool_free.
>>
>> Freeing last_alloc_idx down to 0 pushes the window-B block first and the
>> k window-A blocks back on top, restoring the exact failing prefix.  Every
>> retry with count > k then fails with two unratelimited dev_err() messages
>> until smaller transfers drain the prefix or the channel is released.
>>
>> Separately, stm32_dma3_chan_desc_alloc() permits up to CLLR_LA / 32
>> (2047) descriptors, so any transfer needing more than 128 descriptors
>> must span multiple 4 KiB pool pages and will fail whenever two of those
>> pages land in different 64 KiB windows.
>>
>> Allocating each linked list as a single contiguous coherent buffer (or
>> backing the pool with a 64 KiB allocation) would keep all descriptors in
>> one window without poisoning a shared LIFO pool.
> 
> If your hardware have such limitaion, I suggest this method to fix this
> problem, alloc a 64k/4k a single contiguous coherent buffer when alloc
> dma-chan. reject all request when need more than 64k/4k descriptors.
> 
> Generally, needn't so many desc in real case.
> 
> Frank
> 

Hi Frank,
Thanks for your comment. It confirms my thinking about dropping this 
patch and reworking the whole linked-list allocation, since I also need 
to add support for LLI using internal RAM.

Patch 1, 2 and 4 are still valid, and patch 3 is dropped pending the new 
implementation.

Vinod, would you prefer that I send a new version without patch 3 ?

Thanks,
Amelie
>>
>> --
>> Sashiko AI review · https://sashiko.dev/#/patchset/20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com?part=3

