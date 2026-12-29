Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576342;
	b=l6KOow9PZCmVh0YV6IcWIhwrMQ4Mpjf1W8yDcModCOSKHpO1ZXMLEgY01AYfQIaKp8Qm
	 KVvBpWz74/T8NIC6DNr9VM7wxBm8swYz/2xeaMOU11RrCJs3SUIIE4gIM3oPhA6x+Bmro
	 ykflczDtKePrVXzJzGAxrYVjLqw8hWebsTcTzoCRjI01rtfwYe7THMkyRfX+SErGc7S+x
	 U9lDX7dM935oLVoJS5lD1upvqpkfE0n1SOIJhZZ9c5mlkwhurQ9Jh30UxwINvUzcKIpn3
	 IYycuMruW2PZ2Zf1Er5dyscLX/xnwlVp5kW7FFYfi1SOLf/jfs1nidFdagBziBg2lRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576342;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=csLWE5KxFOW9zjh+v8V2x4Upr9q49Jkii6Z6iGKasDo=;
	b=wbldbZfXbsarNiiwL//KmP0Bmf+l+u8Mu65lNz7ccZMHf4tevLCwrBBtUNWwn3IoWwIp
	 KWAyCsJe9CpdZk/ARl1IbImX7z+q+flHr2fN8XshCvFtee8/+26tzjkWlM4pl/UrwCZof
	 lsKbBhFnWTs2hw7mp9UsgD05gsfl30qegZPI4FXctG+x4Jk4PMBrx9jzBBq8broLyFlwM
	 ekN0YWvfyLhPRVBTgLqnAVgyNv54DOAHLlgoCaoa1pVtZQzJnvozYY/6PnX1lgQCgVmZt
	 /4/R9wji4mbldVNCpC11EnkIIhV0fWOapB9JhDR4DAwIbSZ+J5KbAUI7Yu1Wo2s+LsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=jdEuS2tQ;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD42B606A31F;
	Tue, 29 Dec 2026 20:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD42B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=jdEuS2tQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=csLWE
	5KxFOW9zjh+v8V2x4Upr9q49Jkii6Z6iGKasDo=; b=jdEuS2tQqrFDj3trxKyPB
	4+xMq3g1e4wZzAwW7jTq+kXuNG7EFqfiWfZ8MIq/cfWXWdPDPdrl2/dfpeOMZz/Y
	GEWE2QUsyONlWdOAefeJtyrmZJIzpCCW2IkmQSaVmaUQjODxHK5HKO/pAqFE92b8
	Uq/nAMgLO1zO+RgZKdaGqI=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQBn7bjSGDRrjzdYAA--.44643S2;
	Wed, 30 Dec 2026 04:32:19 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Vinod Koul <vkoul@kernel.org>
Cc: Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghua.yu@intel.com>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dmaengine: idxd: avoid device_lock deadlock in idxd_device_flr()
Date: Wed, 30 Dec 2026 04:32:17 +0800
Message-ID: <20261229203217.96097-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:yAQGZQBn7bjSGDRrjzdYAA--.44643S2
X-Coremail-Antispam: 1UD129KBjvJXoWxKr17WrWkWF1DXFyfWr17KFg_yoW3CFyfpr
	43JFyYyrWxXrWagw4qqFWUCF13Cw4vk3y5G348J34IkayrAF9Yq3Z5tF1UtF4rGrZ3CFWY
	qFy5tFW8uFWYyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r
	15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6F1l42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxUyGXdDUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQYQCWszurdG6gABsm

When an IDXD device halts and requests a Function Level Reset
(IDXD_DEVICE_RESET_FLR), idxd_halt() queues idxd_device_flr() onto
idxd->wq. idxd_device_flr() calls pci_reset_function(), which acquires
device_lock(&pdev->dev) (and device_lock(&bridge->dev) when a parent
bus reset may be used).

Concurrently, PCI driver unbind/removal (idxd_remove() ->
idxd_shutdown()), failed probe cleanup, and system shutdown
(idxd_shutdown()) run with device_lock(&pdev->dev) already held by the
driver core and flush or destroy idxd->wq. If idxd_device_flr() is
pending or running, flush_workqueue(idxd->wq) in idxd_shutdown() waits
forever for idxd_device_flr() while pci_reset_function() blocks forever
on device_lock(&pdev->dev).

