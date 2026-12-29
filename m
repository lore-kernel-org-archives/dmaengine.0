Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556704;
	b=s4YqKxfF/grUfjYf5Qb29SbJMgoCyoQSBmDqETZ3Lf1maBE6quXWXJXuImBfc46ErM93
	 m/sgVqmAYx1KC42QFxK16zC7xb0J2+5OddH0uVSYdAKG1nyOS1HNYkQ/jZw3/uZwqlsyE
	 S75E0dJjD2nDE99ljJv6LD1fsv7msC5HGM3pQ+Z/hlAeK6aBT03I+OkDLVUKq4ZRwaeTH
	 a1q8ZfLpuTn2b473Snq/liKggTuekwhjp3PUYZRHeEt5i59iuW1EgOELrtLwooxDL5+xn
	 dCI+eYDVVzeUFl0ehbmUqPBZmtmhTkfetN45OpgEEkzw/OVTx5c/3qrlT4ZvNDz0bQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KAY4AqN1GlB4np1awjZy1HcL8gZBYEFuIIIy4zwXdhU=;
	b=MwCFE33R4sxn8yFQ2J4XqgthAYqZGokQVSOtEin0lPL5X2pbo4js3XVYWJdTCLGPrX8J
	 XOJamJHpShRV1ORVqxWscqPZm8NveIH3SYBiCql0B4gsebkyoSKAJglRAPTI7x1ZI0Oxy
	 Nf8T3bC0XxT08TRxLUr1kQXg3+diV1ziyhfvhcI80udfPfYakrpc2LFcPU6WhsXPfEz+c
	 GQZE44zZ8Ha7+p/2Rboag+uxQASqeFhnOvpnUxwz27MChzj+BYDBjH7mJyEUPLV7kGOqN
	 xu/47P4IsQAcH6WwynVrAzNfncpPyXvo+6ao+qhwMfU6YLwGCWtEdIQZeqAOANWVGvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixzA7Tn4;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68045606A683
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68045606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixzA7Tn4
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd69954c755so4863561a12.3
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556703; x=1799161503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KAY4AqN1GlB4np1awjZy1HcL8gZBYEFuIIIy4zwXdhU=;
        b=ixzA7Tn4QKkbJLOxfdBCcYm/MGCZ7+qX1PLjurvUJQaREccPj1rzJF/+s1BytXs8oR
         kXQWWNSu5c0H8/oO8JfvfzENsyIOa9S/nxzODB0cxWp8dMMlZYuOR7Lo9cSqnqSZ7xIV
         SNoy7N8Jz1PJP8bJBnKIE/IlPCtJtTav6WKaI9Q+lKWAJi1L2x9muWIeLeHvLawCPVQa
         8HnEu6Wfsl2d9q97yb8c0JoIQ5n9A/QYagIyXsofBCeN81rlf1XAhXWFoe6FQdfkoagr
         qIM+fWrs1fSNHkFBwEKwYf8Q2Eew//ntsu0FbK66buNIeAql7uwlScpBRAJ9Ghxr6hQK
         mGkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556703; x=1799161503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KAY4AqN1GlB4np1awjZy1HcL8gZBYEFuIIIy4zwXdhU=;
        b=ZY39i4pMGRCxcdC0QuQZR6oF23qFy7QTKHDQ51TEs9bRoLEclJramyrSz8yXUXdmJ0
         lxcbP/IYj0DsxZX+zjhNp+4TFDr70eDBJFHotMpBw1MjxizCwjnGoRNgRtk0yLo8Oh4U
         r2CjT8vk3mqEGre+yst6d6qySfVlRv/kJoE0vQtOaJJWfOPrj/KV2nNDHeMgLAgD6EIp
         OfAadCETnyPdX7IB1t1Q240n1V58rlC09vNxvXK56BcUn/cIVmsOX+uJpw1TN9qQyp7k
         77ico+yOMkfj3DL+aDESSVzkQLn5WM1Ewnii/jjFpQ01xbGeYXQJKEzO7BMisdU4g3wT
         Q+GQ==
X-Forwarded-Encrypted: i=1; AL+hErGu0v8LwyOPom/h8B5XRRYWRfF0CmaqCQPs7l0mt/RoEltwcyLdad4PHWqim3O1rOkx34d/qZqX+pk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlvDDVqBIM0su0xJjzNp6WQ2PKwgNORavoukMOp16Hw8XiRiFQ
	JWS2CXcuZ9+0stlZ5vWWJo1wGvidLVOPBIXvqZTqcenAJhBcuR3wDLEl
