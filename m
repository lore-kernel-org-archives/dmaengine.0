Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003977;
	b=tntqMY06ULKowLwVlg4M+BIODSw5NdozBpP+/kC91q0nXUaziZV6fSXax3xazHJja3ky
	 spl9RxRBienG0W/6ILqVbge+upC6x2q5JWdTn49OW1G3pObG/e93g8rUrxfMb+hEuzS5H
	 ItpuEVhHuPPZhNPGY0zW/7grwMFcL0x++lycZph8t/MIdhu1t5DY+8d4lSaPTi11jiPyv
	 lT0Z9ioAy3H9db7+gp3wx8RNsIMirEl3cicsQThi1WfI79+wEr1EmfFHyLS/Nujz1bmXU
	 LVSRYvNHrkgtUwgnUn8QcUw0cX2WnQb/H5gT9pD2bXndxFdUjKlOVAvgVd9UM9vlIkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003977;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aHGfbg6f5juVOYhuKadt4bblb+t/nsucNAIct0zvJXs=;
	b=Cur09VKrFulwyTdCfLkZ13J3Ea2TAP8033illq37A428x+r9EouWdvdCbLOT8MLjO2Dp
	 7q9Vy4C6Io1ReYPuinDS41xQkZn58U3BESN494jGmt8wbq3LXoYMYFCoNQ9gnHGJl7V6n
	 zpoZVO/FaeNpv1fm574DnJQFodIU2QoT6jCmgidc/d5jfNnub07FnqHkDcuM1a7vC7R8o
	 jQ+OoXccRtjPxDI82V+1y8LREs6KJNz1CJY8VpBJa1OfOs7MB+QxC7ZGxeQa5PftBQnkn
	 NxWbKWUZE+5uoryr6pK6UN47mBYkWWgLvhc1+SHwwxnHg92Ps5aj+bBWbDNYeNArLFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KH83aMG+;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C18606A31D;
	Fri, 11 Dec 2026 15:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89C18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KH83aMG+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797003977; x=1828539977;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=aHGfbg6f5juVOYhuKadt4bblb+t/nsucNAIct0zvJXs=;
  b=KH83aMG+Z3OBQ7R9uwl3VcuCS0Qlh1qguqIYbBkogBVKxDto778s6bqg
   a2Pqeitql7IxtMxNdiry0iCesfa5HYoLGPJnodvOF78tUbPfW3Pfg6ar7
   40nZVyda3pSuwkh4paH+OlqOY+47fIOmUy40ygDUgNbnLDJLzyt0yR/cl
   PMYOVhyr38+hEwR1bk6ST9ra41oLYnlxsZN7Bzj4/LYjJoWhgq6ZbTpj2
   pSMZiCNdNxpTcGcrVe0d26atRc0mzwXLIUmqWC/pYoifCsb5V5UQHr6pY
   24xOcEl0S2v9svl84EZJTCdl0XvupjfRIV+1QNrFXeYgBxNmNWrjVFOrG
   g==;
X-CSE-ConnectionGUID: 6sMtSRzrTdCDFyIXxY8g6g==
X-CSE-MsgGUID: wh+Yd8xHTT6f7nLW8/SM8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6005735"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6005735"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:46:16 -0800
X-CSE-ConnectionGUID: EYmZR6ipRqehF8Fj4/qRgg==
X-CSE-MsgGUID: TSctOlz3RQ6g8IeuNachjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16009947"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa008.fm.intel.com with ESMTP; 11 Dec 2026 07:27:01 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Daniel Byrne <daniel1.byrne@intel.com>
Subject: [PATCH v3 00/10] dmaengine: idxd: event log, cdev and prep fixes
Date: Fri, 11 Dec 2026 07:21:03 -0800
Message-ID: <20261211152113.597556-1-daniel1.byrne@intel.com>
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

These are fixes for bugs in the idxd driver that an in-kernel polling
client exposed while sharing DSA work queues between many users.

They apply to v7.4-rc2. Every patch has a Fixes tag and a Cc: stable
line with the first affected release.

