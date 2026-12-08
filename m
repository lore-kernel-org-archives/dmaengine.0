Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743267;
	b=OcTjgmljQyDTEp/+dQah9xxnh2RqSbGqCOYtKVR4zSdQ5sqtBKxo+6Jx7j9v2p8VADEk
	 QDTkpvTqhz9ZHU/0G2H2DR6+/kNVauK3nOyAjY8irDj2U1N0Y0L7ynEjVNYkaL5O5dAZ7
	 o41mQFGzdCCVR2LofjCxJbK/2GmqsW0lPvJFmNr/d25ZHZ+HsJjDQQuq1EvutnM0K4C7x
	 6Sfxd+LECGW6NrW+OlNtfwuEQ30TXn2EucmEIIUy3gzaDktpPaxJ56S5Iz29hvkcqTdiy
	 lMHW2mpPm+3p2YRcIEhPpKlrsae7F1QoRuuKQK0/M99M7o+9GIMhaH7JcSy/KkourZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Ah5Drn+R53zTXTJ8sHS7GqVmQp19cf9m/z1hfqNlXw=;
	b=eZcuVfK2uAfwP13i8Ich5xDMaM2YnQyu7ZUtdOBdOCscf5FSAH9qrTr3RKIPxlQDi7dH
	 IaahJ7+283+BBaZHCnWCadDPuPUmb2sv2YyzAqh9nQ/H/AIPjLQyRwiRNugJcMjVCh3aY
	 mh/XEJG3O6EnSKNiyCdPdai1E68CJorYw1aB1whQkWi0pKPkyHZLM7Vd/X+x7O+duFFVm
	 NBi3VBvpc/kMq+fDNlsdXzku1L4jwsGBKK/cSQ/4V6EtMQYd7vkBXoJszrTuQo9rM6xtb
	 1vcroAGECiyloJ/FOBiCfT8n17oiz9g5cx0ZpBi7dbaem330bOqC8BRt9AkjKLUNQhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuhCt1VQ;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C1EC606A31D
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C1EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuhCt1VQ
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1612868b3a.0
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743266; x=1797348066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Ah5Drn+R53zTXTJ8sHS7GqVmQp19cf9m/z1hfqNlXw=;
        b=nuhCt1VQq6SPY98c7pi7KTf3Lsn1ojTx/N7ymXnsatgQQyNMOhC7KB2tJFDoytIcQP
         hG7pOJxpP5Ku34J4oLone/sL4bbVTwd27kzdv0c17H/fcBpAmNYoB6rdyBLkVl0AVpvt
         CznH8AKFglS3Bb5T9aqogj8eHvWpwpqC7KFHhF12N4lwYisFmj3y3NzHG0j0n6QOmLcc
         YInL53xTeGOXV6NVcjg32vd80mt0AEbugVdidrerbNNBP0OFQNBfnVS0713ZKWs2F7nE
         HIEiye87ISTBphyp+1CY6DVMAZsqoOZwA8AoyX5DxGl7OsOaqFaQ/4gMahM3PSifBCvm
         IJ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743266; x=1797348066;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Ah5Drn+R53zTXTJ8sHS7GqVmQp19cf9m/z1hfqNlXw=;
        b=BuF/YiqjHCKVpmhTZROxKrszudugP4xWmHfRGSusv1Ud6C+CkYN4mQFJteYj8lmh8Q
         9z2KgXyQmzMlg5K8/NAG4TIZQXKNDZwU8P+SisybxPD0swlaPQ8dpOVXzB97hDKT4M2C
         SAqoD1fZwDE+o/tSmmKG51bjlaCKESpX4/g87cPa8dJ1ZYLOsIzfYPKOH/ehk42+3h49
         IcFUBN8sVJmrECmd/tS+g4tqWeN4yGpWjPmNfC+1TjGrPJR27fpsanAh1c73LTxPbxvv
         jYnLj6EJigBZMRRVUXcxIZuJL5icA/THMiLSbHevJJgs3FKxosluhQJhXtjlITlbfwr/
         5A/g==
X-Forwarded-Encrypted: i=1; AL+hErHiRRxXcHfnEzqpRqbY5UemSPhtc1OnkKLCtzNjBu52oPdDaXoOKOzNSvu4s+6XkMQNzu3pPNpZOos=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbCfprxphhyxWj3LDangaD03OI+saCz5Eyhm+neVoibj5MLYty
	DCeVo54kK3KbW3GaAYwZ7j2WiKkb7uFbukddT5iB6zbhs+IID0OGQIlV
X-Gm-Gg: AZFdTZdPwhqgq3nkS1BVr2GkQVJ+ZrUhdBF3GdPVAzVxc7ypyqBcOXRnQ6ixNiSzvVH
	jt8Z7jn5esZxMfL4uqDfOMmuB2eVVQnVREURdwFyCMg3LyubHIotRTvr/zzTHRL5gJmA/jsDgVu
	FBM6nLpfgBm7Uzb839UuccXlElYF5T6xjaHn79joW+o3brWmpm37Ut8EEnf5InjPQCqstmwMxCX
	URYJ2AW2D/Lj9QWouqs6hDbA9x/Ah3VKqnjo8dl9NRTBcGspjl4WB8DuIr0RZA2J3rQ799N1Swb
	fqKa4+ZM2nm+7AB7NjkgmKTeFN87PrH5Y4QTgnu06FQMKMUSb2iozv1cVuDNWk06fL2j2OmeKmX
	cmS86n1HpyeFpXGo350V7uEng4O3pnUhtxQ5YvA9oLI3xzCYl/N5aicZx43qsQQKpF3m8VkKzJO
	Uh/CdWuX0/lFxtfNdAbaSP85OCYp9t1keiorwenKCoJ88Ts4oYgPgEZfZXEyZurQRB/SCqXBa/m
	lhx3EGs2R1CYJiObywW1ykqRa+e79inIWSvQHjqSBVl+foop86oJQISQNapho7az4C4Ve9Y86jl
	Yi/J2wsW4Cir1qoelm9hb991MFduME0=
X-Received: by 2002:a17:90b:58c5:b0:3a7:3474:b1ee with SMTP id 98e67ed59e1d1-3b5e06a4e51mr13170903a91.60.1796743265787;
        Tue, 08 Dec 2026 07:21:05 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:05 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Dave Jiang <dave.jiang@intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Logan Gunthorpe <logang@deltatee.com>,
	Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 00/30] dmaengine: migrate channel tasklets to WQ_BH
Date: Tue,  8 Dec 2026 07:19:17 -0800
Message-ID: <cover.1796741955.git.allen.lkml@gmail.com>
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

Hi Vinod, Frank and Arnd,

This series moves DMAengine client completion bottom halves from private
tasklets to a common per-channel API backed by WQ_BH.

The first patch introduces the dmaengine_*_bh() API with a tasklet backend
and converts virt-dma to it. It also updates every driver that directly
accesses the removed virt_dma_chan tasklet, keeping the patch buildable on
its own. This separates the driver-facing API from its implementation
without changing callback context.

The second patch switches that backend to a dedicated WQ_BH | WQ_PERCPU
workqueue. WQ_BH keeps callbacks in softirq context, while the common API
centralizes initialization, scheduling, and synchronization. The
workqueue helpers remain internal to DMAengine, and dmaengine_kill_bh()
keeps the semantics of tasklet_kill().

The third patch adds dmaengine_schedule_bh_hi(), the counterpart of
tasklet_hi_schedule(), for the one converted driver that needs it.

The remaining patches convert driver-owned channel completion tasklets.
Tasklets used for controller-level processing, recovery, or other
non-client-callback work are deliberately left alone because the
appropriate replacement may differ by driver.

As agreed in the RFC discussion, selecting hardirq callback delivery is a
separate API change and is not part of this series.

Frank asked about DMAengine users outside drivers/dma/ that still
open-code completion tasklets. Those will be converted in a follow-up
series once this one has landed, to keep this set from growing further.

Earlier discussion:
https://lore.kernel.org/all/20260108080332.2341725-1-allen.lkml@gmail.com/

v2:
https://lore.kernel.org/all/cover.1785183549.git.allen.lkml@gmail.com/

v3:
https://lore.kernel.org/all/cover.1786384168.git.allen.lkml@gmail.com/

v4:
https://lore.kernel.org/all/cover.1794315350.git.allen.lkml@gmail.com/

Changes since v4:
- 02: fix dmaengine_kill_bh() (Sashiko, Frank). v4 used flush_work(),
  which does not keep tasklet_kill() semantics: the workqueue clears the
  pending bit before it runs the callback, so a callback that
  re-schedules itself (ste_dma40, mv_xor) queues the work behind the
  flush barrier and it can run after dmaengine_kill_bh() has returned.
  dmaengine_kill_bh() now uses disable_work_sync(), runs a callback that
  was still queued with bottom halves disabled, and enables the work
  again. Re-schedules made in the meantime are dropped, as they were
  with tasklet_kill(). Being a cancel, this also avoids the flush
  dependency warning when it is called from a WQ_MEM_RECLAIM workqueue
  (dmaengine_terminate_sync() from sdhci's completion work). This also
  covers the Sashiko report on ste_dma40 (17/33 in v4). Frank, I dropped
  your Reviewed-by from this patch since the kill path is new.
- new 03: add dmaengine_schedule_bh_hi(), backed by a WQ_BH | WQ_HIGHPRI
  workqueue, so work runs from HI_SOFTIRQ like tasklet_hi_schedule().
- xilinx-dma: the MCDMA interrupt handler uses dmaengine_schedule_bh_hi()
  to keep the priority it has had since
  commit c77d4c5081aa ("dmaengine: xilinx_dma: Use tasklet_hi_schedule for timing critical usecase")
  (Sashiko). Frank's Reviewed-by dropped for the change.
- drop timb_dma, mpc512x, sf-pdma and hidma (v4 23, 26, 28 and 31).
  These four kept their controller-level tasklets and only moved
  callback processing to the channel BH, so they removed no tasklet,
  and the extra deferral is what Sashiko's reports on them are about:
  IER updates racing channel completions in timb_dma, channel teardown
  racing the controller tasklet in mpc512x, the error BH racing
  terminate in sf-pdma, and the low-level tasklet scheduling the BH
  after it was drained in hidma. I will convert these drivers together
  with their controller tasklets in the follow-up series, where the
  bottom half can stay a single work item and keep its ordering.
- altera-msgdma: collect Acked-by from Adrian Ng.

Review tags retained on unchanged standalone patches:
- IOAT: Acked-by Dave Jiang
- STE DMA40: Reviewed-by Linus Walleij
- PLX DMA and Switchtec: Reviewed-by Logan Gunthorpe
- altera-msgdma: Acked-by Adrian Ng

Review tags received on v2 patches now folded into 01/30:
- v2 41/64 HSU: Reviewed-by Andy Shevchenko
- v2 60/64 BAM DMA: Acked-by Bartosz Golaszewski

The HSU and BAM DMA changes remain in 01/30, but those patch-specific
trailers are not attached to the substantially broader 37-file patch.
Andy and Bartosz are copied here and on 01/30 for visibility.

Testing:
- build-tested on top of dmaengine next (2e02fb103be0) with W=1 for
  drivers/dma/ on arm64 and x86_64 allmodconfig, with no new warnings
  compared to the base commit
- every patch builds on its own (drivers/dma/) with the arm64 and x86_64
  allmodconfig configurations
- scripts/checkpatch.pl --strict is clean on all 30 patches
- the v4 powerpc, mips and arm builds were not repeated: the only code
  changes since v4 are in dmaengine.c, dmaengine.h and xilinx_dma.c,
  all covered by the arm64 and x86_64 builds
- no hardware testing of the new dmaengine_kill_bh(); testing on any
  board that exercises terminate_sync() or channel release would be
  appreciated

Allen Pais (30):
  dmaengine: add tasklet-backed channel BH helpers
  dmaengine: back channel BH helpers with WQ_BH
  dmaengine: add high-priority channel BH scheduling
  dmaengine: apple-admac: use dmaengine BH callback
  dmaengine: at_xdmac: move irq bottom half to dmaengine BH
  dmaengine: ep93xx: hook callbacks via dmaengine BH
  dmaengine: fsldma: migrate tasklet to dmaengine BH
  dmaengine: fsl_raid: run completions via dmaengine BH
  dmaengine: imx-dma: flip per-chan tasklet to dmaengine BH
  dmaengine: ioat: convert cleanup tasklet to dmaengine BH
  dmaengine: mmp_pdma: replace per-chan tasklet with dmaengine BH
  dmaengine: mmp_tdma: hook completions to dmaengine BH
  dmaengine: mv_xor: convert irq tasklet to dmaengine BH
  dmaengine: mxs-dma: use dmaengine BH scheduling
  dmaengine: nbpfaxi: switch callbacks to dmaengine BH
  dmaengine: pch_dma: convert tasklet to dmaengine BH
  dmaengine: ppc4xx: replace irq tasklet with dmaengine BH
  dmaengine: ste_dma40: convert per-channel tasklet to dmaengine BH
  dmaengine: xgene-dma: wire descriptor cleanup to dmaengine BH
  dmaengine: xilinx-dma: use dmaengine BH instead of tasklets
  dmaengine: xilinx-dpdma: kill vchan BH on remove
  dmaengine: zynqmp-dma: switch completion tasklet to dmaengine BH
  dmaengine: tegra20-apb: use channel BH helpers
  dmaengine: txx9dmac: route callbacks via channel BH
  dmaengine: mv_xor_v2: use channel BH helpers
  dmaengine: plx_dma: use channel BH helpers
  dmaengine: pl330: route callbacks via channel BH
  dmaengine: altera-msgdma: use channel BH helpers
  dmaengine: qcom-gpi: defer callbacks via vchan
  dmaengine: switchtec: use channel BH helpers

 drivers/dma/altera-msgdma.c                   |  14 +-
 drivers/dma/amlogic-dma.c                     |   4 +-
 drivers/dma/apple-admac.c                     |  16 +--
 drivers/dma/at_hdmac.c                        |   2 +-
 drivers/dma/at_xdmac.c                        |  13 +-
 drivers/dma/bcm2835-dma.c                     |   2 +-
 drivers/dma/dma-axi-dmac.c                    |  10 +-
 drivers/dma/dma-jz4780.c                      |   2 +-
 drivers/dma/dmaengine.c                       | 134 +++++++++++++++++-
 .../dma/dw-axi-dmac/dw-axi-dmac-platform.c    |   2 +-
 drivers/dma/dw-edma/dw-edma-core.c            |   2 +-
 drivers/dma/ep93xx_dma.c                      |  12 +-
 drivers/dma/fsl-edma-common.c                 |   2 +-
 drivers/dma/fsl-qdma.c                        |   2 +-
 drivers/dma/fsl_raid.c                        |  11 +-
 drivers/dma/fsl_raid.h                        |   1 -
 drivers/dma/fsldma.c                          |  12 +-
 drivers/dma/fsldma.h                          |   1 -
 drivers/dma/hisi_dma.c                        |   2 +-
 drivers/dma/hsu/hsu.c                         |   2 +-
 drivers/dma/idma64.c                          |   4 +-
 drivers/dma/img-mdc-dma.c                     |   2 +-
 drivers/dma/imx-dma.c                         |  26 ++--
 drivers/dma/imx-sdma.c                        |   4 +-
 drivers/dma/ioat/dma.c                        |  14 +-
 drivers/dma/ioat/dma.h                        |   3 +-
 drivers/dma/ioat/init.c                       |   2 +-
 drivers/dma/k3dma.c                           |   2 +-
 drivers/dma/loongson/loongson1-apb-dma.c      |   2 +-
 drivers/dma/mediatek/mtk-cqdma.c              |   2 +-
 drivers/dma/mediatek/mtk-hsdma.c              |   2 +-
 drivers/dma/mediatek/mtk-uart-apdma.c         |   4 +-
 drivers/dma/mmp_pdma.c                        |  13 +-
 drivers/dma/mmp_tdma.c                        |   9 +-
 drivers/dma/mv_xor.c                          |  14 +-
 drivers/dma/mv_xor.h                          |   2 -
 drivers/dma/mv_xor_v2.c                       |  20 ++-
 drivers/dma/mxs-dma.c                         |  11 +-
 drivers/dma/nbpfaxi.c                         |  13 +-
 drivers/dma/owl-dma.c                         |   2 +-
 drivers/dma/pch_dma.c                         |  14 +-
 drivers/dma/pl330.c                           |  19 ++-
 drivers/dma/plx_dma.c                         |  12 +-
 drivers/dma/ppc4xx/adma.c                     |  14 +-
 drivers/dma/ppc4xx/adma.h                     |   2 -
 drivers/dma/pxa_dma.c                         |   2 +-
 drivers/dma/qcom/bam_dma.c                    |   4 +-
 drivers/dma/qcom/gpi.c                        |  27 +++-
 drivers/dma/qcom/qcom_adm.c                   |   4 +-
 drivers/dma/sa11x0-dma.c                      |   2 +-
 drivers/dma/sf-pdma/sf-pdma.c                 |   2 +-
 drivers/dma/sprd-dma.c                        |   2 +-
 drivers/dma/st_fdma.c                         |   2 +-
 drivers/dma/ste_dma40.c                       |  29 ++--
 drivers/dma/sun6i-dma.c                       |   2 +-
 drivers/dma/switchtec_dma.c                   |  16 +--
 drivers/dma/tegra186-gpc-dma.c                |   2 +-
 drivers/dma/tegra20-apb-dma.c                 |  18 +--
 drivers/dma/tegra210-adma.c                   |   2 +-
 drivers/dma/ti/edma.c                         |   2 +-
 drivers/dma/ti/k3-udma.c                      |  12 +-
 drivers/dma/ti/omap-dma.c                     |   2 +-
 drivers/dma/txx9dmac.c                        |  10 +-
 drivers/dma/txx9dmac.h                        |   1 -
 drivers/dma/virt-dma.c                        |  12 +-
 drivers/dma/virt-dma.h                        |   7 +-
 drivers/dma/xgene-dma.c                       |  19 ++-
 drivers/dma/xilinx/xilinx_dma.c               |  20 ++-
 drivers/dma/xilinx/xilinx_dpdma.c             |   1 +
 drivers/dma/xilinx/zynqmp_dma.c               |  19 ++-
 include/linux/dmaengine.h                     |  34 +++++
 71 files changed, 430 insertions(+), 281 deletions(-)


base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0
-- 
2.43.0

