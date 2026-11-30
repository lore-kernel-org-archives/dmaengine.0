Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055189;
	b=oJLNkBbvgV3ljnXtZZORo9NKz+y4FcXYx32fdal3F6uVOYqSlhAzkxVxLC/bZszKHguZ
	 K8zSeGnx/KOelFYRQ10+Gdu5Cd1QYDv2yg7Op94y61vsv59v8258KZwyb/dj6wJ02Um64
	 FZfyd/uFvizIQ1P98G9NI19dszJQmuYKQ/cDeEs5c6REceKuEi5V4kpxOV2h6yZfJLwJd
	 6CVa6ShOwGB6a8XZ70Yehlskf2QosTsw9AnOYG65b+96HunGcmtEBZe8GSR1bkfUDiP06
	 sCGTvC8GXBP2nM9boebEwvZTFeQ2QQjMSTXvS52JUUhqScdoiPn849QggSSV9Ha1E9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055189;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5Yd636lwXHBN1Hn+kcsK6fThao813DHUMXkiKCydKuU=;
	b=twEjQxxzeNRfPGMSCiiDXrVTod2M5R+gtCSeU2+yb0EdhaGSgMCJZdzzEFWt2bO0vbRx
	 qHRHGi0M/VsimOnBIVddFqo4kZoGhf6lDpUVNjaQfT3ylIP9ySiZLQxydMqh8A/7D3Jq3
	 2vZZ5HE9O6nPDGbMX2Y8WHQdAOjVI87ls0MgN7/j952PuT2KPyNo3UqVgNkwB82szAZDO
	 9znPYZ8aRKMNAxUPaAQvImnbRJYL6KgQHTb5JbOSgmlLUWq7PRiByrwu714KFpXbOKpgm
	 LyqTkiwa+t8D3+yMjMYQG1LRqOsSo26VNaelyW0NuULeDMFQ5fCFGubCsnU/hvnt/OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NXl2M3mt;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C94606A31C;
	Mon, 30 Nov 2026 16:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C94606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NXl2M3mt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796055190; x=1827591190;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=5Yd636lwXHBN1Hn+kcsK6fThao813DHUMXkiKCydKuU=;
  b=NXl2M3mtmOHS4drEcafrVS9lUpuqZ/8BZOLI+oYJIDJKnX4Oc4Fqj+2b
   LlbgcjHDfHFRLp0o99+Pw3nfQfuohuBv+A4MCNW7x1hYjtxEo/6WFS1ql
   PYP69YUyn+zlYjGRQFxGeplUY0EfP0pHgXOU98+4YhHvxLeUuoUW9Gti2
   ZTQrOe7sg4cD0j0vmCPPsYt2fm2o+23EZcAtkr5E70xjpiiKH6jKx40aY
   G8tMngHQTcKO0i36NrBAHujbIvq3r72NyNAcLmvQG97ww6EdIN82EijVL
   aqjkgbX+DlHx2TdzHCZrK8HvpM+sfepHl2UNaxEt/ML6/vErJku7twIbH
   Q==;
X-CSE-ConnectionGUID: AlmdednwQyi5i+ybMGjNNw==
X-CSE-MsgGUID: Ls/T52aASf24G5ReO0Lf1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4894224"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4894224"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:13:09 -0800
X-CSE-ConnectionGUID: mJwoAaM1Rp+GfuvZrwX3bg==
X-CSE-MsgGUID: anhh2YNTSbG0tN3rktE4cQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13577547"
Received: from cooperst-gp92.amr.corp.intel.com (HELO [10.125.110.218]) ([10.125.110.218])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:13:09 -0800
Message-ID: <19b9c24d-cc88-4e7d-a330-e98acf20503e@intel.com>
Date: Mon, 30 Nov 2026 09:12:57 -0700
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
Subject: Re: [PATCH] dmaengine: idxd: Fix deadlock on interrupt handle
 revocation
To: Ziyu Zhang <ziyuzhang201@gmail.com>, vinicius.gomes@intel.com,
 vkoul@kernel.org
Cc: Frank.Li@kernel.org, kevin.tian@intel.com, dmaengine@vger.kernel.org,
 linux-kernel@vger.kernel.org, baijiaju1990@gmail.com
References: <20261125113553.94215-1-ziyuzhang201@gmail.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261125113553.94215-1-ziyuzhang201@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/25/26 4:35 AM, Ziyu Zhang wrote:
> idxd_misc_thread() is the threaded handler of the misc MSI-X vector and
> the only context that completes idxd device commands: it calls
> complete(idxd->cmd_done) for IDXD_INTC_CMD.  On an
> IDXD_INTC_INT_HANDLE_REVOKED interrupt it allocated a work item with
> GFP_ATOMIC and, if that allocation failed, called idxd_wqs_quiesce()
> inline to fall back.  The quiesce takes wq_lock of every enabled kernel
> work queue, so the misc thread can block there behind a command
> submitter that holds wq_lock and waits for cmd_done, which only the
> misc thread can complete.  Nothing bounds that wait.
> 
> This potential deadlock was found by our experimental static analysis
> tool, which analyzes lock usage and completion-based synchronization.
> 
> Embed the work item in struct idxd_device and queue it unconditionally,
> removing the allocation and its synchronous quiesce fallback.
> 
> Revokes received while the work is pending are coalesced; the queued
> work refreshes all valid interrupt handles. A revoke received while the
> work is running can queue another execution to refresh handles that
> have already been processed. Reusing the same work item on the same
> workqueue also serialises revoke handling.
> 
> Fixes: 56fc39f5a367 ("dmaengine: idxd: handle interrupt handle revoked event")
> Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>

