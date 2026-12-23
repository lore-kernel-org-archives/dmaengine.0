Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011275;
	b=PJ5u9Dioo5kR/kJKe2Nes+ZNAQav0trs2eFY0YUaz4f27+PWtwQZfY7tVobCfU5Y5WBG
	 DUvuiSaWOgu77148NXOn6sVR0K449BFaOmqgS6+wAQ4P41w2MkfzF2HiRYtQnpdNkm5Ox
	 GV97OYvUM3PcWWKKSwqu5Qm61WuOb5uCnXiMf4U5PuAanCDP65BFxdkzijartys/Zqk1A
	 PEQEHWJAM4QAs5/MWcnhpc80wwy9RxxXJ6ThY7bLfk2yt6RBK3NM2zGEDQnnp0J4sj8V5
	 K11Z0yw/h224HnGYVN6x8uVbuvxJr+SQS8p6sM17QjJWjVsP8GkBE6Wz+zxQ7cCK68g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pGfjhJ89/5RHG3hrzQ+JaChoia876/oP6zeN87ml1iw=;
	b=P3TM+R3dHFyEv+WEFzfybnj7nfRB28v0i3GHoyKoG7VTNSeqqvBh1+YIc3/YKYhzm9Au
	 JSL44sX6bNhQRpcVCP/rtkImEonOUA89ZzFR4fhkF+gKdjaNsUanfU8hQbct7Ggjf0FCJ
	 0xF9JFbXEDCwPKhZd5Ar4KDE0qg45eY53pQgGy8RgMJwhMeBE2NT9QrY1trX7sftXGPqs
	 P0lar2hD6Gj8Hpf73bYgKExfUImSkv5bX8ivtCGf3SL0wsMfHlRun4QPSgX7Dsd7Way6B
	 8hzJ+cBxt0oAaHc4BR29XXSgNqJpokbk0tiNY4f7plQnATaj9GY9Bhe/hMdkaKiWfhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrFLjP+4;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A8F606A336
	for <dmaengine@vger.kernel.org>; Wed, 23 Dec 2026 07:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A8F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrFLjP+4
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f156ce1844so888849b3a.1
        for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 23:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798011273; x=1798616073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pGfjhJ89/5RHG3hrzQ+JaChoia876/oP6zeN87ml1iw=;
        b=WrFLjP+4v4XXpY2bVnKg/H5LNPHkRTe2eqFiIj8LgzblUKg/eGZ/lnArk9rfME2p6w
         KLXwQCcWxWawIYXUINkV2JsZhUQuVLJwf0rG4GhSTY+tpyiRFc7M1T0Oym8P/Gd9BQJE
         p+oSidmlRAZOtDv2MDIE6jmyY56QfnLVDL56WAfeyWtxBlQ4dgKu40uFT6pvgXQ01XSk
         kV3AXJ+FaRIvuIJp78XP85XsJTwo2oSMdXCE7pydI+JxWIHoX1g1dCwfUEsNE9LSHt0v
         Oh5o0U8hN94YEVmYu2lOYzensBEWpHKVIiZ2OOl4Vq/fpvgnpdSIbrVbKUFgUz7nEHY7
         HnIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011273; x=1798616073;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pGfjhJ89/5RHG3hrzQ+JaChoia876/oP6zeN87ml1iw=;
        b=F0Y29xHrVTNkqA4U1IdVzj7Zh4LA9i7Dhsg038x2OOTYz4RZ+JebU/ziKGbjZYIdlS
         VWIqYEtg6iEfKHTB9NixonSL/ETSzrNTEgShQuX907Io4HDsXT8AsRWS3vOYWkSk1Mnb
         knTGDD/NEDxrZFCFCXnYbX72iPPPJZLwI2axI4XJU2AO/G2MnbJCYI1jaDVUxqEvoAfk
         SHMEyN5I5ai1c+xN7PRZ3oVquZ2IzClWWQk/rUXKhak1UzyFppyjFuABzv5ghWz4ZkW1
         q12NZYReUGLp/VQKfTy3m2O4q/NseTVi1pYNtaO7lWSN3UZ/pBZ9Q6XCnQZH/hHNbFaY
         LBBg==
X-Forwarded-Encrypted: i=1; AL+hErGuYXP/vtAgCn5N3XrnPux8nzE42EiLqBzU9unfVDVpVXMY+flPElJPg90UhCeqfDRzoNuiDlDyjcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhQ2Q0p3ge7/NFO9d4+lBHmUzMOWgH5PTTUPuVoKRd6TeOmhQy
	8KXegi6c0mMrVCW9be+YONW51uV3J9ReTqCuOQQh6H0iEoz5HH9lp+YZ
