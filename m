Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030252;
	b=LOr8vvp4kDGWxTBi4U2ptwAja22u33HGJLemLuxF0uHVOoVeLN9vgQXCpbtOlOBojJQA
	 FF50/4s6UfiK7JcbfaznIg9Ajfbk9SzgQkWTrSzQb0lWWKiPLoXl43AL58pmcCf0T8Q53
	 tu4OJdzB1fUpr0yWyiDepEpfI8xGnb+K4bB+2P9Vs6yXIrVS49c28qEZ/5g4YnjhOdwgc
	 N5iGw+IZW2lKkZkrSFAGDnDex9X5llw1Yzg88uVe+PA4xeqCHti+kGk9WcigpLyspizaA
	 6K6ExX0IONLWuXKp7N6y3aFWaG2Ub8uJ+k//zId6quAev/RshOmDEnUFCTjUykmHJ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030252;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=PSt8NJu8xwdDOSSVXkYBAfsopA2E+hhGfhhWvWd9Q6E=;
	b=Wez7TEEoxzgyVSTj3aSNDK4s/h8/g2cpeuAFIqHi79NzhDB30GGCPFQ517fYvXowvwT3
	 +9NkUtPWACn42C5rDSqbq2jbX0P7hER4nD/B5fyxOu9Qv9EMhxIFjHmdgCAYU+6e2Lg2T
	 VimyYiCEJLkoFjWgMvTBuFmtH1aurXOWZFJZ3I20fnuz4jVsalF3g08F7eMHngLfp847g
	 Ed6mOCaegMHP89+UR/pjp12G80bApZDHCNyeOgVvvhvKXI5fc94Gb9JfYSz8HASUhqS13
	 4z/5/RvV6fJnLIs7RExSWw1aoawB6gCNdySsMkGxo9aTlqBpXq1fSBAMng6TFMfVG+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F7eu6leN;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC715606A31A;
	Fri, 11 Dec 2026 23:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC715606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F7eu6leN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797030252; x=1828566252;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=PSt8NJu8xwdDOSSVXkYBAfsopA2E+hhGfhhWvWd9Q6E=;
  b=F7eu6leN37gzW71kxT+UK3npaQ1TnxKVaMhtfMwlFeXTvCVhETjc+mVd
   wfVJnzP5fVtnNtqCO9sMOkodgtgxWJg2+GTxmOXGzxys7bwKWFSkWkHne
   NLUpLQuM1SPNhmp+OhomV/RqNqeheRICJY59lOz/KTEGWpjuNJ/UixLlL
   dGXrrWXR779VqtDsJIy8zcDCL72ifQW0S4So5HFMn+eT/oeHeZTqgGQqK
   A3dw3/bfqXRTSNwUCjFJ27pxB24RuzS+Dq+dCfnKFw0DNzcQbwqdAW04Q
   mFLQ3xNbgu+Arawtz/rFsffKEgggzvc4uwF43D8llYIA8XjCCaVQTpMtb
   g==;
X-CSE-ConnectionGUID: pmgUHM95T8y7bJTr8IPBCA==
X-CSE-MsgGUID: QQRyO/Z7Tbu/HwuUIVt9dg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6085359"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6085359"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:04:11 -0800
X-CSE-ConnectionGUID: 28eFsGvVQ4uenmSlVd2wNw==
X-CSE-MsgGUID: bFmuKqMpREmXxKOksnW3+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15954259"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.121]) ([10.125.109.121])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:04:10 -0800
Message-ID: <e997148d-e4ca-4e09-bcc7-9f6c35fa5c31@intel.com>
Date: Fri, 11 Dec 2026 16:04:09 -0700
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
Subject: Re: [PATCH v3 5/5] dmaengine: rebalance a dynamically registered
 channel under dma_list_mutex
To: Daniel Byrne <daniel1.byrne@intel.com>, Vinod Koul <vkoul@kernel.org>,
 dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Frank Li <Frank.Li@kernel.org>, Dan Williams <djbw@kernel.org>,
 Ruoyu Wang <ruoyuw560@gmail.com>,
 Zhejun Huang <zhejun_huang@linux.alibaba.com>,
 Changyul Lee <lcy8047@gmail.com>, linux-kernel@vger.kernel.org,
 Frank Li <Frank.Li@nxp.com>
References: <20261211152138.597608-1-daniel1.byrne@intel.com>
 <20261211152138.597608-6-daniel1.byrne@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261211152138.597608-6-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 8:21 AM, Daniel Byrne wrote:
> dma_async_device_channel_register() and
> dma_async_device_channel_unregister() call dma_channel_rebalance()
> without dma_list_mutex, which the function requires. It clears every
> slot of the channel table and repopulates it from a walk of the device
> list, so a concurrent locked rebalance from dmaengine_get() or a device
> registration interleaves with it. Public channels lose their table
> entries until the next one, and a device release can delete the entry
> the unlocked walk is on. The device's channel count is bumped without
> the mutex on the same path and dropped under it on the other.
> 
> Take the mutex around the two rebalances and the count. Neither caller
> holds it, and the helpers underneath take and drop it themselves.
> 
> Fixes: e81274cd6b52 ("dmaengine: add support to dynamic register/unregister of channels")
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>

Reviewed-by: Dave Jiang <dave.jiang@intel.com>

Using guard() may be a consideration?

Although I do wonder with these similar patterns, helper functions may also be considered?

> ---
> v3: Reviewed-by from Frank Li added, with my Signed-off-by as the last
> tag. No other change.
> 
> New in v2.
> 
>  drivers/dma/dmaengine.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
> index b923c0ab82a9..2412bc9a3fbd 100644
> --- a/drivers/dma/dmaengine.c
> +++ b/drivers/dma/dmaengine.c
> @@ -1137,7 +1137,9 @@ static int __dma_async_device_channel_register(struct dma_device *device,
>  		goto err_free_local;
>  	}
>  	chan->client_count = 0;
> +	mutex_lock(&dma_list_mutex);
>  	device->chancnt++;
> +	mutex_unlock(&dma_list_mutex);
>  
>  	return 0;
>  
> @@ -1159,7 +1161,9 @@ int dma_async_device_channel_register(struct dma_device *device,
>  	if (rc < 0)
>  		return rc;
>  
> +	mutex_lock(&dma_list_mutex);
>  	dma_channel_rebalance();
> +	mutex_unlock(&dma_list_mutex);
>  	return 0;
>  }
>  EXPORT_SYMBOL_GPL(dma_async_device_channel_register);
> @@ -1227,7 +1231,9 @@ void dma_async_device_channel_unregister(struct dma_device *device,
>  					 struct dma_chan *chan)
>  {
>  	__dma_async_device_channel_unregister(device, chan);
> +	mutex_lock(&dma_list_mutex);
>  	dma_channel_rebalance();
> +	mutex_unlock(&dma_list_mutex);
>  }
>  EXPORT_SYMBOL_GPL(dma_async_device_channel_unregister);
>  