Reviewed-by: Dave Jiang <dave.jiang@intel.com>

Looks reasonable to me. Were you able to test this?

DJ


> ---
>  drivers/dma/idxd/idxd.h |  2 ++
>  drivers/dma/idxd/init.c |  1 +
>  drivers/dma/idxd/irq.c  | 27 ++++-----------------------
>  3 files changed, 7 insertions(+), 23 deletions(-)
> 
> diff --git a/drivers/dma/idxd/idxd.h b/drivers/dma/idxd/idxd.h
> index ce78b9a7c641..03a73da22596 100644
> --- a/drivers/dma/idxd/idxd.h
> +++ b/drivers/dma/idxd/idxd.h
> @@ -366,6 +366,7 @@ struct idxd_device {
>  	struct idxd_dma_dev *idxd_dma;
>  	struct workqueue_struct *wq;
>  	struct work_struct work;
> +	struct work_struct int_handle_revoke_work;
>  
>  	struct idxd_pmu *idxd_pmu;
>  
> @@ -762,6 +763,7 @@ int idxd_load_iaa_device_defaults(struct idxd_device *idxd);
>  
>  /* device interrupt control */
>  irqreturn_t idxd_misc_thread(int vec, void *data);
> +void idxd_int_handle_revoke(struct work_struct *work);
>  irqreturn_t idxd_wq_thread(int irq, void *data);
>  void idxd_mask_error_interrupts(struct idxd_device *idxd);
>  void idxd_unmask_error_interrupts(struct idxd_device *idxd);
> diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
> index 4b827a329756..f3ade8036ddb 100644
> --- a/drivers/dma/idxd/init.c
> +++ b/drivers/dma/idxd/init.c
> @@ -108,6 +108,7 @@ static int idxd_setup_interrupts(struct idxd_device *idxd)
>  	}
>  	dev_dbg(dev, "Enabled %d msix vectors\n", msixcnt);
>  
> +	INIT_WORK(&idxd->int_handle_revoke_work, idxd_int_handle_revoke);
>  
>  	ie = idxd_get_ie(idxd, 0);
>  	ie->vector = pci_irq_vector(pdev, 0);
> diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
> index 6a25e1fd0e62..6d3355ce88f7 100644
> --- a/drivers/dma/idxd/irq.c
> +++ b/drivers/dma/idxd/irq.c
> @@ -24,11 +24,6 @@ struct idxd_resubmit {
>  	struct idxd_desc *desc;
>  };
>  
> -struct idxd_int_handle_revoke {
> -	struct work_struct work;
> -	struct idxd_device *idxd;
> -};
> -
>  static void idxd_device_reinit(struct work_struct *work)
>  {
>  	struct idxd_device *idxd = container_of(work, struct idxd_device, work);
> @@ -127,17 +122,15 @@ static void idxd_abort_invalid_int_handle_descs(struct idxd_irq_entry *ie)
>  	}
>  }
>  
> -static void idxd_int_handle_revoke(struct work_struct *work)
> +void idxd_int_handle_revoke(struct work_struct *work)
>  {
> -	struct idxd_int_handle_revoke *revoke =
> -		container_of(work, struct idxd_int_handle_revoke, work);
> -	struct idxd_device *idxd = revoke->idxd;
> +	struct idxd_device *idxd =
> +		container_of(work, struct idxd_device, int_handle_revoke_work);
>  	struct pci_dev *pdev = idxd->pdev;
>  	struct device *dev = &pdev->dev;
>  	int i, new_handle, rc;
>  
>  	if (!idxd->request_int_handles) {
> -		kfree(revoke);
>  		dev_warn(dev, "Unexpected int handle refresh interrupt.\n");
>  		return;
>  	}
> @@ -216,7 +209,6 @@ static void idxd_int_handle_revoke(struct work_struct *work)
>  			udelay(100);
>  		idxd_int_handle_revoke_drain(ie);
>  	}
> -	kfree(revoke);
>  }
>  
>  static void idxd_evl_fault_work(struct work_struct *work)
> @@ -504,20 +496,9 @@ irqreturn_t idxd_misc_thread(int vec, void *data)
>  	}
>  
>  	if (cause & IDXD_INTC_INT_HANDLE_REVOKED) {
> -		struct idxd_int_handle_revoke *revoke;
> -
>  		val |= IDXD_INTC_INT_HANDLE_REVOKED;
>  
> -		revoke = kzalloc_obj(*revoke, GFP_ATOMIC);
> -		if (revoke) {
> -			revoke->idxd = idxd;
> -			INIT_WORK(&revoke->work, idxd_int_handle_revoke);
> -			queue_work(idxd->wq, &revoke->work);
> -
> -		} else {
> -			dev_err(dev, "Failed to allocate work for int handle revoke\n");
> -			idxd_wqs_quiesce(idxd);
> -		}
> +		queue_work(idxd->wq, &idxd->int_handle_revoke_work);
>  	}
>  
>  	if (cause & IDXD_INTC_CMD) {