X-Gm-Gg: AZFdTZfNkKnTVsttTVQ2QK3z9B7YI2l5yKs2Cq9KIE9b8qA0ec6RMkzuvOalwrdgZ9J
	abL/pikwYYS+wM3CfXCWjffQ2kSuuriIYa6BdNHP0+NdJDFBO47d/HvWK2bnZ5NWA1h+h/RgfCs
	6VcusYCKBGWHZQ6+ZkK+TeeVHYStuTiKK78DyJAIQNedBWKiFC9mxE+qHm6qj4/CpLhwnkyHAq2
	gi7VVFCQ2m+zzIPBFFpGF6pme7ueH7d3quPaYNd8k2VBBWaKjpQcldf6eiqMAir5ahd1ppyfOrc
	reH5p5TIiRwMoIrjcvDZ8ODKx07g3qnG3l00CmxlC8z7kx5XiVtmnp37GnQHkjf9RS8MJovhcTB
	u4ceR13PZpX1gHtq4r7Aepi9z1GqYzlrFLKxXc8JXr+KT14AjBQm3B2jWOw5G6Bqh3M2alkLcDE
	8mvb1vfg1hXHPVUfNNTu3O1PXu/zli3k8LjmHuteoRLyZBz9w3Vl/OYDNkuFJK0Hk5u/4E39Sw5
	jJ0qwZRrQvAdq0bGtbzp5RMUyADUMcJZLqJjHr7MNUjKwnoee1+/Ynir/tIQHMpKCVWHevj6+Tk
	l5WzZVH0Z5EgB20whl1BjR/fuV9kSzAvujFNyZexqIJk8saq9zcgR+kz9s6e1T//oBMd4ot7/rT
	zGVy5sgJQQ6oQEVF1Hacac7xFUtBOUn5apRB1
X-Received: by 2002:a05:6a00:92a7:b0:8f2:2bfb:dcbb with SMTP id d2e1a72fcca58-8f274d9ea24mr4237100b3a.12.1798011273248;
        Tue, 22 Dec 2026 23:34:33 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm10174763b3a.9.2026.12.22.23.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:34:32 -0800 (PST)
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
	linux-hardening@vger.kernel.org,
	Markus.Elfring@web.de
Cc: Shan-Chun Hung <shanchun1218@gmail.com>
Subject: [PATCH v7 0/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Date: Wed, 23 Dec 2026 15:34:25 +0800
Message-Id: <20261223073427.4053504-1-shanchun1218@gmail.com>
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

Tested on the MA35D1 SOM board with Linux v7.4:
 - memory-to-memory with dmatest (2000 iterations of 1MB buffers, no failures)
 - slave scatter-gather with a local (not yet submitted) QSPI patch
 - cyclic slave with a local (not yet submitted) I2S patch

Changes in v7:
 - Address issues identified by Sashiko AI review:
   - Disable all channels and interrupts in probe to stop transfers left
     running by the bootloader.
   - Reject address widths above 4 bytes in device_config() before
     they are used as a BIT() shift.
   - Avoid taking irq_lock in issue_pending() when nothing needs to be
     started.
 - Always program the channel in scatter mode and drop the separate
   single-descriptor basic mode path in ma35d1_pdma_start().

Changes in v6:
 - Address comments from Frank Li:
   - Allocate one dma_pool entry per hardware SG entry, linked by the
     next pointer, instead of a fixed-size block per descriptor.
 - Address comments from Markus Elfring:
   - Use guard() in the interrupt handler.
   - Use enums for the global register offsets.
 - binding: put clocks before interrupts in the example.

Changes in v5:
 - Address comments from Frank Li and Markus Elfring:
   - Validate bus widths in device_config().
   - Use a dma_pool for the hardware descriptors.
   - Drop the length checks expected to be done by the dmaengine core.
   - Use guard(), reduce the scope of locals, and use an enum for the
     descriptor register offsets.
 - Address issues identified by Sashiko AI review:
   - Take irq_lock in issue_pending().
   - Clear PDMA_INTEN and synchronize the IRQ in terminate_all().
   - Disable the hardware and kill the tasklets after unregistering the
     DMA device.
   - Disable the channel when a cyclic transfer is aborted.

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
 drivers/dma/ma35d1-pdma.c                     | 662 ++++++++++++++++++
 4 files changed, 746 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
 create mode 100644 drivers/dma/ma35d1-pdma.c

-- 
2.25.1

