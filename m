Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307095;
	b=2AqUisDV4D7+F5dHPwKNjj+tRh+KcpeZjbqFMSSb++/LrOGA12xHUJyk0wAsfrX19pCp
	 WI9MzbP16z3XsY06i9VS9R8AXi45GPLp8FPpC1UVacjYH+M7VmC0417QLcHTC1Y+Ftxs1
	 LxUYAGc/sRoo0ssBFip8mKh6o99mP1WZiDXU+7iamuHKw0xsgUAwxHhEoyPARL35jQyhf
	 zcFMyIuElJtH6Z2niXHXsMGsXL/a0ZCQK9XqpLqGiDeHEzCXwnqNoKCMZBn0gKeu+B5vn
	 IiW0tLT/2/5A7JlQUBB19IZGVX9qX77cMlUkU1TYuGaHZH9a6ZYlZEQ/MIkQ3XNlXQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307095;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=JzrKuvZo9h+16QN/y1rm6lqkZ61+Xi5q0cZYtzZxH1Q=;
	b=IBsswPDCKMMHGIap85H//6H3buThsCtKpuPK3Z0FhLDfkSTgQqX1gOjOwjrbeJo0RxQ0
	 meumHGOJun93U+ENaKHrE4m0nkZkmt3ciAa3NLIOtc85HUSldFGVEXvMQsDMV0f+O0LTM
	 JVFdX5wrqTtbEks/shOsMIex8RgambHL4kf3iTn1AmGYeov6yHAPTOe8i0y/AUzOGVaSd
	 V4aZ9YbxIypqHtNzFP1EB2+ESKx0Vd8+e1ysUcfEMQCLPao2QWw7NxD7eYhE1hSqxfUy0
	 sDE5WadSxUhHQlxRp4jYIM7zwl1bXMs+8ASgWeNnDrHkOmczpUPFju8L36nRQYlYnuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fCeidkm7;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CEFD606A320
	for <dmaengine@vger.kernel.org>; Sat, 26 Dec 2026 17:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CEFD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fCeidkm7
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2B0F74E41AD1;
	Sat, 26 Dec 2026 17:44:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D900A608A6;
	Sat, 26 Dec 2026 17:44:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 349E01155006C;
	Sat, 26 Dec 2026 18:44:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798307089; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=JzrKuvZo9h+16QN/y1rm6lqkZ61+Xi5q0cZYtzZxH1Q=;
	b=fCeidkm7fIM7mlgBvYF8jOvMOxz167yKJnFKA24+SLc2Btv6Okf6KxgYX12PiT41EksLZd
	wkYmvei3tMencA8EVCEGPX+aPqNF8Y0nCEFKPAha2F83525/bghh5VNSE0oP9ojVqNU1WU
	j3D07NfJuObBQc2a6NBoyi7jhgbcse0EODnVG5VXALHSY4FO5z2OMeOXQnmZKRFM0LBfiA
	eE8nhbAdCIGvuwBO8T9YyMSticeB7UJi6CRqjCIcsWdU2gXIVn+G8OLF7kJmvuMQ0rLGwn
	MN8TyWRqpahOyJ96D7qQ7NLlGq9/MwVKCmGCjamArxIDjIjl6ZaxFWWdorvpog==
Message-ID: <89723e4c-6a61-4532-b3ee-90c7803175b6@bootlin.com>
Date: Sat, 26 Dec 2026 18:44:44 +0100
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
Subject: Re: [PATCH v4 1/2] dmaengine: change dmaengine_get_unmap_data() first
 arg to dma_chan
To: sashiko-reviews@lists.linux.dev, Frank.Li@oss.nxp.com,
 "open list:DMA GENERIC OFFLOAD ENGINE SUBSYSTEM"
 <dmaengine@vger.kernel.org>, "open list:NTB DRIVER CORE"
 <ntb@lists.linux.dev>
Cc: imx@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org,
 Andrew Lunn <andrew@lunn.ch>, Gregory Clement <gregory.clement@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20261015155118.3063149-1-Frank.Li@oss.nxp.com>
 <sashiko-outbox-173122@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-173122@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 10/15/26 18:01, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential issue(s) to consider:
> - [High] dmaengine: Mismatched DMA device used for mapping and unmapping
> - [High] dmaengine: NULL pointer dereference in dmaengine_get_dma_device() during mv_xor probe
> --
> 
> commit 811fe2fcd19af9f3eb46610a12e2d1dc77b628e0
> Author: Frank Li <Frank.Li@nxp.com>
> 
> dmaengine: change dmaengine_get_unmap_data() first arg to dma_chan
> 
> This commit modifies dmaengine_get_unmap_data() to accept a dma_chan
> instead of a device pointer, automatically resolving the correct DMA device
> for the channel. It updates various callers in the crypto, NTB, and DMA
> test subsystems to match this new signature.
> 
> Link: https://lore.kernel.org/dmaengine/20260923-dmaengine_prep_dma_pq-v2-0-32ed65b8a9b4@nxp.com/
> Link: https://lore.kernel.org/imx/b40fa0d7-fbd0-4ee8-b99c-781d08c18838@intel.com/T/#t
> 
>> diff --git a/crypto/async_tx/async_memcpy.c b/crypto/async_tx/async_memcpy.c
>> --- a/crypto/async_tx/async_memcpy.c
>> +++ b/crypto/async_tx/async_memcpy.c
>> @@ -39,8 +39,8 @@
>>  	struct dma_async_tx_descriptor *tx = NULL;
>>  	struct dmaengine_unmap_data *unmap = NULL;
>>  
>> -	if (device)
>> -		unmap = dmaengine_get_unmap_data(device->dev, 2, GFP_NOWAIT);
>> +	if (chan)
>> +		unmap = dmaengine_get_unmap_data(chan, 2, GFP_NOWAIT);
> 
> [Severity: High]
> Will this create a DMA API mapping mismatch for systems with per-channel IOMMUs?
> 
> The updated dmaengine_get_unmap_data() now sets unmap->dev using
> dmaengine_get_dma_device(chan). If the channel supports a per-channel IOMMU,
> this correctly resolves to the channel's specific device.
> 
> However, the memory mapping calls later in async_memcpy() still use the parent
> device:
> 
> unmap->addr[0] = dma_map_page(device->dev, src, src_offset, len,
>                               DMA_TO_DEVICE);
> 
> When the operation finishes, dmaengine_unmap() will attempt to unmap the
> memory from unmap->dev (the child IOMMU device), while it was mapped to
> device->dev (the parent device). This asymmetry can cause stranded IOMMU
> mappings and invalid unmap page faults.
> 
> A similar mismatch appears in drivers/ntb/ntb_transport.c in
> ntb_async_rx_submit(), which maps using device->dev instead of resolving
> through the channel.
> 
> [ ... ]
> 
>> diff --git a/drivers/dma/mv_xor.c b/drivers/dma/mv_xor.c
>> --- a/drivers/dma/mv_xor.c
>> +++ b/drivers/dma/mv_xor.c
>> @@ -789,7 +789,7 @@
>>  		goto out;
>>  	}
>>  
>> -	unmap = dmaengine_get_unmap_data(dma_chan->device->dev, 2, GFP_KERNEL);
>> +	unmap = dmaengine_get_unmap_data(dma_chan, 2, GFP_KERNEL);
> 
> [Severity: High]
> Does this introduce a NULL pointer dereference during device probe?
> 
> In the mv_xor driver, mv_chan_memcpy_self_test() is called during driver
> initialization via mv_xor_channel_add(). This happens before the channel
> is fully registered with the DMA core.

Sashiko is right. This patch has reached net-next now through the various merges
that are ongoing, and I can see in my CI setup that Marvell Armada 385 (Turris Omnia) and
Marvell Armada 3720 (Espressobin) devices now fail to boot, stuck at "Starting Kernel...". 

I've bisected the issue down to this exact patch, and sashiko saw it before me :)

The patch seems correct, the problem is that the Marvell DMA driver does some selftests
at startup before registration.

I'll try to send a fix in the coming days,

Maxime
