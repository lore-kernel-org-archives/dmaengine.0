Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002849;
	b=iS6bt5EjYxwnAuo/7tsAz+b+htWt2k3D0qULMBRqytXHGmREfyVpCxeG+Xn8OILZqYUc
	 SUcgylKhFm5caWp3ZiOU01J+p5eIxbCvzB7h6AOvj/kuVUzeC3rNmeew9JhTu6cpUSGr0
	 Lr/sUnKEq+LD1sLF9UWMoO0FeRQugFniBXFFofb7s7f+7qLDzcydAvDa9Lr7ykPxExbSh
	 rx9PmA4vaFv7gdqJgaGxTjnxg0GXYh8/0CTDt2PAR1/BNaQuJVzwjOl3vYxCqciapG/HL
	 vdNF54kQzsYHKF64sE912UZSWAQoIhfodmOoorXTuPIU7ifQOOCP3wsapF7aYmy4rGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002849;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MT7Wd8DRhlXihM4YN/UlRs+7pEpBniX5VHvbNn3vSmE=;
	b=aaO1Knl/4MjPmAa0QgUfh3zBx1zQN/A/Wyp3kPqLtRRYoZaQBTtLl8sxYj28SQBOL+jB
	 rsYDaCkf+5U8D9gZ4zKfhweZlWVZqfTUzRl3MTroOBOl/KCS2zbRvjVbObDGwO5HBNeGI
	 4dcYjJ53B4g9/WPQr8uQB7wth8/vHlrQWKyzmtr4d2xvhV+ISodZlCwu4c3UeZHWlRLdA
	 jfVqf70cYAZe2Sz3k4xYVr5gpWDi4XuY8rtRTopcRVQiH1+tzvHJ8OaQ4hIWHjcEQpOqq
	 ma0sBWZfW1QLMr3/PMKkSfd3k68Ym0dXoZfP4TfNBivyGtEw3UCCTAYVQsqQn3gTIvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XK1pDNm0;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B28B606A31D;
	Fri, 11 Dec 2026 15:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B28B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XK1pDNm0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797002848; x=1828538848;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=MT7Wd8DRhlXihM4YN/UlRs+7pEpBniX5VHvbNn3vSmE=;
  b=XK1pDNm0rUgNk8Li68qkbgmYQ0l3VncTz2fEaFMpdBJpy0XOaNzHm57z
   20LaW2eeDcBfVeBBKXqziMKMYwSVm5zkAAcuio+BXV+2hOXlRh7KBCKSY
   xUhH4SNBtsn6A6jDiaqIBDgyX0pFUr+1zFMDfs/11f2cY7u7OF5gYTKYD
   rUIOzsEuGACO9Y2qoc2bU9O9ZDBOJI4Q4M08HwFo0hjMmLj+ZMIkfReHU
   dNvH/bukKd3GJR/JwGRRgO/SO0E02DTgT+VgPnk1AXRIWU5tHoV5OcQcw
   RdwIYN1LqBQ/B+5nU6P660Rz/eYhTE1TbTrrU4u19CHMb7T/Sj0jEeEH4
   w==;
X-CSE-ConnectionGUID: hYj5n/xBRc6qJStirst5dA==
X-CSE-MsgGUID: eS0GZZ2zTQusfRhNC45apQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5949171"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5949171"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:27:28 -0800
X-CSE-ConnectionGUID: AA5/AER+ROGlr8CRsHTNBQ==
X-CSE-MsgGUID: y9zEMqC4TVC4WjWEJWAV/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16010655"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa007.fm.intel.com with ESMTP; 11 Dec 2026 07:27:27 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Dan Williams <djbw@kernel.org>,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	Zhejun Huang <zhejun_huang@linux.alibaba.com>,
	Changyul Lee <lcy8047@gmail.com>,
	linux-kernel@vger.kernel.org,
	Daniel Byrne <daniel1.byrne@intel.com>