v1 was one series of 17 patches. Since v2 it is posted as three series:
 - "dmaengine: idxd: event log, cdev and prep fixes", this series:
   ten fixes that stand alone. They apply in order, since some of
   them touch the same lines, but none needs another to work, nor
   either of the other two series;
 - "dmaengine: fixes for channels registered and removed at run time",
   5 patches to the dmaengine core and to idxd's use of it, posted
   with this one;
 - "dmaengine: idxd: fixes found by an in-kernel polling client", on
   the device commands, terminate_all, the teardown, halts and
   resets. It applies on top of this series and is not posted yet,
   see "Patches on the list" below.

In short:
 - the event-log fault path dereferences a NULL workqueue on a kernel
   WQ (1), and the user WQ's fault workqueue is destroyed while the
   event log walk can still queue on it (2);
 - a memcpy longer than the work queue's transfer limit is accepted at
   prep and fails silently in hardware (4);
 - event log: the fault work item leaks when there is no record to
   copy (3), the completion-record copy takes no reference on the mm
   (5), and the event log enable is cleared in a GENCFG value that
   was never read (6);
 - the prep callbacks no longer sleep for a descriptor (7); it was
   carried by v1 of the polled-status series and belongs here;
 - three bugs in the code next to these, new in this posting: the
   event log is allocated by a size that is read before its lock is
   taken (8), the queue enable leaves the interrupt requested when
   its last step fails (9), and the quiesce of all kernel queues
   tests a queue without its lock and can kill a reference that is
   not there (10).

Link to v2: https://lore.kernel.org/r/20261130194721.1900266-1-daniel1.byrne@intel.com
Link to v1: https://lore.kernel.org/dmaengine/20261019150630.4026341-1-daniel1.byrne@intel.com/

Changes since v2:

Frank Li and sashiko.dev reviewed v2, and a local run of sashiko went
over v3 before it was posted. Patches 1 to 3 and 5 to 8 carry Frank's
Reviewed-by now, as patch 4 did, and my Signed-off-by is the last tag
on every patch.

Patch 9 no longer jumps between its error labels. The queue's
resources are allocated before its interrupt is requested, so the
unwind frees the interrupt first and runs straight through. Its error
path was run for this version, see "Testing".

Three patches that carry Reviewed-by have a small change that the
local review asked for. The Reviewed-by tag is from v2 and remains on
those. The change is named under the --- line of each patch.
 - Patch 1 has a corrected comment and the same code. The comment said
   that a user queue whose driver is not bound has no user contexts.
   Files that are open keep theirs. It now says that such a queue has
   no fault workqueue.
 - Patch 5 drops its reference to the address space with
   mmput_async(). With mmput() the last reference tore the address
   space down under the queue's uc_lock and on its fault workqueue.
 - Patch 8 gives the size write of idxd_device_config_restore(), in
   the recovery from a function-level reset, the rule it gave the
   sysfs write. It takes the event log lock and leaves the size of a
   log that exists.

sashiko.dev had one finding on v2, on patch 10. The comment said that
the enable of a kernel queue stays off the lock that the quiesce takes.
That holds for its enable command, and not for the commands it issues
after it, for the interrupt handle and on its error path. The comment
and the changelog are corrected and the code of patch 10 is unchanged.

The other patches are unchanged.

Changes since v1:

v1's 17 patches were reviewed by Frank Li, by sashiko.dev and by a local
run of the same reviewer. Frank's Reviewed-by is on patch 4. v1's
patches 1, 2 and 3 are patches 1, 2 and 4 here, and the other seven
are new. The per-patch changes are under the --- line of each patch.

What the reviews found, as far as it concerns this series:
 - sashiko.dev had no finding on v1's patches 1, 2 and 3. One of its
   findings on v1's patch 10 was a bug that v7.3 has already, the
   completion record copied into an mm without a users reference.
   Patch 5 fixes it.
 - The local run found the leak that patch 3 fixes in its review of
   v1's patches 1 and 2, and with it the warning of patch 1, which
   called every queue it dropped an entry for a kernel queue. It found
   the GENCFG write that patch 6 fixes in its review of v1's patch 8.
 - The v2 patches were reviewed by a local run of the same reviewer as
   well. In its reviews of the third series it reported bugs that
   those patches did not introduce and that v7.4-rc2 has. Patches 8, 9
   and 10 fix three of them. Two more are in the error path of
   idxd_cdev_open(), and a patch from the list fixes those, see
   "Patches on the list" below. Its last complete run reports no
   issue on patches 1 to 9. On patch 10 it reports no bug that the
   patch introduces. It reports two in the code around it that
   v7.4-rc2 has, the second kill of a queue's reference and the
   handle revoke's test of a queue without its lock. The third series
   fixes both.

