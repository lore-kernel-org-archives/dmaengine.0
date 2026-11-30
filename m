Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058218;
	b=PSInAa6D5S7ZY80gjlLlXNdF49lQsZ1QaIdbc/TTfPp4cbZ+CkuhNzTUnaxAAVha7i0r
	 Fq68NcIqXNA61EkO59v/KwLuf1/u7poOa2j02CyRjACRD3rr0nzPA4pyZcU4zZfPC2S5V
	 hYTNu9uQGhUbMIqpWlXGyUiDpxYnOSYfO+x2q4++kTOdUCax1KvwuyE2xA5pw40FmMRSz
	 kVnkZf456JzorfYsi8e37jR/r2aEh7M01QDWa1qmVjkDwHeHB22dTvPglJFrAohhbFRWs
	 0h7Sh4S846ZQNoRswUCYkyu4Nb/wuAHzn4ybBG/F5gE/sgErG++6Un3lcwECYSRJTGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058218;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OjxvnUIpq/EWOPAxRX5+xpGqOQ1ciwRTp7bjc1elmAg=;
	b=OiSXVkWwVry9bsutwn68Z4M2Av3Pvs9l9+M6GXV8Mr+IF95LwwCL7vILm70WJtlonEey
	 u3hXlQMTSJXcsZPJmf4vjCqZEMVGJ9HpEoz/rUAoh2pdaO+BfVFAVfIKrb+YD2Y7HANge
	 u3l2LmEpeg1V2jikfR3O+xZ5pbHDSbLEct0pN9K0Lz+Dfm3N7hMkPsl0m6OOoSG1jiVG+
	 ADfomvHwDw12i4Ix3tida2aZVO9S+DUrSEhjohlhBKBvQzuwKjFojpFUoTCpuAxRjeWOl
	 VKzh+rDCsCUW8/HJf8c8KV5nVGfCaxzSTzRPT2D/bIkP3SxwEe0/mT/hL7HReCZQn8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HpWTjh+b;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F33606A32A;
	Mon, 30 Nov 2026 17:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F33606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HpWTjh+b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796058218; x=1827594218;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=OjxvnUIpq/EWOPAxRX5+xpGqOQ1ciwRTp7bjc1elmAg=;
  b=HpWTjh+b5diIXpiGmOcWI9xOipCwf1mznx/KopENjBmgLkRZSNNmJpJe
   Gz2TLrCu0v51scFxpep6ACeZ+uABKIP2jq4jdTsf6jhWFAaU8WoNmH1zW
   +rj1MDZNtmP8+iVCM+FyuQv3vrRQboDKXOrhni6esHwTGuxm8or1SamZc
   QSJiIKYvXovbpHLnq9WZ31hddd87Aj7n2b6w8xUo/0PeuOqmWdPsy61pP
   jhja8zmGUh6SekpcZiwlG7v1IzS0b+WbItqZe03rS0gbOS3ADvtKYvGtB
   0Dndqbt14gorg6HZN3kYsRKw3HD4sUHbqa5MQtp1UrWKjxNbekGd83pRv
   Q==;
X-CSE-ConnectionGUID: EIyfh926T/S5KhYOQ+nVRg==
X-CSE-MsgGUID: TkKr3IYgRvyXtXzBvMUo9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4905232"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4905232"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:03:26 -0800
X-CSE-ConnectionGUID: borlscrjQbuzRv9MgwXrfQ==
X-CSE-MsgGUID: +mypBFRMSeKNt12MpRJGFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12786418"
Received: from cooperst-gp92.amr.corp.intel.com (HELO [10.125.110.218]) ([10.125.110.218])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:03:25 -0800
Message-ID: <e160537d-7f65-4bf8-96cc-11044c960fd9@intel.com>
Date: Mon, 30 Nov 2026 10:03:23 -0700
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
Subject: Re: [PATCH v2 4/8] dmaengine: idxd: Fix the device registration error
 paths
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
 Fenghua Yu <fenghuay@nvidia.com>, Shuai Xue <xueshuai@linux.alibaba.com>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com>
 <20261125-wt-idxd-fixes-v2-4-25a4691dfb9e@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261125-wt-idxd-fixes-v2-4-25a4691dfb9e@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/25/26 4:49 PM, Vinicius Costa Gomes wrote:
> idxd_setup_*() takes a reference on each wq, engine and group device,
> and idxd_cleanup_internals() drops it. When registering the devices
> fails, the error paths drop it first:
> 
>  idxd_pci_probe_alloc()
>  |-idxd_register_devices()
>  | \-idxd_register_{wq,engine,group}_devices()
>  |   put_device() or device_unregister() on each device.
>  |   The last reference is gone, the device is freed.
>  |
>  \-idxd_cleanup()
>    \-idxd_cleanup_internals()
>      put_device() on each device again, use-after-free.
> 
> idxd_register_devices() does the same, with device_unregister(), for
> the devices registered before the failure.
> 
> The rollback in the helpers is also off by one. With j = i - 1 and
> while (j--), it skips the last device added. When the first device
> fails, j starts at -1 and the loop walks off the front of the array.
> 
> Only device_del() the devices that were added, and leave the references
> to idxd_cleanup_internals().
> 
> Fixes: 7c5dd23e57c1 ("dmaengine: idxd: fix wq conf_dev 'struct device' lifetime")
> Fixes: 75b911309060 ("dmaengine: idxd: fix engine conf_dev lifetime")
> Fixes: defe49f96012 ("dmaengine: idxd: fix group conf_dev lifetime")
> Fixes: ddf742d4f3f1 ("dmaengine: idxd: Add missing cleanup for early error out in probe call")
> Signed-off-by: Vinicius Costa Gomes <vinicius.gomes@intel.com>

Reviewed-by: Dave Jiang <dave.jiang@intel.com>

> ---
>  drivers/dma/idxd/sysfs.c | 40 +++++++++++-----------------------------
>  1 file changed, 11 insertions(+), 29 deletions(-)
> 
> diff --git a/drivers/dma/idxd/sysfs.c b/drivers/dma/idxd/sysfs.c
> index d5ffc641c856..87fa4f43e27c 100644
> --- a/drivers/dma/idxd/sysfs.c
> +++ b/drivers/dma/idxd/sysfs.c
> @@ -1864,7 +1864,7 @@ const struct device_type iax_device_type = {
>  static int idxd_register_engine_devices(struct idxd_device *idxd)
>  {
>  	struct idxd_engine *engine;
> -	int i, j, rc;
> +	int i, rc;
>  
>  	for (i = 0; i < idxd->max_engines; i++) {
>  		engine = idxd->engines[i];
> @@ -1876,15 +1876,9 @@ static int idxd_register_engine_devices(struct idxd_device *idxd)
>  	return 0;
>  
>  cleanup:
> -	j = i - 1;
> -	for (; i < idxd->max_engines; i++) {
> +	while (i--) {
>  		engine = idxd->engines[i];
> -		put_device(engine_confdev(engine));
> -	}
> -
> -	while (j--) {
> -		engine = idxd->engines[j];
> -		device_unregister(engine_confdev(engine));
> +		device_del(engine_confdev(engine));
>  	}
>  	return rc;
>  }
> @@ -1892,7 +1886,7 @@ static int idxd_register_engine_devices(struct idxd_device *idxd)
>  static int idxd_register_group_devices(struct idxd_device *idxd)
>  {
>  	struct idxd_group *group;
> -	int i, j, rc;
> +	int i, rc;
>  
>  	for (i = 0; i < idxd->max_groups; i++) {
>  		group = idxd->groups[i];
> @@ -1904,15 +1898,9 @@ static int idxd_register_group_devices(struct idxd_device *idxd)
>  	return 0;
>  
>  cleanup:
> -	j = i - 1;
> -	for (; i < idxd->max_groups; i++) {
> +	while (i--) {
>  		group = idxd->groups[i];
> -		put_device(group_confdev(group));
> -	}
> -
> -	while (j--) {
> -		group = idxd->groups[j];
> -		device_unregister(group_confdev(group));
> +		device_del(group_confdev(group));
>  	}
>  	return rc;
>  }
> @@ -1920,7 +1908,7 @@ static int idxd_register_group_devices(struct idxd_device *idxd)
>  static int idxd_register_wq_devices(struct idxd_device *idxd)
>  {
>  	struct idxd_wq *wq;
> -	int i, rc, j;
> +	int i, rc;
>  
>  	for (i = 0; i < idxd->max_wqs; i++) {
>  		wq = idxd->wqs[i];
> @@ -1932,15 +1920,9 @@ static int idxd_register_wq_devices(struct idxd_device *idxd)
>  	return 0;
>  
>  cleanup:
> -	j = i - 1;
> -	for (; i < idxd->max_wqs; i++) {
> +	while (i--) {
>  		wq = idxd->wqs[i];
> -		put_device(wq_confdev(wq));
> -	}
> -
> -	while (j--) {
> -		wq = idxd->wqs[j];
> -		device_unregister(wq_confdev(wq));
> +		device_del(wq_confdev(wq));
>  	}
>  	return rc;
>  }
> @@ -1976,10 +1958,10 @@ int idxd_register_devices(struct idxd_device *idxd)
>  
>   err_group:
>  	for (i = 0; i < idxd->max_engines; i++)
> -		device_unregister(engine_confdev(idxd->engines[i]));
> +		device_del(engine_confdev(idxd->engines[i]));
>   err_engine:
>  	for (i = 0; i < idxd->max_wqs; i++)
> -		device_unregister(wq_confdev(idxd->wqs[i]));
> +		device_del(wq_confdev(idxd->wqs[i]));
>   err_wq:
>  	device_del(idxd_confdev(idxd));
>  	return rc;
> 