Subject: [PATCH v3 0/5] dmaengine: fixes for channels registered and removed at run time
Date: Fri, 11 Dec 2026 07:21:33 -0800
Message-ID: <20261211152138.597608-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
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

These five patches change the dmaengine core and idxd's use of it.
Patch 2 adds two core helpers for a channel that is added to a
registered device or removed from it, and patches 3 and 4 convert idxd
to them. Patch 3 was patch 4 of v1 of "dmaengine: idxd: fixes found by
an in-kernel polling client", and the others were not in v1. The other
idxd fixes do not depend on them, so they are a series of their own.
They apply to v7.4-rc2 on top of two fixes from the list that are not
applied yet, see "Patches on the list" below. The patches meant for
stable carry a Cc: stable line with the first affected release. Patch 2
has the line without a Fixes tag, since it prepares patches 3 and 4.
Patches 1 and 5 have a Fixes tag and no stable line.

A dmaengine channel can be added and removed while its device stays
registered. idxd does that for every work queue that is bound to
its dmaengine driver or unbound from it.

In short, one patch each:
 1. a channel device whose registration failed is put, not freed with
    kfree();
 2. two new core helpers. dmaengine_device_channel_add() lists a
    channel only once it is registered, and
    dmaengine_device_channel_remove() unlinks one before it is
    unregistered, both under dma_list_mutex;
 3. idxd adds its channel with the first, so a request finds the
    channel complete or not at all;
 4. idxd removes its channel with the second;
 5. the rebalance of a dynamically registered channel is done under
    dma_list_mutex.

v1 was one series of 17 patches. Since v2 it is posted as three series:
 - "dmaengine: idxd: event log, cdev and prep fixes", ten fixes that
   stand alone, posted with this one;
 - "dmaengine: fixes for channels registered and removed at run time",
   this series;
 - "dmaengine: idxd: fixes found by an in-kernel polling client", on
   the device commands, terminate_all, the teardown, halts and
   resets. It applies on top of the first and is not posted yet. Two
   of its patches overlap patches 7 and 8 of Vinicius Gomes'
   "dmaengine: idxd: More error handling fixes" v2, and it follows
   when that is resolved. This series applies with that one or
   without it.
   https://lore.kernel.org/r/20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com

The channel lifetime series, posted after the three, builds on this
one. It makes dmaengine_device_channel_remove() detach a channel that
clients still hold.

Link to v2: https://lore.kernel.org/r/20261130195203.1901143-1-daniel1.byrne@intel.com
Link to v1: https://lore.kernel.org/dmaengine/20261019150630.4026341-1-daniel1.byrne@intel.com/

Changes since v2:

Frank Li reviewed v2. The two core helpers are in a patch of their
own, patch 2, and now have a dmaengine_ name. They were
dma_async_device_channel_add() and dma_async_device_channel_remove().
Patches 3 and 4, which were 2 and 3, only convert idxd now. Patch 1 and
patch 5, which was patch 4, are unchanged and carry his Reviewed-by.

After a local run of sashiko, the two helpers no longer call
dma_channel_rebalance(). They take DMA_PRIVATE devices only, and the
channel table holds no channel of such a device, so the call cleared
the table and built the same one again. Apart from that and the two
names the code is the same as in v2.

Three text changes were also made after the review:
 1. The changelogs of patches 2 and 3 no longer refer to the patch
    that comes next.
 2. The changelog of patch 3 gave the wrong reason why the hang is
    there since v5.13. The dma_device was registered at the device
    enable before that release too, and the change is that the channel
    became an allocation of its own.
 3. Patch 4 has a second Fixes tag, for the commit that first put the
    unlocked list_del() into idxd.

Changes since v1:

v1's 17 patches were reviewed by Frank Li, by sashiko.dev and by a local
run of the same reviewer. v1's patch 4 is patch 3 here, and the others
are new since v1. The per-patch changes are under the --- line of each
patch.

