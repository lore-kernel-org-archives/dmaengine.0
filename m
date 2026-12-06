Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596148;
	b=oTgW/e5G/SaFQ6ZPC7QXjKdfQNK7zSoLHIWWqS8W4KWGyPjSr61dEZSIB9VVaWeJp980
	 Jw36Lx5zzAYnAgq91dtnwQria5M9fjlZoTXGu+CSpmEvCtxADZrVukCNH5oM0Nrcf1Hn+
	 jOaTlhjvzHv6maU0/3fKc6XucCjYtm8ivNKANpEYDk12uBw+9NHcfpQGb3efVM7qJCtmv
	 e1xJvdwGBlv1UPXrrC4v9nnEFrN4CmOt1j8wNTEIcZG3cx5jcHceLFopORg3e9id16yBi
	 hPiIw6e3UiVSOis4i/eipxYjO4gHc3xc4zE+MAiCj3BdN+fCA4z9vuYmVtl6BhR7RzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9tu4hwCXbJXSh0zxCyRLAAuKjCuE8TKgpL9mWhK78pg=;
	b=ZVGj/47kos5ix5OHOv3QcCWoH5jMRhkZ/g2h1agfgmCmy8CPOagCzzee0m4HaNs7w0UR
	 XVNN35B3wKIoZHo9QA/xeAPGQM9NxGMzR/wWc3Wm6KHnXqAJAKJeOyUwcIKSumGk10VMY
	 Ev+QcAa4V8/WOW91tROIAoDDvc8JoQMhLyNZ7y9TB9bsBI2gCupel4aoUArngp91T0nZP
	 EO3/VrsFMa22gHRzEM8ayv0HGw3HXXihst5FcLw/9cvsKfaACxK3JJffwE4deWtrpZLHM
	 vvmlcjEUnW2HXGNAsZD0aCBAcaOjguxVFzGPvZHuSDKmFheJzZ3+z1wy27Ic5Hiz8eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBRrM0zP;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A92D606A321
	for <dmaengine@vger.kernel.org>; Sun,  6 Dec 2026 22:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A92D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBRrM0zP
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so30555685e9.1
        for <dmaengine@vger.kernel.org>; Sun, 06 Dec 2026 14:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596145; x=1797200945; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9tu4hwCXbJXSh0zxCyRLAAuKjCuE8TKgpL9mWhK78pg=;
        b=kBRrM0zPG8yXN/XF6mGkWKAf0+/B/ViMG+vcVHoS2nqNiPUB/8Z1au1zSPNblQs8zD
         kUfyhUTQurOmTtfGwMwl+mAoStErDkGYGQ3G4tb79jh3+BRWQmwbOuVNRYwIf+xDfxvH
         FO51rcNaIK3uz45uOX55TTuASV/nuiJ5m8duyOYrSQe1J0Jk2RdWh/K/XSjG12RuIXtx
         hY1d0/yDhKaOfby9jzrhtpIQGz+lkR6DKOI2Yk8RaJkd2/NgFBpcK+VM+k6XMJ6+SfTh
         PiMS7fdul0Z6oeJcQpweJB3vu0a2gO440kERFtJd+bIKcU2vV7TbTUb6QClGeXr60qyi
         PPGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596145; x=1797200945;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9tu4hwCXbJXSh0zxCyRLAAuKjCuE8TKgpL9mWhK78pg=;
        b=P918ivIkvnSmhFd8vT7h/Em6BjeCzkWkafvVdW/w9cycu5xzblRrNYUnE2J6r2UHBj
         s10HiSVC0aiQ+PquUpDZVkNzbZ1rDapWPv86+/TkN9ecE/N1I5xRFJcvj/2O6qYGa/0y
         3KvAxXF/jkgG6fxHhthxUsDBKHkY+Pn0F7FRiEFwhMKi2HdC4kTvmM8aNKmRImlCn4hU
         6iolu/zIHsQ7+Fp9uEFLpCrXQHzKrJW/kXS51qv7A/ZqYayEe28dwFWe3pxwCeyctpsw
         lwY/91C5xlwgt10kOij/0SNC4owod7cwRAIn5+YCymoPh2eg37XyrGNmmQ0n6RtLxJpA
         apRg==
