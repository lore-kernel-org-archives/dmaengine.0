Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861035;
	b=s5IE5Ac9fJ1GMCfmZyTQ5MugO8p/6Xa5tKykuvUmLEJr4trdZeqHFJPPtaE2H//cFN7T
	 YUSBulOcvbAmWdMQxx2WnmY21ASNrtbi45vcBsAzI+dQ3/oWwlQ5hRqJWHfwmksCcXb2x
	 RYSl3XdHgkhH4CdPI8tMBecSDQaT7GX92QawBNCXj+66bgjJyPIR3VER7ceCbYWtstba7
	 42tfbv1TZCbxPidA7G6H68bUY71DErFbXweI0yEsbz4AlnBU6Iv6JHSaWrxacDKB9w1ay
	 raqODoPTopxUljsL6hVS7/JrH+TAL8ZkMes0fPrOEzsRpmZFX/s77ADyikBrBH80gAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UDHVmMe6C2QSJ7Ksu7Sft6iVPMFwbiEhP5PlR7viJiM=;
	b=4mX5DCnI4UPaGB+6+Sq2MrC6ccfNdF8iuaANBN4rttueg8EiasmT0MOIE1M4ZvvqiswH
	 CfkxzcdJ4H4aIoiQ2woELfjFVyDoE2hifatswU1N0iLG3Ne0QIQVvfVUbNEyPRzg+b6aB
	 BfYYi3LphoEF5o/hEyYWEgoBsY3/05t1fVgzfMAKrnmWi0Csce7og0qcR+JCfcLCSR6zH
	 HATyKxOayFQ2L07s/GnlffHKiNX9psyFiXTamA9hWgv1Qxy76ksgD+6MoVtKocTzSiQxM
	 gl7d/tjG0HXf5NXlPluOmm8otr1n8ib2/QzzsaOXqXSEQuS7XO0Cq6eYn78/4Rd++zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jhttKJxz;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC787606A680
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 00:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC787606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jhttKJxz
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1037955b3a.0
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 16:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861030; x=1797465830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UDHVmMe6C2QSJ7Ksu7Sft6iVPMFwbiEhP5PlR7viJiM=;
        b=jhttKJxzW9mRH4iBMc/xp3ZIfezody00sJOFelWyojyEEuYwEroRX1G9TzB/xEbKW0
         znXaxS/vqAlzW7sQmMrp/oDODOnkwX6cNNXF4pYJLjLb1dN/nYaPuJEvRhPrElSxsQ7+
         5+stZz5Lohp2svtg8zLiTQKxd5Kz+LjOlBUS2gvTTX+4D6q2SLDPsYqIqQ4x8kmiihjO
         2Fjjtvh+DyJcinnCstGrh0YzoJ7LkksJTDWdgvmGkAOEXqukX8IpOC3WZjE7cDvA4A/N
         0fJ+RZVi2oJZ/2gZqyVrRQzWVNRsn20CraIFEdPn9HjUm+k+AEOtUmzC9HmrtusM/Wuf
         EIww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861030; x=1797465830;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDHVmMe6C2QSJ7Ksu7Sft6iVPMFwbiEhP5PlR7viJiM=;
        b=QEyEMVmw6jlaUPA1QRmZS9zhOmyVEn+Qpiyu/onyskwurQ6U9+Q3AlVMNZMFtv4Gvg
         OebkikHk0H3ZzVMVgsTKvA9y1si8EwDYF+p3qtp2JD73Z6InIuYHb9zvR/216uyEQr9g
         Pl1ti3k0fsqJTnLtRA2GcW0zLNw0d00n4Pt1MPVT50QgOk4v/rQ5CBlT+HkUSZd3AWAk
         1fazW8/Iw6vVX08JTd+LRMahb4OwrGLPiY+HpPEDEZe4iylJRbcTyWRgarrcAOwzrivO
         UogcYiF8WVyIet5jxuNSe8j7IeWG6bs+Ht51pdTWGC5/JtL8QSLlnJO827hFV+IDf9yF
         Kn5A==
X-Forwarded-Encrypted: i=1; AL+hErHxcA/Hh6pNzkLEcHP0dIPv0fDCuLvQt20+ca6YrSvjJ6NjBsVKkxlb2EnHpygguc9mMLIPxCPfRNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYRtHQaap9ClQ+9ibNlK8DpYwqW08QAG+aSnc3xoCnyyJnXsnY
	/7zD0q2JhJN8ddOm2gQQYKe3GOUYP2DJDMHt7QN/7Xp5Z1BPEnLKeHWw