X-Gm-Gg: AZFdTZcKS6Br07xpGjMfD1od7c3eVXvm5ET3YsstNpn/I2nX52wjPT+gcylZ0zOOEXp
	eTCoAPwY0wnk+B2EcTRg3bTOlHWrHGv+n1J7nWsBTjHXPKI4n/Qgu/ZnzlFgrQ8dGDpr81tALaq
	ZtBlDgSrU1WtqoxxiQZEyFRabHUn7mqp9uZY6H4N9x06AndwGv3xaa7tRNqRg/TYnqq4cX4xm6a
	15aKCeRIAWqK9xaCoHK1S9H36sLky2+CjtQVXmGOZnUY1SO0XJNpUCzq2baFoyvWYnSmoFGZnPb
	mQBnxy+tJmXX28Q7gYHI+YwkQpotWCs9BatuibE6uXhBVOBsorlYlf+uIok85/c5aa7Rs7iioGl
	JXk8N+p0hi8KoxcFdJwaHcXPdOC8yEI6KKGc8hbSWLsdJBcBAkcKMdLVefIO6vm+xIiTQ0XSerz
	RBXXrZttb2SW/Exrz9J4wbiH+r4j2u0/4uMCzcySPIu7BqhDZLfyyHhYd5HrYRJohzF1MaUsL+l
	UmVNULyVeyqFCwCxmBSAsiRJGpIxCKoLVl79DjnaI2i7JWWf8mW/gPer5s2og/+ZaCi52/CpJap
	ouhp0hHlQSE72vJULoxON5SbPJpAcZ0W584GF6v30wTYp6Ro7s4=
X-Received: by 2002:a17:90b:3947:b0:3bb:f062:ca50 with SMTP id 98e67ed59e1d1-3bbf062cfadmr15143912a91.37.1798556702549;
        Tue, 29 Dec 2026 07:05:02 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:02 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Logan Gunthorpe <logang@deltatee.com>,
	Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 00/29] dmaengine: migrate channel tasklets to WQ_BH
Date: Tue, 29 Dec 2026 07:03:32 -0800
Message-ID: <cover.1798555165.git.allen.lkml@gmail.com>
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

I know the merge window is open; this is for after -rc1, posted now so
the review can start.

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

The third patch adds dmaengine_init_bh_hi(), which sets up a channel BH
that runs from HI_SOFTIRQ, the counterpart of tasklet_hi_schedule(), for
the one converted driver that needs it.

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

v5:
https://lore.kernel.org/all/cover.1796741955.git.allen.lkml@gmail.com/

Changes since v5:
- rebased on current dmaengine next (f09bbc0b0bf9). ste_dma40 needed a
  trivial merge with Linus' "Use power domain for LCLA SRAM", which
  changed the runtime PM put next to the converted schedule call; I
  kept Linus' Reviewed-by. plx_dma only needed context fixups for
  Logan's driver fixes.
- 02: serialize dmaengine_kill_bh() callers with a per-channel mutex
  (Sashiko, on 02 and 23). A queued callback that dmaengine_kill_bh()
  cancels runs in the caller, not in a workqueue worker, so a second,
  concurrent caller's disable_work_sync() did not wait for it and could
  return while the callback was still running, e.g. two threads calling
  dmaengine_terminate_sync() on one channel. tasklet_kill() serialized
  such callers; the mutex is held across the disable, the inline run
  and the enable, and dmaengine_kill_bh() could already sleep.
- 03: choose the priority when the BH is set up, with
  dmaengine_init_bh_hi(), instead of per call with
  dmaengine_schedule_bh_hi() (Sashiko). v5 said a channel could mix
  both calls like a tasklet, but a work item queued on another
  workqueue while it runs can run on two CPUs at once, which a tasklet
  never did. No driver mixed them; the API now cannot.
- xilinx-dma: set up MCDMA channels with dmaengine_init_bh_hi(), which
  keeps the HI_SOFTIRQ priority of the MCDMA handler.
- pch_dma: acknowledge STS0/STS2 before scheduling the channel BHs
  (Sashiko). A BH work item running on another CPU is queued there and
  can run again before the interrupt handler writes back the status it
  read, clearing a new completion. A tasklet was queued on the local
  CPU and could not. Frank, I dropped your Reviewed-by from this patch
  for the change.
- drop qcom-gpi (v5 29/30). It removed no tasklet: gpi keeps its event
  tasklet, and the patch only moved completion callbacks behind a
  second, normal-priority BH, which lowers their priority from
  HI_SOFTIRQ for every I2C and SPI transfer (Sashiko). This is the same
  reason timb_dma, mpc512x, sf-pdma and hidma were dropped in v5. gpi's
  event tasklet will be converted in the follow-up series, as a
  high-priority BH work item, with no extra deferral. Frank, thanks for
  the review on it all the same.
- 01: add kernel-doc for dmaengine_init_bh(), dmaengine_schedule_bh()
  and dmaengine_kill_bh(), describing context and lifetime (Sashiko).
- imx-dma, mmp_pdma, tegra20-apb, plx_dma: use the drivers' existing
  dma_chan conversion helpers instead of open-coded container_of()
  (Sashiko, Frank).
- collect Tested-by from Bartosz on 01 (bam_dma), and Frank's
  Reviewed-by on fsl_raid, nbpfaxi, tegra20-apb and txx9dmac.