Move FLR handling onto a dedicated delayed_work (idxd->flr_work) and
use a non-blocking idxd_try_reset_function() helper that mirrors
pci_reset_function()'s upstream bridge and device trylock ordering. Mark
IDXD_FLAG_SHUTTING_DOWN and synchronously cancel idxd->flr_work during
idxd_shutdown() and idxd_cleanup() so teardown aborts cleanly without
deadlocking or logging a spurious FLR failure, while transient lock or
config-access contention (-EAGAIN) during normal runtime reschedules
idxd->flr_work after 10 ms so FLR completes once contention clears.

A static concurrency/deadlock analysis tool flagged this workqueue flush
and device_lock cycle between idxd_shutdown() and idxd_device_flr(), and
we manually reviewed drivers/dma/idxd/init.c, drivers/dma/idxd/irq.c,
and drivers/dma/idxd/idxd.h. This issue has not been observed
organically on physical IDXD hardware or production workloads; it was
reproduced in a 5-vCPU SMP QEMU VM (CONFIG_PROVE_LOCKING=y) using an
out-of-tree kernel test module that queues idxd_device_flr() on idxd->wq
concurrently with idxd_shutdown() under device_lock(&pdev->dev), hanging
both the workqueue worker and idxd_shutdown() beyond the 4.5 s watchdog.

Not tested on real Intel IDXD hardware (and idxd kselftests were not run
without physical DSA/IAA hardware); tested with W=1 and sparse (C=1)
builds, checkpatch.pl --strict, and 5-vCPU SMP QEMU
(CONFIG_PROVE_LOCKING=y) concurrency regression runs on an emulated
FLR-capable PCIe device verifying both successful FLR completion (rc=0)
after transient device_lock() contention and clean shutdown cancellation.

Fixes: 98d187a98903 ("dmaengine: idxd: Enable Function Level Reset (FLR) for halt")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 drivers/dma/idxd/idxd.h |  3 ++
 drivers/dma/idxd/init.c |  5 ++++
 drivers/dma/idxd/irq.c  | 62 +++++++++++++++++++++++++++++++++++++----
 3 files changed, 64 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/idxd/idxd.h b/drivers/dma/idxd/idxd.h
