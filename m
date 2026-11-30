Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022471;
	b=vSa28ifK5LT8zcnEoweNvzhzp2gt6zDS4dv5cAD9Qn9LCskwN35adkbpdOySkCXxk3Yw
	 J5rHDqpNbdLt76WcvvTv3b+atiGq0asXbbf/e4hf/uxJdB5SaGOogG5+mIXHstC/EZJqZ
	 KLEvvgNd+65LyW1zteKZk0S6h8dT99oBaA69OOC6cKHEiTnQMEppVp1yqiwSaHgdSbW7u
	 ek7eJSNlvhYs82ngsCji3jOHXdqmB/uebaed8jiOste2aM6Yg81/ui5kup4V2RWTU0t5v
	 Gdb0EZutCqLZ7gCDrryV+klqdiwA4oSDkLxnfPSCab4kwoi4SN6YwqEwOu7mxlN46tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022471;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=H8hvvRpKITg7vgDslRuhG3cqCOAnmw5pLgmgAcoJQws=;
	b=Brv1RdN3VuYG1//gJutbZNDY1hCxHYAntlAD30GcpEKA8P5Qm5lmns/UQ6DtQ0iYyWkU
	 5xqCk+idoP+QoAuib2LaybF4eZjmyrdcfRLkBP3ds/TzUY3cFjYiOpDw2WTtP3kyqM+gc
	 8cwSa0BcuRyt/gTPyE48KY1Uubv49gArzjwqI2773+hWFo+15YUp6/744+k6DKpAsg4Cm
	 qROIFnaLiFSHIJpjthxDrbuO9E9goScz71sJ8YyviBd5vtg2aKxwAQpifU1ChzMcNwvpe
	 fXMhUcTsNAnKuOTBalUgODF8Uy9HctvSuHA3P9WN/Bmo0PJrMlubHqkfn3BbelaF85A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mLIn2qNg;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810ED606A31C;
	Mon, 30 Nov 2026 07:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 810ED606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mLIn2qNg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796022472; x=1827558472;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=H8hvvRpKITg7vgDslRuhG3cqCOAnmw5pLgmgAcoJQws=;
  b=mLIn2qNgM2MGcrWf2RQ6cpH3KXA2rszaYcNs4oqD4+jFS4mTkDslbAnl
   g/E6VjZ8bMhRoN9KScPbDGVLOt5yTzYdsAh/J/sdmeVDHaCnD7LLqntbk
   AOI2wTx2CCbQCkRUlrlGuwk8kADuEWoW+d4a8itmjPl2Mh86uhmz6SA86
   FquLVLs8zAZhF9JRBwyz2lU0dLdyzsrbw9y41oAL6Ee1jT/n3wWDkdu/a
   PZ3OGuEJbt65lAKHO0sf2YEDy9hqCAVMRXsvx6EpaAVXf/7Tf5c+fuCBF
   Cmg2/xzv7OHnpN22/YGJG324H+PS38Q2Hu4XsJ9ROlnVDZBkUMq6kxzIU
   g==;
X-CSE-ConnectionGUID: 2GkftR/gQ0O6WmMSNkW9+g==
X-CSE-MsgGUID: CC7+0HimS/+FL/kqEsFZiQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4743317"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4743317"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 23:07:52 -0800
X-CSE-ConnectionGUID: iyNwl2mbQxG6JumB0HGQ/A==
X-CSE-MsgGUID: YFRmaHdSQF2jQkad/SlRAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13465774"
Received: from yufei-super-server.sh.intel.com ([10.239.92.104])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 23:07:49 -0800
From: Fei Yu <fei.yu@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] dmaengine: idxd: No shared wqs without shared wq support
Date: Mon, 30 Nov 2026 15:13:36 +0800
Message-ID: <20261130071338.3120264-1-fei.yu@intel.com>
X-Mailer: git-send-email 2.53.0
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

A wq is shared unless WQ_FLAG_DEDICATED is set, so on a device without
shared wq support (no ENQCMD, or no PASID) every wq starts out in a
mode the device cannot use, and a wq goes back to that mode when it is
disabled. Since a disabled wq keeps its group, the next device
configuration fails; on the Nova Lake IAA, the restore after an FLR
halts the device once iaa_crypto has released its wq.

Patch 1 makes dedicated the mode of every wq on such devices, at setup
and after disable (the fix, for stable). Patch 2 rejects "shared" in
the wq mode attribute there, so the invalid state cannot be set from
userspace either; it is not needed for stable.

Tested on Nova Lake (v7.3.4 based kernel, idxd and iaa_crypto built
out of tree with this series): module reload, PCI unbind/bind and FLR
10 times each with iaa_crypto bound, all pass. With wq0.0 released by
iaa_crypto, an FLR no longer halts the device ("HALT: iax0 config
fails" before), iax0 stays enabled and wq0.0 stays dedicated.
"echo shared > wq0.0/mode" fails with EOPNOTSUPP.

The series is based on dmaengine/next and also applies on top of
"dmaengine: idxd: More error handling fixes" v2 [1].

[1] https://lore.kernel.org/r/20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com

Fei Yu (2):
  dmaengine: idxd: Keep wqs dedicated without shared wq support
  dmaengine: idxd: Reject shared wq mode without shared wq support

 drivers/dma/idxd/device.c |  9 +++++++++
 drivers/dma/idxd/idxd.h   | 13 +++++++++++++
 drivers/dma/idxd/init.c   |  3 +++
 drivers/dma/idxd/sysfs.c  |  2 ++
 4 files changed, 27 insertions(+)


base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0
-- 
2.53.0