X-Forwarded-Encrypted: i=1; AL+hErGxKYIiSS2C6uzXGZ2xYJXLgp4G04KuOO9FVrjFUsl8DQ7BZOFaAfwaI8sQ1/GzT8fbGhaU/FgMgus=@vger.kernel.org
X-Gm-Message-State: APuU4Z8f1Kqw83gIC7aOF2KyPFpIVjzHo6d8yZN6AjUU6UsHTb1qpkJk
	9nB9ud3roaOHgNaPaBWExwL4NHEhQ7OHcPZ+AEXXUwNRAiCfzih4JaHQ
X-Gm-Gg: AZFdTZddkKhuvwLX0K/T96YZDnSSBPqq1BIc7T1pr6gMWTQc0Jie8fDEaX9IE3sCLF7
	a1GVpXIX4kJIVilvqnjalUQfm9a+ETAgJwyZZLdoJfhm2sjkbb5Y3ahfB60nSKgg2WKLRSaTtGE
	eVFVJYMxpAFwU/xKEMJcGiEp3UjmJFadxJhDolyRIBnEPnH+DqtT4sOKtgP5+TtKfCM3bWT8Jua
	pw5+kqtrJIAB0WEJb3Q4EZjvhf5lYS2dLjAyxgmAwjP8PlMIWNUIDxgR5KzGhVw3T8OJjO/xdC4
	jVI5xTSLH8aTj+o/n3/cTzn2UtSxuLOUIfUFfozc4/k35kW/KK5ghqhMgiibLg3fzsMZL1Elh6Z
	pYaCHJWkpfuhsx2oJeYPzlrqF3zyOOaxu1K8XCDSw1VmaHRrfiRJFq6ZPcolqsea8ny/nkxIDTR
	cbCFteAbem6dIBNO7dLlRx8PyuZdC0qrK6/7phX9VYsQtccrE6d1piY8JRchhrIwpGNhDtGwkF+
	kjevuZ4qnfmSJqs1vT107epwfdXmjG5kNDmHAs9WEx53IEj3XXWQGLUCuF1IvTDvaIUncBVOW4F
	uwQ6MG+ytAKzrIyg1ni9K1p3K0O/WaSbfDyIzfcO16KFks35FDdb/1HFRmqV9Plbs0m5YWrWiYj
	Lo2UVaGI/T0hGkyYuIYI9la6iP7sDpeApHxQ47y7qX2UYdN8O
X-Received: by 2002:a7b:ce90:0:b0:4bb:68cc:7b94 with SMTP id 5b1f17b1804b1-4bbe1a09b5fmr183644765e9.18.1796596145166;
        Sun, 06 Dec 2026 14:29:05 -0800 (PST)
