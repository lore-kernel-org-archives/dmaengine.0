Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631159;
	b=t9nVtcNrPHaYXgKlR9Zhqu0TDLyRRcWwqMn2tlANbCqNyxu2rmhmyA00rDLkpO66SMfl
	 sYtZu+6bme+7NQc4UciLPKY6k7sQ87F6QG2V5p6LrIH9cn+aKGB6hybx4+EYVzSRrZMJN
	 b9NejGGLyz43h0FjG2T+UgR4J/gDnVs00cMS2W1x/AZfTm+kIYPcARKrJQLsFmhP8+bgJ
	 E7I/wuM8XMpK/98GF9brNGVOAJdlw6ahY10JVMjF4a/Dkh3Q32Fw6PhiKFHzp/L4uygkD
	 cvn9wLmNPjkZwKX6GT8vldCfSoS/D6KqCCbVyfWop+7mbngFZDJgfo6wA/brpuQ48TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631159;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0UxBaFX1MJ5NP1xPh7gTMWbmmQzYv1jbxIvF+F2BYA4=;
	b=V879tsn2ND1FnWjdwaoQEC+YrkVn9AwRE+CJQ4fmnfI0ClhBCOiA7aMwNDudsNmgSYAs
	 cV5SovP/agcO0MpgTm/igR1Fj5sMweJ+dgYUdPNuxEHuDdnsnhoiR6Nr3dswdLC++/ZFG
	 LHh2/sWTQdQ3YKcQjsf19quc3X8u4qNKNibSGi/UGcpCC5IYlFCKob+2xw3qMO58JY6/d
	 iY3kpwI7T9wRgp3uN0oSV6lk+1M9ICP87Fg2yRWBnwNqU72WiJUMGQqnCIym2o8k8oW0r
	 ALGdhB9hawWw2/9+cM2PtoAT4JX7mi5GrDzKumUuOqN08qnMT8FYxUUJ9jvWctV3TAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gElmyB0r;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F42606A698;
	Mon,  7 Dec 2026 08:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36F42606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gElmyB0r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796631159; x=1828167159;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0UxBaFX1MJ5NP1xPh7gTMWbmmQzYv1jbxIvF+F2BYA4=;
  b=gElmyB0rLyZJYNUfrU/Da7dT8khmolePKO6/lXIwAj8scCJs7kA75cnP
   jBcm8t+yCG+sn9hO3tvlc1ZOgvKgcBI9IaaTn4NpU+xTUOVbNnoU/Yv0R
   HSkjV8MvEuQqg5h2P1SKAlI2l2+2zjASu9m6mVL85uAb4jbCyVH8DGY8k
   7de0FtB71lsZ4BibSjrFlSb5DGCnpi2o0/Vadsjy93b3mNPHtPM4I2ZMv
   ytcFUdg6v+AbRC2qs9Fp7Dh+doOvLXzTPpQA31XQ/XITGIpnQfW30+AWV
   l45c8IZe5KwW3X1i/+oVOoMS8G1fUqDtJyx3tgBv1qLguLt+cTcMbS1PN
   w==;
X-CSE-ConnectionGUID: J6O2lHOSRbOvrXTdPK5mag==
X-CSE-MsgGUID: lC3tYFO2S7yoOaeYqCL+oQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5473266"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5473266"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:12:39 -0800
X-CSE-ConnectionGUID: zzGUFJpXTn6jhQ+xNmP/Ag==
X-CSE-MsgGUID: ikhByDTgRwSgGJpvhIQzGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="16644143"
Received: from yufei-super-server.sh.intel.com ([10.239.92.104])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:12:37 -0800
From: Fei Yu <fei.yu@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] dmaengine: idxd: Reject shared wq mode without shared wq support
Date: Mon,  7 Dec 2026 16:18:19 +0800
Message-ID: <20261207081819.550247-4-fei.yu@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207081819.550247-1-fei.yu@intel.com>
References: <20261207081819.550247-1-fei.yu@intel.com>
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
device configuration fail. The attribute rejected "shared" on such
devices until commit 42a1b73852c4 ("dmaengine: idxd: Separate user and
kernel pasid enabling") dropped the check, when shared wq support became
a per wq type property.

Reject "shared" with -EOPNOTSUPP on such devices again, with the device
wide check from device_shared_wq_supported(), so that a wq can not be
put into a mode the device does not support.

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

