Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805379;
	b=NIfXwQC6b4zpYpXj4s1mTEaCb1dnqwmgEz3qyiy2ASKIm1eCwq00d+9zzh9yeB4b/GBL
	 0xLTkIx6eUJdezJa3hHeTQcoRkT21jK+HbZjEginV9k2ycHXtT8Pe/iGUtc8ST7Cu1Ja6
	 jL7ObcZZ6qTSZcJmC2Sj1fvbZW18fWhs3nmPoi0iBClZUm+U7jrNXJwVa0Ydg+Hm8Qykw
	 tMSavFBgKoXFaHj2KqxNGTpAOc7U+U+vTfVlstJbzjc3wfigCR8ruXk/BSffa//a8CAr+
	 d2lBdwb8NE7TKVUd9J1pFT5wJBaTLKurlzJhpkkbALZ2EyxyTgWfIfO8OwZlFor1MSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805379;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Q0lvcB/43v1QIchRa4kccioM7Ls0Emf/4O16+VKeyfE=;
	b=SKbhK3FBzSwxAJjqfXF4MHePgsE1tPPvgOQcrxOIPpEEru9kMRJ5u5PJSWhONkpqDH9u
	 FWQely7o4wlRnhdEDk5gc78xzEz2B0DimYoT10PVT5rnl+YSzijcULIQjdxdtqzkZaLbY
	 KDHD2d1eTkvM+isG7XpFOXL/N+e16kOciAR0P/MXakBpAveqZNQXFTSG+xI99wgtAbxD9
	 Vkx5iQVnfeQ9SaW7i2BJf52oUUQZTfwNlio58T9xkBzzJE9+Pbci+LlSsWvrEizCNm/q1
	 Y7K9vHTn69ZSZc8XLU2tRWMpnnSQYgmLiolCpJKKvFtBC19XETM1suen4udz7sFRRPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="bcD1m/wT";
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F217A606A31D;
	Wed,  9 Dec 2026 08:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F217A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bcD1m/wT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796805379; x=1828341379;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Q0lvcB/43v1QIchRa4kccioM7Ls0Emf/4O16+VKeyfE=;
  b=bcD1m/wTq0uA7fAf1kdJLHpdWiUXj/9B5f/wFzhwsZlgGSjFdwaSt5U8
   TdFgjfkfkrdaoYKNqUyLqAUtsNpeioP2KV2eI6dE/QklCW7lejwZbb6Vv
   J/km/qnTNl2YtGsG8l8FC6Xvkhim3bFSClOTEonhBmU0F4tvsnw6UfqxT
   +C/0GPXUhI98WEPMwN+nmCw7KMZt3HHDXTc/zKrpmISRpb795byQbWnvF
   j8IL+5kunn7/2wosPZr/gFmF25FT4X+93pTSqdoO1nIzghkJCSTq3nvIj
   3ssQumDHfmsvHZdAPi5T87c44FQ7lT7DPqVAtWwqmmTgc7OE7wp7QCGzi
   A==;
X-CSE-ConnectionGUID: mN5PhOiiSFyskiRFpHeRfA==
X-CSE-MsgGUID: XKpuAVBcQFGUBBxcN9acmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5769531"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5769531"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 00:36:18 -0800
X-CSE-ConnectionGUID: N95o4DFYSc+MTB1QjIJoBw==
X-CSE-MsgGUID: /rRig+UpR5iyVHBMAtKT5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="16845235"
Received: from yufei-super-server.sh.intel.com ([10.239.92.104])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 00:36:17 -0800
From: Fei Yu <fei.yu@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] dmaengine: idxd: Keep wqs dedicated without shared wq support
Date: Wed,  9 Dec 2026 16:42:03 +0800
Message-ID: <20261209084203.877917-1-fei.yu@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207081819.550247-3-fei.yu@intel.com>
References: <20261207081819.550247-1-fei.yu@intel.com> <20261207081819.550247-3-fei.yu@intel.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Sashiko review of v2 [1] reports two possible issues in this patch.
I looked at both. I don't think either needs a change here; details
below for anyone checking the review.

1. Sashiko: idxd_wq_disable_cleanup() sets wq->flags to 0 and then sets
   WQ_FLAG_DEDICATED. The cleanup holds only wq->wq_lock, and an enable
   of a sibling wq runs idxd_device_config() under idxd->dev_lock only,
   so it can see the wq as shared in between and fail with -EINVAL.

   The window exists, but this patch does not add it. Without the patch,
   the wq stays shared after the cleanup, so every later device
   configuration fails, not just one that runs at the same moment.

   The cleanup also resets wq->wqcfg, threshold and priority without
   idxd->dev_lock, while the idxd_wqs_config_write() of a sibling enable
   reads them and rewrites wq->wqcfg of every wq that has a group. So
   this is one case of an existing race between the wq cleanup and the
   device configuration. Writing wq->flags in a single store, as Sashiko
   suggests, closes the window for the mode only. Serializing the cleanup
   against the configuration is a larger change, and I would leave it to
   the rework mentioned in the cover letter rather than put it into a
   stable fix.

   If you would still like the single store, I can do it in v3:

	wq->flags = device_shared_wq_supported(idxd) ?
		    0 : BIT(WQ_FLAG_DEDICATED);

2. Sashiko: on a CPU with ENQCMD but PASID disabled (intel_iommu=off),
   device_shared_wq_supported() still returns true, because idxd_probe()
   sets IDXD_FLAG_USER_PASID_ENABLED whenever CONFIG_INTEL_IDXD_SVM is
   enabled and the sva parameter is on.

   That is right, and it is the older problem listed under "Not addressed
   here" in the cover letter: the flag is set unconditionally since commit
   853b01b5efd7 ("dmaengine: idxd: Remove unnecessary
   IOMMU_DEV_FEAT_IOPF"). wq_shared_supported() depends on the same flag,
   and device_shared_wq_supported() follows it on purpose: a stricter
   check would make idxd_wqs_setup() reject a configuration that
   idxd_drv_enable_wq() had already accepted. The Nova Lake IAA is not
   affected: that CPU has no ENQCMD, so the helper returns false there
   anyway.

[1] https://sashiko.dev/#/patchset/20261207081819.550247-1-fei.yu@intel.com?part=2

Thanks,
Fei