Received: from localhost (cmbg-18-b2-v4wan-177961-cust235.vm17.cable.virginm.net. [77.102.11.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm19660482f8f.7.2026.12.06.14.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:29:03 -0800 (PST)
Date: Sun, 6 Dec 2026 22:29:01 +0000
From: Karim Manaouil <kmanaouil.dev@gmail.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Shivank Garg <shivankg@amd.com>, 
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Frank van der Linden <fvdl@google.com>, 
	Teja Vojjala <tejavojjala@google.com>, Pravin Tamkhane <pravintamkhane@google.com>, 
	Kinsey Ho <kinseyho@google.com>, Wei Xu <weixugc@google.com>, 
	Matthew Wilcox <willy@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>, 
	Vinod Koul <vkoul@kernel.org>, Bharata B Rao <bharata@amd.com>, SeongJae Park <sj@kernel.org>, 
	David Rientjes <rientjes@google.com>, Xuezheng Chu <xuezhengchu@huawei.com>, 
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>, Dave Hansen <dave.hansen@intel.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Rik van Riel <riel@surriel.com>, Shakeel Butt <shakeel.butt@linux.dev>, Tejun Heo <tj@kernel.org>, 
	Fan Ni <nifan.cxl@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, Nathan Lynch <nathan.lynch@amd.com>, Frank Li <Frank.li@nxp.com>, 
	Dan Williams <djbw@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Mike Day <michael.day@amd.com>, dmaengine@vger.kernel.org, 
	Vinicius Costa Gomes <vinicius.gomes@intel.com>, Frank Li <Frank.Li@kernel.org>, 
	Dave Jiang <dave.jiang@intel.com>
Subject: Re: [RFC PATCH 04/10] drivers/migrate_offload: add DMA batch copy
 driver (dcbm)
Message-ID: <o3xmy4vlnvij5zd7u3vbhnep5eiot3hwvsg5rgk4qxo376oiyc@ri4emqe6o2if>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
 <20261201141259.2124188-5-daniel1.byrne@intel.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201141259.2124188-5-daniel1.byrne@intel.com>

Hi Daniel,

Thank you for the patches.

Do you have some numbers with these patches? Preferably with a
breakdown.

Patch 4/10 is very similar to my first offload attempt (which I didn't
share here). In my personal experience, there were several performance
issues with this DMAEngine API for large volumes of 4KiB pages.

1) There are several allocations here which adds up to the latency.
The sgtables and the descriptors, including dmaengine_prep_dma_memcpy()
which allocates the struct dma_async_tx_descriptors and the submit which
allocates the IDXD hardware descriptors.

2) Completion is really inefficient as there are potentially several
context switches involved.

I tried to address them with a new implememtation that did two things:

1) Directly pass folio lists to the driver and collapse
dma_async_tx_descriptors and the IDXD HW descriptors, or IOW, bypass
the bridge. Directly allocate all the HW descriptors you need at once
and directly fill up the DMA address fields.

2) Polling instead of IRQ, but that required changing a bit the API.

I got much better numbers after that, but I never had the opportunity to
finish the work and send something because I eventually lost access to a
DSA-enabled machine.

I have attached my patch to this email. Please check the code and let me
know what you think of this direction. Also Shivank could comment on that.
Please beware this was very experimental code and very hand-written :)

Thanks
Karim

-- >8 --
From: Karim Manaouil <kmanaouil.dev@gmail.com>
Date: Tue, 9 Jun 2026 03:52:02 +0100
Subject: [PATCH] dmaengine: idxd: introduce accelerated folio-copy offload

Signed-off-by: Karim Manaouil <kmanaouil.dev@gmail.com>
---
 drivers/dma/Kconfig          |   1 +
 drivers/dma/idxd/Makefile    |   2 +-
 drivers/dma/idxd/folio_dma.c | 370 +++++++++++++++++++++++++++++++++++
 drivers/dma/idxd/idxd.h      |   6 +
 drivers/dma/idxd/init.c      |   9 +
 5 files changed, 387 insertions(+), 1 deletion(-)
 create mode 100644 drivers/dma/idxd/folio_dma.c

diff --git a/drivers/dma/Kconfig b/drivers/dma/Kconfig
index ae6a682c9f76..da9ddebe145a 100644
--- a/drivers/dma/Kconfig
+++ b/drivers/dma/Kconfig
@@ -306,6 +306,7 @@ config INTEL_IDXD
 	depends on PCI_PASID
 	depends on SBITMAP
 	select DMA_ENGINE
+	select MIGRATION_COPY_OFFLOAD
 	help
 	  Enable support for the Intel(R) data accelerators present
 	  in Intel Xeon CPU.
diff --git a/drivers/dma/idxd/Makefile b/drivers/dma/idxd/Makefile
index 9ff9d7b87b64..18ce06af101a 100644
--- a/drivers/dma/idxd/Makefile
+++ b/drivers/dma/idxd/Makefile
@@ -4,7 +4,7 @@ obj-$(CONFIG_INTEL_IDXD_BUS) += idxd_bus.o
 idxd_bus-y := bus.o
 
 obj-$(CONFIG_INTEL_IDXD) += idxd.o
-idxd-y := init.o irq.o device.o sysfs.o submit.o dma.o cdev.o debugfs.o defaults.o
+idxd-y := init.o irq.o device.o sysfs.o submit.o dma.o folio_dma.o cdev.o debugfs.o defaults.o
 
 idxd-$(CONFIG_INTEL_IDXD_PERFMON) += perfmon.o
 
diff --git a/drivers/dma/idxd/folio_dma.c b/drivers/dma/idxd/folio_dma.c
new file mode 100644
index 000000000000..7baeb160f3fd
--- /dev/null
+++ b/drivers/dma/idxd/folio_dma.c
@@ -0,0 +1,370 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Author: Karim Manaouil - k.manaouil@gmail.com
+ *
+ * Edinburgh, 2026
+ *
+ */
+#include <asm/rdtsc.h>
+#include <asm/tsc.h>
+#include <linux/init.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/pci.h>
+#include <linux/device.h>
+#include <linux/io-64-nonatomic-lo-hi.h>
+#include <linux/dma-direct.h>
+#include <linux/dmaengine.h>
+#include <linux/latency.h>
+#include <uapi/linux/idxd.h>
+#include <linux/migrate_copy_offload.h>
+#include "registers.h"
+#include "idxd.h"
+
+
+/*
+ * if IOMMU is in passthrough mode with cmdline having iommu.passthrough=1,
+ * then we don't have to call dma_map_*().
+ */
+#define IOMMU_PT
+
+static bool idxd_migrator_enabled = false;
+
+static struct idxd_wq *wqs[MAX_NUMNODES];
+static size_t nr_wqs;
+
+static DEFINE_MUTEX(idxd_lock);
+
+static inline void advance_list_head(struct list_head **head,
+		unsigned int nr_pos)
+{
+	int i;
+
+	for (i = 0; i < nr_pos; i++)
+		*head = (*head)->next;
+}
+
+static struct idxd_desc *__get_desc(struct idxd_wq *wq, unsigned int idx,
+		bool batch, int cpu)
+{
+	struct idxd_desc *descs = batch? wq->batch_descs: wq->descs;
+	struct idxd_device *idxd = wq->idxd;
+	struct idxd_desc *desc;
+
+	desc = &descs[idx];
+	desc->cpu = cpu;
+	desc->dma_completed = false;
+
+	if (device_pasid_enabled(idxd))
+		desc->hw->pasid = idxd->pasid;
+
+	return desc;
+}
+
+static inline dma_addr_t get_compl_addr(struct idxd_wq *wq,
+		unsigned int idx, bool batch)
+{
+	dma_addr_t base = batch? wq->batch_compls_addr : wq->compls_addr;
+	struct idxd_device *idxd = wq->idxd;
+
+	BUG_ON(!batch && idx >= wq->size);
+	BUG_ON(batch && idx >= wq->num_batch_descs);
+
+	return base + idxd->data->compl_size * idx;
+}
+
+/*
+ * Only accepts multiples of 2 for now
+ */
+static noinline int submit_folios(struct idxd_wq *wq, struct list_head *dst_folios,
+		struct list_head *src_folios, unsigned int len, bool batch)
+{
+	u32 flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR;
+	struct folio *folio_src, *folio_dst;
+	unsigned int batch_size, nr_descs;
+	struct idxd_desc *descs;
+	void __iomem *portal;
+	struct device *dev;
+	int i;
+
+	dev = &wq->idxd->pdev->dev;
+	batch_size = min_t(unsigned int, wq->size, wq->max_batch_size);
+
+	folio_src = list_first_entry(src_folios, struct folio, lru);
+	folio_dst = list_first_entry(dst_folios, struct folio, lru);
+
+	memset(wq->hw_descs, 0, sizeof(*wq->hw_descs) * len);
+	memset(wq->compls, 0, sizeof(*wq->compls) * len);
+
+	/*
+	 * Phase 1: prepare descriptors
+	 */
+	for (i = 0; i < len; i++) {
+		struct idxd_desc *desc = __get_desc(wq, i, false, -1);
+		struct dsa_hw_desc *hw_desc = desc->hw;
+		dma_addr_t hwaddr_src, hwaddr_dst;
+		dma_addr_t compl_addr;
+
+		BUG_ON(folio_size(folio_src) != folio_size(folio_dst));
+#ifdef IOMMU_PT
+		hwaddr_src = PFN_PHYS(folio_pfn(folio_src));
+		hwaddr_dst = PFN_PHYS(folio_pfn(folio_dst));
+#else
+		hwaddr_src = dma_map_page(dev, &folio_src->page, 0,
+					  folio_size(folio_src), DMA_TO_DEVICE);
+		if (dma_mapping_error(dev, hwaddr_src))
+			BUG();
+		hwaddr_dst = dma_map_page(dev, &folio_dst->page, 0,
+					  folio_size(folio_dst), DMA_FROM_DEVICE);
+		if (dma_mapping_error(dev, hwaddr_dst))
+			BUG();
+#endif
+		compl_addr = batch ? 0 : get_compl_addr(wq, i, false);
+
+		idxd_prep_desc_common(wq, hw_desc, DSA_OPCODE_MEMMOVE,
+			      hwaddr_src, hwaddr_dst, folio_size(folio_src),
+			      compl_addr, batch ? 0 : flags);
+
+		folio_src = list_next_entry(folio_src, lru);
+		folio_dst = list_next_entry(folio_dst, lru);
+	}
+
+	nr_descs = batch ? DIV_ROUND_UP(len, batch_size) : len;
+
+	if (batch) {
+		dma_addr_t hw_descs_addr = wq->hw_descs_addr;
+		unsigned int blen, nr_remaining = len;
+
+		memset(wq->hw_batch_descs, 0, sizeof(*wq->hw_batch_descs) * nr_descs);
+		memset(wq->batch_compls, 0, sizeof(*wq->batch_compls) * nr_descs);
+
+		for (i = 0; i < nr_descs; i++) {
+			struct idxd_desc *bdesc = __get_desc(wq, i, true, -1);
+			struct dsa_hw_desc *hw_bdesc = bdesc->hw;
+			dma_addr_t bcompl_addr = get_compl_addr(wq, i, true);
+
+			blen = min_t(unsigned int, batch_size, nr_remaining);
+
+			idxd_prep_batch_desc(wq, hw_bdesc, hw_descs_addr, blen,
+					     bcompl_addr, flags);
+
+			hw_descs_addr += sizeof(struct dsa_hw_desc) * blen;
+			nr_remaining -= blen;
+		}
+	}
+
+	/*
+	 * Phase 2: submit descriptors
+	 */
+	descs = batch ? wq->batch_descs : wq->descs;
+
+	portal = idxd_wq_portal_addr(wq);
+	/* Flush the writes before DMA for coherence */
+	wmb();
+	for (i = 0; i < nr_descs; i++) {
+		struct idxd_desc *desc = &descs[i];
+
+		iosubmit_cmds512(portal, desc->hw, 1);
+	}
+
+	wq->nr_descs_in_flight = len;
+	wq->in_flight = true;
+
+	return 0;
+}
+
+static noinline int poll_completions(struct idxd_wq *wq, bool batch)
+{
+	struct idxd_desc *descs = batch ? wq->batch_descs : wq->descs;
+	unsigned int len = wq->nr_descs_in_flight;
+	unsigned int batch_size, to_complete;
+	unsigned int completed = 0;
+	int i, rc = 0;
+
+	batch_size = min_t(size_t, wq->size, wq->max_batch_size);
+	to_complete = batch ? DIV_ROUND_UP(len, batch_size) : len;
+
+	while (completed < to_complete) {
+		for (i = 0; i < to_complete; i++) {
+			struct idxd_desc *desc = &descs[i];
+
+			if (desc->dma_completed)
+				continue;
+			if (!READ_ONCE(desc->completion->status))
+				continue;
+			if (desc->completion->status != DSA_COMP_SUCCESS) {
+				pr_err("descriptor %i failed %u\n", i, desc->completion->status);
+				rc = -EIO;
+			}
+			desc->dma_completed = true;
+			completed++;
+		}
+		cpu_relax();
+	}
+
+#ifndef IOMMU_PT
+	struct device *dev = &wq->idxd->pdev->dev;
+	for (i = 0; i < len; i++) {
+		struct idxd_desc *desc = &wq->descs[i];
+		struct dsa_hw_desc *hw = desc->hw;
+
+		dma_unmap_page(dev, hw->src_addr, hw->xfer_size, DMA_TO_DEVICE);
+		dma_unmap_page(dev, hw->dst_addr, hw->xfer_size, DMA_FROM_DEVICE);
+	}
+#endif
+	return rc;
+}
+
+static int idxd_copy_folios(struct list_head *dst_folios,
+		struct list_head *src_folios, unsigned int len,
+		bool batch, int nid, struct completion *completion)
+{
+	struct list_head *src_list = src_folios;
+	struct list_head *dst_list = dst_folios;
+	unsigned int submitted = 0, to_submit;
+	struct idxd_wq *wq;
+	int rc, wq_idx = 0;
+
+	/*
+	 * Batching requires careful handling of the number of descriptors.
+	 * Disable it for now.
+	 */
+	BUG_ON(batch);
+
+	while (submitted < len) {
+		wq = wqs[wq_idx % nr_wqs];
+		BUG_ON(!wq);
+
+		if (wq->in_flight) {
+			poll_completions(wq, batch);
+			wq->in_flight = false;
+		}
+
+		to_submit = min_t(size_t, wq->size, len - submitted);
+
+		rc = submit_folios(wq, dst_list, src_list, to_submit, batch);
+		if (rc)
+			return rc;
+
+		submitted += to_submit;
+		advance_list_head(&src_list, to_submit);
+		advance_list_head(&dst_list, to_submit);
+		wq_idx++;
+	}
+
+	for (wq_idx = 0; wq_idx < nr_wqs; wq_idx++) {
+		wq = wqs[wq_idx];
+
+		if (wq->in_flight) {
+			poll_completions(wq, batch);
+			wq->in_flight = false;
+		}
+	}
+
+	if (completion)
+		complete(completion);
+
+	return 0;
+
+}
+
+static int folios_copy_dma(struct list_head *dst_list,
+		struct list_head *src_list, unsigned int nr_folios)
+{
+	int ret;
+
+	if (!mutex_trylock(&idxd_lock))
+		return -EBUSY;
+	ret = idxd_copy_folios(dst_list, src_list, nr_folios,
+			false, NUMA_NO_NODE, NULL);
+	mutex_unlock(&idxd_lock);
+
+	return ret;
+}
+
+static struct migrator idxd_dma_migrator = {
+	.name = "idxd",
+	.offload_copy = folios_copy_dma,
+	.owner = THIS_MODULE,
+};
+
+static int idxd_fast_drv_probe(struct idxd_dev *idxd_dev)
+{
+	struct device *dev = &idxd_dev->conf_dev;
+	struct idxd_wq *wq = idxd_dev_to_wq(idxd_dev);
+	struct idxd_device *idxd = wq->idxd;
+	int rc, node;
+
+	if (idxd->state != IDXD_DEV_ENABLED)
+		return -ENXIO;
+
+	mutex_lock(&wq->wq_lock);
+	if (!idxd_wq_driver_name_match(wq, dev)) {
+		idxd->cmd_status = IDXD_SCMD_WQ_NO_DRV_NAME;
+		rc = -ENODEV;
+		goto err;
+	}
+
+	wq->type = IDXD_WQT_KERNEL;
+
+	rc = idxd_drv_enable_wq(wq);
+	if (rc < 0) {
+		dev_dbg(dev, "Enable wq %d failed: %d\n", wq->id, rc);
+		rc = -ENXIO;
+		goto err;
+	}
+
+	wq->in_flight = false;
+
+	node = dev_to_node(&idxd->pdev->dev);
+	wqs[node] = wq;
+	nr_wqs++;
+
+	idxd->cmd_status = 0;
+	mutex_unlock(&wq->wq_lock);
+
+	mutex_lock(&idxd_lock);
+	if (!idxd_migrator_enabled) {
+		rc = migrate_offload_register(&idxd_dma_migrator);
+		if (rc) {
+			mutex_unlock(&idxd_lock);
+			return rc;
+		}
+		idxd_migrator_enabled = true;
+		pr_info("idxd: folio dma migrator is enabled\n");
+	}
+	mutex_unlock(&idxd_lock);
+
+	return 0;
+err:
+	wq->type = IDXD_WQT_NONE;
+	mutex_unlock(&wq->wq_lock);
+	return rc;
+}
+
+static void idxd_fast_drv_remove(struct idxd_dev *idxd_dev)
+{
+	struct idxd_wq *wq = idxd_dev_to_wq(idxd_dev);
+
+	mutex_lock(&wq->wq_lock);
+	__idxd_wq_quiesce(wq);
+	idxd_drv_disable_wq(wq);
+	mutex_unlock(&wq->wq_lock);
+
+	mutex_lock(&idxd_lock);
+	migrate_offload_unregister(&idxd_dma_migrator);
+	mutex_unlock(&idxd_lock);
+}
+
+static enum idxd_dev_type dev_types[] = {
+	IDXD_DEV_WQ,
+	IDXD_DEV_NONE,
+};
+
+struct idxd_device_driver idxd_fast_drv = {
+	.probe = idxd_fast_drv_probe,
+	.remove = idxd_fast_drv_remove,
+	.name = "fast",
+	.type = dev_types,
+};
+EXPORT_SYMBOL_GPL(idxd_fast_drv);
diff --git a/drivers/dma/idxd/idxd.h b/drivers/dma/idxd/idxd.h
index c654fc6ee434..9da1af55a63c 100644
--- a/drivers/dma/idxd/idxd.h
+++ b/drivers/dma/idxd/idxd.h
@@ -81,6 +81,7 @@ extern struct idxd_device_driver dsa_drv;
 extern struct idxd_device_driver idxd_drv;
 extern struct idxd_device_driver idxd_dmaengine_drv;
 extern struct idxd_device_driver idxd_user_drv;
