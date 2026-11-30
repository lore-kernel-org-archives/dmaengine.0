Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069342;
	b=L2KG6j5Om0HwhPhzNICHGc1K4luMBxJClI5API85VKWYg3y/w1hd5SYOHY1h2IhsKto0
	 yhUQfHfZPNYn99EW1DumsqihfGaha86ZjPFhQoxNcCBeMhJTGIt1yOb2ca0KcOUF2xE9m
	 10L9cAqAkfKXhX3q7Fpv24w+rU2g+p53NBc9DuxBUbxSorkOT7PKqx24XJWFzXS724ACR
	 AtgfLuCjVWQxdPsGgyMK5Yh4G8b4N8rI9oLj+kaNNNEo2GJPmWFWGaJVUXXTRVxQ1l99S
	 WmRU64RdY80iUNSSPfGJBMICgsC+DfcNr83nWyqowMCv4FAS1gHMYMhJGrkJnOX827g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069342;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vRjiaKAaA4g7FLm0e1y+q35dxdrZDs2rtc6OgFPAvJo=;
	b=BB/Ao3DER2Je0qQeJIQH+lnY16NL4i4Dfowf0CNwbp6DpuvWashGMfe1UpY2CGxblCII
	 3aAFqOIhhmkoTsj3Ytp3yfiC0Q7VKq3JaIqXqJpYRdqNqZ4G8NpjRc4UUZWy4an3IduxG
	 nia8AYeNAc9YNmMvEDGxZn70+5BN1exr58u3s+XnvZkJlSyCx1X4qrGtjvdF9lgAeiEX3
	 KoFoxGwv4CFlw1xnNaMFqxLm/bl1HHJRIug1dd0vFopTTUiGAqjClf+AVg4Biew8rA29p
	 Iy+vqEvZyjkBTVUy2QPmLyLwpYGadUMKd5Qa1nr0+BE0HKJ8EpCftwtxsYGEMb112VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LFKHiCr7;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FFD606A32A;
	Mon, 30 Nov 2026 20:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FFD606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LFKHiCr7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796069342; x=1827605342;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=vRjiaKAaA4g7FLm0e1y+q35dxdrZDs2rtc6OgFPAvJo=;
  b=LFKHiCr7nItzbBX6dZZWnNOLDQsz4z0Ni+AOiqxb84L93+oDtBaav0ns
   9zDIeV1bm5dfl5mL5GS29xjhMkXJkEr9W8Au07SPgZuaHM6+G6UT3Xyk7
   MVZPtzPlhUGQqjGBQxHzyLepLHoCL9eWrivjDMNEu13aep/SYcXGkhV3B
   kfyL7ajJ1qlInBy9RIGeyjAr9qjUqwvx4OOJV3oMKK0M1oX3KsDhjK5lV
   zkEuum5tOmTNUDPTFHQMaeT2O5BGmwLs7jH5pjH+pud196E7NuxedRcOb
   mE1E6WPeZnTUgHiMJ9gRZQfqHGv+kjy9KvvVbKr+vMqKu5VIZl+YbqTO9
   A==;
X-CSE-ConnectionGUID: ipNMyMS+Sb+5ovT+gz0g+g==
X-CSE-MsgGUID: Ofa8ddGNQbKPy7NZWA3mJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4824824"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4824824"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 12:09:02 -0800
X-CSE-ConnectionGUID: Yx2cdsWOTOKfBszYPXsehQ==
X-CSE-MsgGUID: EWAKUUvoRkG0VNs8YVZVjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13517824"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa001.fm.intel.com with ESMTP; 30 Nov 2026 12:09:01 -0800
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
Subject: Re: [PATCH 3/3] dmaengine: drop DMA_COMPLETION_NO_ORDER and DMA_OUT_OF_ORDER
Date: Mon, 30 Nov 2026 12:02:46 -0800
Message-ID: <20261130200246.1903375-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <atZpLBovBBsSGHPq@SMW015318>
References: <20261019150632.4026424-4-daniel1.byrne@intel.com> <atZpLBovBBsSGHPq@SMW015318>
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

On Mon, 19 Oct 2026 19:02:04 +0000, Frank Li wrote:
> Thank you for such cleanup. But I have not understood what means. Does
> DMA_OUT_OF_ORDER will never happen now?
>
> Frank

Yes, it can no longer happen. idxd was the only driver that set
DMA_COMPLETION_NO_ORDER and the only one whose device_tx_status()
returned DMA_OUT_OF_ORDER. Patch 2 makes it answer from the
descriptor's own completion record instead, so after that no provider
sets the capability and none returns the status, and the two values
have no user left. v2's message will reiterate this.

Thanks,
Daniel