- Sashiko also suggested a helper for k3-udma, which sets
  chan->bh_work_fn directly to override the virt-dma callback. I left
  that as is: it is the only such user, and it has been that way since
  v2. Happy to add a helper if you prefer.

Review tags retained on unchanged standalone patches:
- IOAT: Acked-by Dave Jiang
- STE DMA40: Reviewed-by Linus Walleij
- PLX DMA and Switchtec: Reviewed-by Logan Gunthorpe
- altera-msgdma: Acked-by Adrian Ng

Review tags received on v2 patches now folded into 01/29:
- v2 41/64 HSU: Reviewed-by Andy Shevchenko
- v2 60/64 BAM DMA: Acked-by Bartosz Golaszewski

The HSU and BAM DMA changes remain in 01/29, but those patch-specific
trailers are not attached to the substantially broader 37-file patch.
Andy and Bartosz are copied here and on 01/29 for visibility.

Testing:
- build-tested on top of dmaengine next (f09bbc0b0bf9) with W=1 for
  drivers/dma/ on arm64 and x86_64 allmodconfig, with no new warnings
  compared to the base commit
- every patch builds on its own (drivers/dma/) with the arm64 and x86_64
  allmodconfig configurations
- scripts/checkpatch.pl --strict is clean on all 29 patches
- the powerpc, mips and arm builds from v4 were not repeated: the code
  changed since then is in dmaengine.c, dmaengine.h, imx-dma, mmp_pdma,
  pch_dma, xilinx_dma, tegra20-apb and plx_dma, all covered by the
  arm64 and x86_64 builds, and the ste_dma40 rebase fixup above, which
  is arm32-only and was not compiled
- Bartosz tested v5 01/30 on bam_dma. There is no hardware testing of
  the dmaengine_kill_bh() changes yet; testing on any board that
  exercises terminate_sync() or channel release would be appreciated

Allen Pais (29):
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
  dmaengine: switchtec: use channel BH helpers

 drivers/dma/altera-msgdma.c                   |  14 +-
 drivers/dma/amlogic-dma.c                     |   4 +-
 drivers/dma/apple-admac.c                     |  16 +-
 drivers/dma/at_hdmac.c                        |   2 +-
 drivers/dma/at_xdmac.c                        |  13 +-
 drivers/dma/bcm2835-dma.c                     |   2 +-
 drivers/dma/dma-axi-dmac.c                    |  10 +-
 drivers/dma/dma-jz4780.c                      |   2 +-
 drivers/dma/dmaengine.c                       | 184 +++++++++++++++++-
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
 drivers/dma/imx-dma.c                         |  25 ++-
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
 drivers/dma/mv_xor_v2.c                       |  20 +-
 drivers/dma/mxs-dma.c                         |  11 +-
 drivers/dma/nbpfaxi.c                         |  13 +-
 drivers/dma/owl-dma.c                         |   2 +-
 drivers/dma/pch_dma.c                         |  26 ++-
 drivers/dma/pl330.c                           |  19 +-
 drivers/dma/plx_dma.c                         |  11 +-
 drivers/dma/ppc4xx/adma.c                     |  14 +-
 drivers/dma/ppc4xx/adma.h                     |   2 -
 drivers/dma/pxa_dma.c                         |   2 +-
 drivers/dma/qcom/bam_dma.c                    |   4 +-
 drivers/dma/qcom/qcom_adm.c                   |   4 +-
 drivers/dma/sa11x0-dma.c                      |   2 +-
 drivers/dma/sf-pdma/sf-pdma.c                 |   2 +-
 drivers/dma/sprd-dma.c                        |   2 +-
 drivers/dma/st_fdma.c                         |   2 +-
 drivers/dma/ste_dma40.c                       |  29 ++-
 drivers/dma/sun6i-dma.c                       |   2 +-
 drivers/dma/switchtec_dma.c                   |  16 +-
 drivers/dma/tegra186-gpc-dma.c                |   2 +-
 drivers/dma/tegra20-apb-dma.c                 |  17 +-
 drivers/dma/tegra210-adma.c                   |   2 +-
 drivers/dma/ti/edma.c                         |   2 +-
 drivers/dma/ti/k3-udma.c                      |  12 +-
 drivers/dma/ti/omap-dma.c                     |   2 +-
 drivers/dma/txx9dmac.c                        |  10 +-
 drivers/dma/txx9dmac.h                        |   1 -
 drivers/dma/virt-dma.c                        |  12 +-
 drivers/dma/virt-dma.h                        |   7 +-
 drivers/dma/xgene-dma.c                       |  19 +-
 drivers/dma/xilinx/xilinx_dma.c               |  24 +--
 drivers/dma/xilinx/xilinx_dpdma.c             |   1 +
 drivers/dma/xilinx/zynqmp_dma.c               |  19 +-
 include/linux/dmaengine.h                     |  39 ++++
 70 files changed, 475 insertions(+), 277 deletions(-)


base-commit: f09bbc0b0bf9dd8cb3145f2d6d4f7a26130f32e0
-- 
2.43.0