+extern struct idxd_device_driver idxd_fast_drv;
 
 #define INVALID_INT_HANDLE	-1
 struct idxd_irq_entry {
@@ -235,6 +236,10 @@ struct idxd_wq {
 	u32 max_batch_size;
 	u32 max_sgl_size;
 
+	bool in_flight;
+	struct idxd_desc *descs_in_flight;
+	int nr_descs_in_flight;
+
 	/* Lock to protect upasid_xa access. */
 	struct mutex uc_lock;
 	struct xarray upasid_xa;
@@ -436,6 +441,7 @@ struct idxd_desc {
 	int id;
 	int cpu;
 	struct idxd_wq *wq;
+	bool dma_completed;
 };
 
 /*
diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
index f1cfc7790d95..1fe6f03748d9 100644
--- a/drivers/dma/idxd/init.c
+++ b/drivers/dma/idxd/init.c
@@ -1353,6 +1353,12 @@ static int __init idxd_init_module(void)
 	if (err < 0)
 		goto err_idxd_user_driver_register;
 
+	err = idxd_driver_register(&idxd_fast_drv);
+	if (err < 0) {
+		pr_err("error registering fast drv\n");
+		goto err_idxd_fast_driver_register;
+	}
+
 	err = idxd_cdev_register();
 	if (err)
 		goto err_cdev_register;
@@ -1372,6 +1378,8 @@ static int __init idxd_init_module(void)
 err_debugfs:
 	idxd_cdev_remove();
 err_cdev_register:
+	idxd_driver_unregister(&idxd_fast_drv);
+err_idxd_fast_driver_register:
 	idxd_driver_unregister(&idxd_user_drv);
 err_idxd_user_driver_register:
 	idxd_driver_unregister(&idxd_dmaengine_drv);
@@ -1384,6 +1392,7 @@ module_init(idxd_init_module);
 
 static void __exit idxd_exit_module(void)
 {
+	idxd_driver_unregister(&idxd_fast_drv);
 	idxd_driver_unregister(&idxd_user_drv);
 	idxd_driver_unregister(&idxd_dmaengine_drv);
 	idxd_driver_unregister(&idxd_drv);
-- 
2.39.5


