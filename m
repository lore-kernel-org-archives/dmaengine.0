Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030045;
	b=zWEr2SShcPS7c7Ccs9hq8SffsGBR5a7YYRkw0BnmoJ0jvfc16iN5ctXq67x3SxizdWqB
	 xvOuQ0gcappgnAYEztY3YqOJ6DPnAhO3W/7Rw5VdXZDLhNWxotqQKBpKC57Y/3maO2nxS
	 yl9QzU8/H5svz9IEB0+kuqzUgXzNfKwabzLSVDHcqs9V4mGsWh1KV0+c1sa/tKuDp52UV
	 Mld3fDFKK1VqNqcOJUUcjsSmZ38rgR4eABLgStEv/6ZtToXYoHD/Y5MqpjFj/vDoxCJJo
	 WMt+ym9xSZTwf2vTUrOVgce+FV2r9EhqR5Skqg7YDdEl2WMGyenfYp7a31H+IFpajiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030045;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=j05UVuHW+bYKoMaKZu1F3KHsjrUf4Gd9IxV0MxwK7Ek=;
	b=LUbE0Ir0X5fhrPSxTcT5+kUPUd15DJ9L/6mKvTjlGRB8h/ml+goBTLFgLh7KpXZZUjpF
	 9vw/9P6J5q2pgBoymLR+/ype2YGWMkbKAmdQl84WJB3ec6tiD2AQlEUOakZXbGL/pA+nq
	 f/1F3PsGR7JO9hr4Zts17rXRtR9m96MCljC/zbuLtsyKtR3yr+PzIvH9badnAoN3hr7oc
	 6WaAEausMLdTksB34POdtCsvynUa9LeBUStfTwQfYwCOEoK04BvJEUZ81oMlDvZN0XLGR
	 Kc0rmyATitd+fAP+Yi+kWi3uhqIerPq8U8L3FX17p79iMcrfQAYjpbW7YHtwUR+JzzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ap6mnuXi;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86AB606A31A;
	Fri, 11 Dec 2026 23:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D86AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ap6mnuXi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797030045; x=1828566045;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=j05UVuHW+bYKoMaKZu1F3KHsjrUf4Gd9IxV0MxwK7Ek=;
  b=ap6mnuXiwEQjW6EYSqVIEC/ofVYggB9Q1E8Is5leWU9MKPQNNb0K9JSd
   NxTOrC1yrag3mdriBWl5Caq5min4M/lDkDzGPggDdgeD9YM/x8OO/bvz0
   2NBHZPHFlj69t+AEOXGfIe+zh4mLWmZ5fWmZ5lq6HBqw72snMNxw1kn2M
   /Ucj77jeQuwxa3QOHgtCZaXVEwoNL7Ip4zGanNw0BgoqwamBKqf9z/yId
   1GA6EbymWt0pfCV/S4t7yBAFzO4MlD8eK4fuQBS2UMeNlFtqyhPBGHTII
   fNBvzY+Egalz+Ge4pfBt1oopZDUoPspv6OuhHMMynjwpcvzog6AkJ2d9h
   g==;
X-CSE-ConnectionGUID: JQVCVWXiQbGdavJoEyX0cQ==
X-CSE-MsgGUID: OBX4dDjuRwuBUNjWbxNWcA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6085078"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6085078"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:00:44 -0800
X-CSE-ConnectionGUID: Aobt5HueQpyJ4sbgxsNazA==
X-CSE-MsgGUID: V+bLUvABSl2euimQhBsZlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15953120"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.121]) ([10.125.109.121])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:00:44 -0800
Message-ID: <deb4a71c-0e70-442c-b735-f62641e4d37e@intel.com>
Date: Fri, 11 Dec 2026 16:00:42 -0700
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
Subject: Re: [PATCH v3 1/5] dmaengine: put a channel device whose registration
 failed
To: Daniel Byrne <daniel1.byrne@intel.com>, Vinod Koul <vkoul@kernel.org>,
 dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Frank Li <Frank.Li@kernel.org>, Dan Williams <djbw@kernel.org>,
 Ruoyu Wang <ruoyuw560@gmail.com>,
 Zhejun Huang <zhejun_huang@linux.alibaba.com>,
 Changyul Lee <lcy8047@gmail.com>, linux-kernel@vger.kernel.org,
 Frank Li <Frank.Li@nxp.com>
References: <20261211152138.597608-1-daniel1.byrne@intel.com>
 <20261211152138.597608-2-daniel1.byrne@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261211152138.597608-2-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 8:21 AM, Daniel Byrne wrote:
> __dma_async_device_channel_register() frees a channel's device with
> kfree() when device_register() fails. device_register() has initialized
> the device by then, so its reference has to be dropped with
> put_device(), and the name set by dev_set_name() leaks otherwise.
> 
> Drop the reference, and let the release free the device together with
> its name. The channel's id is freed first, since the release does not
> free it, and the ida label that no longer has a user goes away.
> 
> The registration of a channel failed with -EEXIST when the channel was
> handed an id whose sysfs device still existed, which "dmaengine: Free
> channel ID after device_unregister()" [1] fixes. The registration can
> still fail for want of memory.
> 
> Fixes: 257b17ca0303 ("dmaengine: fail device registration if channel registration fails")
> Link: https://lore.kernel.org/r/20261110101607.13784-1-zhejun_huang@linux.alibaba.com [1]
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>

Reviewed-by: Dave Jiang <dave.jiang@intel.com>

> ---
> v3: Reviewed-by from Frank Li added, with my Signed-off-by as the last
> tag. No other change.
> 
> New in v2.
> 
>  drivers/dma/dmaengine.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
> index 2642abf105d7..b1cb466f376f 100644
> --- a/drivers/dma/dmaengine.c
> +++ b/drivers/dma/dmaengine.c
> @@ -1126,15 +1126,21 @@ static int __dma_async_device_channel_register(struct dma_device *device,
>  	else
>  		dev_set_name(dmaengine_chan_dev(chan), "%s", name);
>  	rc = device_register(dmaengine_chan_dev(chan));
> -	if (rc)
> -		goto err_out_ida;
> +	if (rc) {
> +		/*
> +		 * device_register() initialized the device. Its release
> +		 * frees it, together with the name set above.
> +		 */
> +		ida_free(&device->chan_ida, chan->chan_id);
> +		put_device(dmaengine_chan_dev(chan));
> +		chan->chan_dev = NULL;
> +		goto err_free_local;
> +	}
>  	chan->client_count = 0;
>  	device->chancnt++;
>  
>  	return 0;
>  
> - err_out_ida:
> -	ida_free(&device->chan_ida, chan->chan_id);
>   err_free_dev:
>  	kfree(chan->chan_dev);
>   err_free_local:

