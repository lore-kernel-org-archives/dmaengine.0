Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022476;
	b=jrWyegI909Db7HujfgChg9Sn4Al6QoZXCsXu+/qXSzzpc3hw+9hawKxukzHNAEVmvOJ7
	 tSEO3D2COtKl2ESMQOc7Mb8nW4RP4hwQnuabOgiy4BJB2T3EQXPsJrvsJAoScXePJoZXr
	 A2MMwgM0MPfnLYqA2gtbKY5Geeyt9xiU3Uc8RJ2TA1+uRXYnTFti3JHkgI1i3UkaSEMir
	 WH3YhL06n/y9kKXrAF1InP4ESev8Ej2t5tX8GoFk9VotFlzp76l08hcZ/ZDWerGe2wssh
	 FTtKDoJHzqcrnI9FNU0XrV9/DaA5+CgkrQX1F8PGwMPeZcPTMVakYBjfCzakvY3M2JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022476;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NEn2bAVU/1Idv1JTDaoHMir9PN2yXx3WY6szplbNgKE=;
	b=Kn36D/cLYajwvIN80NSUerkOxf4FRz5IIHOHxyU2ADfwoED2iI0MLJA0fj7RphMav28J
	 Ud2G7Yaw++HLjjFWNsbI/9FXBGDKjAkH479v8EUWfwC0jQuyGWZIZuRg+keeOMEXqGswT
	 ucBfU2TUrJpWkDfRo8tdR7MH0UCNyVjdn790MJVSm1Q5rkM12375OXjoVtvusRkD7xv4/
	 xIVhDJyXOAjqop1Q++vrxzJUJDd8FbQIAhNMxQqZWLkop5o/STgQurTDKclmFOv8tkQQH
	 N1Py3q+vn0m4PiTurXflA3Al7IRIkNVgUiN//dblaEQXTbWmQYkDsJCHFuo/BajQQRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fSMT06iJ;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899CD606A330;
	Mon, 30 Nov 2026 07:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 899CD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fSMT06iJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796022476; x=1827558476;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=NEn2bAVU/1Idv1JTDaoHMir9PN2yXx3WY6szplbNgKE=;
  b=fSMT06iJEH67gP+m2LKn/JdRHJ2j6OZ4Fit63CqwEr5F3klBmysnVo7m
   pJ3aQtROqVAZgVwJ7KUFQ1IKV6y7LP4Zes4G6hDFfHUQCXejiDy4/VkhQ
   iCiseIJ/O7hpxGIE1/KwN5jmYwxA4+y11cfeghN2jfRu2qU+i/baYGhcI
   9Ir0bV31fEXZJ/pgXqorA+dcVhh/s7dRZITJ0gmZzVL7hGrgeRI23tJR8
   E009QcXmEKXi0oxYjxM85wt0vaduWx/ftNKS56iU9AMwuT1j39vlUmo//
   yahy5s3tOtvY0b16FT3W7bB53VwBuMThCbJM+Fd2MNEoRgp/zFQ6SR+Yi
   A==;
X-CSE-ConnectionGUID: VIoF2vU9Q5OJnJWxs71joA==
X-CSE-MsgGUID: Jpe+Vb3bT2qRpoNRC+ojTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4743332"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4743332"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 23:07:56 -0800
X-CSE-ConnectionGUID: XSqZHVwSQjCtDds7bL2NVw==
X-CSE-MsgGUID: j7VYdGqtSJizXsvrbODS5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13465785"
Received: from yufei-super-server.sh.intel.com ([10.239.92.104])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 23:07:54 -0800
From: Fei Yu <fei.yu@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] dmaengine: idxd: Reject shared wq mode without shared wq support
Date: Mon, 30 Nov 2026 15:13:38 +0800
Message-ID: <20261130071338.3120264-3-fei.yu@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130071338.3120264-1-fei.yu@intel.com>
References: <20261130071338.3120264-1-fei.yu@intel.com>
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

On a device without shared wq support (no ENQCMD, or PASID not
enabled), the wq mode attribute still accepts "shared". The setting
only fails later: enabling the wq fails with "PASID not enabled and
shared wq", and a shared wq that has a group makes every following
device configuration fail.

Reject "shared" with -EOPNOTSUPP on such devices, so that a wq can not
be put into a mode the device does not support.

Suggested-by: Vinicius Costa Gomes <vinicius.gomes@intel.com>
Signed-off-by: Fei Yu <fei.yu@intel.com>
---
 drivers/dma/idxd/sysfs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/dma/idxd/sysfs.c b/drivers/dma/idxd/sysfs.c
index 2b0524324089..3c0b27dc8c9f 100644
--- a/drivers/dma/idxd/sysfs.c
+++ b/drivers/dma/idxd/sysfs.c
@@ -693,6 +693,8 @@ static ssize_t wq_mode_store(struct device *dev,
 		set_bit(WQ_FLAG_DEDICATED, &wq->flags);
 		wq->threshold = 0;
 	} else if (sysfs_streq(buf, "shared")) {
+		if (!device_shared_wq_supported(idxd))
+			return -EOPNOTSUPP;
 		clear_bit(WQ_FLAG_DEDICATED, &wq->flags);
 	} else {
 		return -EINVAL;
-- 
2.53.0