index ce78b9a7c641..46f6fa041159 100644
--- a/drivers/dma/idxd/idxd.h
+++ b/drivers/dma/idxd/idxd.h
@@ -269,6 +269,7 @@ enum idxd_device_flag {
 	IDXD_FLAG_CMD_RUNNING,
 	IDXD_FLAG_PASID_ENABLED,
 	IDXD_FLAG_USER_PASID_ENABLED,
+	IDXD_FLAG_SHUTTING_DOWN,
 };
 
 struct idxd_dma_dev {
@@ -366,6 +367,7 @@ struct idxd_device {
 	struct idxd_dma_dev *idxd_dma;
 	struct workqueue_struct *wq;
 	struct work_struct work;
+	struct delayed_work flr_work;
 
 	struct idxd_pmu *idxd_pmu;
 
@@ -762,6 +764,7 @@ int idxd_load_iaa_device_defaults(struct idxd_device *idxd);
 
 /* device interrupt control */
 irqreturn_t idxd_misc_thread(int vec, void *data);
+void idxd_device_flr(struct work_struct *work);
 irqreturn_t idxd_wq_thread(int irq, void *data);
 void idxd_mask_error_interrupts(struct idxd_device *idxd);
 void idxd_unmask_error_interrupts(struct idxd_device *idxd);
diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
index 4b827a329756..6edba57fe7d1 100644
--- a/drivers/dma/idxd/init.c
+++ b/drivers/dma/idxd/init.c
@@ -619,6 +619,7 @@ static struct idxd_device *idxd_alloc(struct pci_dev *pdev, struct idxd_driver_d
 
 	spin_lock_init(&idxd->dev_lock);
 	spin_lock_init(&idxd->cmd_lock);
+	INIT_DELAYED_WORK(&idxd->flr_work, idxd_device_flr);
 
 	return idxd;
 
@@ -753,8 +754,10 @@ static int idxd_probe(struct idxd_device *idxd)
 
 static void idxd_cleanup(struct idxd_device *idxd)
 {
+	set_bit(IDXD_FLAG_SHUTTING_DOWN, &idxd->flags);
 	perfmon_pmu_remove(idxd);
 	idxd_cleanup_interrupts(idxd);
+	cancel_delayed_work_sync(&idxd->flr_work);
 	idxd_cleanup_internals(idxd);
 	if (device_pasid_enabled(idxd))
 		idxd_disable_system_pasid(idxd);
@@ -1253,6 +1256,7 @@ static void idxd_shutdown(struct pci_dev *pdev)
 	struct idxd_irq_entry *irq_entry;
 	int rc;
 
+	set_bit(IDXD_FLAG_SHUTTING_DOWN, &idxd->flags);
 	rc = idxd_device_disable(idxd);
 	if (rc)
 		dev_err(&pdev->dev, "Disabling device failed\n");
@@ -1260,6 +1264,7 @@ static void idxd_shutdown(struct pci_dev *pdev)
 	irq_entry = &idxd->ie;
 	synchronize_irq(irq_entry->vector);
 	idxd_mask_error_interrupts(idxd);
+	cancel_delayed_work_sync(&idxd->flr_work);
 	flush_workqueue(idxd->wq);
 }
 
diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
index 6a25e1fd0e62..23f6122a2d42 100644
--- a/drivers/dma/idxd/irq.c
+++ b/drivers/dma/idxd/irq.c
@@ -383,16 +383,66 @@ static void process_evl_entries(struct idxd_device *idxd)
 	mutex_unlock(&evl->lock);
 }
 
-static void idxd_device_flr(struct work_struct *work)
+#define IDXD_FLR_RETRY_DELAY msecs_to_jiffies(10)
+
+static int idxd_try_reset_function(struct pci_dev *pdev)
 {
-	struct idxd_device *idxd = container_of(work, struct idxd_device, work);
+	struct pci_dev *bridge;
+	int rc;
+
+	bridge = (!(pdev->dev_flags & PCI_DEV_FLAGS_NO_BUS_RESET) &&
+		  !pdev->is_virtfn) ? pci_upstream_bridge(pdev) : NULL;
+	if (!bridge)
+		return pci_try_reset_function(pdev);
+
+	if (!device_trylock(&bridge->dev))
+		return -EAGAIN;
+	if (!device_trylock(&pdev->dev)) {
+		device_unlock(&bridge->dev);
+		return -EAGAIN;
+	}
+	if (!pci_cfg_access_trylock(bridge)) {
+		device_unlock(&pdev->dev);
+		device_unlock(&bridge->dev);
+		return -EAGAIN;
+	}
+	if (!pci_cfg_access_trylock(pdev)) {
+		pci_cfg_access_unlock(bridge);
+		device_unlock(&pdev->dev);
+		device_unlock(&bridge->dev);
+		return -EAGAIN;
+	}
+
+	rc = pci_reset_function_locked(pdev);
+
+	pci_cfg_access_unlock(pdev);
+	pci_cfg_access_unlock(bridge);
+	device_unlock(&pdev->dev);
+	device_unlock(&bridge->dev);
+	return rc;
+}
+
+void idxd_device_flr(struct work_struct *work)
+{
+	struct idxd_device *idxd = container_of(work, struct idxd_device,
+						flr_work.work);
 	int rc;
 
+	if (test_bit(IDXD_FLAG_SHUTTING_DOWN, &idxd->flags))
+		return;
+
 	/*
 	 * IDXD device requires a Function Level Reset (FLR).
-	 * pci_reset_function() will reset the device with FLR.
+	 * Use idxd_try_reset_function() so teardown holding device_lock() does
+	 * not deadlock while transient runtime contention retries the FLR.
 	 */
-	rc = pci_reset_function(idxd->pdev);
+	rc = idxd_try_reset_function(idxd->pdev);
+	if (rc == -EAGAIN) {
+		if (!test_bit(IDXD_FLAG_SHUTTING_DOWN, &idxd->flags))
+			queue_delayed_work(idxd->wq, &idxd->flr_work,
+					   IDXD_FLR_RETRY_DELAY);
+		return;
+	}
 	if (rc)
 		dev_err(&idxd->pdev->dev, "FLR failed\n");
 }
@@ -433,8 +483,8 @@ static irqreturn_t idxd_halt(struct idxd_device *idxd)
 			idxd_wqs_flush_descs(idxd);
 			dev_dbg(&idxd->pdev->dev,
 				"idxd halted, doing FLR. After FLR, configs are restored\n");
-			INIT_WORK(&idxd->work, idxd_device_flr);
-			queue_work(idxd->wq, &idxd->work);
+			if (!test_bit(IDXD_FLAG_SHUTTING_DOWN, &idxd->flags))
+				queue_delayed_work(idxd->wq, &idxd->flr_work, 0);
 
 		} else {
 			idxd->state = IDXD_DEV_HALTED;
-- 
2.25.1