What the reviews found, as far as it concerns this series:
 - sashiko.dev had no finding on v1's patch 4.
 - The local run found the other three in its review of that patch,
   all in code that v7.3 has already: a channel unlinked after its
   unregistration and without dma_list_mutex (4), the rebalance and
   the channel count without the mutex (5), and a channel device freed
   with kfree() after device_register() had initialized it (1). It
   also found the channel id freed while the channel's name is still
   in sysfs, which a patch from the list fixes now, see below.
 - The v2 patches were reviewed by a local sashiko review as well. It
   had noted on patch 4 that a client that took the channel before
   the unlink still holds it across the kfree(). The patch does not
   introduce that, and the upcoming channel lifetime series closes
   it.

Patches on the list:

Two fixes by other authors are reviewed and not applied yet. Each makes
a change that a patch of this series made too, so the series is now
based on them:
 - "dmaengine: idxd: Remove channel from list on registration failure",
   Ruoyu Wang, two Reviewed-by. It unlinks a channel whose registration
   failed. Patch 3 never links such a channel and removes that unlink
   again.
   https://lore.kernel.org/r/20260709062303.4167624-1-ruoyuw560@gmail.com
 - "dmaengine: Free channel ID after device_unregister()", Zhejun Huang,
   two Reviewed-by. It was the main change of patch 1, which keeps its
   other change. Changyul Lee's "dmaengine: Free channel and device IDs
   correctly" makes the same change and also frees the ids on an error
   path of dma_async_device_register().
   https://lore.kernel.org/r/20261110101607.13784-1-zhejun_huang@linux.alibaba.com
   https://lore.kernel.org/r/20261106005154.1669214-1-lcy8047@gmail.com

Testing:

The three series were tested as one stack on v7.3 and on v7.4-rc2,
under KASAN with lockdep and DMA-API debugging and under KCSAN. The
tests were dmatest, a test module on a dmaengine channel, iaa_crypto
with zswap, user queues, resets and halts which all pass.

v3 differs from v2 by the names of the two helpers, by the patch
boundaries, and by the rebalance that the helpers no longer do. It was
tested again, on a kernel with KASAN, lockdep and DMA-API debugging:
 - four work queues of one device were bound to the dmaengine driver
   and unbound again 30 times, with dmatest running verified copies on
   the channels in between;
 - in twenty of the cycles dmatest's channel request was issued while
   the queues were still being bound;
 - a reader walked the dmaengine debugfs summary all the time.
No copy failed and the kernel log stayed clean.

These paths did not run:
 - the failed registration of patch 1;
 - an unbind while a client holds the channel, which this series does
   not handle.

Every commit builds with W=1. checkpatch --strict is clean on patches 1,
3, 4 and 5. On patch 2 it asks whether a Fixes tag is missing, since the
patch has a stable line. The line is there because patches 3 and 4 need
the helpers.

Tools:

I used Claude Opus/Fable model to review (sashiko and local reviews)
the code, suggest fixes, and edit the changelogs. I also used it to
run the builds and the test rounds described above. I reviewed the
results and fixes it suggested and I am responsible for them.

Daniel Byrne (5):
  dmaengine: put a channel device whose registration failed
  dmaengine: add dmaengine_device_channel_add() and _remove()
  dmaengine: idxd: list a new channel only once it is complete
  dmaengine: idxd: unlink a channel under dma_list_mutex before removing
    it
  dmaengine: rebalance a dynamically registered channel under
    dma_list_mutex

 drivers/dma/dmaengine.c | 84 +++++++++++++++++++++++++++++++++++++++--
 drivers/dma/dmaengine.h |  4 ++
 drivers/dma/idxd/dma.c  | 16 +++++---
 3 files changed, 94 insertions(+), 10 deletions(-)


base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
prerequisite-patch-id: 97748f72eb2738963faecb0a1b611532641acd94
prerequisite-patch-id: 5c96dea1a1c642b3c619d6291cf7741eebd0977d
-- 
2.43.0