X-Gm-Gg: AZFdTZda+1bmFqLd7R6F3s39tmTcNOPiCnZz+ZPLv0oedq2VmmnoKFu4BN4QycqCY0f
	j1r/AWgVa09MaeDk7/vd2K8DD5jL9fPVUqqN2/oS4KfOz37uTp3LCt6NH/5Y7l3d0RyZH2c6UsZ
	FstOrM7YPo9btijdgajGXqj63XBrefgFIDMPO6UuQarB//LZ5pFvQMM47TxspCyzgDBPWziliwZ
	qEP4XGzg5r02R2+V5su4ggeygaxEG48IzZMne0rEn67Zr2v+HeGz9ePVb20q1KgbuVlCU4p2ykN
	Zr2S76ESZHBVERRb77BzSpPD+/p9zhRHH3p1ZviY6dnH7zKKoR180T2VPzukObtgZNaN8UzswzN
	cuiM5ZNnVnuak/A3RpI4NpiOxmgAQtXAD2JXW3Fq5zzcD5osqCJ+Tk6wXJUbj1R0jzoW8gNjfLg
	y+OVJpt/DGsWXH2nNG2FWz8JvmBHe6qb07uKaPq7YeG3IDctgfxfY4I8dwKy8WspbEA6IlS9K3p
	qqJiEZ9NKXLneCK5wg/GK7FevaG4Z4IHqPk+GfPGg8UFnqYKG8pxEWJ8jFnwzSUp21PMn2N1cFL
	V8n6sYI9TD30H2VeimCpJpXJK6/F876dMGEtqq496Y2W3VI1I103dsG/45rnzf1ATN7qNIkCUdH
	jnCnx1DUb0zTExtw=
X-Received: by 2002:a05:6a00:94d3:b0:89a:19ae:10e9 with SMTP id d2e1a72fcca58-8e5000a73a9mr4422483b3a.38.1796861029755;
        Wed, 09 Dec 2026 16:03:49 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e63e9cb7ecsm845569b3a.57.2026.12.09.16.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:03:49 -0800 (PST)
From: Shan-Chun Hung <shanchun1218@gmail.com>
To: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: Shan-Chun Hung <shanchun1218@gmail.com>
Subject: [PATCH v4 0/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Date: Thu, 10 Dec 2026 08:03:40 +0800
Message-Id: <20261210000342.1841100-1-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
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

This series adds the PDMA controller driver and DT binding for the
Nuvoton MA35D1 SoC.

The driver supports memory-to-memory, slave scatter-gather and cyclic
transfers.

Tested on the MA35D1 SOM board with Linux v7.4-rc3:
 - memory-to-memory with dmatest (2000 iterations of 1MB buffers, no failures)
 - slave scatter-gather with a local (not yet submitted) QSPI patch
 - cyclic slave with a local (not yet submitted) I2S patch

Changes in v4:
 - Address issues identified by Sashiko AI review:
   - Call vchan_synchronize() in free_chan_resources() before freeing
     descriptors.
   - Add irq_lock to serialize the interrupt handler against
     terminate_all(), avoiding a stale status completing a new
     descriptor. Rename the register lock to reg_lock.
   - Use devm actions for hardware disable and tasklet_kill in probe.

Changes in v3:
 - Use dma_alloc_coherent() for the hardware SG table instead of
   kzalloc() + dma_map_single(); defer descriptor free in terminate_all().
 - Rename ma35d1_desc_submit() to ma35d1_desc_prep_done(); prep() only
   prepares the descriptor.
 - Rewrite the IRQ handler: read and ack TDSTS/ABTSTS once, then iterate
   the set bits.
 - Address issue identified by Sashiko AI review:
   - Terminate the descriptor with vchan_terminate_vdesc() when a cyclic
     transfer is aborted, avoiding a use-after-free in vchan_complete().
 - Request the IRQ after the DMA device is registered.
 - Use devm_of_dma_controller_register() and
   dmaenginem_async_device_register(), and drop remove(); a devm action
   stops the hardware and kills the tasklets.

Changes in v2:
 - Address issues identified by Sashiko AI review:
   - Program registers on descriptor start instead of prep.
   - Fix interrupt completion handling and return IRQ_NONE when idle.
   - Set PDMA_TBINTDIS on intermediate memcpy chunks.
   - Validate scatter-gather lengths and bus width alignment.
   - Fix channel request assignment in of_xlate().
   - Safe controller teardown order in remove().
   - Drop peripheral timeout support to simplify driver.
 - binding: describe the hardware in the description, and drop
   dma-channels and the dt-bindings header.
 - Use a fixed number of 10 channels and trim the includes.

Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>

Shan-Chun Hung (2):
  dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
  dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver

 .../bindings/dma/nuvoton,ma35d1-pdma.yaml     |  71 ++
 drivers/dma/Kconfig                           |  12 +
 drivers/dma/Makefile                          |   1 +
 drivers/dma/ma35d1-pdma.c                     | 685 ++++++++++++++++++
 4 files changed, 769 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
 create mode 100644 drivers/dma/ma35d1-pdma.c

-- 
2.25.1

