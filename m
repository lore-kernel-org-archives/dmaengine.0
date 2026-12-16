Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423657;
	b=kZrfEmzYMSlzkcnz3sz6p2VPpaDaElfCbZUs+LEje8pK1zCIvGN9SNdKmojlq3yw3fLP
	 u2NLaPMwV/9BAAQ2qibZhNP0i2SgM/mf1FF3S+BXwxQriryHmURXx6Ez7+8vsIjhug32X
	 nThpEjPnfBDLpeSASX3r9vRWALnXj+LMBp1PdTC470dNcRj3SCXKyIRhgBrjLtIH2UNPM
	 K5OTKyAla/9FBhUDVqJxQ4yfCE7mS5dqrKgeevqcfB569eKmePcO8A7+hLGjReCNlo/Ea
	 MzeUZw5uv60N8FVnxiW70nGtBpERZ6hmxluQ7B0gkJzqp54i828zHOOO/n53PrqpWTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423657;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=3Vvet0k5f/LN+rHktTF1gy5TxAScg/QsKE9QQfkn3RQ=;
	b=ZB+orhGue7NAKsHHTKAb+YXnvWsUqABzPDogO6xWtmbLNwRkElpsyh9M8YGRHVm+gE9V
	 V4s0Z9wgMgPkNqZfcNcvzTAxT0gTtv1OLxeR53dN3bGDSWxjEV+NJF9ARBFPwkgs8EFdd
	 /+Ybq16vODpSN7fpGuhIILgc1cqQ/cispZChKJYHkdc05PbcZ6bl/SvFk6u9y0WUvq/Yu
	 NajSWYsP9MqtGYMtX70lP3bbDtS3Oob4J77yAVB6tfpA/fnbPmJGYcM6sbZjnadD1e1mc
	 jSzCseL9rc6cOvf1LXo5zS0EPDZ5WnjmIkY/o3CqRWat1CzApcbaaKJ3JaHI0CySYjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eIpZK8KK;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF51606A329
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 12:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF51606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eIpZK8KK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797423657; x=1828959657;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=3Vvet0k5f/LN+rHktTF1gy5TxAScg/QsKE9QQfkn3RQ=;
  b=eIpZK8KKOrdfDRCv3jhABbzRQ3PncKO0TQv3EwB7aaAw2YLSbKRkABi1
   pEVx3OkXqCPMQulsOulujQhwVJHbL1ZiDJtjzEvGoCbF5OvoQDw6J3yxx
   KqSCN4i8Mb/qwz7VanqCDsxavMfK9dlMM2h2ajvje/I31xcAOKmmdtjDp
   R6xe8HLTv5LHGC3yCP3eBRZb6ubUiXdvFytsxz0jZPIOt6Dsoj6wA1Vm7
   QQyJlYWUB4iLIHtPgEDhpwGQReaFREIjrH+ViK2bqhT5g7t8DWkbtq1Ch
   t0iMDuqwBxr+OpjMAZksuctATg2IK4w+/r/FC4znaI23EgZtUfatIrejD
   A==;
X-CSE-ConnectionGUID: 7W0uyq0TRfqsn4W31pjhGA==
X-CSE-MsgGUID: TP5yj3KGSfGoXuVea0NWdg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6402081"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6402081"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:20:57 -0800
X-CSE-ConnectionGUID: i+AJ/V+pSh+4BdIcRTlJXQ==
X-CSE-MsgGUID: 1ESA3FZLRpi84S7KgWAacA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17394468"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:20:55 -0800
Date: Wed, 16 Dec 2026 14:20:52 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Chuanhong Guo <gch981213@gmail.com>
Cc: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Sia Jee Heng <jee.heng.sia@intel.com>, dmaengine@vger.kernel.org
Subject: Re: [PATCH] dmaengine: dw-axi-dmac: use dev_dbg() when apb_regs is
 absent
Message-ID: <ayKCJH1hz6s4WZNJ@ashevche-desk.local>
References: <20261216-dw-axi-dmac-apb-regs-dbg-v1-1-9810e9825856@gmail.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-dw-axi-dmac-apb-regs-dbg-v1-1-9810e9825856@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 03:12:47PM +0800, Chuanhong Guo wrote:
> The APB handshake registers (chip->apb_regs) are only present on
> platforms with AXI_DMA_FLAG_HAS_APB_REGS (currently Intel KeemBay).
> However, dw_axi_dma_set_hw_channel() is called unconditionally during
> cyclic/slave transfer preparation and channel termination on all
> platforms.
> 
> On platforms without apb_regs (such as Sophgo CV1800B/SG2002 and generic
> snps,axi-dma-1.01a implementations), this spams the kernel log with
> "apb_regs not initialized" errors on every peripheral DMA transfer.
> 
> Downgrade the message to dev_dbg() to match dw_axi_dma_set_byte_halfword().

This doesn't fix the issue. When ones want to debug something it will become
the even bigger issue (as debugging usually involves more messages from
different pieces of the kernel). I would drop the message completely.
If anybody really need this, they should consider dev_vdbg() or even better
the trace points.

-- 
With Best Regards,
Andy Shevchenko