Patches on the list:

Vinicius Gomes' "dmaengine: idxd: More error handling fixes" v2
is on the list and not applied yet. This series applies with it or
without it.
 - Its patch 5, "dmaengine: idxd: Fix error handling in
   idxd_cdev_open()", fixes the open that returns success with its
   context freed and the PASID that stays on a dedicated queue. The
   local reviews of this series found both, and they are left to that
   patch.
 - Its patches 7 and 8 fix terminate_all. Two patches of the third
   series, which were patches 6 and 9 of v1, fix the same two
   problems. The third series follows when that overlap is resolved.
https://lore.kernel.org/r/20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com

Ziyu Zhang's "dmaengine: idxd: Fix deadlock on interrupt handle
revocation" v2 removes the call of idxd_wqs_quiesce() from the handle
revoke path. Patch 10 fixes that function for its other caller, the
halt handler, and applies with that patch or without it.
https://lore.kernel.org/r/20261125133123.98687-1-ziyuzhang201@gmail.com

Testing:

The three series were tested as one stack on v7.3 and on v7.4-rc2,
under KASAN with lockdep and DMA-API debugging and under KCSAN. The
tests were dmatest, a test module on a dmaengine channel, iaa_crypto
with zswap, user queues, resets and halts. They all pass. That was on
the code of v2.

v3 has new code in patches 5, 8 and 9. Patches 8 and 9 were tested
again, on a kernel with KASAN, lockdep and DMA-API debugging:
 - for patch 9 the enable of a kernel queue was made to fail at each
   of its three steps with fail_function. Each time the queue was
   left disabled with no interrupt requested and nothing allocated,
   and the next enable worked;
 - for patch 8 a device with a changed event log size and an enabled
   user queue was reset through sysfs. Both came back enabled with
   the same size.

These paths did not run:
 - the event log fault paths (patches 1, 2, 3 and 5), which need a
   user process whose completion record faults;
 - the refusals that patches 4 and 8 add;
 - the quiesce in patch 10, which needs a system-reset halt or a
   revoked interrupt handle.

Every commit builds with W=1 and passes checkpatch --strict.

Tools:

I used Claude Opus/Fable model to review (sashiko and local reviews)
the code, suggest fixes, and edit the changelogs. I also used it to
run the builds and the test rounds described above. I reviewed the
results and fixes it suggested and I am responsible for them.

Daniel Byrne (10):
  dmaengine: idxd: don't queue EVL fault work for kernel WQs
  dmaengine: idxd: detach the user fault workqueue under the event log
    lock
  dmaengine: idxd: free the event log fault item when no record is
    copied
  dmaengine: idxd: refuse a memcpy longer than the WQ max transfer size
  dmaengine: idxd: take an mm_users reference for the completion record
    copy
  dmaengine: idxd: read GENCFG before clearing the event log enable
  dmaengine: idxd: don't sleep for a descriptor in the prep callbacks
  dmaengine: idxd: read the event log size under its lock in the setup
  dmaengine: idxd: free the queue interrupt when the percpu_ref setup
    fails
  dmaengine: idxd: test a queue under its lock before quiescing it

 drivers/dma/idxd/cdev.c   | 64 ++++++++++++++++++++++++++++++++++-----
 drivers/dma/idxd/device.c | 32 ++++++++++++++------
 drivers/dma/idxd/dma.c    |  9 ++++--
 drivers/dma/idxd/init.c   | 36 ++++++++++++++++++++--
 drivers/dma/idxd/irq.c    | 24 +++++++++++++--
 drivers/dma/idxd/sysfs.c  | 10 ++++++
 6 files changed, 148 insertions(+), 27 deletions(-)


base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
-- 
2.43.0

