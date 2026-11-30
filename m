Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069341;
	b=urqyoVchqe2daVuLZEQkWtJEEn747oGu6z9aICpO9Nv2iN9Wt63g+BekVxjLXX7vE2KP
	 2S3JIqOLuaisnZr369CNxrfz79r47MkO+MQo5lKdcHyFyLZOBKxTd8k+6Yci1NsC79wAi
	 3vwswyDSuKu2TMpQZxaJ6X5Qhmy8yRNCgg3UvdV+y+tLYxWVcdtjnmQXB2U8bpyiPSh13
	 nlnuhmmomv6zYR9hNBd3kh3XhvXznKm2Ipv4Kdh+TVWTcnN4wUU04tKdm/ef8JqXhL28v
	 fcAFXL4anKfgk7Bji10EUwr5aUm6A2Rz2gMdlsotbQhHC5qeVplmbMp59FHCjq51n/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069341;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=904SrNuL9SnnRIb7psKX7wmcknEhycIMrItmVpLU+FA=;
	b=H1ewp3/m6sjOYOKKkXmjQjZ2tuYcwrOMFY/I7UAEIyujQAsVrZ3bhvb3SwnPhbetQS1g
	 fa3MUTQd6gJvAtwUiGbrsV8yf3kDjGJhbhcJImiHgzr85NPTgRRAtsCqJrX7fgDb7/vtR
	 SjZJR4bbiddk3YgBZWq+4WR0IXLtWHbLEaOS27wovwHu2vhboBP2WUi2bUzVKG2i+a+tN
	 liDl9JvZ0OcrUpeRQSyImmL2q2pJGEfES9h3jviR1OZZyhaFJWCDfH/3yWLxs/izyX9a0
	 /7gxfByCoohwuEn2KKCYQHt9gNEelBxVaTW+gNQ4U8viGK64SGBnQZIkveDCsD+I/tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AujfVWMh;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D918C606A32C;
	Mon, 30 Nov 2026 20:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D918C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AujfVWMh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796069340; x=1827605340;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=904SrNuL9SnnRIb7psKX7wmcknEhycIMrItmVpLU+FA=;
  b=AujfVWMhouAPMryjNk5Ij3fB7MdV3z6khlxz8PMgbXCyGO3FicQZc6JF
   u9ISjrG3KXsC+zPxoC8jriBkiSzDrQF011eFGPe2Ip1XNPJsaIcmFCQzy
   56faLiyBgnS+ZJj5TQi7GqfVMnlxLJTjLLvPwXtQfpOzVQApzcYIhe9lI
   LxQ6ofxTu/pwOsII5Dj+Q0LBYiAxmVGvOtYJKo+CS/WsPPyVeNsloek1L
   y99jXvsO8Is2+0tRCiVoJXtw/pmoSHdPmWQTTTvSHAycmlNGECFRydGoa
   ITBHz2EfGUvoSub5ivCeRgLqhPJ2WTwtVvCXivzei6gSmPdHNm8/qEI6x
   g==;
X-CSE-ConnectionGUID: lHxxVGr5Q6SbvG0fPRBxSQ==
X-CSE-MsgGUID: zyA4ELL2Qqiw/yWZBSzxbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4824811"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4824811"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 12:09:00 -0800
X-CSE-ConnectionGUID: xgItTaJ/QXGWp5oKvxIdlQ==
X-CSE-MsgGUID: CglGFrbSSqC7d4oybge6cA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13402876"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by orviesa009.jf.intel.com with ESMTP; 30 Nov 2026 12:09:01 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Daniel Byrne <daniel1.byrne@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Fenghua Yu <fenghua.yu@intel.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Ludovic Desroches <ludovic.desroches@microchip.com>,
	dmaengine@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dmaengine: add dmaengine_async_is_tx_complete() for channel status queries
Date: Mon, 30 Nov 2026 12:02:45 -0800
Message-ID: <20261130200245.1903366-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <atZjPjTz8iJQKFNj@SMW015318>
References: <20261019150632.4026424-2-daniel1.byrne@intel.com> <atZjPjTz8iJQKFNj@SMW015318>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 19 Oct 2026 18:36:46 +0000, Frank Li wrote:
> Does it should wrap dmaengine_tx_status()?  from naming conversion
>
> dmaengine_async_is_tx_complete() should return bool type.
>
>
> I don't that it is true. Supposed user can always poll state regardless if
> set DMA_PREP_INTERRUPT.
>
>
>
> Use sperate patch for such movement.
>
> Frank

> Does it should wrap dmaengine_tx_status()?  from naming conversion

Yes, v2 calls dmaengine_tx_status() instead of reaching into the
device ops.

> dmaengine_async_is_tx_complete() should return bool type.

It keeps enum dma_status, like dma_async_is_tx_complete() that it
replaces, a polling client has to tell DMA_ERROR from DMA_COMPLETE,
and dma_sync_wait() and dmatest use each.

> I don't that it is true. Supposed user can always poll state regardless if
> set DMA_PREP_INTERRUPT.

Sorry, I should have clarified. Any cookie can be queried either way.
What the flag changes is where the result goes, without it the query
is the only place the transaction reports, and on a provider that
tracks per-descriptor state the query that sees it end retires the
descriptor. With it, the provider completes the descriptor and reports
through callback_result, and the query only reports whether it has ended.
v2's kernel-doc and message will state that.

> Use sperate patch for such movement.

Done, it is its own patch in v2.

Thanks,
Daniel
