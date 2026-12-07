Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631154;
	b=UKzwMqeZgdU4EiWD1keTvx0Tf1PttLSUoIxKHyKrWN39qkkel7xwxXQHMcArHWZ5leOc
	 S3Oe4+FqQ21yI0dk8lUUKX9UW3hqCdPZEtrQM9D3383DK1W/wojLIRXS4/v71cVJplBuZ
	 CZA8tC/6fDfDV6vNAkJVF7llLqA+3cMRdNr9ukgZ4df3xRSyUiVvfP6OYEJNtXAvYnxTt
	 LL+6r9IK7mf0GAM8R2zxKbOsdsGpcXuCezNrKQ/3bL4T9xRUNVciZyB/G7M5T6S/tlSaE
	 eV+22/37VV4lQtD9RGDEYkosPXiNEcaZ/KSJhjn2s896HEe3jIjaaUiIc68DQak1VpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631154;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=L+Vci9V+dZYsBlt/hdxys1/N+tHXC0GT6QG/xIMcJWs=;
	b=Ozn/4NsWmaHLgqaJRaQrk47mQUN5ZCVoLxq6mR2VIlWPk6Oocph00/ti+/HjW8PJpVTq
	 fK6aUX3rAD9PsGtQwQUSN/IGAY/3ikleOHngDa4TL98W7K8QjUIdc9EE8mZrxey9KiXVf
	 ThSgY7R9flOaaootse4PMGH3QUfhEqxauQuXytClsVVi3C5FTkdGimFUi/mw9hoTl+SeX
	 xHDHy7dO/AIpC2Cu+vTPZwAcIrqqCUirXJrUhWvXNbuJTgd4iiuEU9HQlsdhjilpKRpR4
	 Dh/241de5hsVc4s/Zlqh7BQbH2gtsT19coFp6l17N9GbFoyhAGgyY22pZeMBe2SEIpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="c66RkT/y";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA75606A31F;
	Mon,  7 Dec 2026 08:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA75606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c66RkT/y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796631153; x=1828167153;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=L+Vci9V+dZYsBlt/hdxys1/N+tHXC0GT6QG/xIMcJWs=;
  b=c66RkT/ynsqBG+OVg7UC4LkPBSNihGlbFl8ae3w+Ez5Y+ZsT0/LiW87z
   4APt8ZEdQhjiBc28zwd0+YhKccwoG5muD6gp0qR9gGacRf/jfsQloGLCX
   uci7v2bDY6nlhKIPXynW7EOaH1LyOXTVanjlhgNki65klLBJi83AFQWUV
   iGhL0isRiS87cFafrInZQfTJNBUDHRN6faE1w5DWV0ox70IWwg38DICJS
   9PRLa+okPxdOMsc7is0Lj5Uh59ja+tb77z1/VP9YcxN6254hupg4+hVBv
   qCeMmTt8XhIqAHzwRmyJKkntAYer21E5xod8F1ZYzTLx7IT8ttn6Fn/q7
   g==;
X-CSE-ConnectionGUID: Apy91yRmQySuh/tknZVmKA==
X-CSE-MsgGUID: k0LaQ2RoTuuvNj0NQs3xeA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5473243"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5473243"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:12:33 -0800
X-CSE-ConnectionGUID: 5XQAaSCqQpKljn9lETUE4Q==
X-CSE-MsgGUID: 76ALS3o7T5ivZiT49jFH/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="16644085"
Received: from yufei-super-server.sh.intel.com ([10.239.92.104])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:12:31 -0800
From: Fei Yu <fei.yu@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] dmaengine: idxd: No shared wqs without shared wq support
Date: Mon,  7 Dec 2026 16:18:16 +0800
Message-ID: <20261207081819.550247-1-fei.yu@intel.com>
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

A wq that has a group is part of the device configuration even when it
is not enabled, and idxd_wqs_setup() rejects the configuration if such
a wq is shared but shared wqs are not supported. Two things make
disabled wqs trip over that check:

- the check depends on the wq type, which a disabled wq usually does
  not have, so a shared wq without a type fails on every device, also
  on devices that support shared wqs (Sapphire Rapids DSA, found by the
  Sashiko review of v1);

- on devices without shared wq support (no ENQCMD, or no PASID), every
  wq starts out shared and goes back to shared when it is disabled; on
  the Nova Lake IAA, the restore after an FLR halts the device once
  iaa_crypto has released its wq.

Patch 1 makes the check in idxd_wqs_setup() device wide again, as it
was before the per wq type check. Patch 2 makes dedicated the mode of
every wq on devices without shared wq support, at setup and after
disable. Both are fixes for stable. Patch 3 rejects "shared" in the wq
mode attribute on such devices, as before the per wq type split; it is
not needed for stable.

Tested on Sapphire Rapids (DSA, ENQCMD, PASID enabled; v6.17 based
kernel, idxd built out of tree from v6.17.13 with and without this
series): with dedicated user wqs wq0.0 and wq0.1 enabled and wq0.1
released, enabling wq0.2 failed with -EINVAL before and works with the
series; enabling the device while a wq has a group but no type failed
before and works with the series. A shared user wq still enables.

Tested on Nova Lake (IAA, no ENQCMD, PASID not enabled; v7.3.7 based
kernel, idxd and iaa_crypto built out of tree with this series and the
Nova Lake device ID): all wqs are dedicated after probe; module reload,
PCI unbind/bind and FLR x10 with iaa_crypto bound; after iaa_crypto
released wq0.0, the wq stays dedicated and an FLR restores the device
(before: "HALT: iax0 config fails"); the device enables with grouped
wqs that have no type; "echo shared > wq0.1/mode" fails with
EOPNOTSUPP; zswap with deflate-iaa still passes its data integrity test.

Not addressed here: since commit 853b01b5efd7 ("dmaengine: idxd: Remove
unnecessary IOMMU_DEV_FEAT_IOPF"), IDXD_FLAG_USER_PASID_ENABLED is set
whenever CONFIG_INTEL_IDXD_SVM is enabled and the sva parameter is on,
without checking that the device can use PASID. wq_shared_supported()
and the new device_shared_wq_supported() both rely on it, so a device
in that state still counts as supporting shared wqs. That is an older,
separate problem (also from the Sashiko review).

Also left for later: the driver expects the dedicated flag and the wq
type to change together, but nothing enforces that, so a wq can be
dedicated while no driver has claimed it. Keeping WQ_FLAG_DEDICATED
across a release on all devices, like the wq size and group, belongs to
that rework; it would change what userspace reads back on devices that
support shared wqs (a released wq reads "shared" today), so it is not
part of these fixes.

The series is based on dmaengine/next and also applies before or after
"dmaengine: idxd: More error handling fixes" v2 [1].

Changes in v2:
- New patch 1: device wide shared wq check in idxd_wqs_setup(), with
  the device_shared_wq_supported() helper moved into it (Sashiko).
- Patch 2: the duplicated "set dedicated if no shared wq support" code
  is now a helper, idxd_wq_set_default_mode() (Andy).
- Patch 3: commit message mentions the check that commit 42a1b73852c4
  ("dmaengine: idxd: Separate user and kernel pasid enabling") dropped.
- Link to v1: https://lore.kernel.org/r/20261130071338.3120264-1-fei.yu@intel.com

[1] https://lore.kernel.org/r/20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com

Fei Yu (3):
  dmaengine: idxd: Check shared wq support per device in
    idxd_wqs_setup()
  dmaengine: idxd: Keep wqs dedicated without shared wq support
  dmaengine: idxd: Reject shared wq mode without shared wq support

 drivers/dma/idxd/device.c | 15 ++++++++++++++-
 drivers/dma/idxd/idxd.h   | 23 +++++++++++++++++++++++
 drivers/dma/idxd/init.c   |  1 +
 drivers/dma/idxd/sysfs.c  |  2 ++
 4 files changed, 40 insertions(+), 1 deletion(-)


base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0
-- 
2.53.0

