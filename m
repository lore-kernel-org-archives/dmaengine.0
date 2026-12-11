Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010509;
	b=q6yfUS95cmtGBA7vPVvtnMDo/VThYTGhk9b3TqOmoX3K9K09p31sjt2yR6Uv8wjajwAj
	 IWF5IOuXusLcIoThkmIliJT+7qeYAgN9HuC5MrPQ7rCaiicn4sG5H1X7ZaDi1DsecwvK/
	 Expgxc1/yqYdvQbHkUZ40EqWwN7T0LHOXBIBHpcrunbDoGEW/+rrfEpw4tpw9K86/bSMZ
	 Gk4OqrxPtjrry/s15kLBis6TcjeP0HB5WKCyLR2Qdro41p+JpjYscIonwWn7sw0Dh3IhO
	 9QoDI62Ip7lzG50Byg1hnKOqZvZixjHBkOfJxI/gyPfd7roZM5nX9/FM1Mlv6DjGPxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010509;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=FMThQKrSHKrLCFt9NvuRnP/K9fRF8ohqYZYH3gathvs=;
	b=o9giir+QvWcZwuaN8esiTNoD3VTYp6SJ/E+bfAeQimjpsqPwRpUWnlyMbLUuaqMylSUr
	 6jfv2sAqfpKAmsfiiSyXR1BpnuTxnW7LGJs2x/gbUw5Wp44NITbG+9mAT8UXpU2Atq8MC
	 uodNR19ck2sQ80S3d2MIaDff7To9iona4iWnWH5OxQ/oVGnf2CBEp4DcLX/xnnS3lI1bh
	 Z0DNqCQf0JoEizM0om7gIW0z5nhDTzV4HSjc14foTzBbUERmYBreFhKv44jHrBMvyz8p7
	 oFj5Lz1TdDKBfdypSHUvExlWnU3/Zf62q/f4nOxuhz+TfsXRqpLRgG6f68t5NU2YGjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=mR2K21IF;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0198606A31D
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 17:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0198606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=mR2K21IF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1797010500;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FMThQKrSHKrLCFt9NvuRnP/K9fRF8ohqYZYH3gathvs=;
	b=mR2K21IFSQZhvtMAFkjHIBpMfXWlSOs6THBLplVIHjcp5GFSTk2OHA/a7nNQW+IFMRJRhM
	+wjlR7eiLPiGBKAuC6nVu4gVQ27hyrmgdVSfOSZHNSPFcm95jgBirNoOgvJgHleKNGbk4z
	2PCmDDuJZ7ajRfhDtPlcIPB7PPYw2mM=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id c06f3fd9 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 11 Dec 2026 17:35:00 +0000 (UTC)
Message-ID: <25aff929-bc0a-4f55-89b0-e0f63965257c@kernel-space.org>
Date: Fri, 11 Dec 2026 18:34:59 +0100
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
Subject: Re: [PATCH] dmaengine: edma: update email address
To: Frank Li <Frank.li@oss.nxp.com>, sashiko-reviews@lists.linux.dev
Cc: imx@lists.linux.dev, dmaengine@vger.kernel.org, vkoul@kernel.org,
 Frank.Li@kernel.org
References: <20261211-master-v1-1-b489f1181e50@kernel-space.org>
 <sashiko-outbox-264106@kernel.org> <axwzAyJX9DKr1XqL@SMW015318>
Content-Language: en-US, it
From: Angelo Dureghello <angelo@kernel-space.org>
In-Reply-To: <axwzAyJX9DKr1XqL@SMW015318>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 12/11/26 18:29, Frank Li wrote:
> On Fri, Dec 11, 2026 at 05:22:29PM +0000, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Low] dmaengine: edma: original copyright years erased and replaced
>>   with 2026
>> --
>>
>> commit c95857822a20b52636e82a938703c03574cd9470
>> Author: Angelo Dureghello <angelo@kernel-space.org>
>>
>> dmaengine: edma: update email address
>>
>> This commit updates the company name, email address, and copyright year in
>> the file headers of the Freescale/ColdFire eDMA drivers.
>>
>>> diff --git a/drivers/dma/fsl-edma-common.c b/drivers/dma/fsl-edma-common.c
>>> index 513b0f4e5be21..afc330e1561f0 100644
>>> --- a/drivers/dma/fsl-edma-common.c
>>> +++ b/drivers/dma/fsl-edma-common.c
>>> @@ -1,7 +1,7 @@
>>>  // SPDX-License-Identifier: GPL-2.0+
>>>  //
>>>  // Copyright (c) 2013-2014 Freescale Semiconductor, Inc
>>> -// Copyright (c) 2017 Sysam, Angelo Dureghello  <angelo@sysam.it>
>>> +// Copyright (c) 2026 kernelspace, Angelo Dureghello <angelo@kernel-space.org>
> 
> Suppose needn't update years. Do you change big part of code after 2017?
> 

no, i roll back years so on a v2.

> Frank

-- Angelo

